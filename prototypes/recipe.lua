local ref_recipe = data.raw["recipe"]["metallic-asteroid-crushing"]
local crushing_subgroup = (ref_recipe and ref_recipe.subgroup) or "asteroid-crushing"
local item_sounds = require("__base__.prototypes.item_sounds")
local space_age_item_sounds = require("__space-age__.prototypes.item_sounds")

data:extend({
  {
    type = "recipe",
    name = "press-uranium-processing",
    energy_required = 12,
    enabled = false,
    auto_recycle = false,
    categories = { "uluma-high-pressure" },
    crafting_machine_tint = {
    primary = { r = 0, g = 0.5, b = 0, a = 1.0 }
    },
    ingredients = {
      { type = "item", name = "uranium-ore", amount = 10 }
    },
    icon = "__uluma-satellite__/graphics/icons/press-uranium-processing.png",
    icon_size = 64,
    subgroup = "uranium-processing",
    order = "a[uranium-processing]-b[press-uranium-processing]",
    results = {
      {
        type = "item",
        name = "uranium-235",
        shared_probability = { min = 0, max = 0.007 },
        amount = 1
      },
      {
        type = "item",
        name = "uranium-238",
        shared_probability = { min = 0.007, max = 1 },
        amount = 1
      }
    },
    allow_productivity = true,
	allow_productivity = true,
	allow_quality = true
  },
  {
    type = "recipe",
    name = "press-kovarex-enrichment-process",
    energy_required = 60,
    enabled = false,
    auto_recycle = false,
    categories = { "uluma-high-pressure" },
	crafting_machine_tint = {
    primary = { r = 0, g = 0.5, b = 0, a = 1.0 }
    },
    icon = "__uluma-satellite__/graphics/icons/press-kovarex-enrichment-process.png",
    icon_size = 64,
    subgroup = "uranium-processing",
    order = "b[uranium-products]-c[kovarex-enrichment-process]-b[uluma]",
    ingredients = {
      { type = "item", name = "uranium-235", amount = 40, ignored_by_stats = 40 },
      { type = "item", name = "uranium-238", amount = 5, ignored_by_stats = 2 }
    },
    results = {
      { type = "item", name = "uranium-235", amount = 41, ignored_by_stats = 40, ignored_by_productivity = 40 },
      { type = "item", name = "uranium-238", amount = 2, ignored_by_stats = 2, ignored_by_productivity = 2 }
    },
    main_product = "",
    allow_decomposition = false,
    allow_productivity = true,
    allow_quality = true
  },
  {
    type = "recipe",
    name = "press-nuclear-fuel-reprocessing",
    energy_required = 60,
    enabled = false,
    auto_recycle = false,
    categories = { "uluma-high-pressure" },
	crafting_machine_tint = {
    primary = { r = 0, g = 0.5, b = 0, a = 1.0 }
    },
    ingredients = {
      { type = "item", name = "depleted-uranium-fuel-cell", amount = 5 }
    },
    icon = "__uluma-satellite__/graphics/icons/press-nuclear-fuel-reprocessing.png",
    icon_size = 64,
    subgroup = "uranium-processing",
    order = "b[uranium-products]-b[nuclear-fuel-reprocessing]-b[uluma]",
    main_product = "",
    results = {
      { type = "item", name = "uranium-238", amount = 3 }
    },
    allow_decomposition = false,
    allow_productivity = true,
    allow_quality = false
  },
  {
    type = "recipe",
    name = "rhenium-smelting",
    icon = "__uluma-satellite__/graphics/icons/rhenium-plate.png",
    icon_size = 64,
    categories = { "metallurgy" },
    subgroup = "uluma-processes",
    order = "b[rhenium]-a[smelting]",
    enabled = false,
    auto_recycle = false,
    energy_required = 8,
    allow_productivity = true,
    ingredients = {
      { type = "item", name = "rhenium-ore", amount = 1 }
    },
    results = {
      { type = "item", name = "rhenium-plate", amount = 1 }
    }
  },
  {
    type = "recipe",
    name = "rhenium-processing",
    icon = "__uluma-satellite__/graphics/icons/rhenium-processing.png",
    icon_size = 64,
    subgroup = "uluma-processes",
    order = "c[rhenium]-b[processing]",
    categories = { "uluma-high-pressure" },
    crafting_machine_tint = {
      primary = { r = 0.2, g = 0, b = 0, a = 1.0 }
    },
    energy_required = 10,
    enabled = false,
    auto_recycle = false,
    allow_productivity = true,
    ingredients = {
      { type = "item", name = "rhenium-ore", amount = 5 }
    },
    results = {
      { type = "item", name = "compressed-rhenium", amount = 1 }
    },
    main_product = "compressed-rhenium"
  },
  {
    type = "recipe",
    name = "regolith-processing",
    icon = "__uluma-satellite__/graphics/icons/regolith-processing.png",
    icon_size = 64,
    subgroup = "uluma-processes",
    order = "c[regolith]-b[processing]",
    categories = { "uluma-high-pressure" },
    crafting_machine_tint = {
	  primary = { r = 0.48, g = 0.34, b = 0.12, a = 1.0  }
    },
    energy_required = 10,
    enabled = false,
    auto_recycle = false,
    allow_productivity = true,
    ingredients = {
      { type = "item", name = "regolith-ore", amount = 5 }
    },
    results = {
      { type = "item", name = "compressed-regolith", amount = 1 }
    },
    main_product = "compressed-regolith"
  },
  {
    type = "recipe",
    name = "tungsten-rhenium-composite-processing",
    icon = "__uluma-satellite__/graphics/icons/tungsten-rhenium-composite-processing.png",
    icon_size = 64,
    subgroup = "uluma-processes",
    order = "c[composite]-b[processing]",
    categories = { "uluma-high-pressure" },
    crafting_machine_tint = {
      primary = { r = 0.2, g = 0, b = 1.0, a = 1.0 }
    },
    energy_required = 10,
    enabled = false,
    auto_recycle = false,
    allow_productivity = true,
    ingredients = {
      { type = "item", name = "tungsten-plate", amount = 2 },
      { type = "item", name = "rhenium-plate", amount = 1 }
    },
    results = {
      { type = "item", name = "tungsten-rhenium-composite", amount = 1 }
    },
    main_product = "tungsten-rhenium-composite"
  },
  {
    type = "recipe",
    name = "regolith-purification",
    icon = "__uluma-satellite__/graphics/icons/regolith-purification.png",
    icon_size = 64,
    subgroup = "uluma-processes",
    order = "c[regolith]-c[centrifuging]",
    categories = {"centrifuging"},
    crafting_machine_tint = {
    primary = { r = 0.82, g = 0.38, b = 0.15, a = 1.0 }
    },
    energy_required = 6,
    enabled = false,
    auto_recycle = false,
    allow_productivity = true,
    ingredients = {
      { type = "item", name = "regolith-ore", amount = 1 }
    },
    results = {
      { type = "item", name = "iron-ore", independent_probability = 0.33, amount = 1 },
      { type = "item", name = "copper-ore", independent_probability = 0.33, amount = 1 },
      { type = "item", name = "stone", independent_probability = 0.33, amount = 1 }
    }
  },
  {
    type = "recipe",
    name = "hydrogen-oxidation",
    categories = { "chemistry" },
    energy_required = 3,
    ingredients = {
      { type = "item", name = "compressed-regolith", amount = 5 }
    },
    results = {
      { type = "fluid", name = "water", amount = 150 }
    },
    allow_productivity = false,
    icon = "__uluma-satellite__/graphics/icons/hydrogen-oxidation.png",
    icon_size = 64,
    subgroup = "fluid-recipes",
    enabled = false,
    order = "b[fluid-chemistry]-b[mettalic-hydrogen]",
    crafting_machine_tint = {
      primary = { r = 0.392, g = 0.529, b = 0.592, a = 1.000 },
      secondary = { r = 0.550, g = 0.680, b = 0.740, a = 1.000 },
      tertiary = { r = 0.250, g = 0.380, b = 0.450, a = 1.000 },
      quaternary = { r = 0.450, g = 0.600, b = 0.650, a = 1.000 }
    }
  },
  {
    type = "recipe",
    name = "metallic-hydrogen",
    categories = { "chemistry" },
    energy_required = 3,
    ingredients = {
      { type = "item", name = "compressed-regolith", amount = 5 },
      { type = "item", name = "iron-plate", amount = 20 }
    },
    results = {
      { type = "fluid", name = "metallic-hydrogen", amount = 250 }
    },
    allow_productivity = false,
    icon = "__uluma-satellite__/graphics/icons/metallic-hydrogen.png",
    icon_size = 64,
    subgroup = "fluid-recipes",
    enabled = false,
    order = "b[fluid-chemistry]-b[mettalic-hydrogen]",
    crafting_machine_tint = {
      primary = { r = 0.392, g = 0.529, b = 0.592, a = 1.000 },
      secondary = { r = 0.550, g = 0.680, b = 0.740, a = 1.000 },
      tertiary = { r = 0.250, g = 0.380, b = 0.450, a = 1.000 },
      quaternary = { r = 0.450, g = 0.600, b = 0.650, a = 1.000 }
    }
  },
  {
    type = "recipe",
    name = "agglomeration-science-pack",
    icon = "__uluma-satellite__/graphics/icons/agglomeration-science-pack.png",
    icon_size = 64,
    categories = { "uluma-high-pressure", "crafting" },
    crafting_machine_tint = {
      primary = { r = 0, g = 0.36, b = 0.99, a = 1.0 }
    },
    subgroup = "science-pack",
    order = "l",
    enabled = false,
    energy_required = 12,
    allow_productivity = true,
    surface_conditions = {
      {
        property = "pressure",
        min = 400,
        max = 400
      }
    },
    ingredients = {
      { type = "item", name = "rhenium-plate", amount = 1 },
      { type = "item", name = "compressed-regolith", amount = 2 },
      { type = "item", name = "tungsten-plate", amount = 1 }
    },
    results = {
      { type = "item", name = "agglomeration-science-pack", amount = 1 }
    }
  },
  {
    type = "recipe",
    name = "silicate-asteroid-crushing",
    icon = "__uluma-satellite__/graphics/icons/silicate-asteroid-crushing.png",
    categories = { "crushing" },
    subgroup = "space-crushing",
    order = "b-a-b",
    auto_recycle = false,
    enabled = false,
    ingredients = {
      { type = "item", name = "silicate-asteroid-chunk", amount = 1, ignored_by_stats = 1 }
    },
    energy_required = 2,
    results = {
      { type = "item", name = "regolith-ore", amount = 8 },
      { type = "item", name = "silicate-asteroid-chunk", amount = 1, independent_probability = 0.25, ignored_by_stats = 1 }
    },
    allow_productivity = true,
    allow_decomposition = false
  },
  {
    type = "recipe",
    name = "hydrogen-thruster",
    icon = "__uluma-satellite__/graphics/icons/thruster.png",
    icon_size = 64,
    enabled = false,
    allow_productivity = false,
    ingredients = {
      { type = "item", name = "tungsten-rhenium-composite", amount = 150 },
      { type = "item", name = "processing-unit", amount = 25 },
      { type = "item", name = "tungsten-plate", amount = 50 },
      { type = "item", name = "electric-engine-unit", amount = 5 }
    },
    energy_required = 15,
    results = { { type = "item", name = "hydrogen-thruster", amount = 1 } }
  },
  {
    type = "recipe",
    name = "high-density-press",
    icon = "__uluma-satellite__/graphics/icons/high-density-press.png",
    icon_size = 64,
    subgroup = "production-machine",
    order = "f[high-density-press]",
    enabled = false,
    energy_required = 10,
    ingredients = {
      { type = "item", name = "rhenium-plate", amount = 50 },
      { type = "item", name = "tungsten-plate", amount = 30 },
      { type = "item", name = "processing-unit", amount = 15 },
      { type = "item", name = "regolith-ore", amount = 20 }
    },
    results = {
      { type = "item", name = "high-density-press", amount = 1 }
    },
    main_product = "high-density-press"
  }
})