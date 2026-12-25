local tile_collision_masks = require("__base__/prototypes/tile/tile-collision-masks")
local base_tile_sounds = require("__base__/prototypes/tile/tile-sounds")
local tile_graphics = require("__base__/prototypes/tile/tile-graphics")
local tile_spritesheet_layout = tile_graphics.tile_spritesheet_layout

table.insert(out_of_map_tile_type_names, "uluma-empty-space")

local uluma_pumice_variants =
{
  max_size = 4,
  [1] = { weights = {0.085, 0.085, 0.085, 0.085, 0.087, 0.085, 0.065, 0.085, 0.045, 0.045, 0.045, 0.045, 0.005, 0.025, 0.045, 0.045} },
  [2] = { probability = 1, weights = {0.018, 0.020, 0.015, 0.025, 0.015, 0.020, 0.025, 0.015, 0.025, 0.025, 0.010, 0.025, 0.020, 0.025, 0.025, 0.010} },
  [4] = { probability = 0.1, weights = {0.018, 0.020, 0.015, 0.025, 0.015, 0.020, 0.025, 0.015, 0.025, 0.025, 0.010, 0.025, 0.020, 0.025, 0.025, 0.010} }
}

data:extend(
{
  {
    type = "tile",
    name = "uluma-empty-space",
    localised_name = {"", "uluma-empty-space"},
    order = "z[uluma-empty-space]",
    subgroup = "special-tiles",
    destroys_dropped_items = true,
    collision_mask =
    {
      layers =
      {
        ground_tile = true,
        water_tile = true,
        empty_space = true,
        resource = true,
        floor = true,
        item = true,
        object = true,
        player = true,
        doodad = true
      }
    },
    layer_group = "zero",
    layer = 0,
    effect = "space",
    effect_color = {0.5, 0.507, 0},
    effect_color_secondary = {0, 68, 25},
    particle_tints =
    {
      primary = {0, 0, 0, 0},
      secondary = {0, 0, 0, 0}
    },
    map_color = {0, 0, 0},
    autoplace =
    {
      probability_expression = "uluma_elevation < 0"
    },
    variants =
    {
      main =
      {
        {
          picture = "__space-age__/graphics/terrain/empty-space.png",
          count = 1,
          size = 1
        }
      },
      empty_transitions = true
    }
  },
  {
    type = "tile",
    name = "uluma-pumice-stones-dark",
    localised_name = {"", "uluma-pumice-stones-dark"},
    subgroup = "uluma-tiles",
    order = "b[natural]-a[dark]",
    collision_mask = tile_collision_masks.ground(),
    autoplace =
    {
      probability_expression = "(uluma_elevation >= 0) * (uluma_moisture < 0.34)"
    },
    layer = 5,
    variants = tile_variations_template_with_transitions(
      "__uluma-satellite__/graphics/terrain/uluma-pumice-stones-dark.png",
      uluma_pumice_variants
    ),
    transitions = uluma_space_transitions,
    walking_sound = base_tile_sounds.walking.dirt,
    map_color = {46, 46, 48},
    walking_speed_modifier = 1,
    vehicle_friction_modifier = 1.2
  },
  {
    type = "tile",
    name = "uluma-pumice-stones-dark-2",
    localised_name = {"", "uluma-pumice-stones-dark-2"},
    subgroup = "uluma-tiles",
    factoriopedia_alternative = "uluma-pumice-stones-dark",
    order = "b[natural]-b[dark-2]",
    collision_mask = tile_collision_masks.ground(),
    autoplace =
    {
      probability_expression = "(uluma_elevation >= 0) * (uluma_moisture >= 0.34) * (uluma_moisture < 0.48)"
    },
    layer = 6,
    variants = tile_variations_template_with_transitions(
      "__uluma-satellite__/graphics/terrain/uluma-pumice-stones-dark-2.png",
      uluma_pumice_variants
    ),
    transitions = uluma_space_transitions,
    walking_sound = base_tile_sounds.walking.dirt,
    map_color = {38, 38, 40},
    walking_speed_modifier = 1,
    vehicle_friction_modifier = 1.2
  },
  {
    type = "tile",
    name = "uluma-pumice-stones",
    localised_name = {"", "uluma-pumice-stones"},
    subgroup = "uluma-tiles",
    order = "b[natural]-c[pumice]",
    collision_mask = tile_collision_masks.ground(),
    autoplace =
    {
      probability_expression = "(uluma_elevation >= 0) * (uluma_moisture >= 0.48) * (uluma_moisture < 0.68)"
    },
    layer = 7,
    variants = tile_variations_template_with_transitions(
      "__uluma-satellite__/graphics/terrain/uluma-pumice-stones.png",
      uluma_pumice_variants
    ),
    transitions = uluma_space_transitions,
    walking_sound = base_tile_sounds.walking.dirt,
    map_color = {60, 61, 60},
    walking_speed_modifier = 1,
    vehicle_friction_modifier = 1.2
  },
  {
    type = "tile",
    name = "uluma-pumice-stones-light",
    localised_name = {"", "uluma-pumice-stones-light"},
    subgroup = "uluma-tiles",
    factoriopedia_alternative = "uluma-pumice-stones",
    order = "b[natural]-d[light]",
    collision_mask = tile_collision_masks.ground(),
    autoplace =
    {
      probability_expression = "(uluma_elevation >= 0) * (uluma_moisture >= 0.68)"
    },
    layer = 8,
    variants = tile_variations_template_with_transitions(
      "__uluma-satellite__/graphics/terrain/uluma-pumice-stones-light.png",
      uluma_pumice_variants
    ),
    transitions = uluma_space_transitions,
    walking_sound = base_tile_sounds.walking.dirt,
    map_color = {76, 77, 75},
    walking_speed_modifier = 1,
    vehicle_friction_modifier = 1.2
  }
})