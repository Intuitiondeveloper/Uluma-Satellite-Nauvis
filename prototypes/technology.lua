data:extend({
  {
    type = "technology",
    name = "planet-discovery-uluma",
	icons = util.technology_icon_constant_planet("__uluma-satellite__/graphics/technology/uluma.png"),
    icon_size = 256,
    essential = true,
    effects = {
      {
        type = "unlock-space-location",
        space_location = "uluma",
        use_trigger_overlay = true
      }
    },
    prerequisites = { "space-platform-thruster", "foundry" },
    unit = {
      count = 1000,
      ingredients = {
        { "automation-science-pack", 1 },
        { "logistic-science-pack", 1 },
        { "chemical-science-pack", 1 },
        { "production-science-pack", 1 },
        { "space-science-pack", 1 }
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "rhenium-processing",
    icon = "__uluma-satellite__/graphics/technology/rhenium-processing.png",
    icon_size = 256,
    effects = {
      {
        type = "unlock-recipe",
        recipe = "rhenium-smelting"
      },
      {
        type = "unlock-recipe",
        recipe = "rhenium-processing"
      }
    },
    prerequisites = { "planet-discovery-uluma" },
    research_trigger = {
      type = "mine-entity",
      entities =
      {
        "medium-uluma-rock",
      }
    }
  },
  {
    type = "technology",
    name = "regolith-processing",
    icon = "__uluma-satellite__/graphics/technology/regolith-processing.png",
    icon_size = 256,
    effects = {
      {
        type = "unlock-recipe",
        recipe = "regolith-processing"
	  },
	  {
        type = "unlock-recipe",
        recipe = "silicate-asteroid-crushing"
      }
    },
    prerequisites = { "planet-discovery-uluma" },
    research_trigger = {
      type = "mine-entity",
      entities = {"regolith-ore",}
    }
  },
  {
    type = "technology",
    name = "regolith-purification",
    icon = "__uluma-satellite__/graphics/technology/regolith-purification.png",
    icon_size = 256,
    effects = {
      {
        type = "unlock-recipe",
        recipe = "regolith-purification"
	  },
	  {
        type = "unlock-recipe",
        recipe = "hydrogen-oxidation"
      }
    },
    prerequisites = { "planet-discovery-uluma" },
    research_trigger = {
      type = "mine-entity",
      entities = {"regolith-ore",}
    }
  },
  {
    type = "technology",
    name = "high-density-press",
    icon = "__uluma-satellite__/graphics/technology/high-density-press.png",
    icon_size = 256,
    effects = {
      { type = "unlock-recipe", recipe = "high-density-press" }
    },
    prerequisites = { "rhenium-processing", "regolith-processing", "uranium-processing" },
    research_trigger = {
      type = "craft-item",
      item = "high-density-press"
    }
  },
  {
    type = "technology",
    name = "press-uranium-processing-complecx",
    icon = "__uluma-satellite__/graphics/technology/press-uranium-processing-complecx.png",
    icon_size = 256,
    effects = {
      { 
	    type = "unlock-recipe", 
	    recipe = "press-uranium-processing" 
	  },
	  {
        type = "unlock-recipe",
        recipe = "press-kovarex-enrichment-process"
      },
	  {
        type = "unlock-recipe",
        recipe = "press-nuclear-fuel-reprocessing"
      }
    },
    prerequisites = { "high-density-press" },
    research_trigger = {
      type = "craft-item",
      item = "high-density-press",
      count = 1
    }
  },
  {
    type = "technology",
    name = "tungsten-rhenium-composite",
    icon = "__uluma-satellite__/graphics/technology/tungsten-rhenium-composite-processing.png",
    icon_size = 256,
    effects = {
      { 
	    type = "unlock-recipe", 
	    recipe = "tungsten-rhenium-composite-processing" 
	  }
    },
    prerequisites = { "high-density-press" },
    research_trigger = {
      type = "craft-item",
      item = "high-density-press",
      count = 1
    }
  },
  {
    type = "technology",
    name = "agglomeration-science-pack",
    icon = "__uluma-satellite__/graphics/technology/agglomeration-science-pack.png",
    icon_size = 256,
    effects = {
      { 
	    type = "unlock-recipe", 
		recipe = "agglomeration-science-pack" 
	  }
    },
    prerequisites = { "tungsten-rhenium-composite" },
    research_trigger = {
      type = "craft-item",
      item = "tungsten-rhenium-composite",
      count = 1
    }
  },
  {
    type = "technology",
    name = "hydrogen-thruster",
    icon = "__uluma-satellite__/graphics/technology/space-platform-thruster.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "hydrogen-thruster"
      },
	  {
        type = "unlock-recipe",
        recipe = "metallic-hydrogen"
      }
    },
    prerequisites = { "agglomeration-science-pack", "metallurgic-science-pack" },
    unit =
    {
      count = 2000,
      ingredients =
      {
        { "automation-science-pack", 1 },
        { "logistic-science-pack", 1 },
        { "chemical-science-pack", 1 },
        { "production-science-pack", 1 },
        { "space-science-pack", 1 },
        { "metallurgic-science-pack", 1 },
        { "agglomeration-science-pack", 1 }
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "tungsten-plate-productivity",
    icons = util.technology_icon_constant_recipe_productivity("__uluma-satellite__/graphics/technology/tungsten-productivity.png"),
    icon_size = 256,
    effects =
    {
      {
        type = "change-recipe-productivity",
        recipe = "tungsten-plate",
        change = 0.1
      },
    },
    prerequisites = {"agglomeration-science-pack"},
    unit =
    {
      count_formula = "1.5^L*1000",
      ingredients =
      {
        { "automation-science-pack", 1 },
        { "logistic-science-pack", 1 },
        { "chemical-science-pack", 1 },
        { "production-science-pack", 1 },
        { "space-science-pack", 1 },
        { "agglomeration-science-pack", 1 }
      },
      time = 60
    },
    max_level = "infinite",
    upgrade = true
  },
  {
    type = "technology",
    name = "regolith-processing-productivity",
    icons = util.technology_icon_constant_recipe_productivity("__uluma-satellite__/graphics/technology/regolith-processing-productivity.png"),
    icon_size = 256,
    effects =
    {
      {
        type = "change-recipe-productivity",
        recipe = "regolith-processing",
        change = 0.1
      },
    },
    prerequisites = {"agglomeration-science-pack"},
    unit =
    {
      count_formula = "1.0^L*1000",
      ingredients =
      {
        { "automation-science-pack", 1 },
        { "logistic-science-pack", 1 },
        { "chemical-science-pack", 1 },
        { "production-science-pack", 1 },
        { "space-science-pack", 1 },
        { "agglomeration-science-pack", 1 }
      },
      time = 60
    },
    max_level = "infinite",
    upgrade = true
   }
})