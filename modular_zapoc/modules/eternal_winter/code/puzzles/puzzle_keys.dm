/obj/item/puzzle_key
	name = "debug key piece"
	abstract_type = /obj/item/puzzle_key
	var/acceptable_combination_type

/obj/item/puzzle_key/gold
	name = "gold key tooth half"
	desc = "The bottom half of a golden key. Doesn't look like it'd fit a modern lock..."
	acceptable_combination_type = /obj/item/puzzle_key/gold/loop

/obj/item/puzzle_key/gold/loop
	name = "gold key loop half"
	desc = "The top half of a golden key. Doesn't look like it'd fit a modern lock..."
	acceptable_combination_type = /obj/item/puzzle_key/gold

/obj/item/puzzle_key/silver
	name = "silver key tooth half"
	desc = "The bottom half of a silver key. Doesn't look like it'd fit a modern lock..."
	acceptable_combination_type = /obj/item/puzzle_key/silver

/obj/item/puzzle_key/silver/loop
	name = "gold key loop half"
	desc = "The top half of a silver key. Doesn't look like it'd fit a modern lock..."
	acceptable_combination_type = /obj/item/puzzle_key/silver/loop

#warn unfinished
