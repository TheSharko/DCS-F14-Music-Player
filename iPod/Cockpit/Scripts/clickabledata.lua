dofile(LockOn_Options.script_path.."devices.lua")

class_type = class_type or { BTN = 1 }
elements = {}

local function button(name, arg)
  elements[name] = {
    class      = {class_type.BTN},
    hint       = name,
    device     = devices.IPOD,
    action     = {device_commands[name]},
    stop_action = {device_commands[name]},
    arg        = {arg},
    arg_value  = {1},
    arg_lim    = {{0, 1}},
    use_release_message = {true},
    use_OBB    = true,
    updatable  = true,
  }
end

-- Keys must match the connector names in the model
button("MENU", 1)
button("NEXTFASTFORWARD", 2)
button("PAUSEPLAY", 3)
button("PREVIOUSREWIND", 4)
