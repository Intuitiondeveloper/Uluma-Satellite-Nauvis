local simulations = require("__space-age__.prototypes.factoriopedia-simulations")
local space_age_item_sounds = require("__space-age__.prototypes.item_sounds")
local item_tints = require("__base__.prototypes.item-tints")

local asteroid_sizes = {"chunk", "small", "medium"}

local shared_resistances =
{
  physical =
  {
    decrease = {0, 0, 0},
    percent = {0, 0, 10}
  },
  explosion =
  {
    decrease = {0, 0, 0},
    percent = {0, 50, 30}
  },
  laser =
  {
    decrease = {0, 0, 0},
    percent = {0, 20, 90}
  }
}

local shared_health = {0, 100, 400}
local shared_damage_per_hp = {0, 3, 5}

local silicate_data =
{
  order = "e",
  damage_per_hp = shared_damage_per_hp,
  max_health = shared_health,
  resistances = shared_resistances,
  shading_data =
  {
    normal_strength = 1,
    light_width = 0,
    brightness = 0.9,
    specular_strength = 2.5,
    specular_power = 0.8,
    specular_purity = 0,
    sss_contrast = 1,
    sss_amount = 0,
    lights = {
      { color = {1, 1, 1}, direction = {0.7, 0.6, -1} },
      { color = {0.16, 0.14, 0.22}, direction = {-1, -1, 1} },
    },
    ambient_light = {0.01, 0.01, 0.01}
  }
}

local collision_radiuses =
{
  0.4, -- chunk
  0.5, -- small
  1.0  -- medium
}

local graphics_scale =
{
  0.5, -- chunk
  0.5, -- small
  0.5  -- medium
}

-- Укажіть реальний розмір пікселів ваших текстур для кожного розміру:
-- { ширина/висота текстури, додатковий зсув }
local sizes_resolution =
{
  {50, 1}, -- chunk (використовуємо спрайти з папки small)
  {128, 1}, -- small
  {230, 0}  -- medium
}

local letter = {"a", "b", "c"}
local suffixes = {"01", "02", "03", "04", "05", "06"}

local function silicate_variation(folder_size, file_prefix_size, suffix, scale, size_idx)
  local base_path = "__uluma-satellite__/graphics/entity/asteroids/silicate/"
    .. folder_size .. "/asteroid-silicate-" .. file_prefix_size

  return
  {
    color_texture =
    {
      filename = base_path .. "-colour-" .. suffix .. ".png",
      size = sizes_resolution[size_idx][1],
      scale = scale
    },
    shadow_shift = { 0.25 * size_idx, 0.25 * size_idx },
    normal_map =
    {
      filename = base_path .. "-normal-" .. suffix .. ".png",
      premul_alpha = false,
      size = sizes_resolution[size_idx][1],
      scale = scale
    },
    roughness_map =
    {
      filename = base_path .. "-roughness-" .. suffix .. ".png",
      premul_alpha = false,
      size = sizes_resolution[size_idx][1],
      scale = scale
    }
  }
end

local function silicate_graphics_set(rotation_speed, shading_data, variations)
  local result = util.table.deepcopy(shading_data)
  result.rotation_speed = rotation_speed
  result.variations = variations
  return result
end

for asteroid_size, asteroid_size_name in pairs(asteroid_sizes) do
  local scale = graphics_scale[asteroid_size]
  local collision_radius = collision_radiuses[asteroid_size]
  local selection_radius = collision_radius * 1.1 + 0.1
  local max_health = silicate_data.max_health[asteroid_size] > 0 and silicate_data.max_health[asteroid_size] or nil

  local entity_name, resistances, factoriopedia_sim
  local dying_trigger_effects =
  {
    {
      type = asteroid_size_name == "chunk" and "create-entity" or "create-explosion",
      entity_name = "carbonic-asteroid-explosion-" .. asteroid_size,
      only_when_visible = true
    }
  }

  if asteroid_size_name == "chunk" then
    entity_name = "silicate-asteroid-chunk"
  else
    entity_name = asteroid_size_name .. "-silicate-asteroid"
    factoriopedia_sim = simulations["factoriopedia_" .. asteroid_size_name .. "_carbonic_asteroid"]
    local spread = collision_radius * 0.5

    if asteroid_size == 2 then
      -- small-silicate-asteroid при руйнуванні дає уламок silicate-asteroid-chunk
      table.insert(dying_trigger_effects,
      {
        type = "create-asteroid-chunk",
        asteroid_name = "silicate-asteroid-chunk",
        offset_deviation = {{-spread, -spread}, {spread, spread}},
        offsets =
        {
          {-spread / 2, -spread / 4},
          {spread / 2, -spread / 4}
        }
      })
    else
      -- medium-silicate-asteroid при руйнуванні розпадається на small-silicate-asteroid
      table.insert(dying_trigger_effects,
      {
        type = "create-entity",
        entity_name = "small-silicate-asteroid",
        offset_deviation = {{-spread, -spread}, {spread, spread}},
        offsets =
        {
          {-spread, -spread / 4},
          {0, -spread / 2},
          {spread, -spread / 4}
        }
      })
    end

    resistances = {}
    for damage_name, _ in pairs(data.raw["damage-type"]) do
      if silicate_data.resistances[damage_name] then
        table.insert(resistances,
        {
          type = damage_name,
          decrease = silicate_data.resistances[damage_name].decrease[asteroid_size],
          percent = silicate_data.resistances[damage_name].percent[asteroid_size]
        })
      elseif damage_name ~= "impact" and damage_name ~= "poison" and damage_name ~= "acid" then
        table.insert(resistances,
        {
          type = damage_name,
          percent = 100
        })
      end
    end
  end

  local variations = {}
  local folder_size = (asteroid_size_name == "chunk") and "small" or asteroid_size_name
  local file_prefix_size = (asteroid_size_name == "chunk") and "small" or asteroid_size_name

  for _, suffix in pairs(suffixes) do
    table.insert(variations, silicate_variation(folder_size, file_prefix_size, suffix, scale, asteroid_size))
  end

  local icon_path
  if asteroid_size_name == "chunk" then
    icon_path = "__uluma-satellite__/graphics/icons/silicate-asteroid-chunk.png"
  elseif asteroid_size_name == "medium" then
    icon_path = "__uluma-satellite__/graphics/icons/medium-silicate-asteroid.png"
  else
    -- поки немає окремої іконки small-silicate-asteroid.png, використовуємо наявну
    icon_path = "__uluma-satellite__/graphics/icons/silicate-asteroid-chunk.png"
  end

  data:extend(
  {
    {
      type = asteroid_size_name == "chunk" and "asteroid-chunk" or "asteroid",
      name = entity_name,
      overkill_fraction = asteroid_size_name ~= "chunk" and 0.01 or nil,
      localised_description = {"entity-description.silicate-asteroid"},
      icon = icon_path,
      icon_size = 64,
      selection_box = asteroid_size_name ~= "chunk" and {{-selection_radius, -selection_radius}, {selection_radius, selection_radius}} or nil,
      collision_box = asteroid_size_name ~= "chunk" and {{-collision_radius, -collision_radius}, {collision_radius, collision_radius}} or nil,
      collision_mask = asteroid_size_name ~= "chunk" and {layers = {object = true}, not_colliding_with_itself = true} or nil,
      graphics_set = silicate_graphics_set(0.0003 * (6 - asteroid_size), silicate_data.shading_data, variations),
      dying_trigger_effect = dying_trigger_effects,
      subgroup = asteroid_size_name == "chunk" and "space-material" or "space-environment",
      order = silicate_data.order .. "[silicate]-" .. letter[asteroid_size] .. "[" .. asteroid_size_name .. "]",
      factoriopedia_simulation = factoriopedia_sim,

      minable = asteroid_size_name == "chunk" and {
        mining_time = 0.2,
        result = "silicate-asteroid-chunk",
        mining_particle = "carbonic-asteroid-chunk-particle-medium"
      } or nil,

      flags = asteroid_size_name ~= "chunk" and {"placeable-enemy", "placeable-off-grid", "not-repairable", "not-on-map"} or nil,
      max_health = asteroid_size_name ~= "chunk" and max_health or nil,
      damage_per_hp = asteroid_size_name ~= "chunk" and silicate_data.damage_per_hp[asteroid_size] or nil,
      resistances = resistances
    }
  })
end