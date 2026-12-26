/obj/structure/platform/lowwall/snow
	max_integrity = INFINITY
	icon = 'icons/obj/smooth_structures/darkpack/wall/snow/low_wall.dmi'
	rust_resistance = RUST_RESISTANCE_ABSOLUTE
	turf_flags = IS_SOLID | NO_RUST

/obj/structure/platform/lowwall/snow/window
	window = /obj/structure/window/fulltile/permafrost
	WHEN_MAP(icon = 'modular_darkpack/modules/walls/icons/lowwalls.dmi')
	WHEN_MAP(icon_state = "window_spawner")
