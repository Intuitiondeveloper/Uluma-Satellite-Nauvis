data:extend({
	---- CONSTANTS
	{
		type = "noise-expression",
		name = "uluma_ore_spacing",
		expression = 128
	},
	{
		type = "noise-expression",
		name = "uluma_biome_contrast",
		expression = 2
	},
	{
		type = "noise-expression",
		name = "uluma_scale_multiplier",
		expression = 1
	},

	---- HELPERS
	{
		type = "noise-function",
		name = "uluma_detail_noise",
		parameters = {"seed1", "scale", "octaves", "magnitude"},
		expression = "multioctave_noise{x = x,\z
											 y = y,\z
											 seed0 = map_seed,\z
											 seed1 = seed1 + 12243,\z
											 octaves = octaves,\z
											 persistence = 0.6,\z
											 input_scale = 1 / 50 / scale,\z
											 output_scale = magnitude}"
	},
	{
		type = "noise-expression",
		name = "uluma_edge_wobble",
		expression = "multioctave_noise{x = x,\z
											y = y,\z
											seed0 = map_seed,\z
											seed1 = 777,\z
											octaves = 3,\z
											persistence = 0.6,\z
											input_scale = 1 / 35,\z
											output_scale = 35}"
	},
	{
		type = "noise-expression",
		name = "uluma_elevation",
		expression = "max(-2915, 2915 - distance + uluma_edge_wobble + multioctave_noise{x = x, y = y, seed0 = map_seed, seed1 = 100, octaves = 4, persistence = 0.6, input_scale = 1/25, output_scale = 20})"
	},
	{
		type = "noise-expression",
		name = "uluma_starting_area_mask",
		expression = "clamp((distance - 150) / 60, 0, 1)"
	},
	{
		type = "noise-expression",
		name = "uluma_rhenium_starting_mask",
		expression = "clamp((distance - 150) / 75, 0, 1)"
	},
	{
		type = "noise-expression",
		name = "uluma_starting_circle",
		expression = "1 + (150 - distance) / 45"
	},
	{
		type = "noise-expression",
		name = "uluma_distance_richness_scale",
		expression = "(1 + max(0, distance - 300) / 900) ^ 2.35"
	},
	{
		type = "noise-expression",
		name = "uluma_temperature",
		expression = "50 - min(uluma_elevation, uluma_elevation / 100)"
	},
	{
		type = "noise-expression",
		name = "uluma_moisture",
		expression = "clamp(0.5\z
						+ multioctave_noise{x = x + uluma_resource_wobble_x * 2,\z
										y = y + uluma_resource_wobble_y * 2,\z
										seed0 = map_seed,\z
										seed1 = 4,\z
										octaves = 3,\z
										persistence = 0.62,\z
										input_scale = 0.01,\z
										output_scale = 0.45}\z
						+ multioctave_noise{x = x - uluma_resource_wobble_x,\z
										y = y + uluma_resource_wobble_y,\z
										seed0 = map_seed,\z
										seed1 = 404,\z
										octaves = 2,\z
										persistence = 0.6,\z
										input_scale = 0.045,\z
										output_scale = 0.14}, 0, 1)"
	},
	{
		type = "noise-expression",
		name = "uluma_rock_noise",
		expression = "multioctave_noise{x = x + uluma_resource_wobble_x,\z
										y = y + uluma_resource_wobble_y,\z
										seed0 = map_seed,\z
										seed1 = 137,\z
										octaves = 4,\z
										persistence = 0.65,\z
										input_scale = 0.075,\z
										output_scale = 0.46} * clamp((distance - 30) / 28, 0.5, 1)"
	},
	{
		type = "noise-expression",
		name = "uluma_decorative_knockout",
		expression = "multioctave_noise{x = x, y = y, persistence = 0.7, seed0 = map_seed, seed1 = 12733, octaves = 2, input_scale = 1/5}"
	},
	{
		type = "noise-expression",
		name = "uluma_crater_noise",
		expression = "multioctave_noise{x = x, y = y, seed0 = map_seed, seed1 = 5542, octaves = 3, persistence = 0.6, input_scale = 1/22, output_scale = 0.45}"
	},
	{
		type = "noise-expression",
		name = "uluma_resource_wobble_x",
		expression = "uluma_detail_noise{seed1 = 10, scale = 1/8, octaves = 2, magnitude = 4}"
	},
	{
		type = "noise-expression",
		name = "uluma_resource_wobble_y",
		expression = "uluma_detail_noise{seed1 = 1010, scale = 1/8, octaves = 2, magnitude = 4}"
	},
	{
		type = "noise-expression",
		name = "uluma_regolith_size",
		expression = "slider_rescale(control:regolith:size, 2)"
	},
	{
		type = "noise-expression",
		name = "uluma_regolith_region",
		expression = "(uluma_elevation > 0) * uluma_starting_area_mask * (uluma_regolith_size > 0) * (spot_noise{\z
			x = x + uluma_resource_wobble_x,\z
			y = y + uluma_resource_wobble_y,\z
			seed0 = map_seed,\z
			seed1 = 789,\z
			candidate_spot_count = 8,\z
			suggested_minimum_candidate_point_spacing = 150 / slider_rescale(control:regolith:frequency, 2),\z
			region_size = 512,\z
			density_expression = 0.9 * slider_rescale(control:regolith:frequency, 2),\z
			spot_quantity_expression = 1250 * uluma_regolith_size,\z
			spot_radius_expression = 22 * sqrt(uluma_regolith_size),\z
			spot_favorability_expression = 1,\z
			basement_value = -0.25,\z
			maximum_spot_basement_radius = 68} - max(0, uluma_starting_circle - 1))"
	},
	{
		type = "noise-expression",
		name = "uluma_regolith_probability",
		expression = "(uluma_regolith_region > 0) * uluma_starting_area_mask * min(0.92, 0.65 + max(0, distance - 300) / 3500)"
	},
	{
		type = "noise-expression",
		name = "uluma_regolith_richness",
		expression = "max(1, uluma_regolith_region * 1400 * uluma_distance_richness_scale * slider_rescale(control:regolith:richness, 2))"
	},
	{
		type = "noise-expression",
		name = "uluma_rhenium_size",
		expression = "slider_rescale(control:rhenium_ore:size, 2)"
	},
	{
		type = "noise-expression",
		name = "uluma_rhenium_region",
		expression = "(uluma_elevation > 5) * uluma_rhenium_starting_mask * (uluma_rhenium_size > 0) * (spot_noise{\z
			x = x + uluma_resource_wobble_x,\z
			y = y + uluma_resource_wobble_y,\z
			seed0 = map_seed,\z
			seed1 = 890,\z
			candidate_spot_count = 5,\z
			suggested_minimum_candidate_point_spacing = 300 / slider_rescale(control:rhenium_ore:frequency, 2),\z
			region_size = 768,\z
			density_expression = 0.5 * slider_rescale(control:rhenium_ore:frequency, 2),\z
			spot_quantity_expression = 3850 * uluma_rhenium_size,\z
			spot_radius_expression = 12 * sqrt(uluma_rhenium_size),\z
			spot_favorability_expression = 1,\z
			basement_value = -0.4,\z
			maximum_spot_basement_radius = 34} - max(0, uluma_starting_circle - 1))"
	},
	{
		type = "noise-expression",
		name = "uluma_rhenium_probability",
		expression = "(uluma_rhenium_region > 0) * uluma_rhenium_starting_mask * min(0.85, 0.58 + max(0, distance - 300) / 4000)"
	},
	{
		type = "noise-expression",
		name = "uluma_rhenium_richness",
		expression = "max(1, uluma_rhenium_region * 1000 * uluma_distance_richness_scale * slider_rescale(control:rhenium_ore:richness, 2))"
	}
})