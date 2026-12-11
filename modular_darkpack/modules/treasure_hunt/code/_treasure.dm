// Most common drop, we fall back to this if we fail to roll a real reward on the drop table (i.e. an artifact or fetish)
/obj/item/treasure
	name = "debug treasure"
	desc = "Yarrrrr. If ye' be seein' this, anchor yerself at port an' fill th' ears of a code monkey with yer tale!"
	icon_state = null
	icon = 'icons/obj/maintenance_loot.dmi'
	#warn icon not def
	var/generate_treasure_name = TRUE
	var/generate_treasure_description = TRUE
	var/treasure_color
	var/list/possible_treasure_colors = list()
	var/list/possible_icon_states = list("skub")

	var/rarity = TREASURE_RARITY_WORTHLESS // hey, it's me; it's rarity.

	var/appraised
	var/alist/appraisers = list() // Alist of people who've tried to appraise this, indexed by mob reference with value of FALSE or TRUE

	var/mapped = FALSE // Used in checks of how many of a specific treasure there are

	var/buried = FALSE

/obj/item/treasure/Initialize(mapload)
	. = ..()
	if(mapload)
		mapped = TRUE

	if(!possible_treasure_colors.len)
		var/rand_color = rgb2num(ready_random_color(), COLORSPACE_HSL)
		rand_color[3] = max(rand_color[3], 25)

		possible_treasure_colors = list(rand_color)

	if(generate_treasure_name)
		name = generate_treasure_name()

	if(generate_treasure_description)
		desc = compose_treasure_description(src)

	if(isnull(icon_state))
		icon_state = pick(possible_icon_states)

	if(!color == "#FFFFFF") // if we've been given a color somehow, just leave it
		color = pick(possible_treasure_colors)

	if(!(rarity in list(TREASURE_RARITY_WORTHLESS, TREASURE_RARITY_VERY_COMMON, TREASURE_RARITY_UNCOMMON, TREASURE_RARITY_VERY_UNCOMMON)))
		//SStreasure.allocate_to_rarity_list(src)

	AddComponent(/datum/component/selling, rarity_string_to_value(rarity), "treasure", FALSE)

// Static rarity subtypes
/obj/item/treasure/worthless
	rarity = TREASURE_RARITY_WORTHLESS

/obj/item/treasure/very_common
	rarity = TREASURE_RARITY_VERY_COMMON

/obj/item/treasure/common
	rarity = TREASURE_RARITY_COMMON

/obj/item/treasure/uncommon
	rarity = TREASURE_RARITY_UNCOMMON

/obj/item/treasure/very_uncommon
	rarity = TREASURE_RARITY_VERY_COMMON

/obj/item/treasure/rare
	rarity = TREASURE_RARITY_RARE

/obj/item/treasure/very_rare
	rarity = TREASURE_RARITY_VERY_RARE

/obj/item/treasure/epic
	rarity = TREASURE_RARITY_EPIC

/obj/item/treasure/legendary
	rarity = TREASURE_RARITY_LEGENDARY

/obj/item/treasure/exotic
	rarity = TREASURE_RARITY_EXOTIC

/obj/item/treasure/mythical
	rarity = TREASURE_RARITY_MYTHICAL

/obj/item/treasure/unique
	rarity = TREASURE_RARITY_UNIQUE

/obj/item/treasure/unique/Initialize(mapload)
	. = ..()
	//if(!SStreasure.unique_item)
	//	SStreasure.unique_item = src
	//else
	//	new /obj/effect/spawner/random/metal_detecting/useful/novel/treasure/valuable
	//	return INITIALIZE_HINT_QDEL
