GLOBAL.require("fx")
local function GroundOrientation(inst)
	inst.AnimState:SetOrientation(ANIM_ORIENTATION.OnGround)
	inst.AnimState:SetLayer(LAYER_WORLD_BACKGROUND)
end

local function FinalOffset3(inst)
	inst.AnimState:SetFinalOffset(3)
end

local Vector3 = GLOBAL.Vector3
local FX =
{
	{
		name = "chop_mangrove_pink",
		bank = "chop_mangrove",
		build = "chop_mangrove_pink",
		anim = "chop",
	},
	{
		name = "fall_mangrove_pink",
		bank = "chop_mangrove",
		build = "chop_mangrove_pink",
		anim = "fall",
	},
	{
		name = "hacking_tall_grass_fx",
		bank = "hacking_fx",
		build = "hacking_tall_grass_fx",
		anim = "idle",
	},
	{
		name = "groundpound_nosound_fx",
		bank = "bearger_ground_fx",
		build = "bearger_ground_fx",
		anim = "idle",
	},
	{
		name = "snake_scales_fx",
		bank = "snake_scales_fx",
		build = "snake_scales_fx",
		anim = "idle",
	},
	{
		name = "splash_water",
		bank = "splash_water",
		build = "splash_water",
		anim = "idle",
	},
	{
		name = "bombsplash",
		bank = "bombsplash",
		build = "water_bombsplash",
		anim = "splash",
	},
	{
		name = "coconut_chunks",
		bank = "ground_breaking",
		build = "ground_chunks_breaking",
		anim = "idle",
		sound = "dontstarve_DLC003/creatures/palm_tree_guard/coconut_explode",
		tint = Vector3(183/255,143/255,85/255),
	},
	{
		name = "sparks_green_fx",
		bank = "sparks",
		build = "sparks_green",
		anim = "sparks_1",
	},
	{
		name = "robot_leaf_fx",
		bank = "robot_leaf_fx",
		build = "robot_leaf_fx",
		anim = "idle",
	},
	{
		name = "hacking_fx",
		bank = "hacking_fx",
		build = "hacking_fx",
		anim = "idle",
	},

	{
		name = "circle_puff_fx",
		bank = "circle_puff_fx",
		build = "circle_puff_fx",
		anim = "idle",
	},
	{
		name = "sparklefx",
		bank = "sparklefx",
		build = "sparklefx",
		anim = "sparkle",
		sound = "dontstarve/common/chest_positive",
		tintalpha = 0.6,
	},
	{
		name = "groundpound_fx_hulk",
		bank = "bearger_ground_fx",
		build = "bearger_ground_fx",
		sound = "dontstarve_DLC003/creatures/boss/hulk_metal_robot/dust",
		anim = "idle",
	},
	{
		name = "laser_burst_fx",
		bank = "laser_ring_fx",
		build = "laser_ring_fx",
		anim = "idle",
	},
	{
		name = "living_suit_explode_fx",
		bank = "living_suit_explode_fx",
		build = "living_suit_explode_fx",
		anim = "idle",
	},
	{
		name = "rock_hit_debris",
		bank = "rock_hit_debris",
		build = "rock_hit_debris",
		anim = "hit_rock_ruins",
	},
	{
		name = "poop_splat",
		bank = "ground_breaking",
		build = "ground_chunks_breaking",
		anim = "idle",
		tint = Vector3(183/255,143/255,85/255),
	},
	{
		name = "shock_machines_fx",
		bank = "shock_machines_fx",
		build = "shock_machines_fx",
		anim = "shock",
	},
	{
		name = "hacking_bamboo_fx",
		bank = "hacking_bamboo_fx",
		build = "hacking_bamboo_fx",
		anim = "idle",
	},
	{
		name = "jungle_chop",
		bank = "chop_jungle",
		build = "chop_jungle",
		anim = "chop",
	},
	{
		name = "jungle_fall",
		bank = "chop_jungle",
		build = "chop_jungle",
		anim = "fall",
	},
	{
		name = "mangrove_chop",
		bank = "chop_mangrove",
		build = "chop_mangrove",
		anim = "chop",
	},
	{
		name = "mangrove_fall",
		bank = "chop_mangrove",
		build = "chop_mangrove",
		anim = "fall",
	},
	{
		name = "vortex_cloak_fx",
		bank = "vortex_cloak_fx",
		build = "vortex_cloak_fx",
		anim = "idle",
	},
	{
		name = "chasni_music_fx",
		bank = "music_fx",
		build = "music_fx",
		anim = "loop",
		fn = function(inst) inst.Transform:SetScale(2.2,2.2,2.2)end,
	},
	{
		name = "alchelab",
		bank = "alchelab",
		build = "alchelab",
		anim = "working_loop",
	},
	{
		name = "firework_fx",
		bank = "firework",
		build = "accomplishment_fireworks",
		anim = "single_firework",
		sound = "dontstarve/common/shrine/sadwork_fire",
		sound2 = "dontstarve/common/shrine/sadwork_explo",
		sounddelay2 = 26/30,
		fntime = 26/30
	},
	{
		name = "multifirework_fx",
		bank = "firework",
		build = "accomplishment_fireworks",
		anim = "multi_firework",
		sound = "dontstarve/common/shrine/sadwork_fire",
		sound2 = "dontstarve/common/shrine/firework_explo",
		sounddelay2 = 26/30,
		fntime = 26/30
	},
	{
		name =  "voker_light",
		bank =  "fx_book_light",
		build = "fx_book_light",
		anim =  "play_fx",
	},
	{
		name = "chasni_halloween_moonpuff",
		bank = "fx_moon_tea",
		build = "moon_tea_fx",
		anim = "puff",
		bloom = true,
		fn = FinalOffset3,
	},
	{
		name =  "batbat_batfx1",
		bank =  "batbat_bats",
		build = "batbat_batfx",
		anim =  "bat1",
        fn = function(inst) inst.Transform:SetScale(2,2,2)end,
	},
	{
		name =  "batbat_batfx2",
		bank =  "batbat_bats",
		build = "batbat_batfx",
		anim =  "bat2",
        fn = function(inst) inst.Transform:SetScale(2,2,2)end,
	},
	{
		name =  "batbat_batfx3",
		bank =  "batbat_bats",
		build = "batbat_batfx",
		anim =  "bat3",
        fn = function(inst) inst.Transform:SetScale(2,2,2)end,
	},
	{
		name =  "batbat_batfx4",
		bank =  "batbat_bats",
		build = "batbat_batfx",
		anim =  "bat4",
		fn = function(inst) inst.Transform:SetScale(2,2,2)end,
	},
	{
		name =  "embershield",
		bank =  "chasni_willow_shield",
		build = "willow_shield",
		anim =  "idle",
	},
	{
		name = "battlesong_instant_recharge_fx",
		bank = "fx_wathgrithr_buff",
		build = "fx_wathgrithr_buff",
		anim = "quote_electric",
	},
	{
		name = "battlesong_instant_stopmove_fx",
		bank = "fx_wathgrithr_buff",
		build = "fx_wathgrithr_buff",
		anim = "quote_dropattack",
	},
	{
		name = "battlesong_sailor_fx",
		bank = "fx_wathgrithr_buff",
		build = "chasni_fx_wathgrithr_buff",
		anim = "fx_healthgain",
	},
	{
		name = "battlesong_lightning_fx",
		bank = "fx_wathgrithr_buff",
		build = "chasni_fx_wathgrithr_buff",
		anim = "fx_sanitygain",
	},
	{
		name = "sf_ult1_fx",
		bank = "moon_altar_geyser",
		build = "chasni_moon_geyser",
		anim = "explode",
	},
	{
		name = "sf_ult2_fx",
		bank = "moon_altar_geyser",
		build = "chasni_moon_geyser",
		anim = "moonpulse",
		fn = function(inst)
			inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
		end,
	},
	{
		name = "sf_ult3_fx",
		bank = "moon_altar_geyser",
		build = "chasni_moon_geyser",
		anim = "moonpulse2",
		sound = "chasni_song/chasni_song/requirem",
		fn = function(inst)
			inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
		end,
	},
	{
		name = "lucent_beamfx",
		bank = "alterguardian_meteor",
		build = "chasni_alterguardian_meteor",
		anim = "meteor_pre",
	},
	{
		name = "energyball",
		bank = "laserball",
		build = "laserball",
		anim = "laserball",
		fn = function(inst)
			inst.AnimState:SetBloomEffectHandle("shaders/anim.ksh")
			inst.AnimState:SetLightOverride(1)
			local alpha = 1
			local delta = 0.1
			inst:DoPeriodicTask(0, function(i)
				alpha = math.max(0, alpha - delta)
				inst.AnimState:SetMultColour(1, 1, 1, alpha)
			end)
		end,
	},
	{
		name = "lunar_ground_fx",
		bank = "lunar_shadowfx",
		build = "lunar_shadow_books_fxs",
		anim = "lunar_ground",
		fn = GroundOrientation
	},
	{
		name = "big_water_splash",
		bank = "quagmire_portalspawn_fx",
		build = "quagmire_portalspawn_fx",
		anim = "exit",
		sound = "dontstarve/creatures/pengull/splash",
	},
	{
		name = "chasni_scoutbadges_attack_onfx",
		bank = "chasni_scoutbadgesfx",
		build = "chasni_scoutbadgesfx",
		anim = "attack_on",
	},
	{
		name = "chasni_scoutbadges_attack_offfx",
		bank = "chasni_scoutbadgesfx",
		build = "chasni_scoutbadgesfx",
		anim = "attack_off",
	},
	{
		name = "chasni_attackfx1",
		bank = "lavaarena_beetletaur_fx",
		build = "lavaarena_beetletaur_fx",
		anim = "attack_fx3",
	},
	{
		name = "chasni_attackfx2",
		bank = "lavaarena_beetletaur_fx",
		build = "lavaarena_beetletaur_fx",
		anim = "attack_fx3_pre",
	},
	{
		name = "chasni_attackfx3",
		bank = "lavaarena_beetletaur_fx",
		build = "lavaarena_beetletaur_fx",
		anim = "defend_fx",
	},
	{
		name = "chasni_attackfx4",
		bank = "lavaarena_beetletaur_fx",
		build = "lavaarena_beetletaur_fx",
		anim = "defend_fx_pre",
	},
	{
		name = "chasni_diseasefx1",
		bank = "disease_fx",
		build = "disease_fx",
		anim = "disease",
	},
	{
		name = "chasni_diseasefx2",
		bank = "disease_fx",
		build = "disease_fx",
		anim = "disease_small",
	},
	{
		name = "chasni_diseasefx3",
		bank = "disease_fx",
		build = "disease_fx",
		anim = "disease_tall",
	},
	{
		name = "fume_fx",
		bank = "fume_fx",
		build = "fume_fx",
		anim = "fume",
	},
	{
		name = "fight_cloudfx",
		bank = "fight_cloud",
		build = "fight_cloud",
		anim = "cloud_pre",
		animqueue = true,
		fn = function(inst)
			inst.Transform:SetScale(2.2,2.2,2.2)
			inst.AnimState:PushAnimation("cloud_loop", false)
			inst.AnimState:PushAnimation("cloud_post", false)
		end,
	},
	{
		name = "interacts_dumpablefx",
		bank = "anim_interacts_dumpable",
		build = "anim_interacts_dumpable",
		anim = "working",
		fn = function(inst) inst.Transform:SetScale(2,2,2)end,
	},
	{
		name = "smelter_flash_fx",
		bank = "smelter_flash_fx",
		build = "smelter_flash_fx",
		anim = "pre",
		animqueue = true,
		fn = function(inst)
			inst.Transform:SetScale(2.5,2.5,2.5)
			inst.AnimState:PushAnimation("loop", false)
			inst.AnimState:PushAnimation("post", false)
		end,
	},
	{
		name = "fly_swarmfx",
		bank = "fly_swarm",
		build = "fly_swarm",
		anim = "swarm_pre",
		animqueue = true,
		fn = function(inst)
			inst.Transform:SetScale(3,3,3)
			inst.AnimState:PushAnimation("swarm_loop", false)
			inst.AnimState:PushAnimation("swarm_pst", false)
		end,
	},
	{
		name = "missile_explosionfx",
		bank = "missile_explosion",
		build = "missile_explosion",
		anim = "idle",
	},
	{
		name = "moo_call_fx",
		bank = "moo_call_fx",
		build = "moo_call_fx",
		anim = "moo_call",
		fn = GroundOrientation
	},
	{
		name = "chasni_whirlpool_fx",
		bank = "whirlpool_fx",
		build = "whirlpool_fx",
		anim = "loop",
		fn = function(inst) GroundOrientation(inst) inst.Transform:SetScale(1.5,1.5,1.5)end,
	},
	{
		name = "plant_harvest_impact_fx",
		bank = "plant_harvest_impact_fx",
		build = "plant_harvest_impact_fx",
		anim = "loop",
		fn = function(inst) inst.Transform:SetScale(2,2,2)end,
	},
	{
		name = "pyro_fire_fx",
		bank = "pyro_fire_fx",
		build = "pyro_fire_fx",
		anim = "fire_extinguish",
		fn = function(inst) inst.Transform:SetScale(3,3,3)end,
	},
	{
		name = "fly_swarmfx",
		bank = "fly_swarm",
		build = "fly_swarm",
		anim = "swarm_pre",
		animqueue = true,
		fn = function(inst)
			inst.Transform:SetScale(3,3,3)
			inst.AnimState:PushAnimation("swarm_loop", false)
			inst.AnimState:PushAnimation("swarm_pst", false)
		end,
	},
	{
		name = "water_mist_fx",
		bank = "water_mist",
		build = "water_mist",
		anim = "mist_anim",
		fn = function(inst) inst.Transform:SetScale(2,2,2)end,
	},
	{
		name = "hologram_fx",
		bank = "hologram",
		build = "hologram",
		anim = "hologram_group_pre_bloom ",
		fn = function(inst) inst.Transform:SetScale(2,2,2)end,
	},
	{
		name = "hologram_groundfx",
		bank = "hologram",
		build = "hologram",
		anim = "hologram_group_pre_bloom ",
		fn = function(inst) GroundOrientation(inst) inst.Transform:SetScale(2,2,2)end,
	},
	{
		name = "plantdeath_goo_fx",
		bank = "plant_death_fx",
		build = "plant_death_fx",
		anim = "goo",
		fn = function(inst) inst.Transform:SetScale(2,2,2)end,
	},
	{
		name = "plantdeath_fx",
		bank = "plant_death_fx",
		build = "plant_death_fx",
		anim = "plant_death",
		fn = function(inst) inst.Transform:SetScale(1.5,1.5,1.5)end,
	},
	{
		name = "plantdeath_gas_puff_fx",
		bank = "plant_death_fx",
		build = "plant_death_fx",
		anim = "gas_Puff",
		fn = function(inst) inst.Transform:SetScale(2,2,2)end,
	},
	{
		name = "plantdeath_gas_puff_fx2",
		bank = "plant_spray_impact_fx",
		build = "plant_spray_impact_fx",
		anim = "gas_Puff",
		fn = function(inst) inst.Transform:SetScale(2,2,2)end,
	},
	{
		name = "chasni_scoutbadges_attack_onfx",
		bank = "productive_fx",
		build = "productive_fx",
		anim = "attack_on",
	},

	--region NEW CRABKINGS
	{
		name = "ckc_icestaffburst_fx",
		bank = "pensieve_ice_fx",
		build = "ice_burst_fx",
		anim = "ice_burst",
	},
	{
		name = "ckc_icestaffburst2_fx",
		bank = "deer_ice_burst",
		build = "ice_burst2_fx",
		anim = "loop",
	},
	{
		name = "ckc_firedebuff_fx",
		bank = "ckc_firedebuff",
		build = "ckc_firedebuff",
		anim = "loop",
		fn = GroundOrientation
	},
	{
		name = "ckc_waterdebuff_fx",
		bank = "ckc_waterdebuff",
		build = "ckc_waterdebuff",
		anim = "loop",
		fn = GroundOrientation
	},
	{
		name = "ckc_electricdebuff_fx",
		bank = "ckc_electricdebuff",
		build = "ckc_electricdebuff",
		anim = "loop",
		fn = GroundOrientation
	},
	{
		name = "ckc_icedebuff_fx",
		bank = "ckc_icedebuff",
		build = "ckc_icedebuff",
		anim = "loop",
		fn = GroundOrientation
	},
	{
		name = "chasni_lunar_crab_king_claw_fx",
		bank = "crab_claw",
		build = "chasni_lunar_crab_king_claw_fx_build",
		anim = "emerge",
	},
	{
		name = "chasni_shadow_crab_king_claw_fx",
		bank = "crab_claw",
		build = "chasni_shadow_crab_king_claw_fx_build",
		anim = "emerge",
	},
	{
		name = "chasni_ice_crab_king_claw_fx",
		bank = "crab_claw",
		build = "chasni_ice_crab_king_claw_fx_build",
		anim = "emerge",
	},
	{
		name = "chasni_fire_crab_king_claw_fx",
		bank = "crab_claw",
		build = "chasni_fire_crab_king_claw_fx_build",
		anim = "emerge",
	},
	{
		name = "chasni_water_crab_king_claw_fx",
		bank = "crab_claw",
		build = "chasni_water_crab_king_claw_fx_build",
		anim = "emerge",
	},
	{
		name = "chasni_electric_crab_king_claw_fx",
		bank = "crab_claw",
		build = "chasni_electric_crab_king_claw_fx_build",
		anim = "emerge",
	},
	{
		name = "cckproj_electric",
		bank = "lavaarena_arcane_orb",
		build = "lavaarena_arcane_orb",
		anim = "out",
	},
	{
		name = "cckproj_shadow",
		bank = "gooball_fx",
		build = "gooball_fx",
		anim = "blast",
		fn = function(inst)
			inst.Transform:SetScale(0.75,0.75,0.75)
		end,
	},
	{
		name = "cckproj_water",
		bank = "gooball_fx",
		build = "gooball_fx",
		anim = "blast",
		fn = function(inst)
			inst.Transform:SetScale(0.75,0.75,0.75)
			inst.AnimState:SetMultColour(0.2, 0.4, 1, 1)
		end,
	},
	{
		name = "cckproj_lunar",
		bank = "brilliance_projectile_fx",
		build = "brilliance_projectile_fx",
		anim = "blast1",
		anim = "blast1",
		fn = function(inst)
			inst.Transform:SetScale(0.85,0.85,0.85)
			inst.AnimState:SetMultColour(0.6, 1, 0.8, 1)
		end,
	},
	{
		name = "cckproj_shadow",
		bank = "brilliance_projectile_fx",
		build = "brilliance_projectile_fx",
		anim = "blast1",
		fn = function(inst)
			inst.Transform:SetScale(0.85,0.85,0.85)
			inst.AnimState:SetMultColour(0, 0, 0, 1)
		end,
	},
	--endregion
	--region STICKERS
	{
		name = "drawing_flower",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_a",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_a", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_love",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_b",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_b", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_smile",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_c",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_c", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_thumb",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_d",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_d", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_star",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_e",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_e", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_balloon",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_f",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_f", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_bubble",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_g",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_g", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_egg",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_h",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_h", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_rocket",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_rocket",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_rocket", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_plane",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_paperplane",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_paperplane", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_plant",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_plant",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_plant", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_cactus",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_plantpot",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_plantpot", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_merm",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_mermaid",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_mermaid", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	{
		name = "drawing_unicorn",
		bank = "chasni_drawing",
		build = "chasni_drawing",
		anim = "sparkle_graffiti_unicorn",
		fn = function(inst)
			GroundOrientation(inst)
			inst.AnimState:PushAnimation("sparkle_graffiti_unicorn", true)
			inst.Transform:SetScale(2,2,2)
			inst:DoTaskInTime(10, inst.Remove)
			inst:RemoveEventCallback("animover", inst.Remove)
		end,
	},
	--endregion
}

-- slingshotammofx
local shot_types = {"block", "bomb", "egg", "lunar", "pills", "shadow", "spike", "teleport"}
for _, shot_type in ipairs(shot_types) do
	table.insert(FX, {
		name = "chasni_slingshotammo_hitfx_"..shot_type,
		bank = "slingshotammo",
		build = "chasni_slingshotammo",
		anim = "used",
		sound = "dontstarve/characters/walter/slingshot/rock",
		fn = function(inst)
			inst.AnimState:OverrideSymbol("rock", "chasni_slingshotammo", shot_type)
			inst.AnimState:SetFinalOffset(3)
		end,
	})
end

if GLOBAL.package.loaded.fx then
	for k,v in pairs(FX) do
		table.insert(GLOBAL.package.loaded.fx, v)
		table.insert(Assets, Asset("ANIM", "anim/".. v.build ..".zip"))
	end
end
