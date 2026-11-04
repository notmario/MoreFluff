SMODS.Joker({
	key = "doubledscale",
	name = "Doubled Scale",
	atlas = "mf_jokers",
	mf_art_credit = "LFMoth",
	config = {},
	pos = { x = 6, y = 9 },
	rarity = 3,
	cost = 10,
	unlocked = true,
	discovered = true,
	blueprint_compat = false,
	eternal_compat = true,
	perishable_compat = true,
	attributes = { "passive", },
	loc_vars = function(self, info_queue, center)
		return {}
	end,
	calculate = function(self, card, context)
	    if context.scaling_card then
    		if context.card.config.center.key == "j_mf_triangle" then
    			return nil
    		end
    		if context.operation == "X" then
    			return {
    				override_scalar_value = { value = context.scalar ^ 2 },
    			}
    		else
    			return {
    				override_scalar_value = { value = context.scalar * 2 },
    			}
    		end
		end
	end,
})
