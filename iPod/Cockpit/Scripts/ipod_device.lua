dofile(LockOn_Options.script_path.."devices.lua")

local names, counts, params = {}, {}, {}
for name, id in pairs(device_commands) do
  names[id]    = name
  counts[name] = 0
  params[name] = get_param_handle("IPOD_" .. name)
  params[name]:set(0)
end

function SetCommand(command, value)
  local name = names[command]
  if value == 1 and name then
    counts[name] = counts[name] + 1
    params[name]:set(counts[name])
    print_message_to_user(name .. " has been pressed")
  end
end

need_to_be_closed = false
