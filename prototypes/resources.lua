data:extend({
  -- Повзунки для UI генерації світу
  {
    type = "autoplace-control",
    name = "regolith",
    localised_name = {"", "[entity=regolith-ore] ", {"entity-name.regolith-ore"}},
    richness = true,
    order = "b-a",
    category = "resource"
  },
  {
    type = "autoplace-control",
    name = "rhenium_ore",
    localised_name = {"", "[entity=rhenium-ore] ", {"entity-name.rhenium-ore"}},
    richness = true,
    order = "b-b",
    category = "resource"
  },
  -- Реголіт
  {
    type = "resource",
    name = "regolith-ore",
    icon = "__uluma-satellite__/graphics/icons/regolith-ore.png",
    icon_size = 64,
    flags = {"placeable-neutral"},
    order = "a-b-a",
    map_color = {0.72, 0.69, 0.56},
    minable = {
      mining_particle = "stone-particle",
      mining_time = 1,
      result = "regolith-ore"
    },
    walking_sound = {
      {
        filename = "__base__/sound/walking/resources/ore-1.ogg",
        volume = 0.5
      }
    },
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    autoplace = {
      control = "regolith",
      order = "b",
      probability_expression = "uluma_regolith_probability",
      richness_expression = "uluma_regolith_richness"
    },
    stage_counts = {10000, 6330, 3670, 1930, 870, 270, 100, 50},
    stages = {
      sheet = {
        filename = "__uluma-satellite__/graphics/entity/regolith-ore/regolith-ore.png",
        priority = "extra-high",
        width = 128,
        height = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    }
  },

  -- Ренієва руда
  {
    type = "resource",
    name = "rhenium-ore",
    icon = "__uluma-satellite__/graphics/icons/rhenium-ore.png",
    icon_size = 64,
    flags = {"placeable-neutral"},
    order = "a-b-b",
    map_color = {0.90, 0.35, 0.14},
    minable = {
      mining_particle = "stone-particle",
      mining_time = 2,
      result = "rhenium-ore"
    },
    walking_sound = {
      {
        filename = "__base__/sound/walking/resources/ore-1.ogg",
        volume = 0.5
      }
    },
    collision_box = {{-0.1, -0.1}, {0.1, 0.1}},
    selection_box = {{-0.5, -0.5}, {0.5, 0.5}},
    autoplace = {
      control = "rhenium_ore",
      order = "b",
      probability_expression = "uluma_rhenium_probability",
      richness_expression = "uluma_rhenium_richness"
    },
    stage_counts = {10000, 6330, 3670, 1930, 870, 270, 100, 50},
    stages = {
      sheet = {
        filename = "__uluma-satellite__/graphics/entity/rhenium-ore/rhenium-ore.png",
        priority = "extra-high",
        width = 128,
        height = 128,
        frame_count = 8,
        variation_count = 8,
        scale = 0.5
      }
    }
  },

  -- Камінь Улуми (унікальна назва, щоб не чіпати ванільний medium-rock)
  {
    type = "simple-entity",
    name = "medium-uluma-rock",
    icon = "__uluma-satellite__/graphics/icons/rock-medium.png",
    icon_size = 64,
    flags = {"placeable-neutral", "placeable-off-grid"},
    max_health = 200,
    count_as_rock_for_filtered_deconstruction = true,
    minable = {
      mining_time = 1.5,
      results = {
        {type = "item", name = "regolith-ore", amount_min = 10, amount_max = 20},
        {type = "item", name = "rhenium-ore", amount_min = 2, amount_max = 6}
      }
    },
    collision_box = {{-1.2, -0.8}, {1.2, 0.8}},
    selection_box = {{-1.4, -1.0}, {1.4, 1.0}},
    autoplace = {
      order = "a[rock]-a[big]",
      probability_expression = "(uluma_elevation > 10) * clamp(uluma_rock_noise - 0.18, 0, 0.04)"
    },
    pictures = {
      {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-1.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
      {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-2.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
      {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-3.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
      {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-4.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
      {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-5.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
      {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-6.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
	  {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-7.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
	        {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-8.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
	        {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-9.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
	        {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-10.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
	        {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-11.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
	        {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-12.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
	        {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-13.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      },
	        {
        filename = "__uluma-satellite__/graphics/decorative/uluma-rocks/uluma-rock-medium-14.png",
        priority = "extra-high",
        width = 102,
        height = 70,
        scale = 0.8,
        shift = {0, -0.1}
      }
    }
  }
})