"""Tray app: receives iPod presses from DCS and controls Windows media."""
import ctypes, os, socket, sys, threading, time

import pystray
from PIL import Image

user32 = ctypes.windll.user32
KEYS = {"PAUSEPLAY": 0xB3, "NEXTFASTFORWARD": 0xB0, "PREVIOUSREWIND": 0xB1}


def resource(name):
    # PyInstaller unpacks bundled files to sys._MEIPASS
    base = getattr(sys, "_MEIPASS", os.path.dirname(os.path.abspath(__file__)))
    return os.path.join(base, name)


def tap(vk):
    user32.keybd_event(vk, 0, 1, 0)      # down
    user32.keybd_event(vk, 0, 1 | 2, 0)  # up


def minimize_dcs():
    """Minimize the front window, but only if it belongs to DCS.exe."""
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


def listen(sock):
    last_menu = 0.0
    while True:
        name = sock.recv(64).decode("ascii", "ignore")
        if name in KEYS:
            tap(KEYS[name])
        elif name == "MENU":
            now = time.monotonic()
            if now - last_menu < 1.0:  # two clicks within a second
                minimize_dcs()
            last_menu = now


def main():
    sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    try:
        sock.bind(("127.0.0.1", 34380))
    except OSError:
        user32.MessageBoxW(None, "Port 34380 is in use. Is the app already running?",
                           "iPod companion", 0x10)
        return

    threading.Thread(target=listen, args=(sock,), daemon=True).start()
    menu = pystray.Menu(pystray.MenuItem("Quit", lambda icon, item: icon.stop()))
    pystray.Icon("ipod", Image.open(resource("ipod.ico")), "iPod companion", menu).run()


if __name__ == "__main__":
    main()
