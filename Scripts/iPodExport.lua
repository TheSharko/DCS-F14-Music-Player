-- Watches the iPod's press counters and sends each press to the companion app.
package.path  = package.path  .. ";.\\LuaSocket\\?.lua"
package.cpath = package.cpath .. ";.\\LuaSocket\\?.dll"
local socket = require("socket")

local udp, last, nextCheck, reported = nil, {}, 0, false
local prevStart = LuaExportStart
local prevFrame = LuaExportAfterNextFrame
local prevStop  = LuaExportStop

local function check()
  local all = list_cockpit_params()
  if not reported then
    reported = true
    log.write("IPOD", log.INFO, "export running, sees: " .. tostring(all:match("IPOD_[^\n]*")))
  end
  for name, value in string.gmatch(all, "IPOD_(%u+):([%d%.]+)") do
    local n = tonumber(value)
    if last[name] and n > last[name] then
      udp:send(name)
      log.write("IPOD", log.INFO, "sent " .. name)
    end
    last[name] = n
  end
end

-- Our work runs BEFORE the earlier scripts, so their errors can't block it.
function LuaExportStart()
  last, nextCheck, reported = {}, 0, false
  udp = socket.udp()
  udp:setpeername("127.0.0.1", 34380)
  if prevStart then prevStart() end
end

function LuaExportAfterNextFrame()
  if udp and socket.gettime() >= nextCheck then
    nextCheck = socket.gettime() + 0.1
    local ok, err = pcall(check)
    if not ok then log.write("IPOD", log.ERROR, tostring(err)) end
  end
  if prevFrame then prevFrame() end
end

function LuaExportStop()
  if udp then udp:close() udp = nil end
  if prevStop then prevStop() end
end
