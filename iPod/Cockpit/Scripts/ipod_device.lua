dofile(LockOn_Options.script_path.."devices.lua")

local names = {}
for name, id in pairs(device_commands) do names[id] = name end

function SetCommand(command, value)
  if value == 1 and names[command] then
    print_message_to_user(names[command] .. " has been pressed")
  end
end

need_to_be_closed = false
