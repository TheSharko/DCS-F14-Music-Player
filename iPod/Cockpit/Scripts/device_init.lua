dofile(LockOn_Options.script_path.."devices.lua")

local aircraft = get_aircraft_type()
if not string.match(aircraft, "^F%-14") then return end

MainPanel = {"ccMainPanel", LockOn_Options.script_path.."mainpanel_init.lua"}

creators = {}
creators[devices.IPOD] = {"avLuaDevice", LockOn_Options.script_path.."ipod_device.lua"}

indicators = {}
