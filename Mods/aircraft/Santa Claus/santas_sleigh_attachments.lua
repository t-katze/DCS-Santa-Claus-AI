for name, label in pairs({ present_bomb_1 = _("Present, red with snowflakes"), present_bomb_2 = _("Present, tartan") }) do
	declare_loadout({
		category = CAT_PODS,
		CLSID = name,
		displayName = label,
		Picture = name .. ".png",
		PictureBlendColor = "0xffffffff",
		Weight = 55, Weight_Empty = 55,
		Cx_pil = 0.0017,
		attribute = { wsType_Air, wsType_Free_Fall, wsType_FuelTank, WSTYPE_PLACEHOLDER },
		shape_table_data = { { name = name, file = name, username = name, index = WSTYPE_PLACEHOLDER, life = 1, fire = { 0, 1 } } },
		Elements = { { ShapeName = name } },
	})
end
