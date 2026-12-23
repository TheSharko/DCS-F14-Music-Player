declare_plugin("iPod Mod",
{
displayName     = _("F-14 iPod"),
developerName   =   "Sharko",
installed 	 = true,
dirName	  	 = current_mod_path,
fileMenuName = _("iPod Mod"),
version		 = "1",
state		 = "installed",
info		 = _("iPod Larp mod by Sharko"),
})

-------------------------------------------------------------------------------------------------
mount_vfs_model_path	(current_mod_path.."/Shapes")
mount_vfs_texture_path	(current_mod_path.."/Textures")

-------------------------------------------------------------------------------------------------
-- Do File multi


-- Clickable iPod in the F-14 cockpit (experimental)
mount_vfs_model_path(current_mod_path.."/Cockpit/Shape")
add_plugin_systems("iPod Mod", "*", current_mod_path.."/Cockpit/Scripts/", {
	["F-14B"]        = {},
	["F-14A-135-GR"] = {},
})

plugin_done() --init

