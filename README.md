# DCS-F14-Music-Player
A plugin-based iPod replica inside your F-14's cockpit to control music.

Installation:

1. Download the latest release on the right hand side. Do NOT download the source code, as this contains unnecessary files which are not particularly formatted for your DCS intallation.

2. Install the iPod core files to Saved Games\DCS\Mods\tech. If there is no folder for mods or tech, simply create one with the same name.

3. Then, add the iPodExport.lua to Saved Games\DCS\Scripts.

Finally, add the following to your DCS Export.lua, below all other lines.


`local ok, err = pcall(function() dofile(require('lfs').writedir()..[[Scripts\iPodExport.lua]]) end)
if not ok then log.write("IPOD", log.ERROR, tostring(err)) end`

iPod is a trademark of Apple Inc. This is an unofficial, free fan mod. It is not affiliated with, endorsed by or sponsored by Apple Inc., Heatblur, or Eagle Dynamics.

Have fun larping and flying!
