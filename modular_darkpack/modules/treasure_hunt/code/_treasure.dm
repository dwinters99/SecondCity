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

	var/rarity RARITY_WORTHLESS // hey, it's me.

	var/appraised
	var/alist/appraisers = list() // Alist of people who've tried to appraise this, indexed by mob reference with value of FALSE or TRUE

/obj/item/treasure/Initialize(mapload)
	. = ..()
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

	AddComponent(/datum/component/selling, cost_from_rarity(), "treasure", FALSE)

/obj/item/treasure/proc/cost_from_rarity()
	if(isnull(rarity))
