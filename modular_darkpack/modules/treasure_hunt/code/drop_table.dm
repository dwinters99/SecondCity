#define CHANCE_TO_DROP *100
/* Pre-roll drop. This is rolled before we move on to generic loot.
 * We're skipped IF:
 * 1. All of our possible drops are "in" the mob rolling on our table
 * 2. All of our possible drops have been found GLOBALLY this respawn cycle
 * 3. We're using the cheapest metal detector
 * 4. We were never spotted with a metal detector to begin with
*/
#define PRE_ROLL_CHANCE 1/75 CHANCE_TO_DROP // metal detecting only loot, rolls before the random spawners

// If we fail the pre-roll, we decide if we exist
#define NOTHING_CHANCE 1/2 CHANCE_TO_DROP // 50% chance of dud
	// If we exist, we check if we're even useful
	#define USEFUL_CHANCE 1/2 CHANCE_TO_DROP // 50% chance of being anything worth having (25% chance total of something good)
	#define USELESS_CHANCE 1/2 CHANCE_TO_DROP // 50% chance of being useless

// If we hit the Useful Table, we choose one of these tables
#define NOVEL_CHANCE 1/2 CHANCE_TO_DROP // 12.5% chance of being "novel" (artifacts and /obj/item/treasure), otherwise something else we consider "useful"
	#define ARTIFACT_CHANCE 1/4 // 25% chance of being an artifact if we roll on the treasure table, 3.125% chance total
	#define TREASURE_CHANCE 1/2 CHANCE_TO_DROP // Twice as common as artifacts, 6.25%
		#define TREASURE_CHANCE_WORTHLESS 1/2 CHANCE_TO_DROP
		#define TREASURE_CHANCE_USEFUL 1/2 CHANCE_TO_DROP
			#define TREASURE_CHANCE_COMMON 1/10 CHANCE_TO_DROP
			#define TREASURE_CHANCE_UNCOMMON 1/100 CHANCE_TO_DROP
			#define TREASURE_CHANCE_RARE 1/250 CHANCE_TO_DROP // Rare treasure and above can be divined by magick, only giving area if not yet dug up or prospected.
			#define TREASURE_CHANCE_EPIC 1/500 CHANCE_TO_DROP
			#define TREASURE_CHANCE_LEGENDARY 1/1000 CHANCE_TO_DROP
			#define TREASURE_CHANCE_EXOTIC 1/2500 CHANCE_TO_DROP
			#define TREASURE_CHANCE_MYTHICAL 1/5000 CHANCE_TO_DROP
			#define TREASURE_CHANCE_UNIQUE 1/10000 CHANCE_TO_DROP // Once we spawn one of these, we can't find anymore until it's sold or destroyed.

/obj/effect/spawner/random/metal_detecting
	name = "abstract metal detecting loot spawner"
	abstract_type = /obj/effect/spawner/random/metal_detecting


/obj/effect/spawner/random/metal_detecting/pre_roll
	name = "metal detecting loot spawner - pre-roll"
	spawn_loot_chance = PRE_ROLL_CHANCE
	loot = list(
		/obj/item/rabbit_foot,
		/obj/item/shovel/lucky,
		/obj/item/clothing/glasses/prospector,
		)
	loot_subtype_path = /obj/item/metal_detector_attachment

/obj/effect/spawner/random/metal_detecting/base_table
	name = "metal detecting loot spawner - base table"
	spawn_loot_chance = NOTHING_CHANCE
	loot = list(
		/obj/effect/spawner/random/metal_detecting/useful = USEFUL_CHANCE,
		/obj/effect/spawner/random/trash/garbage =  USELESS_CHANCE
		)

/obj/effect/spawner/random/metal_detecting/useful
	name = "metal detecting loot spawner - useful"
	loot = list(
		/obj/effect/spawner/random/metal_detecting/useful/novel = USEFUL_CHANCE,
		/obj/effect/spawner/random/metal_detecting/useful/generic =  USELESS_CHANCE
		)

/obj/effect/spawner/random/metal_detecting/useful/novel
	name = "metal detecting loot spawner - useful, novel"
	loot = list(
		/obj/effect/spawner/random/metal_detecting/useful/novel/treasure = TREASURE_CHANCE,
		/obj/effect/spawner/random/occult/artifact =  ARTIFACT_CHANCE
		)

/obj/effect/spawner/random/metal_detecting/useful/novel/treasure
	loot = list(
		/obj/item/treasure/worthless = TREASURE_CHANCE_WORTHLESS,
		/obj/effect/spawner/random/metal_detecting/useful/novel/treasure/valuable = TREASURE_CHANCE_USEFUL
		)

/obj/effect/spawner/random/metal_detecting/useful/novel/treasure/valuable
	loot = list(
		/obj/item/treasure/very_common = TREASURE_CHANCE_COMMON,
		/obj/item/treasure/common = TREASURE_CHANCE_COMMON,
		/obj/item/treasure/uncommon = TREASURE_CHANCE_UNCOMMON,
		/obj/item/treasure/very_uncommon = TREASURE_CHANCE_UNCOMMON,
		/obj/item/treasure/rare = TREASURE_CHANCE_RARE,
		/obj/item/treasure/very_rare = TREASURE_CHANCE_RARE,
		/obj/item/treasure/epic = TREASURE_CHANCE_EPIC,
		/obj/item/treasure/legendary = TREASURE_CHANCE_LEGENDARY,
		/obj/item/treasure/exotic = TREASURE_CHANCE_EXOTIC,
		/obj/item/treasure/mythical = TREASURE_CHANCE_MYTHIC,
		/obj/item/treasure/unique = TREASURE_CHANCE_UNIQUE,
		)
