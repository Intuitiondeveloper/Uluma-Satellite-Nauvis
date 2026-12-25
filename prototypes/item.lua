local util = require("util")
local item_sounds = require("__base__.prototypes.item_sounds")
local space_age_item_sounds = require("__space-age__.prototypes.item_sounds")
local item_sounds = require("__base__.prototypes.item_sounds")
local item_tints = require("__base__.prototypes.item-tints")


local function make_uluma_item(base_name, new_name, local_name, icon_path, order_str)
	local item = util.table.deepcopy(data.raw.item[base_name])
	item.name = new_name
	item.localised_name = {"", local_name}
	item.icon = icon_path
	item.icon_size = 64
	item.subgroup = "uluma-processes"
	item.order = order_str
	item.default_import_location = "uluma"
	return item
end

data:extend({
   {
    type = "item",
    name = "silicate-asteroid-chunk",
    icon = "__uluma-satellite__/graphics/icons/silicate-asteroid-chunk.png",
    icon_size = 64,
    subgroup = "space-material",
    order = "e[silicate]-e[chunk]",
    inventory_move_sound = space_age_item_sounds.rock_inventory_move,
    pick_sound = space_age_item_sounds.rock_inventory_pickup,
    drop_sound = space_age_item_sounds.rock_inventory_move,
    stack_size = 1,
    weight = 100 * kg,
    random_tint_color = item_tints.iron_rust
  },
  {
    type = "item",
    name = "regolith-ore",
    icon = "__uluma-satellite__/graphics/icons/regolith-ore.png",
    pictures =
    {
      { size = 64, filename = "__uluma-satellite__/graphics/icons/regolith-ore.png",   scale = 0.5, mipmap_count = 4 },
      { size = 64, filename = "__uluma-satellite__/graphics/icons/regolith-ore-1.png", scale = 0.5, mipmap_count = 4 },
      { size = 64, filename = "__uluma-satellite__/graphics/icons/regolith-ore-2.png", scale = 0.5, mipmap_count = 4 },
      { size = 64, filename = "__uluma-satellite__/graphics/icons/regolith-ore-3.png", scale = 0.5, mipmap_count = 4 }
    },
    subgroup = "uluma-processes",
    color_hint = { text = "T" },
    order = "c[regolith]-a[regolith-ore]",
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
    stack_size = 50,
    default_import_location = "uluma",
    weight = 10*kg
  },
  {
    type = "item",
    name = "rhenium-ore",
    icon = "__uluma-satellite__/graphics/icons/rhenium-ore.png",
    pictures =
    {
      { size = 64, filename = "__uluma-satellite__/graphics/icons/rhenium-ore.png",   scale = 0.5, mipmap_count = 4 },
      { size = 64, filename = "__uluma-satellite__/graphics/icons/rhenium-ore-1.png", scale = 0.5, mipmap_count = 4 },
      { size = 64, filename = "__uluma-satellite__/graphics/icons/rhenium-ore-2.png", scale = 0.5, mipmap_count = 4 },
      { size = 64, filename = "__uluma-satellite__/graphics/icons/rhenium-ore-3.png", scale = 0.5, mipmap_count = 4 }
    },
    subgroup = "uluma-processes",
    color_hint = { text = "T" },
    order = "c[rhenium]-a[rhenium-ore]",
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
    stack_size = 50,
    default_import_location = "uluma",
    weight = 10*kg
  },
  {
    type = "item",
    name = "rhenium-plate",
    icon = "__uluma-satellite__/graphics/icons/rhenium-plate.png",
    icon_size = 64,
    subgroup = "uluma-processes",
    order = "b[rhenium]-b[rhenium-plate]",
    inventory_move_sound = item_sounds.metal_small_inventory_move,
    pick_sound = item_sounds.metal_small_inventory_pickup,
    drop_sound = item_sounds.metal_small_inventory_move,
    stack_size = 50,
    default_import_location = "uluma",
    weight = 4 * kg
  },
  {
    type = "item",
    name = "compressed-rhenium",
    icon = "__uluma-satellite__/graphics/icons/compressed-rhenium.png",
    subgroup = "uluma-processes",
    order = "c[rhenium]-c[compressed-rhenium]",
    inventory_move_sound = item_sounds.metal_small_inventory_move,
    pick_sound = item_sounds.metal_small_inventory_pickup,
    drop_sound = item_sounds.metal_small_inventory_move,
    stack_size = 50,
    default_import_location = "uluma",
    weight = 4*kg
  },
  {
    type = "item",
    name = "compressed-regolith",
    icon = "__uluma-satellite__/graphics/icons/compressed-regolith.png",
    subgroup = "uluma-processes",
    order = "c[regolith]-c[compressed-regolith]",
    inventory_move_sound = item_sounds.metal_small_inventory_move,
    pick_sound = item_sounds.metal_small_inventory_pickup,
    drop_sound = item_sounds.metal_small_inventory_move,
    stack_size = 50,
    default_import_location = "uluma",
    weight = 4*kg
  },
  {
    type = "item",
    name = "tungsten-rhenium-composite",
    icon = "__uluma-satellite__/graphics/icons/tungsten-rhenium-composite.png",
    subgroup = "uluma-processes",
    order = "c[regolith]-c[compressed-regolith]",
    inventory_move_sound = item_sounds.metal_small_inventory_move,
    pick_sound = item_sounds.metal_small_inventory_pickup,
    drop_sound = item_sounds.metal_small_inventory_move,
    stack_size = 50,
    default_import_location = "uluma",
    weight = 4*kg
  },
  {
    type = "item",
    name = "high-density-press",
    icon = "__uluma-satellite__/graphics/icons/high-density-press.png",
    subgroup = "production-machine",
    order = "f[high-density-press]",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    place_result = "high-density-press",
    stack_size = 10,
    random_tint_color = item_tints.iron_rust
  },
  {
    type = "item",
    name = "agglomeration-science-pack",
    localised_description = {"item-description.science-pack"},
    icon = "__uluma-satellite__/graphics/icons/agglomeration-science-pack.png",
    subgroup = "science-pack",
    color_hint = { text = "I" },
    order = "l",
    inventory_move_sound = item_sounds.science_inventory_move,
    pick_sound = item_sounds.science_inventory_pickup,
    drop_sound = item_sounds.science_inventory_move,
    stack_size = 200,
    default_import_location = "uluma",
    weight = 1*kg,
    random_tint_color = item_tints.bluish_science
  },
  {
    type = "item",
    name = "hydrogen-thruster",
    icon = "__uluma-satellite__/graphics/icons/thruster.png",
    subgroup = "space-platform",
    order = "f[thruster]-f[thruster]",
	inventory_move_sound = space_age_item_sounds.rocket_inventory_move,
    pick_sound = space_age_item_sounds.rocket_inventory_pickup,
    drop_sound = space_age_item_sounds.rocket_inventory_move,
    stack_size = 10,
	weight = 250*kg,
    default_import_location = "uluma",
	place_result = "hydrogen-thruster"
  }
 })