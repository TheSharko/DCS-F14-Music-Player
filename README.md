# DCS-F14-Music-Player
A plugin-based iPod replica inside your F-14's cockpit to control music.

Note: To get working, please add the following line to your Saved Games\DCS\Scripts Folder:

`local ok, err = pcall(function() dofile(require('lfs').writedir()..[[Scripts\iPodExport.lua]]) end)
if not ok then log.write("IPOD", log.ERROR, tostring(err)) end`
