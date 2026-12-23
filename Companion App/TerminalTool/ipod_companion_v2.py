"""Receives iPod presses from DCS and controls Windows media."""
import ctypes, socket, time

user32 = ctypes.windll.user32
KEYS = {"PAUSEPLAY": 0xB3, "NEXTFASTFORWARD": 0xB0, "PREVIOUSREWIND": 0xB1}


def tap(vk):
    user32.keybd_event(vk, 0, 1, 0)      # down
    user32.keybd_event(vk, 0, 1 | 2, 0)  # up


def minimize_dcs():
    hwnd = user32.GetForegroundWindow()
    pid = ctypes.c_ulong()
    user32.GetWindowThreadProcessId(hwnd, ctypes.byref(pid))

    kernel32 = ctypes.windll.kernel32
    kernel32.OpenProcess.restype = ctypes.c_void_p
    handle = kernel32.OpenProcess(0x1000, False, pid.value)  # query only
    if not handle:
        return

    path = ctypes.create_unicode_buffer(1024)
    size = ctypes.c_ulong(1024)
    ok = kernel32.QueryFullProcessImageNameW(
        ctypes.c_void_p(handle), 0, path, ctypes.byref(size))
    kernel32.CloseHandle(ctypes.c_void_p(handle))

    if ok and path.value.lower().endswith("\\dcs.exe"):
        user32.ShowWindow(hwnd, 6)  # minimize


sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
sock.bind(("127.0.0.1", 34380))
sock.settimeout(1.0)
print("Waiting for the iPod. Ctrl+C to quit.")
last_menu = 0.0

while True:
    try:
        name = sock.recv(64).decode("ascii", "ignore")
    except socket.timeout:
        continue
    print(name)
    if name in KEYS:
        tap(KEYS[name])
    elif name == "MENU":
        now = time.monotonic()
        if now - last_menu < 1.0:  # two clicks within a second
            minimize_dcs()
        last_menu = now
