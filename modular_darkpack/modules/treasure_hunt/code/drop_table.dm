#define NOTHING null

/datum/drop_table
	var/list/always = NOTHING // Things we always drop
	var/alist/treasure = list() // alist of TYPEPATH = drop chance as %

/datum/drop_table/metal_detector
	treasure = list(
		/obj/item/treasure/worthless = 100,
		/obj/item/treasure/common = 50,
		/obj/item/treasure/uncommon = 25,
		/obj/item/treasure/rare = 12.5,
		/obj/item/treasure/epic = 6.25,
		/obj/item/treasure/legendary = 3.125,
		/obj/item/treasure/mythic = 0.78125,
		/obj/item/treasure/exotic = 0.1953125,
		/obj/item/treasure/ascendant = 0.048828125,
		)

