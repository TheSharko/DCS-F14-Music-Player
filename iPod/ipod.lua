-- SHARKO'S code, prolly ruined by a clanker or somethin

declare_loadout(
	{
		category		= CAT_PODS,
		CLSID			= "{ipod}",
		attribute		=  {wsType_Air,wsType_Free_Fall,wsType_FuelTank,WSTYPE_PLACEHOLDER},
		Picture			= "ipod.png",
		Weight_Empty	= 0,
		Weight			= 0,
		Cx_pil			= 0.0,
		displayName		= _("iPod Classic 6th Gen"),
		
		shape_table_data = 
		{
			{
				name 	= "iPod_main",
				file	= "iPod_main";
				life	= 1;
				fire	= { 0, 1};
				username	= "iPod_main";
				index	= WSTYPE_PLACEHOLDER;
			},
		},
		Elements	= 
		{
			{
				ShapeName	= "iPod_main",
			}, 
		}, 
	}
)
