SUBSYSTEM_DEF(treasure)
	name = "Pirate's Booty"
	wait = 15 MINUTES

	/// A list of areas we care to spawn treasure in. Populated in Initialize() and reassessed in fire()
	var/list/elligible_areas = list() // A list of all the areas we can spawn treasure in

	/// List of allowed turf types
	var/list/allowed_turf_types = list(
		/turf/open/misc/dirt,
		/turf/open/misc/grass,
		/turf/open/misc/beach/vamp,
		/turf/open/floor/plating/rough,
		/turf/open/floor/plating/stone,
	)
	/// Alist of valid turf type and subtype = tool we use to excavate
	var/list/allowed_turf_type_tools = list(
		/turf/open/misc/dirt = TOOL_SHOVEL,
		/turf/open/misc/grass = TOOL_SHOVEL,
		/turf/open/misc/beach/vamp = TOOL_SHOVEL,
		/turf/open/floor/plating/rough = TOOL_MINING,
		/turf/open/floor/plating/stone = TOOL_MINING,
	)

	/// Blacklist of subtypes we don't want spawning treasure
	var/list/disallowed_turf_types = list(
		/turf/open/misc/dirt/rails
	)
	/// An ultra rare item we are only allowed to spawn one of
	var/obj/item/treasure/unique/unique_item // highlander

	/// Alist of treasure item  = rarity
	var/list/buried_treasures = list()

	/// List of all turfs that yield loot when dug. Turfs are removed when dug up and replenished on fire()
	var/list/treasure_spots = list()

/datum/controller/subsystem/treasure/stat_entry(msg)
	var/unique_item_turf = get_turf(unique_item)
	msg = "[buried_treasures.len] treasures spawned | [treasure_spots.len] possible dig spots"
	if(!elligible_areas.len)
		msg += "\nNo elligible areas allocated!"
	if(unique_item)
		msg += "\nUnique item spawned!"
	return ..()

/datum/controller/subsystem/treasure/Initialize()
	for(var/area/vtm/our_area in GLOB.areas)
		if(our_area.can_spawn_treasure && !(our_area in elligible_areas))
			elligible_areas += our_area
	if(!elligible_areas.len)
		return SS_INIT_NO_NEED // Halt init if we don't have anywhere to spawn anyways.

//	for(var/valid_area in elligible_areas)
//		for()

