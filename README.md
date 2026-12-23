# DCS-F14-Music-Player
A plugin-based iPod replica inside your F-14's cockpit to control music.

Installation:
Install the iPod core files to Saved Games\DCS\Mods\tech. If there is no folder for mods or tech, simply create one with the same name.
Then, add the iPodExport.lua to Saved Games\DCS\Scripts.

Finally, add the following to your DCS Export.lua, below all other lines.


`local ok, err = pcall(function() dofile(require('lfs').writedir()..[[Scripts\iPodExport.lua]]) end)
if not ok then log.write("IPOD", log.ERROR, tostring(err)) end`
