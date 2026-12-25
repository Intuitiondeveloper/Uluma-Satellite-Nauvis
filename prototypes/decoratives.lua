local decorative_trigger_effects = require("__base__.prototypes.decorative.decorative-trigger-effects")
local sounds = require("__base__.prototypes.entity.sounds")

local function make_numbered_pictures(folder_path, prefix, count, width, height, scale)
	local pics = {}
	for i = 1, count do
		local num = string.format("%02d", i)
		table.insert(pics, {
			filename = "__uluma-satellite__/graphics/decorative/" .. folder_path .. "/" .. prefix .. "-" .. num .. ".png",
			priority = "extra-high",
			width = width,
			height = height,
			scale = scale or 0.5
		})
	end
	return pics
end

data:extend({
	{
		name = "uluma-crater",
		type = "optimized-decorative",
		order = "a[uluma]-b[crater]",
		collision_box = {{-1.5, -1.5}, {1.5, 1.5}},
		render_layer = "decals",
		tile_layer = 1,
		autoplace = {
			order = "a[decal]-b[crater]",
			probability_expression = "(uluma_elevation > 10) * (uluma_crater_noise - 0.28)"
		},
		pictures = make_numbered_pictures("uluma-crater", "uluma-crater", 5, 128, 128, 1.0)
	},
	{
		name = "uluma-rock-small",
		type = "optimized-decorative",
		order = "b[decorative]-l[rock]-b[small]",
		collision_box = {{-0.3, -0.3}, {0.3, 0.3}},
		render_layer = "decorative",
		tile_layer = 1,
		walking_sound = sounds.pebble,
		autoplace = {
			order = "a[rock]-b[small]",
			probability_expression = "(uluma_elevation > 2) * (0.12 + 0.2 * uluma_rock_noise)"
		},
		trigger_effect = decorative_trigger_effects.small_rock(),
		pictures = make_numbered_pictures("tiny-uluma-rock", "small-uluma-rock", 12, 30, 30, 0.5)
	},
	{
		name = "uluma-rock-tiny",
		type = "optimized-decorative",
		order = "b[decorative]-l[rock]-a[tiny]",
		collision_box = {{-0.2, -0.2}, {0.2, 0.2}},
		render_layer = "decorative",
		tile_layer = 1,
		walking_sound = sounds.pebble,
		autoplace = {
			order = "a[rock]-a[tiny]",
			probability_expression = "(uluma_elevation > 2) * (0.15 + 0.25 * uluma_rock_noise - 0.1 * uluma_decorative_knockout)"
		},
		trigger_effect = decorative_trigger_effects.tiny_rock(),
		pictures = make_numbered_pictures("tiny-uluma-rock-cluster", "tiny-uluma-rock-cluster", 8, 128, 128, 0.5)
	}
})