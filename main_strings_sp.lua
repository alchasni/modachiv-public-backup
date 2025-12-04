GLOBAL.setmetatable(env,{__index=function(_,k) return GLOBAL.rawget(GLOBAL,k) end})

STRINGS.GUI={
    ["complA"] = "Logro completado [",
    ["br2"] = "]",
    ["space"] = "   ",
    ["obt"] = "Puntos ",
    ["points"] = " Obtenidos",
    ["br1"] = "[",
    ["viewA"] = "Ver logros",
    ["viewR"] = "Ver recompensas",
    ["viewT"] = "View Tasks",
    ["viewL"] = "View Levels",
    ["comp"] = "Completado: ",
    ["obta"] = "Obtenido：x",
    ["dgnfly"] = "Dragonfly:",
    ["bqueen"] = "Bee Queen:",
    ["mallbt"] = "Malbatross:",
    ["crabkg"] = "Crab King:",
    ["ancgua"] = "Ancient Guardian:",
    ["ancfue"] = "Ancient Fuelweaver:",
    ["sknig"] = "Caballero:",
    ["sbish"] = "Obispo:",
    ["srook"] = "Torre:",
    ["twin1"] = "Retinazor:",
    ["twin2"] = "Spazmatism:",
    ["werep1"] = "Nightmare Werepig:",
    ["werep2"] = "Scrappy Werepig:",
    ["season1"] = "Ganso/Alce:",
    ["season2"] = "Hormigaleón:",
    ["season3"] = "Osotejón:",
    ["season4"] = "Ciervociclope:",
    ["mutated1"] = "Varg:",
    ["mutated2"] = "Bearger:",
    ["mutated3"] = "Deerclops:",
    ["set"] = "Ajustes",
    ["zoomI"] = "Acercar",
    ["zoomO"] = "Alejar",
    ["minim"] = "Toggle Minimalist",
    ["achievementTitle"] = "Puntos de logros",
    ["taskTitle"] = "Seasonal Tasks",
    ["levelTitle"] = "Nivel (v7.0.4)",
    ["achievementInfo"] = "All Achievement are achieavable with base game mechanic",
    ["perkInfo-attributes"] = "Boosts basic stats. Can be claimed multiple times, but cost increases with each claim.",
    ["perkInfo-abilities"] = "Grants powerful passive abilities. More expensive due to strong effects",
    ["perkInfo-expert"] = "Character-specific perks tied to each survivor's role",
    ["perkInfo-expert2"] = "Character-specific perks tied to each survivor's role",
    ["perkInfo-expert3"] = "Character-specific perks tied to each survivor's role",
    ["perkInfo-crafting"] = "Unlocks crafting recipes when claimed",
    ["perkInfo-single"] = "Provides a one-time instant effect. Can be claimed multiple times",
    ["perkInfo-global"] = "Affects the entire shard. Cannot be reset and only works in the shard it’s claimed in",
    ["taskInfo"] = "Seasonal task and the reward will be refreshed each time season changes.",
    ["close"] = "Cerrar",
    ["resetR"] = "Reiniciar recompensas",
    ["resetL"] = "Reset Attribute",
    ["reset"] = "Reiniciar",
    ["resetinfo"] = "Reiniciar quitara todas las mejoras y reembolsara"..math.ceil(reset_refund_percentage*100).."% puntos. También tendrás una penalización de salud temporal.",
    ["claimtask"] = "Claim all",
    ["taskprize1"] = "Restore stats",
    ["taskprize2"] = "Char skill",
    ["taskprize3"] = "1 Star",
    ["taskprize4"] = "Char skill 2",
    ["unknowntask"] = "Expired Task.",
    ["food"] = "Comida",
    ["life"] = "Vida",
    ["hurt"] = "Hurt",
    ["work"] = "Trabajo",
    ["have"] = "Poseer",
    ["stat"] = "Stat",
    ["bond"] = "Amigable",
    ["talk"] = "Talk",
    ["vile"] = "Infame",
    ["slay"] = "Matar",
    ["duel"] = "Cazar",
    ["boss"] = "Jefes",
    ["misc"] = "Misc",
    ["mile"] = "Trayectoria",
    ["task"] = "Task",
    ["attributes"] = "Atributos",
    ["abilities"] = "Habilidades",
    ["expert"] = "Conocimiento",
    ["expert2"] = "Conocimiento 2",
    ["expert3"] = "Conocimiento 3",
    ["crafting"] = "Producir",
    ["single"] = "Instantáneo",
    ["global"] = "Global",
    ["attributelabels"] = "Hambre:\nSanidad:\nSalud:\nDaño:\nDefensa:\nVelocidad:\n",
    ["attributeunits"] = "\n\n\n\n%\n%\n%\n",
    ["levelinfo"] = "Las mejoras son aplicadas a los valores base sin objetos.\nLos valores mostrados son los valores totales después de aplicar todos los efectos.",
    ["availablePoints"] = "Disponibles Puntos: ",
    ["overallxp"] = "General XP: ",
    ["eatkitschyidol"] = "Lista de ídolos de mal gusto",
    ["foodwarly"] = "Lista de comida de Warly",
    ["feedwebber"] = "Lista de arañas",
    ["giantplant"] = "Plantas gigantes",
    ["glassmaker"] = "Giant Glasses",
    ["wickerbook"] = "Uncrafted Book:",
    ["walkturf"] = "Pisos caminados",
    ["oceanfish"] = "Catched Fish:",
    ["attributecost"] = "Costo",
    ["attributecurrent"] = "Current",
}

STRINGS.ACHIEVEMENTS={
    -- # FOOD
    ["supereat"] = {
        ["name"] = "Conocedor",
        ["description"] = "Come "..ach_lists.supereat.current.." alimentos",
        ["info"] = "comió "..ach_lists.supereat.current.." alimentos",
    },
    ["eathot"] = {
        ["name"] = "Fría noche ventosa",
        ["description"] = "Come un bocadillo que te caliente",
        ["info"] = "se estaba congelando, pero entro en calor al alimentarse",
    },
    ["eatcold"] = {
        ["name"] = "Día caliente y soleado",
        ["description"] = "Come un bocadillo que te enfrié",
        ["info"] = "se estaba sobrecalentando, pero entro en calor al alimentarse",
    },
    ["eatmandrake"] = {
        ["name"] = "420",
        ["description"] = "Come una mandrágora cocinada",
        ["info"] = "comió una mandrágora cocinada",
    },
    ["eatguardianhorn"] = {
        ["name"] = "¿Error de dedo?",
        ["description"] = "Come un cuerno de guardián",
        ["info"] = "comió un cuerno de guardián ",
    },
    ["eatnightberry"] = {
        ["name"] = "Why Am I Not Glowing?",
        ["description"] = "Eat a cooked nightberry",
        ["info"] = "ate a cooked nightberry",
    },
    ["eatmonsterlasagna"] = {
        ["name"] = "Inafectado",
        ["description"] = "Come "..ach_lists.eatmonsterlasagna.current.."lasañas de monstruo en 60 segundos o menos",
        ["info"] = "comió "..ach_lists.eatmonsterlasagna.current.." lasañas de monstruo en menos de 60 segundos",
    },
    ["eatfavourite"] = {
        ["name"] = "¡Qué rico!",
        ["description"] = "Come "..ach_lists.eatfavourite.current.." 10 veces la receta favorita de tu personaje",
        ["info"] = "comió "..ach_lists.eatfavourite.current.." veces su comida favorita",
    },
    ["eatgear"] = {
        ["name"] = "Actualizar",
        ["description"] = "Come "..ach_lists.eatgear.current.." engranajes",
        ["info"] = "comió "..ach_lists.eatgear.current.." engranajes",
    },
    ["eatkitschyidol"] = {
        ["name"] = "Coma alimenticio",
        ["description"] = "Come todos los ídolos de mal gusto",
        ["info"] = "comió todos lo ídolos de mal gusto",
    },
    ["feedplayer"] = {
        ["name"] = "Mukbang",
        ["description"] = "Alimenta otros jugadores "..ach_lists.feedplayer.current.." veces con un bocadillo",
        ["info"] = "alimento a otros "..ach_lists.feedplayer.current.." veces",
    },
    ["feedwebber"] = {
        ["name"] = "Mutador arácnido",
        ["description"] = "Alimenta arañas con todas las galletas mutadoras",
        ["info"] = "alimento arañas con galletas mutadoras y las convirtió en cada tipo de araña ",
    },
    ["foodwarly"] = {
        ["name"] = "5-Star Fine Dining",
        ["description"] = "Cook all of Warly's special dishes",
        ["info"] = "cooked every warly's special dish",
    },
    -- # LIFE
    ["diecharlie"] = {
        ["name"] = "Novato",
        ["description"] = "Muere asesinado por Charlie",
        ["info"] = "fue asesinado por Charlie",
    },
    ["diemeteor"] = {
        ["name"] = "Meteor Doom",
        ["description"] = "Get killed by a meteor shower",
        ["info"] = "got killed by meteor shower",
    },
    ["dierose"] = {
        ["name"] = "Beautiful Goodbye",
        ["description"] = "Die from a flower",
        ["info"] = "got killed by picking a flower",
    },
    ["diepoison"] = {
        ["name"] = "Deteriorado",
        ["description"] = "Muere por un gas venenoso",
        ["info"] = "se pudrió en una nube de esporas",
    },
    ["death"] = {
        ["name"] = "Carga para el equipo",
        ["description"] = "Muere "..ach_lists.death.current.." veces",
        ["info"] = "murió "..ach_lists.death.current.." veces",
    },
    ["reviveeffigy"] = {
        ["name"] = "Solo se vive dos veces",
        ["description"] = "Revive con una efigie de carne",
        ["info"] = "revivió usando una efigie de carne",
    },
    ["revivewanda"] = {
        ["name"] = "Segunda oportunidad",
        ["description"] = "Revive usando un reloj de segunda oportunidad",
        ["info"] = "revivió usando un reloj de segunda oportunidad",
    },
    ["reviveamulet"] = {
        ["name"] = "Reflexión",
        ["description"] = "Revive "..ach_lists.reviveamulet.current.." veces usando un amuleto",
        ["info"] = "revivió "..ach_lists.reviveamulet.current.." veces con un amuleto",
    },
    ["revive"] = {
        ["name"] = "Mesías",
        ["description"] = "Revive a otros jugadores "..ach_lists.revive.current.." veces",
        ["info"] = "revivió a otros "..ach_lists.revive.current.." veces",
    },
    ["healtillweed"] = {
        ["name"] = "Remedio de hierbamala",
        ["description"] = "Cúrate con una pomada de hierbamala",
        ["info"] = "se curó con una pomada de hierbamala",
    },
    ["healwortox"] = {
        ["name"] = "Cura desde el averno",
        ["description"] = "Cúrate con un alma de Wortox "..ach_lists.healwortox.current.." veces",
        ["info"] = "se curó usando un alma de Wortox "..ach_lists.healwortox.current.." veces",
    },
    -- # HURT
    ["pacifist"] = {
        ["name"] = "Pacifista",
        ["description"] = "No hagas daño "..(ach_lists.pacifist.current/60).." minutos",
        ["info"] = "no dañes a nadie por "..(ach_lists.pacifist.current/60).." minutos",
    },
    ["damagedeal"] = {
        ["name"] = "Salvaje",
        ["description"] = "Causa "..ach_lists.damagedeal.current.."  de daño",
        ["info"] = "causó más de "..ach_lists.damagedeal.current.."  de daño",
    },
    ["tank"] = {
        ["name"] = "Tanque",
        ["description"] = "Recibe "..ach_lists.tank.current.." de daño",
        ["info"] = "recibió más de "..ach_lists.tank.current.." de daño",
    },
    ["dmgnodmg"] = {
        ["name"] = "Maestro evasor",
        ["description"] = "Causa "..(ach_lists.dmgnodmg.current/1000).."k de daño sin recibir daño",
        ["info"] = "evadió todos los ataques y causo "..ach_lists.dmgnodmg.current.." de daño",
    },
    ["burn"] = {
        ["name"] = "Caliente como el fuego",
        ["description"] = "Incéndiate",
        ["info"] = "se prendió fuego",
    },
    ["freeze"] = {
        ["name"] = "Frío como hielo",
        ["description"] = "Congélate",
        ["info"] = "se congeló",
    },
    ["drown"] = {
        ["name"] = "Brazada de espalda",
        ["description"] =  "Trata de nadar en el mar",
        ["info"] = "se ahogó tratando de nadar",
    },
    ["lightning"] = {
        ["name"] = "Nimbus",
        ["description"] = "Consigue que te alcance un rayo",
        ["info"] = "fue impactado por un rayo",
    },
    -- # WORK
    ["plantmaster"] = {
        ["name"] = "Jardinero",
        ["description"] = "Planta "..ach_lists.plantmaster.current.." semillas o árboles",
        ["info"] = "plantó "..ach_lists.plantmaster.current.." semillas o árboles en el suelo",
    },
    ["fishmaster"] = {
        ["name"] = "Pescador",
        ["description"] = "Atrapa "..ach_lists.fishmaster.current.." peces",
        ["info"] = "atrapó "..ach_lists.fishmaster.current.." peces",
    },
    ["pickmaster"] = {
        ["name"] = "Acaparador",
        ["description"] = "Recoge "..ach_lists.pickmaster.current.." veces",
        ["info"] = "recolectó "..ach_lists.pickmaster.current.." veces",
    },
    ["chopmaster"] = {
        ["name"] = "Leñador",
        ["description"] = "Corta o escarba "..ach_lists.chopmaster.current.." árboles",
        ["info"] = "taló o excavo "..ach_lists.chopmaster.current.." árboles ",
    },
    ["minemaster"] = {
        ["name"] = "Minero",
        ["description"] = "Pica "..ach_lists.minemaster.current.." veces",
        ["info"] = "minó "..ach_lists.minemaster.current.." veces",
    },
    ["cookmaster"] = {
        ["name"] = "Chef ejecutivo",
        ["description"] = "Realiza "..ach_lists.cookmaster.current.."recetas de la olla de barro ",
        ["info"] = "cocinó "..ach_lists.cookmaster.current.."recetas de la olla de barro ",
    },
    ["buildmaster"] = {
        ["name"] = "Artesano",
        ["description"] = "Fabrica "..ach_lists.buildmaster.current.." veces",
        ["info"] = "fabricó "..ach_lists.buildmaster.current.." veces",
    },
    ["honeymaster"] = {
        ["name"] = "Apicultor",
        ["description"] = "Cosecha la miel de una caja de abejas llena "..ach_lists.honeymaster.current.." veces",
        ["info"] = "cosechó la miel de una colmena llena "..ach_lists.honeymaster.current.." veces",
    },
    ["jerkymaster"] = {
        ["name"] = "Cecinero",
        ["description"] = "Cosecha la estantería de secado "..ach_lists.jerkymaster.current.." veces",
        ["info"] = "Cosechó la estantería de secado "..ach_lists.jerkymaster.current.." veces",
    },
    ["flowermaster"] = {
        ["name"] = "Florista",
        ["description"] = "Planta una flor "..ach_lists.flowermaster.current.." veces",
        ["info"] = "plantó flores "..ach_lists.flowermaster.current.." veces",
    },
    ["fertilizemaster"] = {
        ["name"] = "Horticulturista",
        ["description"] = "Fertiliza plantas "..ach_lists.fertilizemaster.current.." veces",
        ["info"] = "fertilizó plantas "..ach_lists.fertilizemaster.current.." veces",
    },
    ["fertilizebigmaster"] = {
        ["name"] = "Arbolista",
        ["description"] = "Fertiliza un árbol gigante"..ach_lists.fertilizebigmaster.current.." veces",
        ["info"] = "fertilizó un árbol gigante "..ach_lists.fertilizebigmaster.current.." veces",
    },
    ["wallmaster"] = {
        ["name"] = "Presidente",
        ["description"] = "Construye muros "..ach_lists.wallmaster.current.." veces",
        ["info"] = "construyó muros "..ach_lists.wallmaster.current.." veces",
    },
    ["picktumbleweed"] = {
        ["name"] = "Invasión de hierbas",
        ["description"] = "Recoge "..ach_lists.picktumbleweed.current.." hierbas rodantes",
        ["info"] = "atrapó "..ach_lists.picktumbleweed.current.." hierbas rodantes",
    },
    -- # HAVE
    ["logs"] = {
        ["name"] = "Herborista",
        ["description"] = "Carga "..ach_lists.logs.current.." ramitas, troncos y hierba cortada",
        ["info"] = "tiene "..ach_lists.logs.current.." ramitas, troncos y hierbas cortadas",
    },
    ["rocks"] = {
        ["name"] = "Geólogo aficionado",
        ["description"] = "Carga "..ach_lists.rocks.current.." rocas y pedernal",
        ["info"] = "tiene "..ach_lists.rocks.current.." rocas y pedernales",
    },
    ["spore"] = {
        ["name"] = "Fungus Catchus",
        ["description"] = "Carga "..ach_lists.spore.current.." esporas rojas, verdes y azules",
        ["info"] = "tiene "..ach_lists.spore.current.." esporas rojas, verdes y azules",
    },
    ["cursedtrinket"] = {
        ["name"] = "Mono",
        ["description"] = "Carga "..ach_lists.cursedtrinket.current.." baratijas malditas",
        ["info"] = "tiene "..ach_lists.cursedtrinket.current.." baratijas malditas",
    },
    ["equipingkrampussack"] = {
        ["name"] = "Top 1%",
        ["description"] = "Consigue un saco de Krampus",
        ["info"] = "tiene un saco de Krampus",
    },
    ["equipingskin"] = {
        ["name"] = "Pagar para ganar",
        ["description"] = "Equipa una skin",
        ["info"] = "se equipó una skin",
    },
    ["darkheart"] = {
        ["name"] = "Hollow Heart",
        ["description"] = "Have a possessed shadow atrium",
        ["info"] = "has a possessed shadow atrium",
    },
    ["luckyrabbit"] = {
        ["name"] = "Oswald the Lucky Rabbit",
        ["description"] = "Have a fortuitous rabbit",
        ["info"] = "has a fortuitous rabbit",
    },
    ["giantplant"] = {
        ["name"] = "Pulgar verde",
        ["description"] = "Mantén todas las plantas gigantes en tus manos",
        ["info"] = "levantó en sus manos todas las plantas gigantes",
    },
    ["glassmaker"] = {
        ["name"] = "Soplador de vidrio",
        ["description"] = "Sostén en las manos todos los picos y castillos de cristal",
        ["info"] = "tenía todos las esculturas de cristal",
    },
    ["craftnet"] = {
        ["name"] = "High Net Worth",
        ["description"] = "Craft a thulecite bug net",
        ["info"] = "crafted a thulecite bug net",
    },
    ["iridescentgems"] = {
        ["name"] = "Multicolor",
        ["description"] = "Fabrica una gema iridiscente",
        ["info"] = "fabricó una gema iridiscente",
    },
    ["wickerbook"] = {
        ["name"] = "Librarian",
        ["description"] = "Craft all Wickerbottom books",
        ["info"] = "crafted every Wickerbottom book",
    },
    -- # STAT
    ["fullsanity"] = {
        ["name"] = "Sofisticado",
        ["description"] = "Mantén > 95% de cordura por "..(ach_lists.fullsanity.current/60).." minutos",
        ["info"] = "se mantuvo calmado por "..(ach_lists.fullsanity.current/60).." minutos",
    },
    ["fullhunger"] = {
        ["name"] = "Glotón",
        ["description"] = "Mantén > 95% de hambre por "..(ach_lists.fullhunger.current/60).." minutos",
        ["info"] = "no tuvo hambre por "..(ach_lists.fullhunger.current/60).." minutos",
    },
    ["fullmighty"] = {
        ["name"] = "100 Reps",
        ["description"] = "Mantén > 95% del medidor muscular por "..(ach_lists.fullmighty.current/60).." minutos",
        ["info"] = "se mantuvo mamadísimo por "..(ach_lists.fullmighty.current/60).." minutos",
    },
    ["fullsinginsp"] = {
        ["name"] = "Mezzo-soprano",
        ["description"] = "Mantén > 95% de la inspiración por "..(ach_lists.fullsinginsp.current/60).." minutos",
        ["info"] = "se mantuvo inspirada por "..(ach_lists.fullsinginsp.current/60).." minutos",
    },
    ["sanitymaxwell"] = {
        ["name"] = "Desorden mental",
        ["description"] = "Reduce tu cordura máxima en 50% por "..(ach_lists.sanitymaxwell.current/60).." minutos",
        ["info"] = "redujo su cordura por "..(ach_lists.sanitymaxwell.current/60).." minutos",
    },
    ["nosanity"] = {
        ["name"] = "No sano, no gana",
        ["description"] = "Permanece demente por "..(ach_lists.nosanity.current/60).." minutos",
        ["info"] = "estuvo completamente demente por "..(ach_lists.nosanity.current/60).." minutos",
    },
    ["lunacy"] = {
        ["name"] = "Iluminados",
        ["description"] = "Mantente lunático por "..(ach_lists.lunacy.current/60).." minutos",
        ["info"] = "estuvo completamente lunático por"..(ach_lists.lunacy.current/60).." minutos",
    },
    ["starve"] = {
        ["name"] = "Pasemos hambre",
        ["description"] = "Mantente hambriento por "..(ach_lists.starve.current/60).." minutos",
        ["info"] = "estuvo hambriento por "..(ach_lists.starve.current/60).." minutos",
    },
    ["icebody"] = {
        ["name"] = "Hipotermia",
        ["description"] = "Congélate por "..(ach_lists.icebody.current/60).." minutos",
        ["info"] = "permaneció congelado "..(ach_lists.icebody.current/60).." minutos",
    },
    ["firebody"] = {
        ["name"] = "Hipertermia",
        ["description"] = "Sobrecaliéntate por "..(ach_lists.firebody.current/60).." minutos",
        ["info"] = "se sobrecalentó por "..(ach_lists.firebody.current/60).." minutos",
    },
    ["moistbody"] = {
        ["name"] = "Empapado",
        ["description"] = "Permanece empapado "..(ach_lists.moistbody.current/60).." minutos",
        ["info"] = "permaneció completamente empapado "..(ach_lists.moistbody.current/60).." minutos",
    },
    -- # BOND
    ["friendbunny"] = {
        ["name"] = "Líder conejo",
        ["description"] = "Haz amistad con "..ach_lists.friendbunny.current.." hombres conejo",
        ["info"] = "se hizo amigo de los hombres conejo "..ach_lists.friendbunny.current.." veces",
    },
    ["friendmerm"] = {
        ["name"] = "Líder tritón",
        ["description"] = "Haz amistad con "..ach_lists.friendbunny.current.." tritones",
        ["info"] = "se hizo amigo de los tritones "..ach_lists.friendbunny.current.." veces",
    },
    ["friendcat"] = {
        ["name"] = "Líder felino",
        ["description"] = "Haz amistad con "..ach_lists.friendcat.current.." gatopaches",
        ["info"] = "se hizo amigo "..ach_lists.friendcat.current.." veces de los gatopaches",
    },
    ["friendrocky"] = {
        ["name"] = "Compañero de combate",
        ["description"] = "Haz amistad con "..ach_lists.friendrocky.current.." langostas rocosas",
        ["info"] = "se hizo amigo de"..ach_lists.friendrocky.current.." langostas rocosas",
    },
    ["friendclockwork"] = {
        ["name"] = "¿Nombre?",
        ["description"] = "Haz amistad "..ach_lists.friendclockwork.current.." veces con torres de reloj",
        ["info"] = "se hizo amigo de "..ach_lists.friendclockwork.current.." torres de reloj",
    },
    ["mandrake"] = {
        ["name"] = "Elfo del bosque",
        ["description"] = "Vuélvete amigo de "..ach_lists.mandrake.current.." mandrágoras",
        ["info"] = "se hizo amigo "..ach_lists.mandrake.current.."veces de las mandrágoras",
    },
    ["snowchester"] = {
        ["name"] = "Que genial",
        ["description"] = "Transforma a Chester en un congelador",
        ["info"] = "transformo a Chester en un congelador viviente",
    },
    ["musichutch"] = {
        ["name"] = "Fiesta",
        ["description"] = "Transforma a Hutch en un reproductor musical",
        ["info"] = "transformo a Hutch en un reproductor de música",
    },
    ["smallbird"] = {
        ["name"] = "Adolescente enfadado",
        ["description"] = "Incuba un huevo de pájaro alto",
        ["info"] = "incubo un huevo de pájaro alto",
    },
    ["friendlylavae"] = {
        ["name"] = "Amistad cálida",
        ["description"] = "Incuba un lavae",
        ["info"] = "incubo un huevo de lavae",
    },
    -- # TALK
    ["pigkingtrading"] = {
        ["name"] = "Comerciante",
        ["description"] = "Dale "..ach_lists.pigkingtrading.current.." baratijas al Rey Cerdo",
        ["info"] = "le intercambio "..ach_lists.pigkingtrading.current.." baratijas al Rey Cerdo",
    },
    ["icetrading"] = {
        ["name"] = "Comerciante pero helado",
        ["description"] = "Dale "..ach_lists.icetrading.current.." pescados grandes a Mandíbula Escarchada",
        ["info"] = "le intercambio "..ach_lists.icetrading.current.." pescados grandes a Mandíbula Escarchada",
    },
    ["pearltrading"] = {
        ["name"] = "Ella vende conchas marinas",
        ["description"] = "Dale "..ach_lists.pearltrading.current.." cosas que no sean pescado a Perla",
        ["info"] = "dio "..ach_lists.pearltrading.current.." cosas a Perla",
    },
    ["wagstafftrading"] = {
        ["name"] = "Asistente confiable",
        ["description"] = "Dale "..ach_lists.wagstafftrading.current.." herramientas correctas a Wagstaff",
        ["info"] = "le paso "..ach_lists.wagstafftrading.current.." herramientas correctas a Wagstaff ",
    },
    ["dance"] = {
        ["name"] = "Estrella bailarina",
        ["description"] = "Diviértete con amigos ",
        ["info"] = "expresó sus sentimientos a los demás",
    },
    ["pipspook"] = {
        ["name"] = "Casper",
        ["description"] = "Ayuda a "..ach_lists.pipspook.current.." fantasniños",
        ["info"] = "ayudó a "..ach_lists.pipspook.current.." fantasmitas",
    },
    ["dodgecharlie"] = {
        ["name"] = "Rivalidad entre hermanas",
        ["description"] = "Esquiva "..ach_lists.dodgecharlie.current.." ataques de Charlie",
        ["info"] = "esquivó "..ach_lists.dodgecharlie.current.." ataques de Charlie",
    },
    -- # VILE
    ["killbutterfly"] = {
        ["name"] = "¿Mante-posas?",
        ["description"] = "Asesina "..ach_lists.killbutterfly.current.." mariposas",
        ["info"] = "asesinó "..ach_lists.killbutterfly.current.." mariposas",
    },
    ["killbird"] = {
        ["name"] = "Ornitofobia",
        ["description"] = "Asesina "..ach_lists.killbird.current.."aves no hostiles ",
        ["info"] = "asesino a "..ach_lists.killbird.current.." aves",
    },
    ["killgloomer"] = {
        ["name"] = "Primera sangre",
        ["description"] = "Asesina al Glommer",
        ["info"] = "mató al Glommer",
    },
    ["killchester"] = {
        ["name"] = "Asesinato doble",
        ["description"] = "Asesina a Chester",
        ["info"] = "asesino a Chester",
    },
    ["killhutch"] = {
        ["name"] = "Asesinato triple",
        ["description"] = "Asesina a Fugu Hutch cuando este muriendo",
        ["info"] = "asesino a Fugu Hutch cuando tenía menos de 10 de vida",
    },
    ["killfriendlyfruitfly"] = {
        ["name"] = "Asesinato cuádruple",
        ["description"] = "Asesina a la mosca de la fruta amistosa",
        ["info"] = "asesinó a la mosca de la fruta amigable",
    },
    ["killotterhouse"] = {
        ["name"] = "Home Wrecker",
        ["description"] = "Destroy marotter den",
        ["info"] = "Destroyed marotter den",
    },
    ["hitstagehand"] = {
        ["name"] = "¡Oh no! ¡Nuestra mesa esta rota!",
        ["description"] = "Golpea al Tramoyista hasta que se rinda",
        ["info"] = "obtuvo el plano de la mesa final, con violencia...",
    },
    ["hauntpig"] = {
        ["name"] = "Actividad paranormal",
        ["description"] = "Embruja "..ach_lists.hauntpig.current.." hombres cerdo",
        ["info"] = "embrujó "..ach_lists.hauntpig.current.." hombres cerdo",
    },
    ["passtrinket"] = {
        ["name"] = "Última voluntad",
        ["description"] = "Pasa tus baratijas malditas a otro jugador",
        ["info"] = "le dio sus baratijas malditas a otro jugador",
    },
    ["waterballoon"] = {
        ["name"] = "Pelea de agua",
        ["description"] = "Lanza "..ach_lists.waterballoon.current.." globos de agua a otro jugador",
        ["info"] = "lanzó "..ach_lists.waterballoon.current.." globos de agua a otro jugador",
    },
    ["vilewormwood"] = {
        ["name"] = "Deforestación",
        ["description"] = "Destruye "..ach_lists.vilewormwood.current.." plantas alrededor de Wormwood",
        ["info"] = "destruyó "..ach_lists.vilewormwood.current.." plantas cerca de Wormwood",
    },
    ["playwes"] = {
        ["name"] = "Bromista",
        ["description"] = "Juega como Wes",
        ["info"] = "esta jugando como Wes",
    },
    -- # SLAY
    ["lightninggoat"] = {
        ["name"] = "Corto circuito",
        ["description"] = "Mata "..ach_lists.lightninggoat.current.." cabras cargadas",
        ["info"] = "mató "..ach_lists.lightninggoat.current.." cabras cargadas",
    },
    ["beefalo"] = {
        ["name"] = "Carnicero",
        ["description"] = "Mata "..ach_lists.beefalo.current.." beefalos en celo",
        ["info"] = "mató "..ach_lists.beefalo.current.." beefalos en celo",
    },
    ["koalefant"] = {
        ["name"] = "Cazador de marfil",
        ["description"] = " Mata "..ach_lists.koalefant.current.." koalefantes invernales",
        ["info"] = "mató "..ach_lists.koalefant.current.." koalefantes invernales",
    },
    ["saladmander"] = {
        ["name"] = "Ensalada furiosa",
        ["description"] = "Mata "..ach_lists.saladmander.current.." salamandras ardientes",
        ["info"] = "mató "..ach_lists.saladmander.current.." salamandras furiosas",
    },
    ["horrorhound"] = {
        ["name"] = "Zombies",
        ["description"] = "Mata "..ach_lists.horrorhound.current.." sabuesos horrorosos",
        ["info"] = "mató "..ach_lists.horrorhound.current.." sabuesos horrorosos",
    },
    ["werepig"] = {
        ["name"] = "Licantropía",
        ["description"] = "Mata "..ach_lists.werepig.current.." cerdolobos",
        ["info"] = "mató "..ach_lists.werepig.current.." cerdolobos",
    },
    ["beardlord"] = {
        ["name"] = "Cunicultura",
        ["description"] = "Mata "..ach_lists.beardlord.current.." hombres conejos barbudos",
        ["info"] = "mató "..ach_lists.beardlord.current.." hombres conejos barbudos",
    },
    ["mosling"] = {
        ["name"] = "Cena de pollo",
        ["description"] = "Mata "..ach_lists.mosling.current.." alcerinos",
        ["info"] = "mató "..ach_lists.mosling.current.." alcerinos",
    },
    ["birchnut"] = {
        ["name"] = "Nuez Deez",
        ["description"] = "Tala "..ach_lists.birchnut.current.." abedules venenosos",
        ["info"] = "corto "..ach_lists.birchnut.current.." abedules venenosos",
    },
    -- # DUEL
    ["lavae"] = {
        ["name"] = "Larvicida",
        ["description"] = "Mata en solitario"..ach_lists.lavae.current.." larvaes",
        ["info"] = "mató en solitario "..ach_lists.lavae.current.." lavaes",
    },
    ["spiderqueen"] = {
        ["name"] = "Gambito de dama",
        ["description"] = "Mata en solitario "..ach_lists.spiderqueen.current.." reinas araña",
        ["info"] = "mató en solitario "..ach_lists.spiderqueen.current.." reinas araña",
    },
    ["pengul"] = {
        ["name"] = "Los muertos vivientes",
        ["description"] = " Mata en solitario "..ach_lists.pengul.current.." pingüviotas de roca lunar",
        ["info"] = "mató en solitario "..ach_lists.pengul.current.." pingüviotas de roca lunar",
    },
    ["tentapillar"] = {
        ["name"] = "Colección hentai",
        ["description"] = " Mata en solitario "..ach_lists.tentapillar.current.." tentapilares",
        ["info"] = "mató en solitario "..ach_lists.tentapillar.current.." tentapilares sin seguidores",
    },
    ["seaweed"] = {
        ["name"] = "Deshierbe acuático",
        ["description"] = " Mata en solitario "..ach_lists.seaweed.current.." hierbas marinas",
        ["info"] = "mató en solitario "..ach_lists.seaweed.current.." hierbas marinas",
    },
    ["grassgator"] = {
        ["name"] = "Hombre de florida",
        ["description"] = " Mata en solitario "..ach_lists.grassgator.current.." pastogartos",
        ["info"] = "mató en solitario "..ach_lists.grassgator.current.." pastogartos",
    },
    ["ewecus"] = {
        ["name"] = "Situación pegajosa",
        ["description"] = " Mata en solitario un Ewecus",
        ["info"] = "mató en solitario un Ewecus",
    },
    ["ghost"] = {
        ["name"] = "Caza fantasmas",
        ["description"] = " Mata en solitario un fantasma",
        ["info"] = "mató en solitario un fantasma",
    },
    ["gnarwail"] = {
        ["name"] = "Moby D*ck",
        ["description"] = " Mata en solitario un narval llorón",
        ["info"] = "mató en solitario un narval llorón",
    },
    ["rockjaw"] = {
        ["name"] = "Aleteo de tiburón",
        ["description"] = " Mata en solitario un rocandíbula",
        ["info"] = "mató en solitario un rocandíbula",
    },
    ["bigworm"] = {
        ["name"] = "Alaskan Bull Worm",
        ["description"] = "Solo kill a great depths worm",
        ["info"] = "solo killed a great depths worm",
    },
    ["soloyourself"] = {
        ["name"] = "Refflection",
        ["description"] = "Solo kill your own Deadelgänger",
        ["info"] = "solo killed Deadelgänger",
    },
    -- # BOSS
    ["santaklaus"] = {
        ["name"] = "El Grinch",
        ["description"] = "Mata a Klaus",
        ["info"] = "Mató al Klaus",
    },
    ["dragonflybeequeen"] = {
        ["name"] = "Insecticide",
        ["description"] = "Defeat insect bosses",
        ["info"] = "defeated dragonfly and bee queen",
    },
    ["malbatrosscrabking"] = {
        ["name"] = "Watery Grave",
        ["description"] = "Defeat ocean bosses",
        ["info"] = "defeated malbatross and crab king",
    },
    ["shadowpieche"] = {
        ["name"] = "Jaque Mate",
        ["description"] = " Mata todas las sombras de nivel tres Caballero, Obispo y Torre",
        ["info"] = "mató a el Caballero, Obispo y Torre al nivel tres",
    },
    ["ancientguardianancientfuelweaver"] = {
        ["name"] = "Ancient Killer",
        ["description"] = "Defeat ancient bosses",
        ["info"] = "defeated ancient guardian and ancient fuelweaver",
    },
    ["celestialchampion"] = {
        ["name"] = "Eclipse",
        ["description"] = "Mata al Campeón Celestial",
        ["info"] = "mató al Campeón Celestial",
    },
    ["werepigs"] = {
        ["name"] = "Homo Troglodytes",
        ["description"] = "Defeat the werepigs",
        ["info"] = "defeated nightmare and scrappy werepig",
    },
    ["toadstool"] = {
        ["name"] = "Cuisses de Grenouille",
        ["description"] = "Mata al Fungisapo de la Miseria",
        ["info"] = "mato al Fungísapo de la Miseria",
    },
    ["twinterror"] = {
        ["name"] = "Ojo por Ojo",
        ["description"] = "Mata a los gemelos Retinazor y Spazmatism",
        ["info"] = "mató a Retinazor y Spazmatism",
    },
    ["seasonboss"] = {
        ["name"] = "Guerrero estacional",
        ["description"] = "Mata todos los jefes estacionales",
        ["info"] = "mató a todos los jefes estacionales",
    },
    ["mutationboss"] = {
        ["name"] = "Cazador de mutantes",
        ["description"] = "Mata a todos los jefes mutantes",
        ["info"] = "derroto a todos los jefes mutados",
    },
    -- # MISC
    ["opentreasure"] = {
        ["name"] = " ¡Salve-ou Mashira!",
        ["description"] = "Abre un cofre hundido",
        ["info"] = "abrió un cofre hundido",
    },
    ["piratechest"] = {
        ["name"] = "La X marca el lugar",
        ["description"] = "Desentierra un tesoro pirata",
        ["info"] = "desenterró un tesoro",
    },
    ["sitting"] = {
        ["name"] = "Silla de testigos",
        ["description"] = "Toma asiento",
        ["info"] = "dio testimonio",
    },
    ["sacrificecotl"] = {
        ["name"] = "Cultista",
        ["description"] = "Cocina un conejo en el ídolo del cordero",
        ["info"] = "se es un cultista de Cordero",
    },
    ["sewing"] = {
        ["name"] = "¿Costura?",
        ["description"] = "Usa un kit de costura",
        ["info"] = "utilizo un kit de costura",
    },
    ["wither"] = {
        ["name"] = "El olvidado",
        ["description"] = "Recoge "..ach_lists.wither.current.." flor marchita",
        ["info"] = "recogió "..ach_lists.wither.current.." flor marchita",
    },
    ["aquarium"] = {
        ["name"] = "Functional Aquarium",
        ["description"] = "Fill icker preserve with usefull fish",
        ["info"] = "perserved a usefull fish",
    },
    ["bernie"] = {
        ["name"] = "Berniewise",
        ["description"] = "Transforma a Bernie en el Gran Bernie",
        ["info"] = "transformo a Bernie en el Gran Bernie",
    },
    -- # MILE
    ["intogame"] = {
        ["name"] = "Nuevo comienzo",
        ["description"] = "Entra al Constante",
        ["info"] = "Charlie te está esperando",
    },
    ["starspent"] = {
        ["name"] = "Súper estrella",
        ["description"] = "Gasta "..ach_lists.starspent.current.." estrellas",
        ["info"] = "gastó "..ach_lists.starspent.current.." estrellas en recompensas de ventajas",
    },
    ["didtask"] = {
        ["name"] = "Super Star",
        ["description"] = "Finish "..ach_lists.didtask.current.." seasonal task achievements",
        ["info"] = "finished "..ach_lists.didtask.current.." seasonal task achievements",
    },
    ["oldage"] = {
        ["name"] = "Dedicado",
        ["description"] = "Sobrevive "..ach_lists.oldage.current.." días",
        ["info"] = "sobrevive más de "..ach_lists.oldage.current.." días",
    },
    ["walkalot"] = {
        ["name"] = "Senderista",
        ["description"] = "Camina durante "..(ach_lists.walkalot.current/60).." minutos",
        ["info"] = "caminó por "..(ach_lists.walkalot.current/60).." minutos",
    },
    ["stopalot"] = {
        ["name"] = "Estatua",
        ["description"] = "Mantente inmóvil "..(ach_lists.stopalot.current/60).." minutos",
        ["info"] = "se mantuvo quieto por "..(ach_lists.stopalot.current/60).." minutos",
    },
    ["caveage"] = {
        ["name"] = "Cavernícola",
        ["description"] = "Mantente "..(ach_lists.caveage.current/60).." minutos en las cuevas",
        ["info"] = "permaneció "..(ach_lists.caveage.current/60).." minutos en las cuevas",
    },
    ["waterage"] = {
        ["name"] = "Marino",
        ["description"] = "Mantente "..(ach_lists.waterage.current/60).." minutos en el mar",
        ["info"] = "permaneció en el mar por "..(ach_lists.waterage.current/60).." minutos",
    },
    ["rider"] = {
        ["name"] = "Cowboy",
        ["description"] = "Cabalga un beefalo por "..(ach_lists.rider.current/60).." minutos",
        ["info"] = "cabalgo un beefalo por "..(ach_lists.rider.current/60).." minutos",
    },
    ["riderwoby"] = {
        ["name"] = "El gran perro",
        ["description"] = "Cabalga a Woby por "..(ach_lists.riderwoby.current/60).." minutos",
        ["info"] = "cabalgo a Woby por "..(ach_lists.riderwoby.current/60).." minutos",
    },
    ["walkturf"] = {
        ["name"] = "Explorador",
        ["description"] = "Camina a través de "..ach_lists.walkturf.current.." diferentes pisos",
        ["info"] = "caminó "..ach_lists.walkturf.current.." pisos diferentes",
    },
    ["oceanfish"] = {
        ["name"] = "Aquarists",
        ["description"] = "Fish over "..ach_lists.oceanfish.current.." different ocean fish",
        ["info"] = "fished over "..ach_lists.oceanfish.current.." different ocean fish",
    },
    ["complete"] = {
        ["name"] = "Graduación",
        ["description"] = "Completa todos los logros",
        ["info"] = "completó todos los logros ",
    },
    -- # TASK
    ["task1"] = {
        ["name"] = "Seasonal task 1",
        ["description"] = 1,
        ["info"] = "completed Seasonal task 1",
    },
    ["task2"] = {
        ["name"] = "Seasonal task 2",
        ["description"] = 2,
        ["info"] = "completed Seasonal task 2",
    },
    ["task3"] = {
        ["name"] = "Seasonal task 3",
        ["description"] = 3,
        ["info"] = "completed Seasonal task 3",
    },
    ["task4"] = {
        ["name"] = "Seasonal task 4",
        ["description"] = 4,
        ["info"] = "completed Seasonal task 4",
    },
    ["task5"] = {
        ["name"] = "Seasonal task 5",
        ["description"] = 5,
        ["info"] = "completed Seasonal task 5",
    },
    ["task6"] = {
        ["name"] = "Seasonal task 6",
        ["description"] = 6,
        ["info"] = "completed Seasonal task 6",
    },
}

STRINGS.PERKS={
    -- # ATTRIBUTE
    ["hungerup"] = {
        ["name"]="Hambre +",
        ["description"]="Incrementa tu hambre en "..allachiv_coindata["hungerup"],
    },
    ["healthup"] = {
        ["name"]="Salud +",
        ["description"]="Incrementa tu salud en "..allachiv_coindata["healthup"],
    },
    ["sanityup"] = {
        ["name"]="Cordura +",
        ["description"]="Incrementa tu cordura en "..allachiv_coindata["sanityup"],
    },
    ["healthregenup"] = {
        ["name"]="Regeneración Salud +",
        ["description"]="Incrementa tu regeneración de salud en"..allachiv_coindata["healthregenup"].."/s",
    },
    ["hungerrateup"] = {
        ["name"]="Tasa de hambre -",
        ["description"]="Reduce tu tasa de hambre en "..(math.ceil(allachiv_coindata["hungerrateup"]*100)).."%",
    },
    ["sanityregenup"] = {
        ["name"]="Regeneración de cordura +",
        ["description"]="Incrementa tu regeneración de cordura en "..allachiv_coindata["sanityregenup"].."/s",
    },
    ["speedup"] = {
        ["name"]="Velocidad+",
        ["description"]="Incrementa tu velocidad de movimiento en "..(math.ceil(allachiv_coindata["speedup"]*100)).."%",
    },
    ["absorbup"] = {
        ["name"]="Defensa +",
        ["description"]="Incrementa tu defensa en "..(math.ceil(allachiv_coindata["absorbup"]*100)).."%",
    },
    ["damageup"] = {
        ["name"]="Daño +",
        ["description"]="Incrementa tu daño en "..(math.ceil(allachiv_coindata["damageup"]*100)).."%",
    },
    ["planarabsorbup"] = {
        ["name"]="Defensa plana +",
        ["description"]="Incrementa la defensa plana en "..allachiv_coindata["planarabsorbup"],
    },
    ["planardamageup"] = {
        ["name"]="Daño plano +",
        ["description"]="Incrementa el daño plano en "..allachiv_coindata["planardamageup"],
    },
    ["criticalup"] = {
        ["name"]="Golpe critico +",
        ["description"]="Incrementa la chance de duplicar tu daño en "..(math.ceil(allachiv_coindata["criticalup"]*100)).."%",
    },
    ["criticaldmgup"] = {
        ["name"]="Critical Damage +",
        ["description"]="Increase critical damage by "..(math.ceil(allachiv_coindata["criticaldmgup"]*100)).."%",
    },
    ["lifestealup"] = {
        ["name"]="Robo de vida +",
        ["description"]="Incrementa tu robo de vida en "..(math.ceil(allachiv_coindata["lifestealup"]*1000)/10).."% de tu daño",
    },
    ["fireflylightup"] = {
        ["name"]="Luz tenue +",
        ["description"]="Irradia una luz a tu alrededor",
    },
    ["scaleup"] = {
        ["name"]="Escala +",
        ["description"]="Incrementa el tamaño de tu personaje en "..(math.ceil(allachiv_coindata["scaleup"]*100)).."%",
    },
    ["xpmultup"] = {
        ["name"]="XP Multiplier +",
        ["description"]="Increase the XP gained by "..(math.ceil(allachiv_coindata["xpmultup"]*100)).."%",
    },
    ["repairitemup"] = {
        ["name"]="Nano robots +",
        ["description"]="Armaduras, armas y ropa equipada son lentamente reparados",
    },
    ["repairmagiup"] = {
        ["name"]="Archimago +",
        ["description"]="Los objetos mágicos equipados son lentamente reparados",
    },
    ["repairfoodup"] = {
        ["name"]="Frescura +",
        ["description"]="Reduce el índice de deterioro de los ítems en tu inventario",
    },
    ["krampussackup"] = {
        ["name"]="Rastreador de sacos",
        ["description"]="Incrementa la probabilidad del saco de Krampus en "..(math.ceil(allachiv_coindata["krampussackup"]*100)).."%",
    },
    -- # ABILITY
    ["nomoist"] = {
        ["name"]="Impermeable",
        ["description"]="Eres inmune a la humedad de la lluvia",
    },
    ["icemaster"] = {
        ["name"]="Resistencia al frío",
        ["description"]="Eres inmune a la congelación",
    },
    ["firemaster"] = {
        ["name"]="Resistencia al calor",
        ["description"]="Eres inmune al sobrecalentamiento",
    },
    ["fastworker"] = {
        ["name"]="Manos rápidas",
        ["description"]="Recolecta y fabrica rápidamente",
    },
    ["minefaster"] = {
        ["name"]="Martillo neumático",
        ["description"]="Mina las rocas instantáneamente",
    },
    ["chopfaster"] = {
        ["name"]="Motosierra",
        ["description"]="Corta los árboles rápidamente ",
    },
    ["fishfaster"] = {
        ["name"]="Anzuelo",
        ["description"]="Atrapa los peces de agua dulce instantáneamente",
    },
    ["cookfaster"] = {
        ["name"]="Jefe de cocina",
        ["description"]="Las ollas producen instantáneamente",
    },
    ["warlychef"] = {
        ["name"]="Cocinero",
        ["description"]="Ganas la habilidad de usar los implementos de cocina rojos",
    },
    ["trinketowner"] = {
        ["name"]="Recuerdo encantador",
        ["description"]="Puedes equiparte baratijas para ganar habilidades",
    },
    ["strongergrip"] = {
        ["name"]="Agarre fuerte",
        ["description"]="No puedes ser desarmado",
    },
    ["doublehealed"] = {
        ["name"]="Curación rápida",
        ["description"]="Los objetos curativos curan el doble",
    },
    ["doublepick"] = {
        ["name"]="Cosechador",
        ["description"]="Duplica los ítems recogidos",
    },
    ["doubledrop"] = {
        ["name"]="Duende de botín",
        ["description"]="Las criaturas sueltan el doble de objetos al morir",
    },
    ["doubleworkdrop"] = {
        ["name"]="Trabajador eficiente",
        ["description"]="Gain double loot from tree and boulders",
    },
    ["buildcheaper"] = {
        ["name"]="Ahorrador",
        ["description"]="Fabricar ítems requiere la mitad de materiales",
    },
    ["supercritter"] = {
        ["name"]="Super Pet",
        ["description"]="Critter following you will gain additional passives",
    },
    ["blueprintextractor"] = {
        ["name"]="Cartografista humano",
        ["description"]="Puedes de construir papel usado en algunos de sus materiales",
    },
    ["itemmerger"] = {
        ["name"]="Human Smelter",
        ["description"]="Active : Merge inventory items durability",
    },
    ["itemcleaner"] = {
        ["name"]="Human Garbage Disposal",
        ["description"]="Active : Clean up the world to get XP",
    },
    ["sharemap"] = {
        ["name"]="Human Navigator",
        ["description"]="Active : Share map progress to other player",
    },
    -- # EXPERTISE
    ["expertwilson1"] = {
        ["name"]="Devorador lunar",
        ["description"]="Puedes comer lentes lunares para ganar estadísticas permanentes",
    },
    ["expertwilson2"] = {
        ["name"]="Piedras infinitas",
        ["description"]="Las gemas en tu inventario te dan beneficios",
    },
    ["expertwes1"] = {
        ["name"]="Broma de personaje",
        ["description"]="Ganas 100% más experiencia",
    },
    ["expertwes2"] = {
        ["name"]="¿Es una broma?",
        ["description"]="Puedes fabricar nuevos globos",
    },
    ["expertwoodie1"] = {
        ["name"]="Bestias domadas",
        ["description"]="Control sobre las transformaciones",
    },
    ["expertwoodie2"] = {
        ["name"]="Castor humano",
        ["description"]="Puedes comer madera para ganar estadísticas",
    },
    ["expertwoodie3"] = {
        ["name"]="Transformación poderosa ",
        ["description"]="Transformaciones más poderosas ",
    },
    ["expertwinona1"] = {
        ["name"]="Bob el constructor",
        ["description"]="Construye estructuras avanzadas",
    },
    ["expertwinona2"] = {
        ["name"]="Flagbearer",
        ["description"]="Can build Flags banners structure",
    },
    ["expertwebber1"] = {
        ["name"]="Invocador de arañas",
        ["description"]="Invoca arañas al azar usando el sombrero de araña",
    },
    ["expertwebber2"] = {
        ["name"]="Susurrador de pelusa",
        ["description"]="Puedes hacer la casa de Fluffy y volverte amigo de él",
    },
    ["expertwebber3"] = {
        ["name"]="Bendición arácnida",
        ["description"]="Puedes fabricar mascaras especiales",
    },
    ["expertwx1"] = {
        ["name"]="WX-24",
        ["description"]="Incrementa los módulos a 24",
    },
    ["expertwx2"] = {
        ["name"]="WX-99",
        ["description"]="Durabilidad infinita de los circuitos",
    },
    ["expertwx4"] = {
        ["name"]="J4-M5",
        ["description"]=" Puede fabricar J1-M1 mejorados que pueden escanear datos de nuevas criaturas.",
    },
    ["expertwillow3"] = {
        ["name"]="Bendición de Hefestos",
        ["description"]="Fabrica equipo especial",
    },
    ["expertwillow4"] = {
        ["name"]="Espíritu de las brasas",
        ["description"]=" Puede utilizar Ascuas Etéreas para lanzar nuevos hechizos",
    },
    ["expertwathg1"] = {
        ["name"]="Bendición de Zeus",
        ["description"]="Fabrica equipo especial",
    },
    ["expertwathg2"] = {
        ["name"]="Diva de la ópera",
        ["description"]="Fabrica nuevas canciones",
    },
    ["expertwendy1"] = {
        ["name"]="Mezcla inestable",
        ["description"]="Elixires fantasmales más poderosos",
    },
    ["expertwendy2"] = {
        ["name"]="José Valim",
        ["description"]="Fabrica nuevos elixires",
    },
    ["expertwendy3"] = {
        ["name"]="Vinculo fantasmal",
        ["description"]="La urmana gana efectos adicionales",
    },
    ["expertwolf1"] = {
        ["name"]="Giga Chad",
        ["description"]="Es fácil ponerse mamadisimo",
    },
    ["expertwolf2"] = {
        ["name"]="Bendición de Ades",
        ["description"]="Fabricas equipo especial",
    },
    ["expertwalter1"] = {
        ["name"]="El gran Woby ",
        ["description"]="Big Woby por siempre (?)",
    },
    ["expertwalter3"] = {
        ["name"]="Bendición de Hermes",
        ["description"]="Fabrica herramientas especiales",
    },
    ["expertwalter4"] = {
        ["name"]="Proyectil de prodigio",
        ["description"]="Te permite fabricar munición especial",
    },
    ["expertwicker2"] = {
        ["name"]="Libros mágicos tomo I",
        ["description"]="Libros mágicos más poderosos",
    },
    ["expertwicker3"] = {
        ["name"]="Libros mágicos tomo II",
        ["description"]="Puedes fabricar nuevos libros",
    },
    ["expertwaxwell2"] = {
        ["name"]="Gótico",
        ["description"]="Más daño a las sombras y menos daño de ellas, pero …",
    },
    ["expertwaxwell3"] = {
        ["name"]="Bendición de Erebus",
        ["description"]="Fabrica herramientas especiales",
    },
    ["expertwaxwell4"] = {
        ["name"]="Cursed knowledge",
        ["description"]="Can use codex umbra to cast new spells",
    },
    ["expertwarly3"] = {
        ["name"]="Chef preparado",
        ["description"]="Fabrica armas especiales",
    },
    ["expertwarly4"] = {
        ["name"]="Chef culto",
        ["description"]="Te permite fabricar un asador portátil con acceso a nuevas recetas",
    },
    ["expertworm1"] = {
        ["name"]="Bendición de Perséfone",
        ["description"]="Fabrica equipo especial",
    },
    ["expertworm2"] = {
        ["name"]="Mano de popo",
        ["description"]="Puedes fertilizar las plantas con tu mano",
    },
    ["expertwortox1"] = {
        ["name"]="Parpadeo rápido",
        ["description"]="Saltos de alma en el mapa siempre cuestan 5",
    },
    ["expertwortox3"] = {
        ["name"]="Bendición de Hades",
        ["description"]="Fabrica armas especiales",
    },
    ["expertwanda1"] = {
        ["name"]="Tiempo para descansar",
        ["description"]="Puedes fabricar nuevos relojes",
    },
    ["expertwanda2"] = {
        ["name"]="Más tiempo para descansar",
        ["description"]="Relojes de bolsillo más fuertes",
    },
    ["expertwurt1"] = {
        ["name"]="Bendición de Poseidón",
        ["description"]="Puedes fabricar nuevas armas",
    },
    ["expertwurt2"] = {
        ["name"]="Reina tritón",
        ["description"]="Efectos mejorados del rey tritón y ganas un guardaespaldas ",
    },
    ["expertwonk1"] = {
        ["name"]="Pata de mono",
        ["description"]="Wonkey puede cavar y moverse bajo tierra ",
    },
    ["expertwonk2"] = {
        ["name"]="Verdadero poder del Muelle Lunar",
        ["description"]="Ganas poder por cada baratija maldita en el inventario",
    },
    -- # CRAFT
    ["ancientstation"] = {
        ["name"]="Constructor antiguo",
        ["description"]="Puedes fabricar objetos de la estación de psudociencia antigua",
    },
    ["lunarcraft"] = {
        ["name"]="Caballero Lunar",
        ["description"]="Puedes fabricar ítems lunares",
    },
    ["pearlcraft"] = {
        ["name"]="BFF de Perlita",
        ["description"]="Puedes fabricar los objetos de intercambio de Perlita",
    },
    ["rabbitkingcraft"] = {
        ["name"]="Benevolent Mind",
        ["description"]="Able to craft Benevolent Rabbit King items",
    },
    ["carpentercraft"] = {
        ["name"]="Carpentry Expert",
        ["description"]="Able to craft Sawhorse items",
    },
    ["crittercraft"] = {
        ["name"]="Orphanage",
        ["description"]="Able to adopt pets",
    },
    ["madsciencecraft"] = {
        ["name"]="El científico loco",
        ["description"]="Puedes fabricar experimentos locos",
    },
    ["eventcraft"] = {
        ["name"]="¡Celebremos!",
        ["description"]="Puedes fabricar los objetos de cualquier año nuevo",
    },
    ["carnivalcraft"] = {
        ["name"]="¡Festivo!",
        ["description"]="Puedes fabricar los objetos del carnaval",
    },
    ["klaussackbuilder"] = {
        ["name"]="Regalo de navidad",
        ["description"]="Puedes fabricar alijos y cuernos de ciervo",
    },
    ["bossitemcraft"] = {
        ["name"]="Herrero legendario",
        ["description"]="Puedes fabricar el equipo de los jefes",
    },
    ["dencraft"] = {
        ["name"]="Pokeball",
        ["description"]="Puedes fabricar las guaridas y nidos de las criaturas",
    },
    ["clustercraft"] = {
        ["name"]="Cluster Constructor",
        ["description"]="Able to craft cluster of items",
    },
    ["multicraft"] = {
        ["name"]="Duplicraft",
        ["description"]="Able to craft multiple ingredients",
    },
    -- # SINGLE
    ["addstat"] = {
        ["name"]="Inicio fresco",
        ["description"]="Establece el hambre, salud, y cordura al máximo",
    },
    ["reviveall"] = {
        ["name"]="Nigromante",
        ["description"]="Revive a todos los jugadores",
    },
    ["levelup"] = {
        ["name"]="Aventurero experimentado",
        ["description"]="Instantáneamente gana 500 XP",
    },
    ["material"] = {
        ["name"]="Aventurero preparado",
        ["description"]="Obtén recursos básicos y alimentos",
    },
    ["robinegg"] = {
        ["name"]="Impresión de fichaje",
        ["description"]="Obten un huevo de Robin",
    },
    ["killhound"] = {
        ["name"]="¡Largo sabuesos!",
        ["description"]="Mata a todos los sabuesos cercanos",
    },
    ["openrift"] = {
        ["name"]="The Other Dimension",
        ["description"]="Spawn a rift",
    },
    -- # GLOBAL
    ["eternalcage"] = {
        ["name"]="Bendición de Fawkes ",
        ["description"]="Las aves son inmortales en las jaulas",
    },
    ["eternalicebox"] = {
        ["name"]="Crono nevera ",
        ["description"]="La comida en los refrigeradores recupera frescura",
    },
    ["eternalthermal"] = {
        ["name"]="Piedra térmica de lujo",
        ["description"]="Uso ilimitado de las piedras térmicas(casi)",
    },
    ["easyfarm"] = {
        ["name"]="Sobre fertilizado ",
        ["description"]="Los cultivos pueden ser gigantes fácilmente",
    },
    ["easybeef"] = {
        ["name"]="Entrenador de Beefalos",
        ["description"]="Es más fácil domesticar beefalos",
    },
    ["icyweed"] = {
        ["name"]="Brisa gélida",
        ["description"]="Posibilidad de generar hierbas rodantes congeladas en invierno al cortar árboles",
    },
    ["bosshunting"] = {
        ["name"]="Reino de gigantes",
        ["description"]="Las pilas de tierra sospechosas te llevan a nuevos jefes",
    },
    ["stackinfinite"] = {
        ["name"]="Infinite Stack",
        ["description"]="Stackable item can Stack infinitely",
    },
    ["insightinfinite"] = {
        ["name"]="Infinite Insight",
        ["description"]="All Players have 99 Insight Points",
    },
    ["bosshp"] = {
        ["name"]="Mas gigante",
        ["description"]="La vida de los jefes escala con los días sobrevividos ",
    },
    ["bossdmg"] = {
        ["name"]="Más fuerte",
        ["description"]="El daño de los jefes escala con los días sobrevividos",
    },
    ["mermbuff"] = {
        ["name"]="Ascenso de tritones",
        ["description"]="La vida y el daño de los tritones aumenta con los días sobrevividos ",
    },
    ["spiderbuff"] = {
        ["name"]="Infestación arácnida",
        ["description"]="La vida y daño de las arañas aumenta con los días sobrevividos ",
    },
    ["riftcontroller"] = {
        ["name"]="Rift Manager",
        ["description"]="World behave like a there are rifts open",
    },
}

STRINGS.UI.CRAFTING_FILTERS.REWARD = "Recompensas"
STRINGS.CHEAT_ACTIVATED = "TRUCOS ACTIVADOS! ganaste 9999 puntos"
STRINGS.CHARACTERS.GENERIC.NOT_BLESSED = "No tengo la bendición para usar esto"
-- KLAUS_SACK
STRINGS.RECIPE_DESC.KLAUS_SACK = "Contiene una cuarta dimensión"
STRINGS.RECIPE_DESC.DEER_ANTLER1 = "El cuerno de un ciervo sin ojos "
-- DENCRAFT
STRINGS.RECIPE_DESC.RABBITHOLE = "Agujero de conejo"
STRINGS.RECIPE_DESC.TALLBIRDNEST = "Nido de pájaro alto"
STRINGS.RECIPE_DESC.HOUNDMOUND = "Monóculo de sabueso"
STRINGS.RECIPE_DESC.MOLEHILL = "Madriguera"
STRINGS.RECIPE_DESC.CATCOONDEN = "Tocón hueco"
STRINGS.RECIPE_DESC.MONKEYBARREL = "Cabeza tiki de espeleomono"
STRINGS.RECIPE_DESC.SLURTLEHOLE = "Montículo de babortuga"
STRINGS.RECIPE_DESC.WALRUS_CAMP = "Campamento de morsas"
STRINGS.RECIPE_DESC.WASPHIVE = "Colmena de abejas asesinas"
STRINGS.RECIPE_DESC.OCEANVINE_COCOON = "Nido de zancudas de mar"
STRINGS.RECIPE_DESC.SPIDERHOLE = "Arañagmita"
STRINGS.RECIPE_DESC.MOONSPIDERDEN = "Agujero de araña reventada"
-- CLUSTERCRAFT
STRINGS.NAMES.BERRYBUSH_CLUSTER_CZ = STRINGS.NAMES.BERRYBUSH .. " 9×"
STRINGS.RECIPE_DESC.BERRYBUSH_CLUSTER_CZ = STRINGS.NAMES.BERRYBUSH .. " Cluster"
STRINGS.NAMES.BERRYBUSH2_CLUSTER_CZ = STRINGS.NAMES.BERRYBUSH2 .. " 9×"
STRINGS.RECIPE_DESC.BERRYBUSH2_CLUSTER_CZ = STRINGS.NAMES.BERRYBUSH2 .. " Cluster"
STRINGS.NAMES.BERRYBUSH_JUICY_CLUSTER_CZ = STRINGS.NAMES.BERRYBUSH_JUICY .. " 9×"
STRINGS.RECIPE_DESC.BERRYBUSH_JUICY_CLUSTER_CZ = STRINGS.NAMES.BERRYBUSH_JUICY .. " Cluster"
STRINGS.NAMES.SAPLING_CLUSTER_CZ = STRINGS.NAMES.SAPLING .. " 9×"
STRINGS.RECIPE_DESC.SAPLING_CLUSTER_CZ = STRINGS.NAMES.SAPLING .. " Cluster"
STRINGS.NAMES.SAPLING_MOON_CLUSTER_CZ = "Moon " .. STRINGS.NAMES.SAPLING .. " 9×"
STRINGS.RECIPE_DESC.SAPLING_MOON_CLUSTER_CZ = "Moon " .. STRINGS.NAMES.SAPLING .. " Cluster"
STRINGS.NAMES.MARSH_BUSH_CLUSTER_CZ = STRINGS.NAMES.MARSH_BUSH .. " 9×"
STRINGS.RECIPE_DESC.MARSH_BUSH_CLUSTER_CZ = STRINGS.NAMES.MARSH_BUSH .. " Cluster"
STRINGS.NAMES.GRASS_CLUSTER_CZ = STRINGS.NAMES.GRASS .. " 9×"
STRINGS.RECIPE_DESC.GRASS_CLUSTER_CZ = STRINGS.NAMES.GRASS .. " Cluster"
STRINGS.NAMES.MONKEYTAIL_CLUSTER_CZ = STRINGS.NAMES.MONKEYTAIL .. " 9×"
STRINGS.RECIPE_DESC.MONKEYTAIL_CLUSTER_CZ = STRINGS.NAMES.MONKEYTAIL .. " Cluster"
STRINGS.NAMES.ROCK_AVOCADO_BUSH_CLUSTER_CZ = STRINGS.NAMES.ROCK_AVOCADO_BUSH .. " 9×"
STRINGS.RECIPE_DESC.ROCK_AVOCADO_BUSH_CLUSTER_CZ = STRINGS.NAMES.ROCK_AVOCADO_BUSH .. " Cluster"
STRINGS.NAMES.BANANABUSH_CLUSTER_CZ = STRINGS.NAMES.BANANABUSH .. " 9×"
STRINGS.RECIPE_DESC.BANANABUSH_CLUSTER_CZ = STRINGS.NAMES.BANANABUSH .. " Cluster"
STRINGS.NAMES.BUTTERFLY_CLUSTER_CZ = STRINGS.NAMES.BUTTERFLY .. " 9×"
STRINGS.RECIPE_DESC.BUTTERFLY_CLUSTER_CZ = STRINGS.NAMES.BUTTERFLY .. " Cluster"
STRINGS.NAMES.MOONBUTTERFLY_CLUSTER_CZ = STRINGS.NAMES.MOONBUTTERFLY .. " 9×"
STRINGS.RECIPE_DESC.MOONBUTTERFLY_CLUSTER_CZ = STRINGS.NAMES.MOONBUTTERFLY .. " Cluster"
STRINGS.NAMES.PINECONE_CLUSTER_CZ = STRINGS.NAMES.PINECONE .. " 9×"
STRINGS.RECIPE_DESC.PINECONE_CLUSTER_CZ = STRINGS.NAMES.PINECONE .. " Cluster"
STRINGS.NAMES.TWIGGY_NUT_CLUSTER_CZ = STRINGS.NAMES.TWIGGY_NUT .. " 9×"
STRINGS.RECIPE_DESC.TWIGGY_NUT_CLUSTER_CZ = STRINGS.NAMES.TWIGGY_NUT .. " Cluster"
STRINGS.NAMES.ACORN_CLUSTER_CZ = STRINGS.NAMES.ACORN .. " 9×"
STRINGS.RECIPE_DESC.ACORN_CLUSTER_CZ = STRINGS.NAMES.ACORN .. " Cluster"
STRINGS.NAMES.MARBLEBEAN_CLUSTER_CZ = STRINGS.NAMES.MARBLEBEAN .. " 9×"
STRINGS.RECIPE_DESC.MARBLEBEAN_CLUSTER_CZ = STRINGS.NAMES.MARBLEBEAN .. " Cluster"
STRINGS.NAMES.LIVINGTREE_ROOT_CLUSTER_CZ = STRINGS.NAMES.LIVINGTREE_ROOT .. " 9×"
STRINGS.RECIPE_DESC.LIVINGTREE_ROOT_CLUSTER_CZ = STRINGS.NAMES.LIVINGTREE_ROOT .. " Cluster"
STRINGS.NAMES.BEEMINE_CLUSTER_CZ = STRINGS.NAMES.BEEMINE .. " 9×"
STRINGS.RECIPE_DESC.BEEMINE_CLUSTER_CZ = STRINGS.NAMES.BEEMINE .. " Cluster"
STRINGS.NAMES.TRAP_BRAMBLE_CLUSTER_CZ = STRINGS.NAMES.TRAP_BRAMBLE .. " 9×"
STRINGS.RECIPE_DESC.TRAP_BRAMBLE_CLUSTER_CZ = STRINGS.NAMES.TRAP_BRAMBLE .. " Cluster"
STRINGS.NAMES.TRAP_TEETH_CLUSTER_CZ = STRINGS.NAMES.TRAP_TEETH .. " 9×"
STRINGS.RECIPE_DESC.TRAP_TEETH_CLUSTER_CZ = STRINGS.NAMES.TRAP_TEETH .. " Cluster"
STRINGS.NAMES.TRAP_STARFISH_CLUSTER_CZ = STRINGS.NAMES.TRAP_STARFISH .. " 9×"
STRINGS.RECIPE_DESC.TRAP_STARFISH_CLUSTER_CZ = STRINGS.NAMES.TRAP_STARFISH .. " Cluster"
STRINGS.NAMES.TRAP_FLYTRAP_CLUSTER_CZ = (STRINGS.NAMES.TRAP_FLYTRAP or "Pakkun") .. " 9×"  -- >>>> pakkun defined below
STRINGS.RECIPE_DESC.TRAP_FLYTRAP_CLUSTER_CZ = (STRINGS.NAMES.TRAP_FLYTRAP or "Pakkun") .. " Cluster"  -- >>>> pakkun defined below
-- WES BALLOONS
STRINGS.NAMES.BALLOON_BEEFALO = "Globo de beefalo "
STRINGS.RECIPE_DESC.BALLOON_BEEFALO = "! ¡Una sorpresa cuando explota!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BEEFALO = "Más pequeño que los de verdad"
STRINGS.NAMES.BALLOON_BUNNYMAN = "Globo de hombre conejo"
STRINGS.RECIPE_DESC.BALLOON_BUNNYMAN = "¡Un ejército puede aparecer!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BUNNYMAN = "¿Debería ocultar la carne?"
STRINGS.NAMES.BALLOON_BUTTERFLY = "Globo de mariposa"
STRINGS.RECIPE_DESC.BALLOON_BUTTERFLY = "Globo perfumado con flores"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BUTTERFLY = "Lastima que no agita sus alas"
STRINGS.NAMES.BALLOON_HOUND = "Globo de sabueso"
STRINGS.RECIPE_DESC.BALLOON_HOUND = "Una pequeña broma no hace daño"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_HOUND = "Por algún motivo ese globo me pone nervioso"
STRINGS.NAMES.BALLOON_MERM = "Globo de tritón"
STRINGS.RECIPE_DESC.BALLOON_MERM = "¿Quizá a alguien le guste?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_MERM = "Para un público muy especial"
STRINGS.NAMES.BALLOON_PIG = "Globo de hombre cerdo"
STRINGS.RECIPE_DESC.BALLOON_PIG = "Un regalo perfecto para el rey"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_PIG = "Es idéntico a los hombres cerdo"
STRINGS.NAMES.BALLOON_TENTACLE = "Globo de tentáculo"
STRINGS.RECIPE_DESC.BALLOON_TENTACLE = "Es un arma un poco corta"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_TENTACLE = "Es un globo pero se ve peligroso"
STRINGS.NAMES.BALLOON_SPIDER = "Globo de araña"
STRINGS.RECIPE_DESC.BALLOON_SPIDER = "Puedo escabullirme entre las telarañas con esto"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_SPIDER = "Parece que no se le pega la telaraña"
-- WEBBER MASKS
STRINGS.NAMES.FLUFFYHOUSE = "Casa de Fluffy"
STRINGS.RECIPE_DESC.FLUFFYHOUSE = "Una pelusa leal."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FLUFFYHOUSE = "Me preguntó ¿Qué se esconde en el interior?"
STRINGS.ACTIONS.CALLFLUFFY = "Llamada a Fluffy"
STRINGS.CHARACTERS.GENERIC.CALLFLUFFYFAIL1 = "Fluffy necesita más tiempo para descansar"
STRINGS.CHARACTERS.GENERIC.CALLFLUFFYFAIL2 = "Fluffy está fuera de la ciudad"
STRINGS.ACTIONS.WEBBERMASKING = "Mascara de dominio"
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.CAST_SPELLBOOK.NO_RECIPE = "Necesito investigar esa especie primero"
STRINGS.NAMES.WEBBERMASK_NORMAL = "Mascara de araña"
STRINGS.RECIPE_DESC.WEBBERMASK_NORMAL = "Mezclarse con la telaraña."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_NORMAL = "¿Es Halloween de nuevo?"
STRINGS.NAMES.WEBBERMASK_WARRIOR = "Mascara araña guerrera"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_WARRIOR = "Esperó esto me dé sentido arácnido."
STRINGS.NAMES.WEBBERMASK_DROPPER = "Mascara del morador colgante profundo"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_DROPPER = "Perfecta para un dulce o truco."
STRINGS.NAMES.WEBBERMASK_HIDER = "Mascara de araña cavernaria"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_HIDER = "Para cubrir caras feas."
STRINGS.NAMES.WEBBERMASK_SPITTER = "Mascara del escupidor"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_SPITTER = "Es la viva imagen de una araña."
STRINGS.NAMES.WEBBERMASK_MOON = "Mascara de araña destrozada"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_MOON = "¡Wow! Es aterradora"
STRINGS.NAMES.WEBBERMASK_HEALER = "Mascara de araña enfermera"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_HEALER = "Esta es muy calmante."
STRINGS.NAMES.WEBBERMASK_WATER = "Mascara de zancona marina"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_WATER = "¡Uh!¿Porque esta empapada?"
STRINGS.NAMES.WEBBERMASK_POISON = "Mascara de araña venenosa"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_POISON = "La cara me pica cuando me pongo esta"
-- WENDY
STRINGS.NAMES.GHOSTLYELIXIR_TEMPERATURE = "Suero termorregulador"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_TEMPERATURE = " Es cálido pero también frío en algunos grados."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_TEMPERATURE = "Como café helado pero caliente."
STRINGS.NAMES.GHOSTLYELIXIR_SLOW = "Brebaje cinético"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_SLOW = " Contienen cargas eléctricas que desaceleran el movimiento."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_SLOW = "Sera útil para perseguir o huir."
STRINGS.NAMES.GHOSTLYELIXIR_CHASNILUNAR = "Calada de luz de luna"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_CHASNILUNAR = "Liquido celestial encantado."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_CHASNILUNAR = "Es para comulgar con el otro mundo"
STRINGS.NAMES.GHOSTLYELIXIR_CHASNISHADOW = "Tónico umbral"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_CHASNISHADOW = "Confronta las sombras que hay en tu interior"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_CHASNISHADOW = "Brillando con la esencia de una obscuridad perpetua."
STRINGS.CHARACTERS.GENERIC.SISTURN_TELE_FAIL = "No puedo hacer eso."
-- WOODIE
STRINGS.CHARACTERS.GENERIC.WOODIE_TRANSFORM_FAIL = "No puedo transformarme."
-- ZEUS BLESSING
STRINGS.NAMES.THUNDER_HAT = "Tiara de Astrape "
STRINGS.RECIPE_DESC.THUNDER_HAT = "Sombrero chispeante"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_HAT = "Poder regalado por los dioses"
STRINGS.NAMES.THUNDER_SPEAR = "Golpe del trueno"
STRINGS.RECIPE_DESC.THUNDER_SPEAR = "Espada chispeante"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_SPEAR = "¿Me pregunto cuántos años tiene este artefacto?"
STRINGS.CHARACTERS.GENERIC.THUNDER_SPEAR_FAIL = "Necesita más cargas eléctricas."
STRINGS.NAMES.THUNDER_ARMOR = "Capa de Thor"
STRINGS.RECIPE_DESC.THUNDER_ARMOR = "Capa chispeante"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_ARMOR = "!Una capa digna de un guerrero!"
-- HEPHAESTUS BLESSING
STRINGS.NAMES.FIRE_HAT = "Sombrero de cabeza de dragón"
STRINGS.RECIPE_DESC.FIRE_HAT = "Carcasa tipo cabeza de dragón de fuego"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_HAT = "¿Quién tiene tanto poder como para matar un dragón?"
STRINGS.NAMES.FIRE_SPEAR = "Espada de Hefestos"
STRINGS.RECIPE_DESC.FIRE_SPEAR = "Una espada forjada con un metal especial"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_SPEAR = "Forjada por Hefestos en persona."
STRINGS.NAMES.FIRE_ARMOR = "Bufanda de Natsu"
STRINGS.RECIPE_DESC.FIRE_ARMOR = "Bufanda caza dragones de fuego"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_ARMOR = "Alguna vez fue usada por el legendario caza dragones de fuego"
STRINGS.NAMES.FIRE_STAFF = "Cetro de meteoritos"
STRINGS.RECIPE_DESC.FIRE_STAFF = "Poderoso cetro de fuego"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_STAFF = "La etiqueta dice: manténgase fuera del alcance de los niños."
STRINGS.CHARACTERS.GENERIC.FIRE_STAFF_FAIL_1 = "Necesita más poder de fuego."
STRINGS.CHARACTERS.GENERIC.FIRE_STAFF_FAIL_2 = "No estoy bendecida por Hefestos."
STRINGS.NAMES.FIRE_ROCK = "Metal de Hefestos"
STRINGS.RECIPE_DESC.FIRE_ROCK = "Precioso metal para poder forjar poderosas armas."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_ROCK = "Es una piedra de fuego."
-- EXPERTWILLOW4
STRINGS.WILLOW_SPELL_REMNANT = "Remanente de fuego"
STRINGS.WILLOW_SPELL_BLINK = "Activar remanente cercano de fuego"
STRINGS.WILLOW_SPELL_TELEPORT = "Activar remanente lejano de fuego"
STRINGS.WILLOW_SPELL_SHIELD = "Guardallamas"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NO_EMBER = "No se encuentra remanente activo"
-- ARES BLESSING
STRINGS.NAMES.MARBLED_SPEAR = "Bate de jamón marmolado"
STRINGS.RECIPE_DESC.MARBLED_SPEAR = "Se necesita comida para hacer armas"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_SPEAR = "Para atacar cosas."
STRINGS.NAMES.MARBLED_ARMOR = "Coraza de Ares"
STRINGS.RECIPE_DESC.MARBLED_ARMOR = "Armadura extra pesada"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_ARMOR = "Una armadura que para elevaciones pesadas..."
STRINGS.NAMES.MARBLED_HAT = "Gladiador de Galea"
STRINGS.RECIPE_DESC.MARBLED_HAT = "Un yelmo para pelear en la Arena de Sangre."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_HAT = "Un yelmo de aspecto feroz"
-- EREBUS BLESSING
STRINGS.NAMES.SHADOW_AXE = "Hacha sombría"
STRINGS.RECIPE_DESC.SHADOW_AXE = "Tala con la mente"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_AXE = "¿Por qué alguien usaría esto? ¡Es aterrador!"
STRINGS.NAMES.SHADOW_PICKAXE = "Pico sombrío"
STRINGS.RECIPE_DESC.SHADOW_PICKAXE = "Para romper la mente."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_PICKAXE = "¿Por qué alguien usaría esto? ¡Es espantoso!"
STRINGS.NAMES.SHADOW_HAMMER = "Martillo sombrío"
STRINGS.RECIPE_DESC.SHADOW_HAMMER = "Destruye la mente."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_HAMMER = " Por qué alguien usaría esto? ¡Es espeluznante!"
STRINGS.NAMES.SHADOW_SHOVEL = "Pala sombría"
STRINGS.RECIPE_DESC.SHADOW_SHOVEL = "Excava tu mente."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_SHOVEL = "¿Por qué alguien usaría esto? ¡Es aterrador!"
STRINGS.NAMES.SHADOW_PITCHFORK = "Horquilla sombría "
STRINGS.RECIPE_DESC.SHADOW_PITCHFORK = "Apuñala la mente."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_PITCHFORK = "¿Por qué alguien usaría esto? ¡Es horrible!"
STRINGS.NAMES.SHADOW_OAR = "Remo sombrío"
STRINGS.RECIPE_DESC.SHADOW_OAR = "Salpica con tu mente."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_OAR = "¿Porque alguien usaría esto? ¡Es horripilante!"
STRINGS.NAMES.SHADOW_SCYTHE = "Guadaña sombría"
STRINGS.RECIPE_DESC.SHADOW_SCYTHE = "Degolla la mente."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_SCYTHE = "¿Por qué alguien usaría esto? ¡Es escalofriante!"
-- EXPERTWAXWELL4
STRINGS.WAXWELL_SPELL_HEAL = "Shadow Wave"
STRINGS.WAXWELL_SPELL_LIGHT = "Shadow Wisp"
STRINGS.WAXWELL_SPELL_INVULNERABILITY = "Shadow Realm"
STRINGS.WAXWELL_SPELL_ACHIEVEMENT = "Shadow Achievement"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NOT_ENOUGH_SANITY = "Im not sane enough to do that"
-- WINONA
STRINGS.NAMES.CHASNI_BASEFAN = "Ventilador giratorio"
STRINGS.RECIPE_DESC.CHASNI_BASEFAN = "Alivia la fiebre del heno y te mantiene seco."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPRINKLER = "Agua ¿Tú piensas que es para?"
STRINGS.NAMES.CHASNI_SPRINKLER = "Aspersor"
STRINGS.RECIPE_DESC.CHASNI_SPRINKLER = "Riega las plantas."
STRINGS.NAMES.CHASNI_CITY_LAMP = "Poste lámpara"
STRINGS.RECIPE_DESC.CHASNI_CITY_LAMP = "No puedo creer que hice esto."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP.GENERIC = "Es simple fuego, no hay ciencia involucrada."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP.ON = "Sin brillo."
STRINGS.NAMES.CHASNI_PUGALISK_TRAPDOOR = "Agujero de pugalisco"
STRINGS.RECIPE_DESC.CHASNI_PUGALISK_TRAPDOOR = "Tele transportador de objetos"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PUGALISK_TRAPDOOR = "Bueno, se ve un poco siniestro"
STRINGS.ROPEMAKER = "Fabrica cuerdas 3000"
STRINGS.NAMES.ROPEMAKER = "Fabrica cuerdas 3000"
STRINGS.RECIPE_DESC.ROPEMAKER = "Maquina fabrica cuerdas para constructores "
STRINGS.BOARDSMAKER = "Fabrica tablones 3000"
STRINGS.NAMES.BOARDSMAKER = "Fabrica tablones 3000"
STRINGS.RECIPE_DESC.BOARDSMAKER = "Maquina fabricadora de tablones para constructores "
STRINGS.CUTSTONEMAKER = "Fabrica piedra cortada 3000"
STRINGS.NAMES.CUTSTONEMAKER = "Fabrica piedra cortada 3000"
STRINGS.RECIPE_DESC.CUTSTONEMAKER = "Fabricador de piedra cortada para constructores "
STRINGS.GEMMAKER = "Fabrica gemas 3000"
STRINGS.NAMES.GEMMAKER = "Fabrica gemas 3000"
STRINGS.RECIPE_DESC.GEMMAKER = "Para constructores el fabrica gemas 3000 "
STRINGS.NAMES.CHASNI_TELEBRELLA = "Telebrella"
STRINGS.NAMES.CHASNI_TELIPAD = "Telipad"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TELIPAD = "Funciona con ciencia."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TELEBRELLA = "Bumber, dispárame lejos de aquí!"
STRINGS.RECIPE_DESC.CHASNI_TELEBRELLA = "Un andador revolucionario"
STRINGS.RECIPE_DESC.CHASNI_TELIPAD = "Una plataforma revolucionaria"
STRINGS.NAMES.CHASNI_THUMPER = "Thumper"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_THUMPER = "Hace todo el trabajo duro por mi."
STRINGS.RECIPE_DESC.CHASNI_THUMPER = "Un cosechador revolucionario"
STRINGS.ACTIONS.CHASNI_SMELT = "Fundir"
STRINGS.NAMES.CHASNI_SMELTER = "Fundición"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SMELTER = "Yo fundí eso!"
STRINGS.RECIPE_DESC.CHASNI_SMELTER = "Para cocinar armas y armaduras"
STRINGS.NAMES.PROPELOMATIC = "Cienciamatico de sal"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PROPELOMATIC = "Sigue adelante!"
STRINGS.RECIPE_DESC.PROPELOMATIC = "Mueve el trasero"
STRINGS.NAMES.CHRONOFLUX = "Artefacto cosmiconfigurador"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHRONOFLUX = "Luce científicamente apocalíptico."
STRINGS.RECIPE_DESC.CHRONOFLUX = "Una forma compleja de relojería."
STRINGS.NAMES.ACCOMPLISHRINE = "Santuario de acoplamiento "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ACCOMPLISHRINE = "Quiero usarlo, y que el mundo sepa que lo he usado."
STRINGS.RECIPE_DESC.ACCOMPLISHRINE = " Un cronómetro para velocistas."
STRINGS.CHARACTERS.GENERIC.ACCOMPLISHRINESUCCESS = "¡Empecemos!"
STRINGS.NAMES.CRAFTERCHEST = "Crafting Chest "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRAFTERCHEST = "This will come in handy when doing handiwork."
STRINGS.RECIPE_DESC.CRAFTERCHEST = "A chest built by a builder, for a builder. (max 1 per shard)"
STRINGS.NAMES.CHASNI_WINONA_BATTERY = "Wireless Battery "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WINONA_BATTERY = "Neat! Now I don’t have to trip over cables."
STRINGS.RECIPE_DESC.CHASNI_WINONA_BATTERY = "A marvel of modern convenience."
STRINGS.NAMES.CHASNI_BANNER_MISS = "Dance Invitation Banner"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BANNER_MISS = "I feel oddly nimble around this."
STRINGS.RECIPE_DESC.CHASNI_BANNER_MISS = "Stay light on your feet!"
STRINGS.NAMES.CHASNI_BANNER_XP = "Community Spirit Banner"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BANNER_XP = "Let's all get better, together."
STRINGS.RECIPE_DESC.CHASNI_BANNER_XP = "Teamwork makes the dream work."
STRINGS.NAMES.CHASNI_BANNER_REPAIR = "Winona's Scrappy Banner"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BANNER_REPAIR = "Scrap’s still got value!"
STRINGS.RECIPE_DESC.CHASNI_BANNER_REPAIR = "Patch it up with good vibes and bolts."
STRINGS.NAMES.CHASNI_BANNER_MOON = "Wagstaff's Mentorship Banner"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BANNER_MOON = "Wagstaff sure knew how to help folks bounce back."
STRINGS.RECIPE_DESC.CHASNI_BANNER_MOON = "A legacy of the brilliant mind."
STRINGS.NAMES.CHASNI_BANNER_SHADOW = "Charlie's Sisterhood Banner"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BANNER_SHADOW = "She’s still pulling the strings, I see."
STRINGS.RECIPE_DESC.CHASNI_BANNER_SHADOW = "A gift from the unseen matron."
-- WALTER
STRINGS.NAMES.CHASNI_MAGNIFYING_GLASS = "Lupa"
STRINGS.RECIPE_DESC.CHASNI_MAGNIFYING_GLASS = "Una fina herramienta para el descubrimiento"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MAGNIFYING_GLASS = "!La ciencia espera!"
STRINGS.ACTIONS.CHASNI_RESEARCH = "Investigación"
STRINGS.CHARACTERS.GENERIC.CHASNI_MAGNIFYING_GLASS_FAIL_1 = "Investigue eso recientemente."
STRINGS.CHARACTERS.GENERIC.CHASNI_MAGNIFYING_GLASS_FAIL_2 = "No puedo investigar eso."
STRINGS.NAMES.WETPAPER = "Wet Papper"
STRINGS.RECIPE_DESC.WETPAPER = "Drenched papyrus"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WETPAPER = "For wiping an error encountered along our research journey."
STRINGS.ACTIONS.CHASNI_WIPE = "Wipe"
STRINGS.NAMES.CAMPINGBAG = "Mochila campista"
STRINGS.RECIPE_DESC.CAMPINGBAG = "Una mochila para acampar."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CAMPINGBAG = "!Nunca tienes suficientes bolsillos!"
STRINGS.NAMES.ADVENTURE_HAT = "Sombrero safari"
STRINGS.RECIPE_DESC.ADVENTURE_HAT = "Un sombrero de aventuras apropiado."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ADVENTURE_HAT = "Un sombrero adecuado para aventurarse y explorar."
STRINGS.NAMES.CHASNI_SLINGSHOT_SPLITSHOT = "Splitshot Slingshot"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOT_SPLITSHOT = "BFS slingshot"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOT_SPLITSHOT = "Peeeeew peeeeew!"
STRINGS.NAMES.CHASNI_SLINGSHOT_GEREMINATE = "Multishot Slingshot"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOT_GEREMINATE = "DFS slingshot."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOT_GEREMINATE = "Pew pew pew pew pew!"
-- AMMO
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_BOMB = "Rondas explosivas"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_BOMB = "¡Este hará boom!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_BOMB = "¡Despegamos!"
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_EGG = "Rondas de eclosión"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_EGG = "Hay un ave dentro"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_EGG = "¿Saldrán del cascarón?"
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_PILLS = "Píldoras"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_PILLS = "Para apoyar a tus amigos en batalla"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_PILLS = "Saben amargas."
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_LUNAR = "Bolitas lunares"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_LUNAR = "Hechas de guijarros luminosos"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_LUNAR = "Unos adoquines pequeños con gran poder lunar."
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_SHADOW = "Bolitas sombrías"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_SHADOW = "Hechas con guijarros de mala muerte"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_SHADOW = "Unos adoquines pequeños con enorme poder de sombra."
-- WX
STRINGS.NAMES.CHASNI_WX78_SCANNER = "Analizador biológico pro"
STRINGS.NAMES.CHASNI_WX78_SCANNER_ITEM = "Analizador biológico profesional"
STRINGS.NAMES.CHASNI_WX78_SCANNER_SUCCEEDED = "Analizador biológico pro"
STRINGS.RECIPE_DESC.CHASNI_WX78_SCANNER_ITEM = "J1M1 OBTENIDO"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.GENERIC = "SU NOMBRE ES JAMES."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.HUNTING = "¡TRAE ESA INFORMACIÓN! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.SCANNING = "PARECE QUE HA ENCONTRADO ALGO."
STRINGS.NAMES.WX78MODULE_CHASNI_SAVE = "CIRCUITOS DE GUARDADO"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SAVE = "¿UN ÁNGEL GUARDIAN PARA OBJETOS INANIMADOS?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SAVE = "TANTA CIENCIA EN UN PEQUEÑO APARATO."
STRINGS.NAMES.WX78MODULE_CHASNI_EXP = "CIRCUITOS DE EXPERIENCIA"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_EXP = "IA MEJORADA PARA OBTENER EXPERIENCIA MAS RAPIDO"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_EXP = "TANTA TECNOLOGIA EN UN PEQUEÑO APARATO."
STRINGS.NAMES.WX78MODULE_CHASNI_ACHIEV = "CIRCUITO ARCHIEVISTA"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_ACHIEV = "DESTINADO PARA ROBOTS DE ALTO RENDIMIENTO"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_ACHIEV = "TANTA CIENCIA EN UN PEQUEÑO APARATO."
STRINGS.NAMES.WX78MODULE_CHASNI_MOON_SOUL = "Circuito gestáltico"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_MOON_SOUL = "SE DICE QUE ESTO TRAE ALMAS DESDE LA LUNA"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_MOON_SOUL = " TANTA TECNOLOGIA EN UN PEQUEÑO APARATO."
STRINGS.NAMES.WX78MODULE_CHASNI_MOON_SPEAR = "Circuito de lanza lunar"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_MOON_SPEAR = "LA LANZA LUNAR SE UNE AL ATAQUE"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_MOON_SPEAR = " TANTA CIENCIA EN UN PEQUEÑO APARATO."
STRINGS.NAMES.WX78MODULE_CHASNI_SHADOW_MONSTER = "Circuito sombrío"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SHADOW_MONSTER = "ALEJA LAS SOMBRAS"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SHADOW_MONSTER = "TANTA CIENCIA EN UN PEQUEÑO APARATO."
STRINGS.NAMES.WX78MODULE_CHASNI_SHADOW_SHIELD = "Circuitos de blindaje obscuro"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SHADOW_SHIELD = "EL BLINDAJE OBSCURO VIENE A PROTEGERME"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SHADOW_SHIELD = " TANTA CIENCIA EN UN PEQUEÑO APARATO."
-- WARLY
STRINGS.NAMES.CHEFHAT = "Toque Blanche"
STRINGS.RECIPE_DESC.CHEFHAT = "Lo que un culinario profesional busca."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHEFHAT = "¿Es ese el sombrero de Gordon?"
STRINGS.NAMES.CHEFPACKRED = "Bolsa roja del chef"
STRINGS.RECIPE_DESC.CHEFPACKRED = "Mantén frescos tus bocadillos."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHEFPACKRED = "Bolsa roja de los chefs, ¡Esa llena de trucos!"
STRINGS.NAMES.FRYINGPAN = "Sartén"
STRINGS.RECIPE_DESC.FRYINGPAN = "Para cocinar delicadezas del chef."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FRYINGPAN = "Huele delicioso en cada movimiento."
STRINGS.NAMES.BENTOBOX = "Bento Box"
STRINGS.RECIPE_DESC.BENTOBOX = "A tidy little lunchbox. How organized!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BENTOBOX = "Who doesn't love a boxed meal?"
STRINGS.ACTIONS.CHASNI_BOX = "Put Inside"
-- FOOD
STRINGS.NAMES.CHASNI_PORTABLEGRILLER_ITEM = "Asador portable"
STRINGS.RECIPE_DESC.CHASNI_PORTABLEGRILLER_ITEM = " Expertos culinarios expertos en diversas cocinas que elaboran auténticas recetas tradicionales."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.GENERIC = "¡Déjenme cocinar!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.DONE = "¡Huele endiabladamente bien! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.COOKING_LONG = "Ese bocadillo tomara un tiempo en terminar."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.COOKING_SHORT = "¡Estará listo en poco tiempo!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.EMPTY = "Apuesto que no hay nada ahí."
STRINGS.NAMES.CHASNI_MOONCAKE = "Bīng Pí Yuè Bǐng"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOONCAKE = " Un postre chino que se degusta durante el Festival de la Luna "
STRINGS.NAMES.CHASNI_BALUT = "Balut"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BALUT = " Embrión de pato hervido filipino "
STRINGS.NAMES.CHASNI_POPCORN = "Palomitas Garret"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POPCORN = " Unas palomitas gourmet de Chicago "
STRINGS.NAMES.CHASNI_BRIGADEIRO = "Brigadeiro"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRIGADEIRO = "Bombones de chocolate especiales de Brasil"
STRINGS.NAMES.CHASNI_TUMPENG = "Tumpeng"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TUMPENG = "Platillo indonesio con forma de cono"
STRINGS.NAMES.CHASNI_KYIVCAKE = "Kievsky"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KYIVCAKE = "Pastelillos ucranianos rellenos de mantequilla"
STRINGS.NAMES.CHASNI_EMPANADAS = "Empanadas"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_EMPANADAS = "Un postre salado latinoamericano"
STRINGS.NAMES.CHASNI_KIMCHI = "Ogórki kiszone"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KIMCHI = "Pepinillos encurtidos polacos"
STRINGS.NAMES.CHASNI_ANZAC = "Galletaz Anzac"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANZAC = "Galletas de avena dulce de Australia y Nueva Zelanda"
STRINGS.NAMES.CHASNI_MOPANE = "Guiso mopane"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOPANE = "Un manjar africano excéntrico"
-- SONG
STRINGS.NAMES.CHASNI_BATTLESONG_INSTANT_RECHARGE = "Stanza Bonanza"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_INSTANT_RECHARGE = "Disfruta de tus herramientas con mas cargas."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_INSTANT_RECHARGE = "Solo puede ser usado por Wigfrid"
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_INSTANT_RECHARGE_BUFF = "\"Consigue toda la fuerza a través de la melodía\""
STRINGS.NAMES.CHASNI_BATTLESONG_INSTANT_STOPMOVE = " Leitmotiv interrumpido "
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_INSTANT_STOPMOVE = "No habrá repeticiones hoy."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_INSTANT_STOPMOVE = "Solo puede ser usado por Wigfrid"
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_INSTANT_STOPMOVE_BUFF = "\"Poesía fuerte y detallada, una audiencia aturdida\""
STRINGS.NAMES.CHASNI_BATTLESONG_CHANNEL_LUNAR = "Serenata Selemene"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_CHANNEL_LUNAR = "Al servicio de Selemene."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_CHANNEL_LUNAR = "Solo puede ser usado por Wigfrid"
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_CHANNEL_LUNAR_BUFF = "\" La luna crece y mi misericordia mengua \""
STRINGS.NAMES.CHASNI_BATTLESONG_CHANNEL_SHADOW = "Requiem de sonetos"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_CHANNEL_SHADOW = "Melodías demoniacas que consumen tu alma"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_CHANNEL_SHADOW = "Solo puede ser usado por Wigfrid"
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_CHANNEL_SHADOW_BUFF = "\"Ozh gluth izh. Arkosh izh-domosh.\""
STRINGS.NAMES.CHASNI_BATTLESONG_SAILOR = "Himnos de pirata"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_SAILOR = "¡Cierren las escotillas!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_SAILOR = "Solo puede ser usado por Wigfrid "
STRINGS.NAMES.CHASNI_BATTLESONG_LIGHTNING = "Sobre afinación energizada"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_LIGHTNING = "¡El coro de una gran opera!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_LIGHTNING = "Solo puede ser usado por Wigfrid "
STRINGS.NAMES.SONGFOLDER = "Carpeta de partituras"
STRINGS.RECIPE_DESC.SONGFOLDER = "Lleno de melodías"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SONGFOLDER = "Puedo escuchar las melodías desde aquí"
-- BOOK
STRINGS.NAMES.CHASNI_BOOK_GATHER = "Automatización 101"
STRINGS.RECIPE_DESC.CHASNI_BOOK_GATHER = " Reduce la labor manual."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_GATHER = "Trabaja inteligente no fuerte."
STRINGS.NAMES.CHASNI_BOOK_TELEPORT = "La chica desaparecida"
STRINGS.RECIPE_DESC.CHASNI_BOOK_TELEPORT = "Hecho de pergaminos de teletransporte unidos"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_TELEPORT = "¿A dónde voy?"
STRINGS.NAMES.CHASNI_BOOK_SHIELD = "Programación competitiva 3"
STRINGS.RECIPE_DESC.CHASNI_BOOK_SHIELD = "La leyenda dice que el libro nos protegerá de los monstruos."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_SHIELD = "Me siento a salvó"
STRINGS.NAMES.CHASNI_BOOK_SHADOW = "Darkhold"
STRINGS.RECIPE_DESC.CHASNI_BOOK_SHADOW = " Donde el conocimiento se encuentra con la condenación …"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_SHADOW = " Un tomo maldito, que promete poder a un precio peligroso."
STRINGS.NAMES.CHASNI_BOOK_LUNAR = "Libro de los Vishanti"
STRINGS.RECIPE_DESC.CHASNI_BOOK_LUNAR = "Sabiduría y protección entrelazados."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_LUNAR = "Un faro de luz contra la obscuridad"
STRINGS.NAMES.BOOKPACK = "Mochila para libros"
STRINGS.RECIPE_DESC.BOOKPACK = "Una bibliotecaria debe tenerlo."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BOOKPACK = "Llena de conocimiento"
-- WATCHES
STRINGS.NAMES.WATCHCASE = "Caja para relojes"
STRINGS.RECIPE_DESC.WATCHCASE = "Un contenedor para relojes"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATCHCASE = "Mantiene los relojes antiguos a salvo"
STRINGS.NAMES.CHASNI_POCKETWATCH_BLOOM = "Reloj floreciente"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_BLOOM = "Como en primavera."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_BLOOM_FAIL = "Solo puede usarlo Wanda "
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_BLOOM_FAIL = "!Aún no es momento!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM.GENERIC = "A puesto que hay mucha ciencia interesante dentro "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM.RECHARGING = "!Aún no es el momento! "
STRINGS.NAMES.CHASNI_POCKETWATCH_BURNT = "Reloj de brasas"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_BURNT = "Practico en verano."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_BURNT_FAIL = "Solo puede ser usado por Wanda "
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_BURNT_FAIL = "!Aún no es el momento! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT.GENERIC = "A puesto que hay mucha ciencia interesante dentro "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT.RECHARGING = "!Aún no es el momento! "
STRINGS.NAMES.CHASNI_POCKETWATCH_CORRUPT = "Reloj corrupto"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_CORRUPT = "No te metas con la continuidad temporal"
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_CORRUPT_FAIL = "Solo puede ser usado por Wanda "
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_CORRUPT_FAIL = " ¡Aún no es el momento!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT.GENERIC = "Apuesto a que hay mucha ciencia interesante dentro "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT.RECHARGING = "!Aún no es el momento! "
STRINGS.NAMES.CHASNI_POCKETWATCH_DECONSTRUCT = "Reloj desensamblador"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_DECONSTRUCT = "Desmontar cosas"
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_DECONSTRUCT_FAIL = "Solo puede ser usado por Wanda "
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_DECONSTRUCT_FAIL = "!Aún no es el momento! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT.GENERIC = "Apuesto que hay mucha ciencia interesante dentro "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT.RECHARGING = "!Aún no es el momento!  "
STRINGS.NAMES.CHASNI_POCKETWATCH_REPAIR = "Reloj anti fugas "
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_REPAIR = "Nunca es buen momento para ahogarse"
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_REPAIR_FAIL = "Solo puede ser usado por Wanda "
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_REPAIR_FAIL = "!Aún no es el momento! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR.GENERIC = "Apuesto a que hay mucha ciencia interesante dentro "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR.RECHARGING = "!Aún no es el momento!  "
STRINGS.NAMES.CHASNI_POCKETWATCH_REFRESHER = "Reloj refrescante"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_REFRESHER = " Si esperar no es lo tuyo."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_REFRESHER_FAIL = "Solo puede ser usado por Wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_REFRESHER_FAIL = "¡Aún no es hora!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REFRESHER = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REFRESHER.GENERIC = " Apuesto a que hay mucha ciencia interesante dentro"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REFRESHER.RECHARGING = "¡Aún no es el momento! "
STRINGS.NAMES.CHASNI_POCKETWATCH_MULTIVERSE = "Reloj multiversal"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_MULTIVERSE = "Infinitas posibilidades en infinitas líneas de tiempo."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_MULTIVERSE_FAIL = "Solo puede ser usado por Wanda "
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_MULTIVERSE_FAIL = "¡Aún no es hora!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_MULTIVERSE = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_MULTIVERSE.GENERIC = " Apuesto a que hay mucha ciencia interesante dentro"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_MULTIVERSE.RECHARGING = "¡Aún no es hora!"
-- PERSEPHONE BLESSING 
STRINGS.NAMES.NATURE_HAT = "Corona forestal"
STRINGS.RECIPE_DESC.NATURE_HAT = "Un símbolo del guardián del bosque"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NATURE_HAT = "Se siente natural"
STRINGS.NAMES.NATURE_STAFF = "Varita de fotosíntesis"
STRINGS.RECIPE_DESC.NATURE_STAFF = "Varita de rejuvenecimiento y crecimiento"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NATURE_STAFF = "Usada para invocar a los caprichosos espíritus del bosque"
STRINGS.CHARACTERS.GENERIC.NATURE_STAFF_FAIL_1 = "No estoy bendecido por Perséfone"
STRINGS.NAMES.WORMWOOD_SALVE = "Pegote de Wormwood "
STRINGS.RECIPE_DESC.WORMWOOD_SALVE = "¿De qué parte de mi cuerpo viene esto?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WORMWOOD_SALVE = "Vete y hueles mal"
STRINGS.NAMES.BRAMBLETOWER = "Torre de zarzas"
STRINGS.RECIPE_DESC.BRAMBLETOWER = " Un gran árbol protector"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BRAMBLETOWER = "Nunca se sabe a ciencia cierta quien podría necesitar protección"
STRINGS.NAMES.BRAMBLECHEST = "Cofre de zarzas"
STRINGS.RECIPE_DESC.BRAMBLECHEST = "Cofre construido con un sistema antirrobo "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BRAMBLECHEST = "Almacenamiento bien protegido"
-- HADES BLESSING
STRINGS.NAMES.HELL_HAT = "Yelmo del inframundo"
STRINGS.RECIPE_DESC.HELL_HAT = "Un yelmo salido del infierno."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_HAT = "El poderoso casco de los muertos"
STRINGS.NAMES.HELL_ARMOR = "Túnica diabólica"
STRINGS.RECIPE_DESC.HELL_ARMOR = "Forjado en las profundidades de los confines inferiores"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_ARMOR = "Una inalterable túnica que se alimenta de la lucha para dar poder a su portador"
STRINGS.NAMES.HELL_STAFF = "Cetro del ojo de Sauron"
STRINGS.RECIPE_DESC.HELL_STAFF = "Un símbolo del señor obscuro"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_STAFF = "!No mires hacia el ojo!"
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_1 = "Necesito más poder demoniaco."
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_2 = "No estoy bendecido por Hades."
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_3 = "No veo un enemigo digno."
-- POSEIDON BLESSING
STRINGS.NAMES.WATER_HAT = "Corona del mar"
STRINGS.RECIPE_DESC.WATER_HAT = "Hecha de cosas marinas"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_HAT = "Que sombrero tan peligroso"
STRINGS.NAMES.WATER_SPEAR = "Tridente de Neptuno"
STRINGS.RECIPE_DESC.WATER_SPEAR = "Salpica algo de agua del mar"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_SPEAR = "¿A quién perteneció este artefacto?"
-- WONKEY
STRINGS.NAMES.WONKEY_BURROW = ""
-- NEW MOBS
STRINGS.NAMES.MERMPROTECTOR = "Tritón guardaespaldas"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MERMPROTECTOR = "Será mejor que no intentes nada sospechoso."
STRINGS.NAMES.CHASNI_FLUFFY = "Fluffy"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FLUFFY = "¡La telaraña que teje es tan suave como una nube!"
STRINGS.NAMES.DEER_ORANGE = "Ciervo gema naranja"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_ORANGE = "!Está siendo controlado por esa bestia!"
STRINGS.NAMES.DEER_YELLOW = "Ciervo gema amarilla"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_YELLOW = "¡Está siendo controlado por esa bestia!"
STRINGS.NAMES.DEER_GREEN = "Ciervo gema verde"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_GREEN = "¡Está siendo controlado por esa bestia!"
STRINGS.NAMES.DEER_PURPLE = "Ciervo de gema morada"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_PURPLE = "¡Está siendo controlado por esa bestia!"
STRINGS.NAMES.CHASNI_KLAUS_SACK = "Alijo encantado"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUS_SACK = " ¿Qué oscuros tesoros se esconden en su interior?"
STRINGS.NAMES.CHASNI_KLAUSSACKKEY = "Asta de ciervo dorada"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUSSACKKEY = "¿Qué maravillas revelara?"
STRINGS.NAMES.CHASNI_KLAUS = "Klaus Dorado"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUS = "¿Qué demonios es esa cosa?"
STRINGS.NAMES.CHASNI_ANCIENTHERALD = "Antigua plaga de tinta"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENTHERALD = "Finalidad metafísica."
STRINGS.NAMES.CHASNI_ANCIENTHERALD_LAVAPOOL = "Piscina de lava"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENTHERALD_LAVAPOOL = " Un poco picante para mi gusto."
STRINGS.NAMES.CHASNI_SEALNADO = "Focarnado"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEALNADO = " Pensé que era extrañamente ventoso por aquí."
STRINGS.NAMES.CHASNI_SEAL = "Foca"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEAL = "Aww."
STRINGS.NAMES.CHASNI_ANCIENT_HULK = "Hulk de hierro"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENT_HULK = "Me arrepentiré de causar esto."
STRINGS.NAMES.CHASNI_HULK_ASSEMBLY = "????"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_ASSEMBLY = "Bueno, es genial."
STRINGS.NAMES.CHASNI_HULK_SPIDER = "Costillas del Hulk"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_SPIDER = "¿Qué es esa cosa?"
STRINGS.NAMES.CHASNI_HULK_CLAW = "Brazo del Hulk"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_CLAW = "Es una técnica inusual."
STRINGS.NAMES.CHASNI_HULK_LEG = "Pierna del Hulk"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_LEG = "¿Eso es una pierna?"
STRINGS.NAMES.CHASNI_HULK_HEAD = "Cabeza del Hulk"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_HEAD = "No me decido si es futurista o antiguo"
STRINGS.NAMES.CHASNI_BASALT = "Basalt Eruption"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BASALT = "A rock infused with other rocks."
STRINGS.NAMES.CRABQUEEN = "Crab Queen"
STRINGS.NAMES.CHASNI_FIRECRABKING_CLAW = "Fire Claw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FIRECRABKING_CLAW = "Let's freeze it."
STRINGS.NAMES.CHASNI_WATERCRABKING_CLAW = "Water Claw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERCRABKING_CLAW = "It seems vulnerable to electric damage."
STRINGS.NAMES.CHASNI_ICECRABKING_CLAW = "Ice Claw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ICECRABKING_CLAW = "Let's burn it."
STRINGS.NAMES.CHASNI_ELECTRICCRABKING_CLAW = "Electric Claw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ELECTRICCRABKING_CLAW = "Drenching it might cause a short circuit."
STRINGS.NAMES.CHASNI_SHADOWCRABKING_CLAW = "Shadow Claw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SHADOWCRABKING_CLAW = "Only the insane people can defeat it."
STRINGS.NAMES.CHASNI_LUNARCRABKING_CLAW = "Lunar Claw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_LUNARCRABKING_CLAW = "I must maintain my sanity to defeat it."

STRINGS.NAMES.GRONEHOG_SNOW = "Snow Gronehog"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GRONEHOG_SNOW = "Its little body covered in snow."
STRINGS.NAMES.GRONEHOG_SAND = "Sand Gronehog"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GRONEHOG_SAND = "Its little body covered in sand."
STRINGS.NAMES.CHASNI_PLASMABLOB = "Zapperpillar"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PLASMABLOB = "Creature with full energy charge."

STRINGS.NAMES.CHASNI_WARGFANT = "Huarfante"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT = "¿Eso es un Huargo o un Koalefante?"
STRINGS.NAMES.CHASNI_SNAPDRAGON = "Dragón chasqueante"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON = "Un hibrido entre planta y dragón"
STRINGS.NAMES.CHASNI_SLIP = "Slip"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIP = "¡Mira eso! ¡Es el demonio de mis parálisis de sueño!."
STRINGS.NAMES.CHASNI_SLIPSTOR = "Slipstor"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIPSTOR = "Un pequeño demonio de la parálisis de sueño"
STRINGS.NAMES.CHASNI_BRRRD_SUMMER = "Ave Veraniega"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRRRD_SUMMER = "Aves de sangre caliente"
STRINGS.NAMES.CHASNI_BRRRD_WINTER = "Ave Invernal"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRRRD_WINTER = "Aves de sangre fría."
STRINGS.NAMES.CHASNI_BLACKFLY = "Mosca negra gigante"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BLACKFLY = "¡Esa es una mosca gigante!"
STRINGS.NAMES.CHASNI_FROG_POISON = "Rana venenosa"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FROG_POISON = "¿El grazno?"
STRINGS.NAMES.CHASNI_MOSQUITO_POISON = "Mosquito venenoso"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOSQUITO_POISON = "Pequeño e irritante chupa sangre."
STRINGS.NAMES.CHASNI_SPIDER_POISON = "Araña venenosa"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPIDER_POISON = "Odio las arañas"
STRINGS.NAMES.CHASNI_GIANTGRUB = "Larva gigante"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GIANTGRUB = "¡No voy a ninguna parte que este cerca de eso!"
STRINGS.NAMES.CHASNI_WEEVOLE = "Gorgojo"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WEEVOLE = "¡Que!"
STRINGS.NAMES.CHASNI_SPIDERMONKEY = "Arañarilla"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPIDERMONKEY = "¡Esa cosa es bastante grande!"
STRINGS.NAMES.CHASNI_CROCODOG = "Crocodogo"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CROCODOG = "Prefiero mantenerme alejado de los negocios de esa cosa."
STRINGS.NAMES.CHASNI_WATERCROCODOG = "Crocodogo azul"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERCROCODOG = "Huele como perro mojado."
STRINGS.NAMES.CHASNI_POISONCROCODOG = "Crocodogo amarillo"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POISONCROCODOG = "¿Qué veneno corre por tus venas?"
STRINGS.NAMES.CHASNI_PANGOLDEN = "Pandoradin"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PANGOLDEN = "Le gustan los alimentos ricos."
STRINGS.NAMES.CHASNI_ADULTFLYTRAP = "Atrapamoscas"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ADULTFLYTRAP = " La ciencia no podría haber hecho esto."
STRINGS.NAMES.CHASNI_GRABBINGVINE = "Vid colgante"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRABBINGVINE = "Siempre colgando alrededor."
STRINGS.NAMES.CHASNI_TREEGUARD = "Palma guardián"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TREEGUARD = "¡Alguien deme una mano con esta palma!"
STRINGS.NAMES.CHASNI_HIPPOPOTAMOOSE = "Hipopóalce"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPOPOTAMOOSE = "Astas largas y puntiagudas."
STRINGS.NAMES.CHASNI_WATERBISHOP = "Floaty Boaty Bishop"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERBISHOP = "Electricity and water? That's not a good mix!"
STRINGS.NAMES.CHASNI_MANDRAKEMAN = "Mandrágora anciana"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MANDRAKEMAN = "¡Grande y gritona!"
STRINGS.MANDRAKEMAN_BATTLECRY = {
    "¡PUDRIRSE!",
    "¡SUCIO!",
    "¡COMPOSTA!",
    "MOHO",
}
STRINGS.MANDRAKEMAN_MANDRAKE_BATTLECRY = {
    "¡LADRÓN!",
    "¡LADRÓN!",
    "¡SINVREGÜENZA!",
    "¡TRAMPOSO!",
}
STRINGS.MANDRAKEMAN_GIVEUP = {
    "¿QUÉ HACE?",
    "CANSADO",
    "DORMIDO",
    "DESGASTADO",
}
-- NEW ITEM
STRINGS.NAMES.DIRTPILE_BOSS = "Pila de jefes sospechosa"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DIRTPILE_BOSS = "¿Es solo un montón de suciedad?"
STRINGS.NAMES.ANIMAL_TRACK_BOSS = "Pista del jefe"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ANIMAL_TRACK_BOSS = "Huellas dejadas por comida, quiero decir, un animal."
STRINGS.NAMES.JELLYBEAN_YELLOW = "Gomitas amarillas"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_YELLOW = "Una parte de gelatina amarilla, una parte de haba amarilla"
STRINGS.NAMES.JELLYBEAN_GREEN = "Gomitas verdes"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_GREEN = " Una parte de gelatina verde, una parte de haba verde"
STRINGS.NAMES.JELLYBEAN_RED = "Gomitas rojas"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_RED = " Una parte de gelatina roja, una parte de haba roja"
STRINGS.NAMES.JELLYBEAN_WHITE = "White Jelly Bean"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_WHITE = "One part white jelly, one part white bean."
STRINGS.NAMES.CHASNI_DUNGPILE = "Estercolero"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_DUNGPILE = "¡Ese es un mojón gigante !"
STRINGS.CHASNI_DUNGPILE = {
    SPAWN = "¡Oh no! El pájaro acaba de hacer una poo-lución",
    DESTORY = {
        DONE = "¡Puaj, creo que era la última!",
        NOTDONE1 = "Solo un estiércol más, ",
        NOTDONE2 = " más por hacer", -- should have number of poop ( exp : 1 poop gone, 2 more to go )
    }
}
STRINGS.NAMES.POISON_GLAND = "Glándula venenosa"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POISON_GLAND = "Se puede usar para preparar un antidoto"
STRINGS.NAMES.POISON_ANTIDOTE = "Antídoto"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POISON_ANTIDOTE = "Un ungüento mágico que puede curar cualquier mortífero veneno."
STRINGS.NAMES.CHASNI_MUTATOR_POISON = "Galleta mutadora venenosa"
STRINGS.RECIPE_DESC.CHASNI_MUTATOR_POISON = "¡Garantiza un sabor a muerte!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MUTATOR_POISON = "¿Quién quiere una galleta??"
STRINGS.NAMES.CHASNI_RO_BIN = "Ro Bin"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_RO_BIN = "Pájaro de carga."
STRINGS.NAMES.CHASNI_ROBIN_STONE = "Ro Bin molleja de piedra"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ROBIN_STONE = "¿Cómo es posible?"
STRINGS.NAMES.CHASNI_ROBIN_EGG = "Huevo de piedra"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ROBIN_EGG = "Quizás debería incubar esto."
STRINGS.NAMES.CHASNI_ICYWEED = "Hierba rodante helada"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ICYWEED = "Una hierba rodante congelada."

-- NEW RoG item
STRINGS.NAMES.CHASNI_COCOONTREE = "Árbol capullo"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_COCOONTREE = "Prefiero los árboles que producen fruta."
STRINGS.NAMES.CHASNI_COCOONTREESEED = "Semilla de árbol de capullo"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_COCOONTREESEED = "Es una semilla anómala."

STRINGS.NAMES.CHASNI_SNAPDRAGON_PETAL = "Pétalo rosa"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON_PETAL = "Posee una fragancia seductora."
STRINGS.NAMES.CHASNI_SNAPDRAGON_SEED = "Semilla de dragón chasqueador"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON_SEED = "Debería plantarla."
STRINGS.NAMES.CHASNI_SNAPDRAGON_FLOWER = "Flor de dragón chasqueador"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON_FLOWER = "Está llena de néctar."
STRINGS.NAMES.UPGRADED_FARMPLOT = "Granja encantada"
STRINGS.RECIPE_DESC.UPGRADED_FARMPLOT = "Semillas crecen mágicamente"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_FARMPLOT = "¡Vamos plantas, vamos!"
STRINGS.NAMES.MEDICALKIT = "Medi-Kit"
STRINGS.RECIPE_DESC.MEDICALKIT = "Instrumentos médicos para primeros auxilios."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MEDICALKIT = "Contiene una colección de equipo para salvar vidas "
STRINGS.NAMES.CHASNI_REPAIRKIT = "Tool Box"
STRINGS.RECIPE_DESC.CHASNI_REPAIRKIT = "Essential set of tools."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_REPAIRKIT = "This is handy."

STRINGS.NAMES.CHASNI_WARGFANT_FUR = "Piel de Wargfante"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT_FUR = "Transmite una sensación de premonición."
STRINGS.NAMES.CHASNI_WARGFANT_TOOTH = "Colmillo gigante de sabueso"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT_TOOTH = "¡Es perforante!"
STRINGS.NAMES.UPGRADED_BATBAT = "Murciélabate maldito"
STRINGS.RECIPE_DESC.UPGRADED_BATBAT = "Un bate de murciélago poderoso"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BATBAT = "Interesante esta arma parece tener vida."
STRINGS.NAMES.ROTTENPACK = "Rottenpack"
STRINGS.RECIPE_DESC.ROTTENPACK = "Infused with dark energies."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ROTTENPACK = "Looks like something you'd find in a garbage heap."

STRINGS.NAMES.CHASNI_GRUB_JAW = "Mandíbula trituradora"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRUB_JAW = "Mas filosa que una navaja."
STRINGS.NAMES.CHASNI_GRUB_SKULL = "Cráneo de gusano"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRUB_SKULL = "Duro como un escudo."
STRINGS.NAMES.UPGRADED_SHOVEL = "Palagusano"
STRINGS.RECIPE_DESC.UPGRADED_SHOVEL = "Una pala muy poderosa"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_SHOVEL = "Hay mucho que hacer bajo tierra."
STRINGS.NAMES.UPGRADED_SHOVEL_GROUND = "Sumidero temporal"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_SHOVEL_GROUND = "A puesto que hay muchas cosas que descubrir halla abajo."
STRINGS.NAMES.UPGRADED_MINERHAT = "Casco de minero actualizado"
STRINGS.RECIPE_DESC.UPGRADED_MINERHAT = "Un casco de minero poderoso"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_MINERHAT = "Manos libres para alegrarte el día."

STRINGS.NAMES.CHASNI_EXORT_FEATHER = "Pluma de Exort"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_EXORT_FEATHER = "¡Exort Tri-Solar!"
STRINGS.NAMES.CHASNI_QUAS_FEATHER = "Pluma de Quas"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_QUAS_FEATHER = "¡Quas Frigoris!"
STRINGS.NAMES.UPGRADED_AMULET = "Amuleto Exort"
STRINGS.RECIPE_DESC.UPGRADED_AMULET = "Frisón prolongado de Sadron."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_AMULET = "Me siento tostado."
STRINGS.NAMES.UPGRADED_BLUEAMULET = "Amuleto de Quas"
STRINGS.RECIPE_DESC.UPGRADED_BLUEAMULET = " El encantamiento de incineración de Harlek."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BLUEAMULET = "Me siento congelado."
STRINGS.NAMES.VOLCANIC_HAT = "Volcano hat"
STRINGS.RECIPE_DESC.VOLCANIC_HAT = "As hot as fire."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.VOLCANIC_HAT = "This boils my head."
STRINGS.NAMES.ARCTIC_HAT = "Iceberg Circlet"
STRINGS.RECIPE_DESC.ARCTIC_HAT = "As cold as ice."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ARCTIC_HAT = "Keeping my head cool."
STRINGS.NAMES.UPGRADED_FEATHERHAT = "Deluxe Feather Hat"
STRINGS.RECIPE_DESC.UPGRADED_FEATHERHAT = "A gown for your head."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_FEATHERHAT = "I AM THE LEADER OF THE BIRDS!"
STRINGS.NAMES.POOFAN = "Foo~"
STRINGS.RECIPE_DESC.POOFAN = "Clean the poolution."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POOFAN = "Let's clean the world."
STRINGS.CHARACTERS.GENERIC.POOFAN_NO_DUNGPILE = "The world is free from poolution."

STRINGS.NAMES.CHASNI_PANGOLDEN_SCALE = "Escama dorada"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PANGOLDEN_SCALE = "¡Soy rico!"
STRINGS.NAMES.ARMORGOLD = "Cota de escamas doradas"
STRINGS.RECIPE_DESC.ARMORGOLD = "Armadura con temple dorado"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ARMORGOLD = "¡Cota dorada!"
STRINGS.NAMES.UPGRADED_FENCEROTATOR = " Espada de esgrima dorada "
STRINGS.RECIPE_DESC.UPGRADED_FENCEROTATOR = "Una espada, usada para esgrima."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_FENCEROTATOR = "¡En guardia! ¡Contra ataque!"
STRINGS.NAMES.UPGRADED_BOOMERANG = "Doomerang"
STRINGS.RECIPE_DESC.UPGRADED_BOOMERANG = "This will probably come back to bite me later."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOOMERANG = "Your doom is inevitable."

STRINGS.NAMES.CHASNI_HIPPO_ANTLER = " Asta de Hipopóalce"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPO_ANTLER = " Bueno, sería un buen perchero...."
STRINGS.NAMES.CHASNI_HIPPO_SKIN = "Piel de Hipopóalce"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPO_SKIN = "Podría ser un buen sombrero."
STRINGS.NAMES.OAR_STOPPER = "Ancla-Remo"
STRINGS.RECIPE_DESC.OAR_STOPPER = "Un ancla portable"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.OAR_STOPPER = "Diseñada para detener, no para propulsar"

STRINGS.NAMES.TRAP_FLYTRAP = "Pakkun"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TRAP_FLYTRAP = "¡Que plantita más bonita!"
STRINGS.NAMES.DUG_TRAP_FLYTRAP = "Tampa Pakkun"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DUG_TRAP_FLYTRAP = "Debó encontrar un lugar para ponerla."
STRINGS.NAMES.CHASNI_GAS = "LPG"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GAS = "This looks explosive."

STRINGS.NAMES.CHASNI_PALMTREEGUARD_LOG = "Tronco de palma"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PALMTREEGUARD_LOG = "Un poco mas duro que los troncos regulares."
STRINGS.NAMES.UPGRADED_BOAT_ITEM = "Kit de bote reforzado"
STRINGS.RECIPE_DESC.UPGRADED_BOAT_ITEM = "Convierte al océano en tu dominio."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOAT_ITEM = "Sería bueno hacer más experimentos en el agua."
STRINGS.NAMES.UPGRADED_BOAT = "Bote reforzado"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOAT = "Podré hacer más exploraciones en el agua."
STRINGS.NAMES.UPGRADED_TREASURECHEST = "Cofre espacioso"
STRINGS.RECIPE_DESC.UPGRADED_TREASURECHEST = "Un contenedor con más espacio."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_TREASURECHEST = " Es un maletero más grande para más trastos."

STRINGS.NAMES.CHASNI_CROCODOG_SKIN = "Piel de crocodogo"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CROCODOG_SKIN = "parece muy buena para hacer bolsos."
STRINGS.NAMES.CROCKIT = "Crock Kit"
STRINGS.RECIPE_DESC.CROCKIT = "Kit de muelle duradero"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CROCKIT = "Ahora puedo construir un muelle donde quiera."
STRINGS.NAMES.CROCPACK = "Bolso de piel caro"
STRINGS.RECIPE_DESC.CROCPACK = "Un todo en uno, protección y estilo"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CROCPACK = "No es crueldad si te mordió primero."

STRINGS.NAMES.CHASNI_SLIPSTOR_FUR = "Piel de Slipstor"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIPSTOR_FUR = "Se siente suave y aterciopelado!"
STRINGS.NAMES.UPGRADED_CATCOONHAT = "Gorra de gato místico"
STRINGS.RECIPE_DESC.UPGRADED_CATCOONHAT = " Para quienes valoran a los amigos cariñosos y mimosos."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_CATCOONHAT = "¡Sombrero de orejas mágicas!"
STRINGS.NAMES.CHASNI_KITCOON_HEALER = "Gatito clérigo"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KITCOON_HEALER = "¡Awwwww!"
STRINGS.NAMES.UPGRADED_WHIP = "Látigo del amo de las bestias"
STRINGS.RECIPE_DESC.UPGRADED_WHIP = " Un latigazo bestial."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_WHIP = "Su latigazo resonante, lleva a las bestias a la obediencia."
STRINGS.NAMES.SLIPSCRAFT = "Slipscraft"
STRINGS.RECIPE_DESC.SLIPSCRAFT = "Fabricado con la piel más suave."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SLIPSCRAFT = "Mantiene caliente mi cuello, y alma."

STRINGS.NAMES.CHASNI_PLASMABLOB_BLOB = "Electrict Blob"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PLASMABLOB_BLOB = "Have electric currents inside."
STRINGS.NAMES.BLOB_LANTERN = "Light Blob"
STRINGS.RECIPE_DESC.BLOB_LANTERN = "Light the way."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BLOB_LANTERN = "Looks squishy."
STRINGS.NAMES.CHASNI_ELECTRICDART = "Shock Dart"
STRINGS.RECIPE_DESC.CHASNI_ELECTRICDART = "Will shock you."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ELECTRICDART = "This is a shocking discovery."

STRINGS.NAMES.DARK_BEEGUARD = "Abeja gruñona maldita"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DARK_BEEGUARD = "Oh. Buzz aterrador"

STRINGS.NAMES.CHASNI_ANCIENT_REMNANT = "Trapos antiguos"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENT_REMNANT = " Un potente fragmento de una figura sombría."
STRINGS.NAMES.CHASNI_SEAL_FUR = "Lana de Wex"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEAL_FUR = "Wex magnectros!"
STRINGS.NAMES.CHASNI_HULK_METALBIT = "Fragmento de Hulk"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_METALBIT = "¡Futurístico!"

STRINGS.NAMES.CHASNI_WOODENPIGSTATUE = "Estatua de cerdo de madera"
STRINGS.RECIPE_DESC.CHASNI_WOODENPIGSTATUE = "Un regalo perfecto para el rey"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WOODENPIGSTATUE = "Su majestad podría apreciarlo."
STRINGS.NAMES.CHASNI_WINDCONCH = "Concha de viento"
STRINGS.RECIPE_DESC.CHASNI_WINDCONCH = "¡Susúrrale un viento suave, y prepárate para el huracán!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WINDCONCH = "Puedo oír el viento atrapado dentro."
STRINGS.NAMES.CHASNI_BIRDWHISTLE = "Silbato de asta"
STRINGS.RECIPE_DESC.CHASNI_BIRDWHISTLE = "Para cazar y demás"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BIRDWHISTLE = "Produce un sonido que atrae las bestias."
STRINGS.NAMES.CHASNI_BIRDWHISTLECORRUPTED = " Silbato de cuerno de pesadilla "
STRINGS.RECIPE_DESC.CHASNI_BIRDWHISTLECORRUPTED = "¿Para cazar o para ser cazado?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BIRDWHISTLECORRUPTED = " Tiene un sonido muy inquietante."
STRINGS.NAMES.TRINKET_CHASNI_1 = "Mini Arcade"
STRINGS.RECIPE_DESC.TRINKET_CHASNI_1 = "Una arcade de bolsillo."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TRINKET_CHASNI_1 = "Luce del futuro pero suena retro."
STRINGS.NAMES.HULKGLOVES = "Robot Arm"
STRINGS.RECIPE_DESC.HULKGLOVES = "Shot lasers."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HULKGLOVES = "Looks futuristic, but feels dangerous."
STRINGS.NAMES.HULKHAT = "Robot Headgear"
STRINGS.RECIPE_DESC.HULKHAT = "Protective device from the future."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HULKHAT = "Looks futuristic, but smells funny."
STRINGS.NAMES.UPGRADED_ICEBOX = "Spacious Ice Box"
STRINGS.RECIPE_DESC.UPGRADED_ICEBOX = "A spacious cold container."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_ICEBOX = "It's a bigger space for your taste."
STRINGS.NAMES.PONDSTRUCTION = "Pondstruction"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PONDSTRUCTION = "Nah, let's finish this later."
STRINGS.NAMES.PONDSTRUCTION_PLANS = "Pondstuction Plan"
STRINGS.RECIPE_DESC.PONDSTRUCTION_PLANS = "A plan for magical pond."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PONDSTRUCTION_PLANS = "Backyard pond is the dream!"
STRINGS.NAMES.UPGRADED_POND = "Magical Pond"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_POND = "Wait, is that a rare fish!?"
STRINGS.NAMES.TINKERTOWER = "Taller del pensador"
STRINGS.RECIPE_DESC.TINKERTOWER = "Estaba pensando algo"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TINKERTOWER = "¿Estas pensado lo que yo estoy pensando?"
STRINGS.ACTIONS.OPEN_CRAFTING.TINKERING = "Thinking"
STRINGS.UI.CRAFTING_STATION_FILTERS.TINKER_TOWER = "Tinker Tower"
STRINGS.UI.CRAFTING_FILTERS.TINKER_TOWER = "Tinker Tower"

STRINGS.NAMES.CHASNI_GEMPORTAL = "Prismatic Outpost"
STRINGS.RECIPE_DESC.CHASNI_GEMPORTAL = "Made out of vibrant colored rocks."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GEMPORTAL = "It has moon power in it."
STRINGS.CHASNI_GEMPORTAL_DESC = "Have {red} red, {blue} blue, {purple} purple, {green} green, {yellow} yellow, {orange} orange"
STRINGS.CHASNI_GEMPORTAL_DEF = "It has moon power in it"
STRINGS.NAMES.CHASNI_HEATER = "Electric heater"
STRINGS.RECIPE_DESC.CHASNI_HEATER = "A great heat source."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HEATER = "I can reheat my food with this."
STRINGS.NAMES.DUMBBELL_TINKER = "Tinker-Bell"
STRINGS.RECIPE_DESC.DUMBBELL_TINKER = "For training your brain."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DUMBBELL_TINKER = "This dumbell focus on muscle on your brain."
STRINGS.NAMES.CHASNI_SOLAR_PANEL = "Solar Panel"
STRINGS.RECIPE_DESC.CHASNI_SOLAR_PANEL = "Collect power from the sun."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SOLAR_PANEL = "Need the sun to recharge."
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NO_SOLAR = "Solar energy is empty"
STRINGS.CHASNI_SOLAR_PANEL_DESC = "Solar battery is on {charge}"
STRINGS.NAMES.CHASNI_GEARS_CHARGED = "Charged Gears"
STRINGS.NAMES.CHASNI_GOGGLESSHOOT = "Sparktacles 200"
STRINGS.RECIPE_DESC.CHASNI_GOGGLESSHOOT = "Static shock focusing apparatus."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GOGGLESSHOOT = "Tiny spheres of static energy make a marvelous shocking projectile."
STRINGS.NAMES.AXE_AXE = "Axe/Axe"
STRINGS.RECIPE_DESC.AXE_AXE = "Tainted version of Lucy."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.AXE_AXE = "Axe bring the Axe."

STRINGS.NAMES.CHASNI_BOOK_VOKER = "Escrituras sagradas de Ka'el"
STRINGS.RECIPE_DESC.CHASNI_BOOK_VOKER = " Un faro de conocimiento en un mar negro de ignorancia."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_VOKER = "¡Invocación gloriosa!"
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.READ.FAIL_VOKER = "¡Este hechizo no funciona!"
STRINGS.CHARACTERS.GENERIC.FAIL_VOKER = "¡Este hechizo no está funcionando!"
STRINGS.NAMES.VOKER_FORGESPIRIT = "Espíritu de la forja"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.VOKER_FORGESPIRIT = "Las invenciones más astutas de Culween."
STRINGS.NAMES.VOKER_ICEWALL = "Muro de hielo"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.VOKER_ICEWALL = " Muro Mortal de Koryx."
STRINGS.NAMES.WARF_EMITTER = "Waft Emitter"
STRINGS.RECIPE_DESC.WARF_EMITTER = "A provocative building."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WARF_EMITTER = "Do we need to use this?"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NOT_EMITTER_ITEM = "Can't attract using those."
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_WARF_EMITTER_COOLDOWN = "It is not ready yet."

STRINGS.NAMES.CHASNI_SEALLOONS = "Balloonado"
STRINGS.RECIPE_DESC.CHASNI_SEALLOONS = "Can only be blown by a tornado."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEALLOONS = "Much wealthier clown currency."
STRINGS.NAMES.BALLOON_CHASNI_RED = "Drilling Balloon"
STRINGS.RECIPE_DESC.BALLOON_CHASNI_RED = "Filled with dense air"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_CHASNI_RED = "To destroy the rocks or destroy by the rocks."
STRINGS.NAMES.BALLOON_CHASNI_YELLOW = "Egg Yolk Balloon"
STRINGS.RECIPE_DESC.BALLOON_CHASNI_YELLOW = "Filled with balmy air"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_CHASNI_YELLOW = "Hope they not hatched into monsters."
STRINGS.NAMES.BALLOON_CHASNI_GREEN = "Green Goop Balloon"
STRINGS.RECIPE_DESC.BALLOON_CHASNI_GREEN = "Filled with poluted air"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_CHASNI_GREEN = "Filled with green gas, what could it be?"
STRINGS.NAMES.BALLOON_CHASNI_BLUE = "Ice Pop Balloon"
STRINGS.RECIPE_DESC.BALLOON_CHASNI_BLUE = "Filled with breezy air"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_CHASNI_BLUE = "isn't it cold in here?"
STRINGS.NAMES.BALLOON_CHASNI_PURPLE = "Magical Leaf Balloon"
STRINGS.RECIPE_DESC.BALLOON_CHASNI_PURPLE = "Filled with magical air"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_CHASNI_PURPLE = "Call upon the nature."
STRINGS.NAMES.CHASNI_WEBBALL = "Silken Bola"
STRINGS.RECIPE_DESC.CHASNI_WEBBALL = "Sticky ball."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WEBBALL = "I don't wanna touch that."
STRINGS.NAMES.HEALINGWARD = "Healing Ward"
STRINGS.RECIPE_DESC.HEALINGWARD = "Yurnero here."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HEALINGWARD = "The rituals learned at the Isle of Masks."
STRINGS.ACTIONS.CALLHEALINGWARD = "Toggle follower"

STRINGS.NAMES.CHASNI_SCOUTBADGES_ATTACK = "Merit Badges"
STRINGS.RECIPE_DESC.CHASNI_SCOUTBADGES_ATTACK = "Given to experienced scouts."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SCOUTBADGES_ATTACK = "This symbolize reliability."
STRINGS.NAMES.SOULAMULET = "Soul Amulet"
STRINGS.RECIPE_DESC.SOULAMULET = "Romanoff died for this."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SOULAMULET = "Holds the essence of departed souls."
STRINGS.NAMES.UPGRADED_GREENAMULET = "Production Amulet"
STRINGS.RECIPE_DESC.UPGRADED_GREENAMULET = "Craft with a freebie."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_GREENAMULET = "It gets even better!"
STRINGS.NAMES.PIPSPOOK_STAFF = "Ghostaff"
STRINGS.RECIPE_DESC.PIPSPOOK_STAFF = "Conduit for the departed."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PIPSPOOK_STAFF = "Why bother reversing the inevitable."
STRINGS.NAMES.CHASNI_READINGGLASSES = "Reading glasses"
STRINGS.RECIPE_DESC.CHASNI_READINGGLASSES = "Scholars accessory."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_READINGGLASSES = "Tiny glasses for tiny words."
STRINGS.NAMES.CHASNI_MERM_HAT = "Merm Capt Cap"
STRINGS.RECIPE_DESC.CHASNI_MERM_HAT = "Designed for fish people."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MERM_HAT = "Looks like something a soggy fish person would wear."

STRINGS.NAMES.WATCHPAINT = "Timeless Paintbrush"
STRINGS.RECIPE_DESC.WATCHPAINT = "A tool for expression."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATCHPAINT = "Adding color to this dreary world."
STRINGS.ACTIONS.CHASNI_PAINT = "Paint"
STRINGS.NAMES.WATCHPAINT_BLACK = "BLACK"
STRINGS.NAMES.WATCHPAINT_BLUE = "BLUE"
STRINGS.NAMES.WATCHPAINT_BROWN = "BROWN"
STRINGS.NAMES.WATCHPAINT_GRAY = "GRAY"
STRINGS.NAMES.WATCHPAINT_GREEN = "GREEN"
STRINGS.NAMES.WATCHPAINT_INDIGO = "INDIGO"
STRINGS.NAMES.WATCHPAINT_LIME = "LIME"
STRINGS.NAMES.WATCHPAINT_MINT = "MINT"
STRINGS.NAMES.WATCHPAINT_MOON = "MOON"
STRINGS.NAMES.WATCHPAINT_ORANGE = "ORANGE"
STRINGS.NAMES.WATCHPAINT_PINK = "PINK"
STRINGS.NAMES.WATCHPAINT_PURPLE = "PURPLE"
STRINGS.NAMES.WATCHPAINT_RED = "RED"
STRINGS.NAMES.WATCHPAINT_SHADOW = "SHADOW"
STRINGS.NAMES.WATCHPAINT_TOSCA = "TOSCA"
STRINGS.NAMES.WATCHPAINT_WHITE = "WHITE"
STRINGS.NAMES.WATCHPAINT_YELLOW = "YELLOW"
STRINGS.NAMES.WATCHPAINT_FLOWER = "FLOWER"
STRINGS.NAMES.WATCHPAINT_LOVE = "LOVE"
STRINGS.NAMES.WATCHPAINT_SMILE = "SMILE"
STRINGS.NAMES.WATCHPAINT_THUMB = "THUMB"
STRINGS.NAMES.WATCHPAINT_STAR = "STAR"
STRINGS.NAMES.WATCHPAINT_BALLOON = "BALLOON"
STRINGS.NAMES.WATCHPAINT_BUBBLE = "BUBBLE"
STRINGS.NAMES.WATCHPAINT_EGG = "EGG"
STRINGS.NAMES.WATCHPAINT_ROCKET = "ROCKET"
STRINGS.NAMES.WATCHPAINT_PLANE = "PLANE"
STRINGS.NAMES.WATCHPAINT_PLANT = "PLANT"
STRINGS.NAMES.WATCHPAINT_CACTUS = "CACTUS"
STRINGS.NAMES.WATCHPAINT_MERM = "MERM"
STRINGS.NAMES.WATCHPAINT_UNICORN = "UNICORN"

STRINGS.NAMES.WARLYPHONE = "Delivery Phone"
STRINGS.RECIPE_DESC.WARLYPHONE = "Feeds the needs."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WARLYPHONE = "Someone hungry might call."
STRINGS.CHARACTERS.GENERIC.WARLYPHONE_FAIL = "Damn it, they're hung up already"
STRINGS.WARLYPHONE_NAMES = {"Milson.", "Millow.", "Marly.", "Malter.", "Minona.", "Milba.", "Milbur.", "Malani."}
STRINGS.WARLYPHONE_GREETINGS1 = {"Hi! I'm ", "Helo~ My name is ", "Yo! I'm ", "Sup! It's me ", "Bonjour, you can call me "}
STRINGS.WARLYPHONE_GREETINGS2 = {"Howdy! Can you deliver now?", "Greetings!", "Hiya!", "Hola~", "Hey there.", "Shalom.", "Assalamualaikum.", "Namaste.", "P"}
STRINGS.WARLYPHONE_ORDERS1 = {"I want ", "I would like ", "I was hoping to get ", "Kindly send ", "I'd like to request ", "I want to order ", "Send me "}
STRINGS.WARLYPHONE_ORDERS2 = {" please. I'm near ", " please. I'm next to ", " please. I am close to ", " sir. I'm next to ", " now. I'm near ", " ASAP! I'm next to "}
STRINGS.WARLYPHONE_ANNOUNCEMENT1 = "Delivery order : "
STRINGS.WARLYPHONE_ANNOUNCEMENT2 = " near "
STRINGS.ACTIONS.PICKUP_WARLYPHONE = "Pick Up Order"
STRINGS.NAMES.CUSTOMER_GOATMUM = "Mommy Goat"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CUSTOMER_GOATMUM = "She looks hungry."
STRINGS.NAMES.CUSTOMER_GOATKID = "Goat Kid"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CUSTOMER_GOATKID = "He looks hungry."
STRINGS.CUSTOMER_DESC = "{gender} wanted {food}"

STRINGS.NAMES.WATER_CRABAMULET = "Mystic Water"
STRINGS.RECIPE_DESC.WATER_CRABAMULET = "A Mysterious Droplet."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_CRABAMULET = "This is so pure."
STRINGS.NAMES.PHASEBELL_SHADOW = "Provoke Bell"
STRINGS.RECIPE_DESC.PHASEBELL_SHADOW = "A Haunting toll."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PHASEBELL_SHADOW = "What a hellish sound."
STRINGS.NAMES.PHASEBELL_LUNAR = "Soothe Bell"
STRINGS.RECIPE_DESC.PHASEBELL_LUNAR = "A comforting chime."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PHASEBELL_LUNAR = "What a heavenly sound."

STRINGS.NAMES.CHASNI_CRAB_ELECTRICORGAN = "Electric Organ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CRAB_ELECTRICORGAN = "This one is jolty."
STRINGS.NAMES.CHASNI_CRAB_WATERORGAN = "Liquid Organ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CRAB_WATERORGAN = "This one is misty."
STRINGS.NAMES.CHASNI_CRAB_ICEORGAN = "Ice Organ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CRAB_ICEORGAN = "This one is shivery."
STRINGS.NAMES.CHASNI_CRAB_FIREORGAN = "Fire Organ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CRAB_FIREORGAN = "This one is scorchy."
STRINGS.NAMES.CHASNI_CRAB_SHADOWORGAN = "Shadow Organ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CRAB_SHADOWORGAN = "This one is murky."
STRINGS.NAMES.CHASNI_CRAB_LUNARORGAN = "Lunar Organ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CRAB_LUNARORGAN = "This one is glimmery."
STRINGS.NAMES.CRABSTAFF_ELECTRIC = "Charged Staff"
STRINGS.RECIPE_DESC.CRABSTAFF_ELECTRIC = "The storm obeys."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_ELECTRIC = "This will come as a shock!"
STRINGS.NAMES.CRABSTAFF_ELECTRICTURRET = "Electric Energy"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_ELECTRICTURRET = "Angry zap-zappy friends."
STRINGS.NAMES.CRABSTAFF_WATER = "Splash Staff"
STRINGS.RECIPE_DESC.CRABSTAFF_WATER = "Fast, but soggy."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_WATER = "Whoa! Teleportation! ...Wait, why am I all wet?."
STRINGS.NAMES.CRABSTAFF_ICE = "Winter's Staff"
STRINGS.RECIPE_DESC.CRABSTAFF_ICE = "The cold numbs the pain."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_ICE = "Brrr! But hey, not dying is pretty nice."
STRINGS.NAMES.CRABSTAFF_FIRE = "Molten Staff"
STRINGS.RECIPE_DESC.CRABSTAFF_FIRE = "Burn, baby, burn."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_FIRE = "Is like tiny fireball cannon."
STRINGS.NAMES.CRABSTAFF_SHADOW = "Underlord Staff"
STRINGS.RECIPE_DESC.CRABSTAFF_SHADOW = "Step into the abyss... if you dare."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_SHADOW = "I’d prefer a safer mode of transit."
STRINGS.NAMES.CRABSTAFF_LUNAR = "Luminous Staff"
STRINGS.RECIPE_DESC.CRABSTAFF_LUNAR = "Moon's blessings."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_LUNAR = "Huh. Saves me some duct tape, I guess."
STRINGS.ACTIONS.CASTSPELL_MAP = "Create Portal"
STRINGS.CHARACTERS.GENERIC.CRABSTAFF_ICE_FAIL = "No target to be saved"
STRINGS.NAMES.CRABSTAFF_SHADOW_PORTAL = "Fiend's Gate"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRABSTAFF_SHADOW_PORTAL = "Shall i jump?"

-- Global string changes
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.READ = STRINGS.CHARACTERS.WICKERBOTTOM.ACTIONFAIL.READ

-- Global string addition 
-- Failed instant perk
STRINGS.CHARACTERS.GENERIC.ADDSTAT_FAILED = "<THIS IS A BUG>"
STRINGS.CHARACTERS.GENERIC.REVIVEALL_FAILED = "There are no dead player."
STRINGS.CHARACTERS.GENERIC.LEVELUP_FAILED = "I dont have any experiences and level system."
STRINGS.CHARACTERS.GENERIC.MATERIAL_FAILED = "<THIS IS A BUG>"
STRINGS.CHARACTERS.GENERIC.ROBINEGG_FAILED = "<THIS IS A BUG>"
STRINGS.CHARACTERS.GENERIC.KILLHOUND_FAILED = "There are no hound nearby."
STRINGS.CHARACTERS.GENERIC.OPENRIFT_FAILED = "Rift cannot be oppened at this momment."
STRINGS.CHARACTERS.GENERIC.OPENRIFT_SUCCESS = "Rift has been opened!."

STRINGS.NAMES.TRINKETSLOT = "<THIS IS A BUG>"
