GLOBAL.setmetatable(env,{__index=function(_,k) return GLOBAL.rawget(GLOBAL,k) end})

STRINGS.GUI = {
    ["complA"] = "업적 완료 [",
    ["br2"] = "]",
    ["space"] = "   ",
    ["obt"] = "획득 ",
    ["points"] = " 포인트",
    ["br1"] = "[",
    ["viewA"] = "업적확인",
    ["viewR"] = "보상확인",
    ["viewT"] = "View Tasks",
    ["viewL"] = "View Levels",
    ["comp"] = "완료: ",
    ["obta"] = "획득：x",
    ["dgnfly"] = "Dragonfly:",
    ["bqueen"] = "Bee Queen:",
    ["mallbt"] = "Malbatross:",
    ["crabkg"] = "Crab King:",
    ["ancgua"] = "Ancient Guardian:",
    ["ancfue"] = "Ancient Fuelweaver:",
    ["sknig"] = "나이트:",
    ["sbish"] = "비숍:",
    ["srook"] = "룩:",
    ["twin1"] = "레티나이저:",
    ["twin2"] = "스파즈마티즘:",
    ["werep1"] = "Nightmare Werepig:",
    ["werep2"] = "Scrappy Werepig:",
    ["season1"] = "봄거인:",
    ["season2"] = "개미사자:",
    ["season3"] = "곰소리:",
    ["season4"] = "눈알사슴:",
    ["mutated1"] = "바르그:",
    ["mutated2"] = "곰소리:",
    ["mutated3"] = "눈알사슴:",
    ["set"] = "설정",
    ["zoomI"] = "확대",
    ["zoomO"] = "축소",
    ["minim"] = "Toggle Minimalist",
    ["achievementTitle"] = "업적 포인트",
    ["taskTitle"] = "Seasonal Tasks",
    ["levelTitle"] = "Level (v7.0.4)",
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
    ["close"] = "닫기",
    ["resetR"] = "업적 초기화",
    ["resetL"] = "Reset Attribute",
    ["reset"] = "초기화",
    ["resetinfo"] = "재설정하면 모든 업그레이드가 제거되고 일시적인 체력 패널티를 받으며"..math.ceil(reset_refund_percentage*100).."% 만큼의 포인트를 돌려받습니다.",
    ["claimtask"] = "Claim all",
    ["taskprize1"] = "Restore stats",
    ["taskprize2"] = "Char skill",
    ["taskprize3"] = "1 Star",
    ["taskprize4"] = "Char skill 2",
    ["unknowntask"] = "Expired Task.",
    ["food"] = "음식",
    ["life"] = "생존",
    ["hurt"] = "Hurt",
    ["work"] = "작업",
    ["have"] = "획득",
    ["stat"] = "Stat",
    ["bond"] = "호감",
    ["talk"] = "소통",
    ["vile"] = "트롤",
    ["slay"] = "처치",
    ["duel"] = "사냥",
    ["boss"] = "보스",
    ["misc"] = "기타",
    ["mile"] = "업적",
    ["task"] = "일",
    ["attributes"] = "능력치",
    ["abilities"] = "기술",
    ["expert"] = "특성 1",
    ["expert2"] = "특성 2",
    ["expert3"] = "특성 3",
    ["crafting"] = "제작",
    ["single"] = "포인트사용",
    ["global"] = "월드",
    ["attributelabels"] = "허기:\n정신력:\n체력:\n공격력:\n방어력:\n속도:\n",
    ["attributeunits"] = "\n\n\n\n%\n%\n%\n",
    ["levelinfo"] = "업그레이드는 아이템이 없는 기본 상태에 적용됩니다.\n여기에 표시된 값은 모든 효과를 적용한 후의 최종 값입니다.",
    ["availablePoints"] = "사용 가능한 포인트: ",
    ["overallxp"] = "전체 경험치: ",
    ["eatkitschyidol"] = "우디 우상리스트",
    ["foodwarly"] = "왈리가 먹은 음식",
    ["feedwebber"] = "웨버의 친구",
    ["giantplant"] = "거대작물",
    ["glassmaker"] = "거대 유리",
    ["wickerbook"] = "Uncrafted Book:",
    ["walkturf"] = "걸어간 토탄",
    ["oceanfish"] = "Catched Fish:",
    ["attributecost"] = "능력치 비용",
    ["attributecurrent"] = "Current",
}

STRINGS.ACHIEVEMENTS={
    -- # FOOD
    ["supereat"] = {
        ["name"] = "미식가",
        ["description"] = ""..ach_lists.supereat.current.."번 먹는다",
        ["info"] = ""..ach_lists.supereat.current.."번 먹었다",
    },
    ["eathot"] = {
        ["name"] = "찬바람 부는 밤",
        ["description"] = "추울때 온도가 올라가는 음식을 먹는다",
        ["info"] = "님이 음식을 먹고 얼어붙은 몸을 녹였습니다",
    },
    ["eatcold"] = {
        ["name"] = "탄산수",
        ["description"] = "추울때 온도를 내리는 음식을 먹는다",
        ["info"] = "님이 더위를 식히며 밥을 먹었습니다",
    },
    ["eatmandrake"] = {
        ["name"] = "420",
        ["description"] = "요리한 맨드레이크 먹기",
        ["info"] = "님이 요리한 맨드레이크를 먹었습니다",
    },
    ["eatguardianhorn"] = {
        ["name"] = "삑사리",
        ["description"] = "수호자의 뿔 먹기",
        ["info"] = "님이 수호자의 뿔을 먹었습니다",
    },
    ["eatnightberry"] = {
        ["name"] = "Why Am I Not Glowing?",
        ["description"] = "Eat a cooked nightberry",
        ["info"] = "ate a cooked nightberry",
    },
    ["eatmonsterlasagna"] = {
        ["name"] = "영향을 받지 않음",
        ["description"] = "60초 안에 몬스터 라자냐 "..ach_lists.eatmonsterlasagna.current.."개 먹기",
        ["info"] = "님이 60초 안에 몬스터 라자냐 "..ach_lists.eatmonsterlasagna.current.." 개를 먹었습니다",
    },
    ["eatfavourite"] = {
        ["name"] = "야미",
        ["description"] = "캐릭터가 좋아하는 음식 "..ach_lists.eatfavourite.current.."개 먹기",
        ["info"] = "님이 캐릭터가 좋아하는 음식 "..ach_lists.eatfavourite.current.."개를 먹었습니다",
    },
    ["eatgear"] = {
        ["name"] = "업그레이드",
        ["description"] = "기어 "..ach_lists.eatgear.current.."개 먹기",
        ["info"] = "님이 기어 "..ach_lists.eatgear.current.."개를 먹었습니다",
    },
    ["eatkitschyidol"] = {
        ["name"] = "식물인간",
        ["description"] = "모든 종류의 우디 우상을 먹는다",
        ["info"] = "님이 모든 종류의 우상을 먹었습니다",
    },
    ["feedplayer"] = {
        ["name"] = "먹방",
        ["description"] = "다른 플레이어에게 음식 "..ach_lists.feedplayer.current.."번 먹이기",
        ["info"] = "님이 다른 플레이어에게 음식을 "..ach_lists.feedplayer.current.."번 먹였습니다",
    },
    ["feedwebber"] = {
        ["name"] = "변신거미",
        ["description"] = "돌아다니는 거미에게 모든 변신과자 먹이기",
        ["info"] = "님이 돌아다니는 거미에게 모든 변신과자를 돌렸습니다",
    },
    ["foodwarly"] = {
        ["name"] = "5-Star Fine Dining",
        ["description"] = "Cook all of Warly's special dishes",
        ["info"] = "cooked every warly's special dish",
    },
    -- # LIFE
    ["diecharlie"] = {
        ["name"] = "뉴비",
        ["description"] = "찰리에게 죽기",
        ["info"] = "님이 찰리에게 죽었습니다",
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
        ["name"] = "악화됨",
        ["description"] = "토드스툴의 독가스에 죽기",
        ["info"] = "님이 포자 구름에 썩어 죽었습니다",
    },
    ["death"] = {
        ["name"] = "아리송한",
        ["description"] = ""..ach_lists.death.current.."번 죽기",
        ["info"] = "님이 "..ach_lists.death.current.."번 죽었습니다",
    },
    ["reviveeffigy"] = {
        ["name"] = "두번 살기",
        ["description"] = "고기 우상으로 되살아나기",
        ["info"] = "님이 고기우상으로 되살아났습니다",
    },
    ["revivewanda"] = {
        ["name"] = "두번째 기회",
        ["description"] = "회생의 시계로 되살아나다",
        ["info"] = "님이 회생의 시계로 되살아났습니다",
    },
    ["reviveamulet"] = {
        ["name"] = "부활",
        ["description"] = "생명의 부적으로 "..ach_lists.reviveamulet.current.."번 되살아나기",
        ["info"] = "님이 생명의 부적으로 "..ach_lists.reviveamulet.current.."번 되살아났습니다",
    },
    ["revive"] = {
        ["name"] = "구세주",
        ["description"] = "다른 플레이어를 "..ach_lists.revive.current.."번 살리기",
        ["info"] = "님이 다른 플레이어를 "..ach_lists.revive.current.."번 살렸습니다",
    },
    ["healtillweed"] = {
        ["name"] = "홉헤드 치료제",
        ["description"] = "뒤엎시라 고약으로 치료하기",
        ["info"] = "님이 뒤엎시라 고약으로 치료되었습니다",
    },
    ["healwortox"] = {
        ["name"] = "지옥에서의 치료",
        ["description"] = "워톡스의 영혼으로 "..ach_lists.healwortox.current.."번 치료하기",
        ["info"] = "님이 워톡스의 영혼으로 "..ach_lists.healwortox.current.."번 치료하였습니다",
    },
    -- # HURT
    ["pacifist"] = {
        ["name"] = "평화주의자",
        ["description"] = ""..(ach_lists.pacifist.current/60).."초 동안 아무에게도 데미지 주지 않기",
        ["info"] = "님이 "..(ach_lists.pacifist.current/60).."초 동안 아무에게도 데미지를 주지 않았습니다",
    },
    ["damagedeal"] = {
        ["name"] = "야만적인",
        ["description"] = ""..ach_lists.damagedeal.current.."이상의 대미지를 입히기",
        ["info"] = "님이 "..ach_lists.damagedeal.current.."이상의 대미지를 입혔습니다",
    },
    ["tank"] = {
        ["name"] = "탱크",
        ["description"] = ""..ach_lists.tank.current.." 대미지 입기",
        ["info"] = "님이 "..ach_lists.tank.current.." 대미지를 입었습니다",
    },
    ["dmgnodmg"] = {
        ["name"] = "회피의 달인",
        ["description"] = "안맞고 "..(ach_lists.dmgnodmg.current/1000).."천 대미지 입히기",
        ["info"] = "님이 모든 공격을 피하고 "..ach_lists.dmgnodmg.current.."의 대미지를 입혔습니다",
    },
    ["burn"] = {
        ["name"] = "불처럼 뜨겁다",
        ["description"] = "몸에 불붙이기",
        ["info"] = "님이 타고있습니다",
    },
    ["freeze"] = {
        ["name"] = "얼음처럼 차갑다",
        ["description"] = "얼다",
        ["info"] = "님이 얼었습니다",
    },
    ["drown"] = {
        ["name"] = "다이빙",
        ["description"] =  "바다에서 수영하기",
        ["info"] = "님이 수영을 하다가 익사했습니다",
    },
    ["lightning"] = {
        ["name"] = "후광",
        ["description"] = "번개맞기",
        ["info"] = "님이 번개를 맞았습니다",
    },
    -- # WORK
    ["plantmaster"] = {
        ["name"] = "정원사",
        ["description"] = "나무나 씨앗 "..ach_lists.plantmaster.current.."개 심기",
        ["info"] = "님이 나무나 씨앗 "..ach_lists.plantmaster.current.."개를 심었습니다",
    },
    ["fishmaster"] = {
        ["name"] = "낚시꾼",
        ["description"] = "물고기 "..ach_lists.fishmaster.current.."마리 잡기",
        ["info"] = "님이 물고기 "..ach_lists.fishmaster.current.."마리를 잡았습니다",
    },
    ["pickmaster"] = {
        ["name"] = "수집가",
        ["description"] = ""..ach_lists.pickmaster.current.."번 채집하기",
        ["info"] = "님이 "..ach_lists.pickmaster.current.."번 채집했습니다",
    },
    ["chopmaster"] = {
        ["name"] = "나무노예",
        ["description"] = "나무를 "..ach_lists.chopmaster.current.."번 자르거나 파내기",
        ["info"] = "님이 나무를 "..ach_lists.chopmaster.current.."번 자르거나 파냈습니다",
    },
    ["minemaster"] = {
        ["name"] = "광부",
        ["description"] = ""..ach_lists.minemaster.current.."번 채광하기",
        ["info"] = "님이 "..ach_lists.minemaster.current.."번 채광하였습니다",
    },
    ["cookmaster"] = {
        ["name"] = "식당경영자",
        ["description"] = ""..ach_lists.cookmaster.current.."개의 냄비요리를 만들기",
        ["info"] = "님이 "..ach_lists.cookmaster.current.."개의 냄비요리를 만들었습니다",
    },
    ["buildmaster"] = {
        ["name"] = "장인",
        ["description"] = ""..ach_lists.buildmaster.current.."번 조합하기",
        ["info"] = "님이 "..ach_lists.buildmaster.current.."번 조합 하였습니다",
    },
    ["honeymaster"] = {
        ["name"] = "양봉가",
        ["description"] = "가득찬 벌집을 "..ach_lists.honeymaster.current.."번 수확하기",
        ["info"] = "님이 가득찬 벌집을 "..ach_lists.honeymaster.current.."번 수확하였습니다",
    },
    ["jerkymaster"] = {
        ["name"] = "일광욕",
        ["description"] = "건조대에서 "..ach_lists.jerkymaster.current.."번 건조했습니다",
        ["info"] = "건조대에서 "..ach_lists.jerkymaster.current.."번 건조했습니다",
    },
    ["flowermaster"] = {
        ["name"] = "청화",
        ["description"] = "꽃 "..ach_lists.flowermaster.current.."번 심기",
        ["info"] = "님이 꽃을 "..ach_lists.flowermaster.current.."번 심었습니다",
    },
    ["fertilizemaster"] = {
        ["name"] = "원예사",
        ["description"] = "식물에 "..ach_lists.fertilizemaster.current.."번 비료주기",
        ["info"] = "님이 식물에 "..ach_lists.fertilizemaster.current.."번 비료를 주었습니다",
    },
    ["fertilizebigmaster"] = {
        ["name"] = "수목 재배가",
        ["description"] = "큰나무에 나무잼을 "..ach_lists.fertilizebigmaster.current.."번 주기",
        ["info"] = "님이 큰나무에 나무잼을 "..ach_lists.fertilizebigmaster.current.."번 주었습니다",
    },
    ["wallmaster"] = {
        ["name"] = "대통령",
        ["description"] = "벽 "..ach_lists.wallmaster.current.."번 짓기",
        ["info"] = "님이 벽을 "..ach_lists.wallmaster.current.."번 지었습니다",
    },
    ["picktumbleweed"] = {
        ["name"] = "회전초의 침공",
        ["description"] = "회전초 "..ach_lists.picktumbleweed.current.."개 파헤치기",
        ["info"] = "님이 회전초 "..ach_lists.picktumbleweed.current.."개를 파헤쳤습니다",
    },
    -- # HAVE
    ["logs"] = {
        ["name"] = "식물도감",
        ["description"] = "잔가지, 나무, 풀 "..ach_lists.logs.current.."개 가지기",
        ["info"] = "님이 잔가지, 나무, 풀 "..ach_lists.logs.current.."개 가졌습니다",
    },
    ["rocks"] = {
        ["name"] = "아마추어 지질학",
        ["description"] = "돌과 부싯돌 "..ach_lists.rocks.current.."개 가지기",
        ["info"] = "님이 돌과 부싯돌 "..ach_lists.rocks.current.."개를 가졌습니다",
    },
    ["spore"] = {
        ["name"] = "곰팡이 수집가",
        ["description"] = "빨간 포자, 녹색 포자, 파란 포자를 "..ach_lists.spore.current.."개 가지기",
        ["info"] = "님이 빨간 포자, 녹색 포자, 파란 포자를 "..ach_lists.spore.current.."개 가졌습니다",
    },
    ["cursedtrinket"] = {
        ["name"] = "원숭이",
        ["description"] = ""..ach_lists.cursedtrinket.current.."개의 저주받은 보물 가지기",
        ["info"] = "님이 has "..ach_lists.cursedtrinket.current.."개의 저주받은 보물을 가졌습니다",
    },
    ["equipingkrampussack"] = {
        ["name"] = "상위 1%",
        ["description"] = "크람푸스가방 가지기",
        ["info"] = "님이 크람푸스가방을 가졌습니다",
    },
    ["equipingskin"] = {
        ["name"] = "페이 투 윈",
        ["description"] = "스킨 아이템 장착하기",
        ["info"] = "님이 스킨 아이템을 장착했습니다",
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
        ["name"] = "식목일",
        ["description"] = "모든 거대한 식물을 손에 쥐십시오",
        ["info"] = "님이 모든 거대한 식물을 가지고 있습니다",
    },
    ["glassmaker"] = {
        ["name"] = "유리지배자",
        ["description"] = "모든 유리가시와 성을 손에 쥐세요",
        ["info"] = "모든 유리가시와 성을 손에 넣었습니다",
    },
    ["craftnet"] = {
        ["name"] = "High Net Worth",
        ["description"] = "Craft a thulecite bug net",
        ["info"] = "crafted a thulecite bug net",
    },
    ["iridescentgems"] = {
        ["name"] = "다채로움",
        ["description"] = "무지개 보석 조합",
        ["info"] = "님이 무지개 보석을 조합했습니다",
    },
    ["wickerbook"] = {
        ["name"] = "Librarian",
        ["description"] = "Craft all Wickerbottom books",
        ["info"] = "crafted every Wickerbottom book",
    },
    -- # STAT
    ["fullsanity"] = {
        ["name"] = "정교한",
        ["description"] = "정신력 95%이상으로 "..(ach_lists.fullsanity.current/60).."분간 있기",
        ["info"] = "님이 맑은 정신으로 "..(ach_lists.fullsanity.current/60).."분간 있었습니다",
    },
    ["fullhunger"] = {
        ["name"] = "대식가",
        ["description"] = "허기 95%이상으로 "..(ach_lists.fullhunger.current/60).."분간 있기",
        ["info"] = "님이 허기 95%이상으로 "..(ach_lists.fullhunger.current/60).."분간 있었습니다",
    },
    ["fullmighty"] = {
        ["name"] = "100회",
        ["description"] = "힘수치 95% 이상으로 "..(ach_lists.fullmighty.current/60).."분간 있기",
        ["info"] = "님이 힘수치 95% 이상으로 "..(ach_lists.fullmighty.current/60).."분간 있었습니다",
    },
    ["fullsinginsp"] = {
        ["name"] = "메조소프라노",
        ["description"] = "영감 95% 이상으로 "..(ach_lists.fullsinginsp.current/60).."분간 있기",
        ["info"] = "님이 영감 95% 이상으로 "..(ach_lists.fullsinginsp.current/60).."분간 있었습니다",
    },
    ["sanitymaxwell"] = {
        ["name"] = "정신 이상",
        ["description"] = "최대정신력이 50% 감소된 상태로 "..(ach_lists.sanitymaxwell.current/60).."분 있기",
        ["info"] = "님이 최대정신력이 감소된 상태로 "..(ach_lists.sanitymaxwell.current/60).."분간 있었습니다",
    },
    ["nosanity"] = {
        ["name"] = "제정신으론 못얻어",
        ["description"] = "미친상태로 "..(ach_lists.nosanity.current/60).."분간 있기",
        ["info"] = "님이 미친 상태로"..(ach_lists.nosanity.current/60).."분간 있었습니다",
    },
    ["lunacy"] = {
        ["name"] = "밝은",
        ["description"] = "달빛 상태에 "..(ach_lists.lunacy.current/60).."분간 있기",
        ["info"] = "님이 달빛상태로 "..(ach_lists.lunacy.current/60).."분간 있었습니다",
    },
    ["starve"] = {
        ["name"] = "Do Starve Together",
        ["description"] = "배고픈상태로 "..(ach_lists.starve.current/60).."분간 있기",
        ["info"] = "님이 배고픈상태로 "..(ach_lists.starve.current/60).."분간 있었습니다",
    },
    ["icebody"] = {
        ["name"] = "저체온증",
        ["description"] = "추운 상태로 "..(ach_lists.icebody.current/60).."분간 있기",
        ["info"] = "님이 추운 상태로 "..(ach_lists.icebody.current/60).."분간 있었습니다",
    },
    ["firebody"] = {
        ["name"] = "고지혈증",
        ["description"] = "더운상태로 "..(ach_lists.firebody.current/60).."분간 있었습니다",
        ["info"] = "님이 더운상태로 "..(ach_lists.firebody.current/60).."분간 있었습니다",
    },
    ["moistbody"] = {
        ["name"] = "흠뻑 젖은",
        ["description"] = "완전히 젖은채로 "..(ach_lists.moistbody.current/60).."분간 있기",
        ["info"] = "님이 완전히 젖은채로 "..(ach_lists.moistbody.current/60).."분간 있었습니다",
    },
    -- # BOND
    ["friendbunny"] = {
        ["name"] = "토끼 지도자",
        ["description"] = "토끼"..ach_lists.friendbunny.current.."마리와 친구되기",
        ["info"] = "님이 토끼"..ach_lists.friendbunny.current.."마리와 친구가 되었습니다",
    },
    ["friendmerm"] = {
        ["name"] = "어인 지도자",
        ["description"] = "어인 "..ach_lists.friendbunny.current.."마리와 친구되기",
        ["info"] = "님이 어인 "..ach_lists.friendbunny.current.."마리와 친구가 되었습니다",
    },
    ["friendcat"] = {
        ["name"] = "고양이 인간",
        ["description"] = "캣쿤 "..ach_lists.friendcat.current.."마리와 친구되기",
        ["info"] = "님이 캣쿤 "..ach_lists.friendcat.current.."마리와 친구가 되었습니다",
    },
    ["friendrocky"] = {
        ["name"] = "스파링 파트너",
        ["description"] = "돌가재 "..ach_lists.friendrocky.current.."마리와 친구되기",
        ["info"] = "님이 돌가재 "..ach_lists.friendrocky.current.."마리와 친구가 되었습니다",
    },
    ["friendclockwork"] = {
        ["name"] = "시계인간",
        ["description"] = "시계태엽 룩 "..ach_lists.friendclockwork.current.."마리와 친구되기",
        ["info"] = "님이 시계태엽 룩 "..ach_lists.friendclockwork.current.."마리와 친구가 되었습니다",
    },
    ["mandrake"] = {
        ["name"] = "숲의 엘프",
        ["description"] = "맨드래이크 "..ach_lists.mandrake.current.."마리와 친구되기",
        ["info"] = "님이 맨드래이크 "..ach_lists.mandrake.current.."마리와 친구가 되었습니다",
    },
    ["snowchester"] = {
        ["name"] = "쿨가이",
        ["description"] = "체스터를 아이스체스터로 바꾸기",
        ["info"] = "님이 체스터를 냉장고로 바꿨다",
    },
    ["musichutch"] = {
        ["name"] = "파티",
        ["description"] = "허치를 뮤직 플레이어로 바꾸기",
        ["info"] = "님이 허치를 뮤직 플레이어로 변신시켰습니다",
    },
    ["smallbird"] = {
        ["name"] = "화난 십대",
        ["description"] = "키다리새 알 부화시키기",
        ["info"] = "님이 키다리새 알을 부화시켰습니다",
    },
    ["friendlylavae"] = {
        ["name"] = "따뜻한 친구",
        ["description"] = "용암이 부화시키기",
        ["info"] = "님이 용암이를 부화시켰습니다",
    },
    -- # TALK
    ["pigkingtrading"] = {
        ["name"] = "거래자",
        ["description"] = "돼지왕에게 장난감을 "..ach_lists.pigkingtrading.current.."개 주세요",
        ["info"] = "돼지왕에게 장난감을 "..ach_lists.pigkingtrading.current.."개 주었습니다",
    },
    ["icetrading"] = {
        ["name"] = "혹한의 거래자",
        ["description"] = "서리턱에게 큰 고기"..ach_lists.icetrading.current.."개를 주세요",
        ["info"] = "서리턱에게 큰 고기 "..ach_lists.icetrading.current.."개를 주었습니다",
    },
    ["pearltrading"] = {
        ["name"] = "조개상인",
        ["description"] = "게으른 은둔자에게 물고기 이외의 물건 "..ach_lists.pearltrading.current.."개 주기",
        ["info"] = "게으른 은둔자에게 "..ach_lists.pearltrading.current.."개를 주었습니다",
    },
    ["wagstafftrading"] = {
        ["name"] = "믿음직한 조수",
        ["description"] = "와그스태프에게 도구 "..ach_lists.wagstafftrading.current.."개 제공하기",
        ["info"] = "와그스태프에게 도구 "..ach_lists.wagstafftrading.current.." 개를 주었습니다",
    },
    ["dance"] = {
        ["name"] = "춤추는 별",
        ["description"] = "친구들에게 감정표현하기",
        ["info"] = "님이 다른 사람들에게 당신의 감정을 표현했습니다",
    },
    ["pipspook"] = {
        ["name"] = "캐스퍼",
        ["description"] = "핍스푹 "..ach_lists.pipspook.current.."번 도와주기",
        ["info"] = "님이 핍스푹을 "..ach_lists.pipspook.current.."번 도와줬습니다",
    },
    ["dodgecharlie"] = {
        ["name"] = "라이벌",
        ["description"] = "찰리의 공격을 "..ach_lists.dodgecharlie.current.."번 피하기",
        ["info"] = "님이 찰리의 공격을 "..ach_lists.dodgecharlie.current.."번 피했습니다",
    },
    -- # VILE
    ["killbutterfly"] = {
        ["name"] = "머더플라이",
        ["description"] = "나비 "..ach_lists.killbutterfly.current.."마리 살해",
        ["info"] = "님이 나비 "..ach_lists.killbutterfly.current.."마리를 살해했습니다",
    },
    ["killbird"] = {
        ["name"] = "새공포증",
        ["description"] = "비선공 새를 "..ach_lists.killbird.current.."마리 살해",
        ["info"] = "님이 착한 새를 "..ach_lists.killbird.current.."마리 살해했습니다",
    },
    ["killgloomer"] = {
        ["name"] = "퍼스트 블러드",
        ["description"] = "글로머 죽이기",
        ["info"] = "님이 글로머를 죽였습니다......",
    },
    ["killchester"] = {
        ["name"] = "더블 킬",
        ["description"] = "체스터 죽이기",
        ["info"] = "님이 체스터를 죽였습니다......",
    },
    ["killhutch"] = {
        ["name"] = "트리플킬",
        ["description"] = "체력 10 미만의 상태에서 허치 죽이기",
        ["info"] = "님이 죽어가는 상태에서 허치를 죽였습니다......",
    },
    ["killfriendlyfruitfly"] = {
        ["name"] = "울트라 킬",
        ["description"] = "친절한 초파리 죽이기",
        ["info"] = "님이 친절한 초파리를 죽였습니다......",
    },
    ["killotterhouse"] = {
        ["name"] = "Home Wrecker",
        ["description"] = "Destroy marotter den",
        ["info"] = "Destroyed marotter den",
    },
    ["hitstagehand"] = {
        ["name"] = "앗..안돼 우리테이블이 부셔져!",
        ["description"] = "무대담당자가 포기할때까지 패기",
        ["info"] = "최종 청사진을 얻었습니다..",
    },
    ["hauntpig"] = {
        ["name"] = "초자연적인 활동",
        ["description"] = "돼지 "..ach_lists.hauntpig.current.."마리를 괴롭히기",
        ["info"] = "님이 돼지 "..ach_lists.hauntpig.current.."마리를 잡았습니다",
    },
    ["passtrinket"] = {
        ["name"] = "유언장",
        ["description"] = "저주받은 보물을 다른 플레이어에게 넘기기.",
        ["info"] = "님이 저주받은 보물을 다른플레이어에게 넘겼습니다",
    },
    ["waterballoon"] = {
        ["name"] = "물싸움",
        ["description"] = "물풍선 "..ach_lists.waterballoon.current.."개를 다른 플레이어에게 던지기",
        ["info"] = "님이 물풍선 "..ach_lists.waterballoon.current.."개를 다른 플레이어에게 던졌습니다",
    },
    ["vilewormwood"] = {
        ["name"] = "삼림 벌채",
        ["description"] = "웜우드 주변에서 "..ach_lists.vilewormwood.current.."개의 식물 파괴하기",
        ["info"] = "님이 웜우드 주변에서 "..ach_lists.vilewormwood.current.."개의 식물을 파괴했습니다",
    },
    ["playwes"] = {
        ["name"] = "조커",
        ["description"] = "웨스로 플레이하기",
        ["info"] = "님이 웨스를 플레이합니다......",
    },
    -- # SLAY
    ["lightninggoat"] = {
        ["name"] = "번개처럼",
        ["description"] = "충전된 번개염소 "..ach_lists.lightninggoat.current.."마리 처치",
        ["info"] = "님이 충전된 번개염소 "..ach_lists.lightninggoat.current.."마리를 처치습니다",
    },
    ["beefalo"] = {
        ["name"] = "푸줏간",
        ["description"] = "발정난 비팔로 "..ach_lists.beefalo.current.."마리 처치",
        ["info"] = "님이 발정난 비팔로 "..ach_lists.beefalo.current.."마리를 처치했습니다",
    },
    ["koalefant"] = {
        ["name"] = "아이보리 헌터",
        ["description"] = "발정난 비팔로 "..ach_lists.koalefant.current.."마리 사냥",
        ["info"] = "님이 발정난 비팔로 "..ach_lists.koalefant.current.."마리를 사냥했습니다",
    },
    ["saladmander"] = {
        ["name"] = "분노한 샐러드",
        ["description"] = "화난 샐러도마뱀 "..ach_lists.saladmander.current.."마리 처치",
        ["info"] = "님이 화난 샐러도마뱀 "..ach_lists.saladmander.current.."마리를 처치했습니다",
    },
    ["horrorhound"] = {
        ["name"] = "좀비",
        ["description"] = "좀비하운드 "..ach_lists.horrorhound.current.."마리 처치",
        ["info"] = "님이 좀비하운드 "..ach_lists.horrorhound.current.."마리를 처치했습니다",
    },
    ["werepig"] = {
        ["name"] = "늑대인간",
        ["description"] = "늑대돼지 "..ach_lists.werepig.current.."마리 처치",
        ["info"] = "님이 늑대돼지 "..ach_lists.werepig.current.."마리를 처치했습니다",
    },
    ["beardlord"] = {
        ["name"] = "요리법",
        ["description"] = "악몽토끼 "..ach_lists.beardlord.current.."마리 처치",
        ["info"] = "님이 악몽토끼 "..ach_lists.beardlord.current.."마리를 처치습니다",
    },
    ["mosling"] = {
        ["name"] = "저녁은 치킨이다",
        ["description"] = "화난 모슬링 "..ach_lists.mosling.current.."마리 처치",
        ["info"] = "님이 화난 모슬링 "..ach_lists.mosling.current.."마리를 처치했습니다",
    },
    ["birchnut"] = {
        ["name"] = "땅콩",
        ["description"] = "괴물 버치넛 나무 "..ach_lists.birchnut.current.."마리 처치",
        ["info"] = "님이 괴물 버치넛 나무 "..ach_lists.birchnut.current.."마리를 처치하였습니다",
    },
    -- # DUEL
    ["lavae"] = {
        ["name"] = "살충제",
        ["description"] = "혼자서 용암이 "..ach_lists.lavae.current.."마리 사냥",
        ["info"] = "님이 혼자서 용암이 "..ach_lists.lavae.current.."마리를 사냥하였습니다",
    },
    ["spiderqueen"] = {
        ["name"] = "퀸 갬빗",
        ["description"] = "혼자서 여왕거미 "..ach_lists.spiderqueen.current.."마리 사냥",
        ["info"] = "님이 혼자서 여왕거미 "..ach_lists.spiderqueen.current.."마리를 사냥했습니다",
    },
    ["pengul"] = {
        ["name"] = "워킹데드",
        ["description"] = "혼자서 월석 펭갈메기 "..ach_lists.pengul.current.."마리 사냥",
        ["info"] = "님이 혼자서 월석 펭갈메기 "..ach_lists.pengul.current.."마리를 사냥했습니다",
    },
    ["tentapillar"] = {
        ["name"] = "변태수집",
        ["description"] = "혼자서 거대촉수 "..ach_lists.tentapillar.current.."마리 사냥",
        ["info"] = "님이 혼자서 거대촉수 "..ach_lists.tentapillar.current.."마리를 사냥했습니다",
    },
    ["seaweed"] = {
        ["name"] = "바다 제초",
        ["description"] = "혼자서 바다풀 "..ach_lists.seaweed.current.."마리 사냥",
        ["info"] = "님이 혼자서 바다풀 "..ach_lists.seaweed.current.."마리를 사냥했습니다",
    },
    ["grassgator"] = {
        ["name"] = "플로리다 맨",
        ["description"] = "혼자서 풀 악어 "..ach_lists.grassgator.current.."마리 사냥",
        ["info"] = "님이 혼자서  풀 악어 "..ach_lists.grassgator.current.."마리를 사냥했습니다",
    },
    ["ewecus"] = {
        ["name"] = "끈끈한 상황",
        ["description"] = "혼자서 점액양 사냥",
        ["info"] = "님이 혼자서 점액양을 사냥했습니다",
    },
    ["ghost"] = {
        ["name"] = "고스트버스터즈",
        ["description"] = "혼자서 유령 사냥",
        ["info"] = "님이 혼자서 유령을 사냥했습니다",
    },
    ["gnarwail"] = {
        ["name"] = "모비딕",
        ["description"] = "혼자서 나르웨일 사냥",
        ["info"] = "님이 혼자서 나르웨일을 사냥했습니다",
    },
    ["rockjaw"] = {
        ["name"] = "상어 지느러미",
        ["description"] = "혼자서 바위턱상어 사냥",
        ["info"] = "님이 혼자서 바위턱상어를 사냥했습니다",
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
        ["name"] = "그린치",
        ["description"] = "클라우스 죽이기",
        ["info"] = "님이 클라우스를 눕혔습니다",
    },
    ["dragonflybeequeen"] = {
        ["name"] = "Insecticide",
        ["description"] = "Defeat insect",
        ["info"] = "defeated dragonfly and bee queen",
    },
    ["malbatrosscrabking"] = {
        ["name"] = "Watery Grave",
        ["description"] = "Defeat ocean",
        ["info"] = "defeated malbatross and crab king",
    },
    ["shadowpieche"] = {
        ["name"] = "체크메이트",
        ["description"] = "레벨 3의 그림자 나이트 비숍 및 룩을 모두 죽이기",
        ["info"] = "님이 레벨 3의 그림자 나이트 비숍 및 룩을 모두 죽였습니다",
    },
    ["ancientguardianancientfuelweaver"] = {
        ["name"] = "Ancient Killer",
        ["description"] = "Defeat ancient",
        ["info"] = "defeated ancient guardian and ancient fuelweaver",
    },
    ["celestialchampion"] = {
        ["name"] = "이클립스",
        ["description"] = "천상의 대변자 죽이기",
        ["info"] = "님이 천상의 대변자를 죽였습니다",
    },
    ["werepigs"] = {
        ["name"] = "Homo Troglodytes",
        ["description"] = "Defeat the werepigs",
        ["info"] = "defeated nightmare and scrappy werepig",
    },
    ["toadstool"] = {
        ["name"] = "개구리 다리",
        ["description"] = "미저리 토드스툴 죽이기",
        ["info"] = "님이 미저리 토드스툴을 죽였습니다",
    },
    ["twinterror"] = {
        ["name"] = "눈에는 눈",
        ["description"] = "레티나이저와 스파즈마티즘 죽이기",
        ["info"] = "님이 레티나이저와 스파즈마티즘을 죽였습니다",
    },
    ["seasonboss"] = {
        ["name"] = "계절싸움꾼",
        ["description"] = "모든 계절보스 잡기",
        ["info"] = "님이 모든 계절보스를 잡았습니다",
    },
    ["mutationboss"] = {
        ["name"] = "돌연변이 싸움꾼",
        ["description"] = "모든 돌연변이 보스를 잡으세요",
        ["info"] = "모든 돌연변이 보스를 잡았습니다",
    },
    -- # MISC
    ["opentreasure"] = {
        ["name"] = "보물찾기!",
        ["description"] = "가라앉은 상자 열기",
        ["info"] = "님이 가라앉은 상자를 열었습니다",
    },
    ["piratechest"] = {
        ["name"] = "X마크의 장소",
        ["description"] = "해적의 표식을 파세요",
        ["info"] = "해적의 표식을 팠습니다",
    },
    ["sitting"] = {
        ["name"] = "증인석",
        ["description"] = "의자에 앉으세요",
        ["info"] = "의자에 앉았습니다",
    },
    ["sacrificecotl"] = {
        ["name"] = "광신도",
        ["description"] = "양의 우상에 토끼를 요리하세요",
        ["info"] = "양의 우상에 토끼를 요리했습니다",
    },
    ["sewing"] = {
        ["name"] = "재봉틀",
        ["description"] = "바느질 도구 사용",
        ["info"] = "님이 바느질 도구를 사용했습니다",
    },
    ["wither"] = {
        ["name"] = "잊혀진 자",
        ["description"] = "시든 꽃 "..ach_lists.wither.current.."개 따기",
        ["info"] = "시든 꽃 "..ach_lists.wither.current.."개를 땄습니다",
    },
    ["aquarium"] = {
        ["name"] = "Functional Aquarium",
        ["description"] = "Fill icker preserve with usefull fish",
        ["info"] = "perserved a usefull fish",
    },
    ["bernie"] = {
        ["name"] = "가라 티버!",
        ["description"] = "버니를 빅 버니로 변신시키기",
        ["info"] = "님이 버니를 빅 버니로 변신시켰습니다",
    },
    -- # MILE
    ["intogame"] = {
        ["name"] = "새로운 시작",
        ["description"] = "게임에 들어가기",
        ["info"] = "님이 성공적으로 게임에 접속하였습니다",
    },
    ["starspent"] = {
        ["name"] = "슈퍼스타",
        ["description"] = "별 "..ach_lists.starspent.current.."개 사용",
        ["info"] = "님이 업적보상 "..ach_lists.starspent.current.."개를 사용하였습니다",
    },
    ["didtask"] = {
        ["name"] = "Super Star",
        ["description"] = "Finish "..ach_lists.didtask.current.." seasonal task achievements",
        ["info"] = "finished "..ach_lists.didtask.current.." seasonal task achievements",
    },
    ["oldage"] = {
        ["name"] = "생존가",
        ["description"] = ""..ach_lists.oldage.current.."일 생존하기",
        ["info"] = "님이 "..ach_lists.oldage.current.."일을 생존하였습니다",
    },
    ["walkalot"] = {
        ["name"] = "도보 여행자",
        ["description"] = ""..(ach_lists.walkalot.current/60).."분 걷기",
        ["info"] = "님이 "..(ach_lists.walkalot.current/60).."분을 걸어 다녔습니다",
    },
    ["stopalot"] = {
        ["name"] = "동상",
        ["description"] = "가만히 "..(ach_lists.stopalot.current/60).."분간 있기",
        ["info"] = "님이 가만히 "..(ach_lists.stopalot.current/60).."분간 있었습니다",
    },
    ["caveage"] = {
        ["name"] = "동굴탐험가",
        ["description"] = ""..(ach_lists.caveage.current/60).."분간 동굴에 있기",
        ["info"] = "님이 "..(ach_lists.caveage.current/60).."분간 동굴에 있었습니다",
    },
    ["waterage"] = {
        ["name"] = "선원",
        ["description"] = "지상이 아닌 곳에 "..(ach_lists.waterage.current/60).."분 있기",
        ["info"] = "님이 지상이 아닌 곳에 "..(ach_lists.waterage.current/60).."분 동안 있었습니다",
    },
    ["rider"] = {
        ["name"] = "카우보이",
        ["description"] = "비팔로를 탄 채 "..(ach_lists.rider.current/60).."분 동안 있기",
        ["info"] = "님이 비팔로를 탄 채 "..(ach_lists.rider.current/60).."분 동안 있었습니다",
    },
    ["riderwoby"] = {
        ["name"] = "큰 개",
        ["description"] = "워비를 탄 채 "..(ach_lists.riderwoby.current/60).."분 동안 있기",
        ["info"] = "님이 워비를 탄 채 "..(ach_lists.riderwoby.current/60).."분 동안 있었습니다",
    },
    ["walkturf"] = {
        ["name"] = "탐험가",
        ["description"] = ""..ach_lists.walkturf.current.."개의 다른토탄 위로 지나가기",
        ["info"] = "님이 다른 토탄 "..ach_lists.walkturf.current.."개 위를 지나갔습니다",
    },
    ["oceanfish"] = {
        ["name"] = "Aquarists",
        ["description"] = "Fish over "..ach_lists.oceanfish.current.." different ocean fish",
        ["info"] = "fished over "..ach_lists.oceanfish.current.." different ocean fish",
    },
    ["complete"] = {
        ["name"] = "졸업",
        ["description"] = "모든 업적 완료하기",
        ["info"] = "님이 모든 업적을 완료하였습니다",
    },
    -- # TASK
    ["task1"] = {
        ["name"] = "계절과제1",
        ["description"] = 1,
        ["info"] = "계절과제 1을 완료했습니다",
    },
    ["task2"] = {
        ["name"] = "계절과제 2",
        ["description"] = 2,
        ["info"] = "계절과제 2을 완료했습니다",
    },
    ["task3"] = {
        ["name"] = "계절과제 3",
        ["description"] = 3,
        ["info"] = "계절과제 3을 완료했습니다",
    },
    ["task4"] = {
        ["name"] = "계절과제 4",
        ["description"] = 4,
        ["info"] = "계절과제 4을 완료했습니다",
    },
    ["task5"] = {
        ["name"] = "계절과제 5",
        ["description"] = 5,
        ["info"] = "계절과제 5을 완료했습니다",
    },
    ["task6"] = {
        ["name"] = "계절과제 6",
        ["description"] = 6,
        ["info"] = "계절과제 6을 완료했습니다",
    },
}

STRINGS.PERKS={
    -- # ATTRIBUTE
    ["hungerup"] = {
        ["name"]="허기 +",
        ["description"]="허기를 "..allachiv_coindata["hungerup"].." 증가시킵니다",
    },
    ["healthup"] = {
        ["name"]="체력 +",
        ["description"]="체력을 "..allachiv_coindata["healthup"].." 증가시킵니다",
    },
    ["sanityup"] = {
        ["name"]="정신력 +",
        ["description"]="정신력을 "..allachiv_coindata["sanityup"].." 증가시킵니다",
    },
    ["healthregenup"] = {
        ["name"]="체력재생량 +",
        ["description"]="체력 재생량을 "..allachiv_coindata["healthregenup"].."/s 증가시킵니다 ",
    },
    ["hungerrateup"] = {
        ["name"]="허기감소량 -",
        ["description"]="허기감소량을 "..(math.ceil(allachiv_coindata["hungerrateup"]*100)).."% 감소시킵니다",
    },
    ["sanityregenup"] = {
        ["name"]="정신력회복량 +",
        ["description"]="정신력 회복량을 "..allachiv_coindata["sanityregenup"].."/s 증가시킵니다 ",
    },
    ["speedup"] = {
        ["name"]="속도 +",
        ["description"]="이동속도를 "..(math.ceil(allachiv_coindata["speedup"]*100)).."% 증가시킵니다",
    },
    ["absorbup"] = {
        ["name"]="방어력 +",
        ["description"]="방어력을 "..(math.ceil(allachiv_coindata["absorbup"]*100)).."% 증가시킵니다",
    },
    ["damageup"] = {
        ["name"]="대미지 +",
        ["description"]="대미지를 "..(math.ceil(allachiv_coindata["damageup"]*100)).."% 증가시킵니다",
    },
    ["planarabsorbup"] = {
        ["name"]="평면 방어력 +",
        ["description"]="평면 방어력 +"..allachiv_coindata["planarabsorbup"],
    },
    ["planardamageup"] = {
        ["name"]="평면 대미지 +",
        ["description"]="평면 대미지 +"..allachiv_coindata["planardamageup"],
    },
    ["criticalup"] = {
        ["name"]="크리티컬 확률 +",
        ["description"]="두배의 대미지를 줄 확률을 "..(math.ceil(allachiv_coindata["criticalup"]*100)).."% 증가시킵니다",
    },
    ["criticaldmgup"] = {
        ["name"]="Critical Damage +",
        ["description"]="Increase critical damage by "..(math.ceil(allachiv_coindata["criticaldmgup"]*100)).."%",
    },
    ["lifestealup"] = {
        ["name"]="생명력흡수 +",
        ["description"]="생명력흡수량을 "..(math.ceil(allachiv_coindata["lifestealup"]*1000)/10).."% 부여합니다",
    },
    ["fireflylightup"] = {
        ["name"]="희미한 빛 +",
        ["description"]="반경이 커지면서 주위에 빛을 발산합니다.",
    },
    ["scaleup"] = {
        ["name"]="크기 +",
        ["description"]="캐릭터의 크기를 "..(math.ceil(allachiv_coindata["scaleup"]*100)).."% 증가시킵니다",
    },
    ["xpmultup"] = {
        ["name"]="XP Multiplier +",
        ["description"]="Increase the XP gained by "..(math.ceil(allachiv_coindata["xpmultup"]*100)).."%",
    },
    ["repairitemup"] = {
        ["name"]="나노봇 +",
        ["description"]="장착된 무기와 방어구의 내구도를 천천히 회복시킵니다",
    },
    ["repairmagiup"] = {
        ["name"]="대마법사 +",
        ["description"]="장착된 마법장비의 내구도를 천천히 회복시킵니다",
    },
    ["repairfoodup"] = {
        ["name"]="상쾌함 +",
        ["description"]="인벤토리의 부패하는 아이템이 천천히 신선해집니다.",
    },
    ["krampussackup"] = {
        ["name"]="자루 찾는 사람",
        ["description"]="크람푸스가방의 드롭확률을 "..(math.ceil(allachiv_coindata["krampussackup"]*100)).."% 증가시킵니다",
    },
    -- # ABILITY
    ["nomoist"] = {
        ["name"]="내수성",
        ["description"]="비로부터 젖음을 방지합니다",
    },
    ["icemaster"] = {
        ["name"]="추위내성",
        ["description"]="추위에 면역을 가집니다",
    },
    ["firemaster"] = {
        ["name"]="더위내성",
        ["description"]="더위에 면역을 가집니다",
    },
    ["fastworker"] = {
        ["name"]="빠른 손",
        ["description"]="수확과 제작을 빠르게합니다",
    },
    ["minefaster"] = {
        ["name"]="오함마",
        ["description"]="돌을 즉시 채광합니다",
    },
    ["chopfaster"] = {
        ["name"]="전기톱",
        ["description"]="나무를 즉시 베어냅니다",
    },
    ["fishfaster"] = {
        ["name"]="어부",
        ["description"]="연못의 고기를 즉시 잡습니다.",
    },
    ["cookfaster"] = {
        ["name"]="빠른요리",
        ["description"]="냄비요리를 즉시 완료합니다",
    },
    ["warlychef"] = {
        ["name"]="요리 전문가",
        ["description"]="빨간색 주방용품을 사용할 수 있는 능력을 얻습니다",
    },
    ["trinketowner"] = {
        ["name"]="메멘토의축복",
        ["description"]="장난감을 장착해 능력을 얻을 수 있습니다",
    },
    ["strongergrip"] = {
        ["name"]="세게 쥐기",
        ["description"]="손에 쥔 물건을 놓치지 않습니다",
    },
    ["doublehealed"] = {
        ["name"]="빠른 회복",
        ["description"]="치유 아이템의 치유량 2배",
    },
    ["doublepick"] = {
        ["name"]="수확자",
        ["description"]="채집량을 두배로 늘려줍니다",
    },
    ["doubledrop"] = {
        ["name"]="황금 고블린",
        ["description"]="몬스터를 처치할때 두 배의 전리품을 획득합니다",
    },
    ["doubleworkdrop"] = {
        ["name"]="효과적인 작업자",
        ["description"]="나무와 바위에서 두배의 전리품을 얻습니다",
    },
    ["buildcheaper"] = {
        ["name"]="모서리 자르기",
        ["description"]="아이템 제작에 절반의 재료를 사용합니다",
    },
    ["supercritter"] = {
        ["name"]="Super Pet",
        ["description"]="Critter following you will gain additional passives",
    },
    ["blueprintextractor"] = {
        ["name"]="인간 지도제작자",
        ["description"]="일부 종이를 일부 재료로 분해할 수 있음",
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
        ["name"]="달수정을 먹는자",
        ["description"]="보석이 박힌 달수정을 먹으면 영구적인 스탯을 얻습니다",
    },
    ["expertwilson2"] = {
        ["name"]="인피니티 스톤",
        ["description"]="인벤토리에 보석이 있으면 이로움을 얻습니다",
    },
    ["expertwes1"] = {
        ["name"]="웃긴 녀석",
        ["description"]="경험치 100%를 추가로 얻습니다",
    },
    ["expertwes2"] = {
        ["name"]="농담이야",
        ["description"]="더 많은 풍선을 만들 수 있습니다",
    },
    ["expertwoodie1"] = {
        ["name"]="길들인 야수",
        ["description"]="모든 변이를 제어합니다",
    },
    ["expertwoodie2"] = {
        ["name"]="인간 비버",
        ["description"]="여러종류의 나무를 먹어 스탯을 얻습니다",
    },
    ["expertwoodie3"] = {
        ["name"]="변신 스테로이드",
        ["description"]="더 강력한 변신",
    },
    ["expertwinona1"] = {
        ["name"]="건축가",
        ["description"]="고급 건축물 건축가능",
    },
    ["expertwinona2"] = {
        ["name"]="Flagbearer",
        ["description"]="Can build Flags banners structure",
    },
    ["expertwebber1"] = {
        ["name"]="거미 부르미",
        ["description"]="거미모자를 착용하는 동안 임의의 거미를 스폰합니다",
    },
    ["expertwebber2"] = {
        ["name"]="푹신한 속삭임",
        ["description"]="푹신한 집을 만들 수 있고 푹신한 친구가 될 수 있습니다",
    },
    ["expertwebber3"] = {
        ["name"]="거미여왕의 축복",
        ["description"]="특별한 마스크를 만들 수 있습니다",
    },
    ["expertwx1"] = {
        ["name"]="WX-24",
        ["description"]="최대소켓을 24로 증가시킵니다",
    },
    ["expertwx2"] = {
        ["name"]="WX-99",
        ["description"]="회로를 뽑을때 회로의 내구도가 감소하지 않습니다",
    },
    ["expertwx4"] = {
        ["name"]="J4-M5",
        ["description"]="새로운 생물 데이터를 스캔할 수 있는 업그레이드된 J1-M1을 제작할 수 있습니다.",
    },
    ["expertwillow3"] = {
        ["name"]="헤파이스토스의 축복",
        ["description"]="특수 무기 제작 가능",
    },
    ["expertwillow4"] = {
        ["name"]="엠버 영혼",
        ["description"]="미묘한 엠버를 사용하여 새로운 주문을 시전할 수 있습니다.",
    },
    ["expertwathg1"] = {
        ["name"]="제우스의 축복",
        ["description"]="특수 무기 제작 가능",
    },
    ["expertwathg2"] = {
        ["name"]="오페라 디바",
        ["description"]="더 많은 전투 노래를 만들 수 있습니다.",
    },
    ["expertwendy1"] = {
        ["name"]="(불)안정적인 혼합물",
        ["description"]="더 강력한 유령 비약",
    },
    ["expertwendy2"] = {
        ["name"]="마법의 비약",
        ["description"]="새로운 비약을 만들 수 있습니다",
    },
    ["expertwendy3"] = {
        ["name"]="유령의 유대",
        ["description"]="시스턴 추가 효과 획득",
    },
    ["expertwolf1"] = {
        ["name"]="기가차드",
        ["description"]="쉽게 마이티 상태가 됩니다",
    },
    ["expertwolf2"] = {
        ["name"]="아레스 축복",
        ["description"]="특수 무기 제작 가능",
    },
    ["expertwalter1"] = {
        ["name"]="워비 스테로이드 온",
        ["description"]="영원히 큰 워비로 유지합니다 (?)",
    },
    ["expertwalter3"] = {
        ["name"]="헤르메스의 축복",
        ["description"]="특수 도구 제작 가능",
    },
    ["expertwalter4"] = {
        ["name"]="새총 신동",
        ["description"]="특수 새총 탄약을 제작 할 수 있습니다",
    },
    ["expertwicker2"] = {
        ["name"]="마법책 1장",
        ["description"]="더 강력한 마법책",
    },
    ["expertwicker3"] = {
        ["name"]="마법책 2장",
        ["description"]="더 많은 책을 만들수 있습니다",
    },
    ["expertwaxwell2"] = {
        ["name"]="고스족",
        ["description"]="그림자에게 +50%대미지, 50%뎀감 / 달에게 -20%대미지 +20%받는피해증가",
    },
    ["expertwaxwell3"] = {
        ["name"]="에레보스의 축복",
        ["description"]="특수 도구 제작 가능",
    },
    ["expertwaxwell4"] = {
        ["name"]="Cursed knowledge",
        ["description"]="Can use codex umbra to cast new spells",
    },
    ["expertwarly3"] = {
        ["name"]="준비된 요리사",
        ["description"]="특수 무기 제작 가능",
    },
    ["expertwarly4"] = {
        ["name"]="교양있는 요리사",
        ["description"]="새로운 음식을 요리 할 수 있는 새로운 휴대용 그릴을 제작 할 수 있습니다",
    },
    ["expertworm1"] = {
        ["name"]="페르세포네의 축복",
        ["description"]="특수 도구 제작 가능",
    },
    ["expertworm2"] = {
        ["name"]="똥손",
        ["description"]="손으로 식물을 비옥하게 할 수 있습니다",
    },
    ["expertwortox1"] = {
        ["name"]="스위프트 블링크",
        ["description"]="지도에서의 이동에 사용되는 영혼을 아무리 멀어도 5개로 만들어줍니다",
    },
    ["expertwortox3"] = {
        ["name"]="하데스의 축복",
        ["description"]="특별한 무기를 얻을 수 있습니다",
    },
    ["expertwanda1"] = {
        ["name"]="긴장을 풀 시간",
        ["description"]="이제 5개의 더 많은 시계와 케이스를 만들 수 있습니다",
    },
    ["expertwanda2"] = {
        ["name"]="더 많은 휴식 시간",
        ["description"]="더 강한 회중 시계",
    },
    ["expertwurt1"] = {
        ["name"]="포세이돈 축복",
        ["description"]="특수 무기와 머리방어구 제작 가능",
    },
    ["expertwurt2"] = {
        ["name"]="어인 여왕",
        ["description"]="어인왕이 월드에 있을때 150%의 대미지증가와 어인친위대를 얻습니다",
    },
    ["expertwonk1"] = {
        ["name"]="원숭이 발",
        ["description"]="웡키는 땅을 파고 이동할 수 있습니다.",
    },
    ["expertwonk2"] = {
        ["name"]="원숭이 섬의 진정한 힘",
        ["description"]="웡키는 인벤토리에 저주받은 장신구가 많을수록 강해집니다.",
    },
    -- # CRAFT
    ["ancientstation"] = {
        ["name"]="고대 건축가",
        ["description"]="고대 사이비 장치 아이템 제작 가능",
    },
    ["lunarcraft"] = {
        ["name"]="달의 기사",
        ["description"]="달 아이템 제작 가능",
    },
    ["pearlcraft"] = {
        ["name"]="진주의 베프",
        ["description"]="진주 거래 아이템 제작 가능",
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
        ["name"]="미친 과학자",
        ["description"]="실험 제작 가능",
    },
    ["eventcraft"] = {
        ["name"]="축하해!",
        ["description"]="새해 이벤트 아이템 제작 가능",
    },
    ["carnivalcraft"] = {
        ["name"]="축제다!",
        ["description"]="카니발 이벤트 아이템 제작 가능",
    },
    ["klaussackbuilder"] = {
        ["name"]="크리스마스 선물",
        ["description"]="전리품보따리 및 사슴뿔 제작 가능",
    },
    ["bossitemcraft"] = {
        ["name"]="전설적인 대장장이",
        ["description"]="보스 장비 아이템 제작 가능",
    },
    ["dencraft"] = {
        ["name"]="몬스터볼",
        ["description"]="동물의 집을 만들 수 있습니다.",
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
        ["name"]="신선한 시작",
        ["description"]="배고픔, 건강 및 정신력을 최대로 설정",
    },
    ["reviveall"] = {
        ["name"]="네크로멘서",
        ["description"]="모든 플레이어 부활",
    },
    ["levelup"] = {
        ["name"]="숙련된 모험가",
        ["description"]="즉시 500 XP 획득",
    },
    ["material"] = {
        ["name"]="준비된 모험가",
        ["description"]="기본 자원 및 음식을 줍니다",
    },
    ["robinegg"] = {
        ["name"]="효도 각인",
        ["description"]="로빈의 알을 얻습니다",
    },
    ["killhound"] = {
        ["name"]="꺼져 하운드!",
        ["description"]="근처의 모든 사냥개를 죽입니다",
    },
    ["openrift"] = {
        ["name"]="The Other Dimension",
        ["description"]="Spawn a rift",
    },
    -- # GLOBAL
    ["eternalcage"] = {
        ["name"]="불사조의 축복",
        ["description"]="새장 속의 새가 죽지 않습니다",
    },
    ["eternalicebox"] = {
        ["name"]="시간의 냉장고",
        ["description"]="냉장고에 담긴 음식이 신선함을 되찾습니다.",
    },
    ["eternalthermal"] = {
        ["name"]="인피니티 스톤?",
        ["description"]="보온석 내구도 무한",
    },
    ["easyfarm"] = {
        ["name"]="과잉 비료",
        ["description"]="농작물의 거대작물화가 쉬워집니다",
    },
    ["easybeef"] = {
        ["name"]="비팔로 사육사",
        ["description"]="비팔로를 길들이기 쉬워집니다",
    },
    ["icyweed"] = {
        ["name"]="얼음처럼 시원한",
        ["description"]="겨울에 나무나 그루터기에서 얼음회전초를 무작위로 생성합니다",
    },
    ["bosshunting"] = {
        ["name"]="거인의 통치",
        ["description"]="Suspicious dirt pile now can track new special boss",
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
        ["name"]="더 크게",
        ["description"]="생존 일수에 따라 보스 HP 규모가 달라집니다",
    },
    ["bossdmg"] = {
        ["name"]="더 강하게",
        ["description"]="생존 일수에 따라 보스 대미지가 달라집니다",
    },
    ["mermbuff"] = {
        ["name"]="솟아라 어인",
        ["description"]="생존 일수에 따라 어인의 HP 및 대미지가 달라집니다",
    },
    ["spiderbuff"] = {
        ["name"]="거미 침입",
        ["description"]="생존 일수에 따라 거미의 HP 및 대미지가 달라집니다",
    },
    ["riftcontroller"] = {
        ["name"]="Rift Manager",
        ["description"]="World behave like a there are rifts open",
    },
}

STRINGS.UI.CRAFTING_FILTERS.REWARD = "보상"
STRINGS.CHEAT_ACTIVATED = "치트가 활성화되어 자동으로 9999포인트를 획득합니다"
STRINGS.CHARACTERS.GENERIC.NOT_BLESSED = "I am not blessed to use this"
-- KLAUS_SACK
STRINGS.RECIPE_DESC.KLAUS_SACK = "네 번째 차원을 포함합니다."
STRINGS.RECIPE_DESC.DEER_ANTLER1 = "눈 없는 사슴의 뿔"
-- DENCRAFT
STRINGS.RECIPE_DESC.RABBITHOLE = "토끼집"
STRINGS.RECIPE_DESC.TALLBIRDNEST = "키다리 새 둥지"
STRINGS.RECIPE_DESC.HOUNDMOUND = "하운드 마운드"
STRINGS.RECIPE_DESC.MOLEHILL = "굴"
STRINGS.RECIPE_DESC.CATCOONDEN = "속이 빈 그루터기"
STRINGS.RECIPE_DESC.MONKEYBARREL = "스플루몽키 포드"
STRINGS.RECIPE_DESC.SLURTLEHOLE = "슬러틀 마운드"
STRINGS.RECIPE_DESC.WALRUS_CAMP = "해마 캠프"
STRINGS.RECIPE_DESC.WASPHIVE = "킬러 비 하이브"
STRINGS.RECIPE_DESC.OCEANVINE_COCOON = "바다 스트라이더 네스트"
STRINGS.RECIPE_DESC.SPIDERHOLE = "수필라마이트"
STRINGS.RECIPE_DESC.MOONSPIDERDEN = "부서진 거미 구멍"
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
STRINGS.NAMES.BALLOON_BEEFALO = "비팔로 벌룬"
STRINGS.RECIPE_DESC.BALLOON_BEEFALO = "팝핑에 서프라이즈!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BEEFALO = "그들은 어떻게 떠 있습니까?"
STRINGS.NAMES.BALLOON_BUNNYMAN = "버니맨 풍선"
STRINGS.RECIPE_DESC.BALLOON_BUNNYMAN = "군대가 나타날 수 있습니다!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BUNNYMAN = "그들은 어떻게 떠 있습니까?"
STRINGS.NAMES.BALLOON_BUTTERFLY = "나비 풍선"
STRINGS.RECIPE_DESC.BALLOON_BUTTERFLY = "꽃향기풍선"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BUTTERFLY = "그들은 어떻게 떠 있습니까?"
STRINGS.NAMES.BALLOON_HOUND = "하운드 벌룬"
STRINGS.RECIPE_DESC.BALLOON_HOUND = "약간의 장난은 아프지 않을거야"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_HOUND = "그들은 어떻게 떠 있습니까?"
STRINGS.NAMES.BALLOON_MERM = "메르 풍선"
STRINGS.RECIPE_DESC.BALLOON_MERM = "사랑하는 사람이 있을지도?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_MERM = "그들은 어떻게 떠 있습니까?"
STRINGS.NAMES.BALLOON_PIG = "돼지 풍선"
STRINGS.RECIPE_DESC.BALLOON_PIG = "왕을 위한 완벽한 선물"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_PIG = "그들은 어떻게 떠 있습니까?"
STRINGS.NAMES.BALLOON_TENTACLE = "촉수 풍선"
STRINGS.RECIPE_DESC.BALLOON_TENTACLE = "일종의 무기"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_TENTACLE = "그들은 어떻게 떠 있습니까?"
STRINGS.NAMES.BALLOON_SPIDER = "거미 풍선"
STRINGS.RECIPE_DESC.BALLOON_SPIDER = "이걸로 거미줄을 몰래 지나갈 수 있어"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_SPIDER = "그들은 어떻게 떠 있습니까?"
-- WEBBER MASKS
STRINGS.NAMES.FLUFFYHOUSE = "푹신한 집"
STRINGS.RECIPE_DESC.FLUFFYHOUSE = "왕실 보풀."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FLUFFYHOUSE = "나는 그 안에 무엇이 숨어 있는지 궁금합니다."
STRINGS.ACTIONS.CALLFLUFFY = "푹신한 부름"
STRINGS.CHARACTERS.GENERIC.CALLFLUFFYFAIL1 = "푹신한 휴식 시간이 더 필요합니다"
STRINGS.CHARACTERS.GENERIC.CALLFLUFFYFAIL2 = "푹신함은 마을 밖에 있습니다"
STRINGS.ACTIONS.WEBBERMASKING = "마스크 쓰기"
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.CAST_SPELLBOOK.NO_RECIPE = "그 종류의 거미를 먼저 연구해야합니다"
STRINGS.NAMES.WEBBERMASK_NORMAL = "거미 마스크"
STRINGS.RECIPE_DESC.WEBBERMASK_NORMAL = "웹 크롤러와 혼합하십시오."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_NORMAL = "이미 할로윈입니까??"
STRINGS.NAMES.WEBBERMASK_WARRIOR = "병정거미 마스크"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_WARRIOR = "나는 이것이 나에게 spidey sense를주기를 바랍니다."
STRINGS.NAMES.WEBBERMASK_DROPPER = "땅밑대롱거미 마스크"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_DROPPER = "속임수 나 치료에 적합합니다. "
STRINGS.NAMES.WEBBERMASK_HIDER = "동굴 거미 마스크 "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_HIDER = "못생긴 얼굴을 덮으려면."
STRINGS.NAMES.WEBBERMASK_SPITTER = "침뱉기 거미 마스크 "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_SPITTER= "그건 거미의 침을 뱉는 이미지입니다."
STRINGS.NAMES.WEBBERMASK_MOON = "조각난 거미 마스크 "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_MOON = "너무 무섭게 생겼어!"
STRINGS.NAMES.WEBBERMASK_HEALER = "간호사 거미 마스크 "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_HEALER = "진정되고 있습니다."
STRINGS.NAMES.WEBBERMASK_WATER = "소금쟁이 거미 마스크"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_WATER = "음!젖은 이유는 무엇입니까??"
STRINGS.NAMES.WEBBERMASK_POISON = "독거미 마스크"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_POISON = "내 얼굴이 이걸 입고 가려워요"
-- WENDY
STRINGS.NAMES.GHOSTLYELIXIR_TEMPERATURE = "온도 조절 혈청"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_TEMPERATURE = "따뜻하지만 어느 정도는 춥기도 해요."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_TEMPERATURE = "아이스 핫 커피처럼."
STRINGS.NAMES.GHOSTLYELIXIR_SLOW = "꾸밈 운동에너지"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_SLOW = "움직임을 감속시키는 전하를 포함합니다.."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_SLOW = "쫓거나 쫓길 때 도움이 될 것입니다.."
STRINGS.NAMES.GHOSTLYELIXIR_CHASNILUNAR = "달빛의 비약"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_CHASNILUNAR = "천상의 마법에 걸린 액체."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_CHASNILUNAR = "이것은 다른 세계와 교감하기 위한 것."
STRINGS.NAMES.GHOSTLYELIXIR_CHASNISHADOW = "음주 한계점"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_CHASNISHADOW = "내면에 도사리고 있는 그림자와 맞서라."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_CHASNISHADOW = "영원한 어둠의 정수로 반짝입니다."
STRINGS.CHARACTERS.GENERIC.SISTURN_TELE_FAIL = "난 못해."
-- WOODIE
STRINGS.CHARACTERS.GENERIC.WOODIE_TRANSFORM_FAIL = "아직 변신 못해요."
-- ZEUS BLESSING
STRINGS.NAMES.THUNDER_HAT = "아스트랩 티아라"
STRINGS.RECIPE_DESC.THUNDER_HAT = "반짝이는 헤드기어"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_HAT = "신이 내린 힘"
STRINGS.NAMES.THUNDER_SPEAR = "썬더볼트"
STRINGS.RECIPE_DESC.THUNDER_SPEAR = "번쩍이는 검"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_SPEAR = "이 유물이 얼마나 오래된 것인지 궁금합니다."
STRINGS.CHARACTERS.GENERIC.THUNDER_SPEAR_FAIL = "더 많은 전력이 필요합니다."
STRINGS.NAMES.THUNDER_ARMOR = "토르의 망토"
STRINGS.RECIPE_DESC.THUNDER_ARMOR = "반짝이는 케이프"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_ARMOR = "전사에 걸맞은 망토!"
-- HEPHAESTUS BLESSING
STRINGS.NAMES.FIRE_HAT = "용머리 모자"
STRINGS.RECIPE_DESC.FIRE_HAT = "불용머리 카르카스"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_HAT = "용을 죽일 수 있는 사람이 있어?"
STRINGS.NAMES.FIRE_SPEAR = "헤파이스토스의 검"
STRINGS.RECIPE_DESC.FIRE_SPEAR = "특수금속으로 벼려낸 검"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_SPEAR = "헤파이스토스가 단조한거야"
STRINGS.NAMES.FIRE_ARMOR = "나츠 스카프"
STRINGS.RECIPE_DESC.FIRE_ARMOR = "드래곤 슬레이어 스카프"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_ARMOR = "한때 전설의 파이어 드래곤 슬레이어가 사용했어"
STRINGS.NAMES.FIRE_STAFF = "메테오 스태프"
STRINGS.RECIPE_DESC.FIRE_STAFF = "더 강한 불꽃 지팡이"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_STAFF = "손잡이에는 다음과 같은 내용이 있습니다. '어린이의 손이 닿지 않는 곳에 보관하십시오.'"
STRINGS.CHARACTERS.GENERIC.FIRE_STAFF_FAIL_1 = "더 큰 불이 필요해."
STRINGS.CHARACTERS.GENERIC.FIRE_STAFF_FAIL_2 = "난 헤파이스토스의 축복을 받지 못했어"
STRINGS.NAMES.FIRE_ROCK = "헤파이스토스의 금속"
STRINGS.RECIPE_DESC.FIRE_ROCK = "강력한 무기를 만들기 위한 귀금속."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_ROCK = "화염광석입니다."
-- EXPERTWILLOW4
STRINGS.WILLOW_SPELL_REMNANT = "불의 잔재 (3 엠버)"
STRINGS.WILLOW_SPELL_BLINK = "근처 잔여물 활성화 (0 엠버)"
STRINGS.WILLOW_SPELL_TELEPORT = "먼 잔재 활성화 (0 엠버)"
STRINGS.WILLOW_SPELL_SHIELD = "화염 방어 (2 엠버)"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NO_EMBER = "잔재를 찾을 수 없습니다"
-- ARES BLESSING
STRINGS.NAMES.MARBLED_SPEAR = "마블 햄 배트"
STRINGS.RECIPE_DESC.MARBLED_SPEAR = "무기를 만들려면 음식이 필요하다"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_SPEAR = "물건을 때리기 위해."
STRINGS.NAMES.MARBLED_ARMOR = "아레스의 흉갑"
STRINGS.RECIPE_DESC.MARBLED_ARMOR = "추가 중량 갑옷"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_ARMOR = "무거운 작업.."
STRINGS.NAMES.MARBLED_HAT ="글래디에이터 가레아"
STRINGS.RECIPE_DESC.MARBLED_HAT = "피의 투기장에서 싸우기 위한 투구."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_HAT = "사나워 보이는 투구"
-- EREBUS BLESSING
STRINGS.NAMES.SHADOW_AXE = "그림자 도끼"
STRINGS.RECIPE_DESC.SHADOW_AXE = "정신을 꺾어라"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_AXE = "누군가가 이것을 사용하는 이유는 무엇입니까? 끔찍합니다."
STRINGS.NAMES.SHADOW_PICKAXE = "그림자 곡괭이"
STRINGS.RECIPE_DESC.SHADOW_PICKAXE = "마음을 무너뜨리십시오."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_PICKAXE = "누군가가 이것을 사용하는 이유는 무엇입니까? 끔찍합니다."
STRINGS.NAMES.SHADOW_HAMMER = "그림자 해머"
STRINGS.RECIPE_DESC.SHADOW_HAMMER = "정신을 박살냅니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_HAMMER = "누군가가 이것을 사용하는 이유는 무엇입니까? 끔찍합니다."
STRINGS.NAMES.SHADOW_SHOVEL = "그림자 삽"
STRINGS.RECIPE_DESC.SHADOW_SHOVEL = "너의 마음을 퍼낼꺼야."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_SHOVEL = "이걸 왜쓰는거야? 정말 끔찍해."
STRINGS.NAMES.SHADOW_PITCHFORK = "그림자 갈퀴"
STRINGS.RECIPE_DESC.SHADOW_PITCHFORK = "마음을 찔러."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_PITCHFORK = "이걸 왜쓰는거야? 정말 끔찍해."
STRINGS.NAMES.SHADOW_OAR = "그림자 노"
STRINGS.RECIPE_DESC.SHADOW_OAR = "니 마음에 물을 튀겨"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_OAR = "이걸 왜쓰는거야? 정말 끔찍해."
STRINGS.NAMES.SHADOW_SCYTHE = "그림자 낫"
STRINGS.RECIPE_DESC.SHADOW_SCYTHE = "네 맘을 베어버릴거야."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_SCYTHE = "이걸 왜쓰는거야? 정말 끔찍해."
-- EXPERTWAXWELL4
STRINGS.WAXWELL_SPELL_HEAL = "Shadow Wave"
STRINGS.WAXWELL_SPELL_LIGHT = "Shadow Wisp"
STRINGS.WAXWELL_SPELL_INVULNERABILITY = "Shadow Realm"
STRINGS.WAXWELL_SPELL_ACHIEVEMENT = "Shadow Ambition"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NOT_ENOUGH_SANITY = "Im not sane enough to do that"
-- 위노나
STRINGS.NAMES.CHASNI_BASEFAN = "진동 팬"
STRINGS.RECIPE_DESC.CHASNI_BASEFAN = "건초열을 완화하고 건조한 상태를 유지합니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPRINKLER = "물을 위한 것이라고 생각하십니까?"
STRINGS.NAMES.CHASNI_SPRINKLER = "스프링클러"
STRINGS.RECIPE_DESC.CHASNI_SPRINKLER = "식물에 물을 줍니다."
STRINGS.NAMES.CHASNI_CITY_LAMP = "램프 포스트"
STRINGS.RECIPE_DESC.CHASNI_CITY_LAMP = "내가 이것을 만들 수 있다는 것이 믿기지 않습니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP.GENERIC = "일반 화재. 과학이 개입되지 않았습니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP.ON = "무광."
STRINGS.NAMES.CHASNI_PUGALISK_TRAPDOOR = "푸갈리스크 구멍"
STRINGS.RECIPE_DESC.CHASNI_PUGALISK_TRAPDOOR = "전리품 텔레포터"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PUGALISK_TRAPDOOR = "불길해 보입니다."
STRINGS.ROPEMAKER = "로프 제조기 3000"
STRINGS.NAMES.ROPEMAKER = "로프 메이커 3000"
STRINGS.RECIPE_DESC.ROPEMAKER = "건축가를 위한 로프 제작 기계"
STRINGS.BOARDSMAKER = "보드 메이커 3000"
STRINGS.NAMES.BOARDSMAKER = "보드 메이커 3000"
STRINGS.RECIPE_DESC.BOARDSMAKER = "건축가를 위한 목재 제조 기계"
STRINGS.CUTSTONEMAKER = "절단 석재 제조기 3000"
STRINGS.NAMES.CUTSTONEMAKER = "석재 제조기 3000 절단"
STRINGS.RECIPE_DESC.CUTSTONEMAKER = "건축가를 위한 석재 제작 기계"
STRINGS.GEMMAKER = "젬 메이커 3000"
STRINGS.NAMES.GEMMAKER = "보석 제조기 3000"
STRINGS.RECIPE_DESC.GEMMAKER = "건축가를 위한 보석 제조 기계"
STRINGS.NAMES.CHASNI_TELEBRELLA = "텔레브렐라"
STRINGS.NAMES.CHASNI_TELIPAD = "텔리패드"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TELIPAD = "과학과 함께 작동합니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TELEBRELLA = "여기서 멀리 쏴버려!"
STRINGS.RECIPE_DESC.CHASNI_TELEBRELLA = "혁신적인 워커"
STRINGS.RECIPE_DESC.CHASNI_TELIPAD = "혁신적인 플랫폼"
STRINGS.NAMES.CHASNI_THUMPER = "덤퍼"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_THUMPER = "나를 위해 모든 노력을 다합니다."
STRINGS.RECIPE_DESC.CHASNI_THUMPER = "혁신적인 수확기"
STRINGS.ACTIONS.CHASNI_SMELT = "제련"
STRINGS.NAMES.CHASNI_SMELTER = "제련소"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SMELTER = "나는 그 냄새를 맡았다!"
STRINGS.RECIPE_DESC.CHASNI_SMELTER = "무기와 방어구 요리용"
STRINGS.NAMES.PROPELOMATIC = "솔트 센토매틱"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PROPELOMATIC = "추진해!"
STRINGS.RECIPE_DESC.PROPELOMATIC = "엉덩이주변으로 가!"
STRINGS.NAMES.CHRONOFLUX = "우주 유물"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHRONOFLUX = "과학적으로 종말론적인 것처럼 보입니다."
STRINGS.RECIPE_DESC.CHRONOFLUX = "복잡한 형태의 시계 장치야."
STRINGS.NAMES.ACCOMPLISHRINE = "트로피"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ACCOMPLISHRINE = "나는 그것을 쓰고 싶고, 내가 그랬다는 것을 세상이 알았으면 좋겠다.."
STRINGS.RECIPE_DESC.ACCOMPLISHRINE = "스피드 러너를 위한 타이머."
STRINGS.CHARACTERS.GENERIC.ACCOMPLISHRINESUCCESS = "갈기 시작하자!"
STRINGS.NAMES.CRAFTERCHEST = "Crafting Chest "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CRAFTERCHEST = "This will come in handy when doing handiwork."
STRINGS.RECIPE_DESC.CRAFTERCHEST = "A chest built by a builder, for a builder. (max 1 per shard)."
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
STRINGS.NAMES.CHASNI_MAGNIFYING_GLASS = "확대경"
STRINGS.RECIPE_DESC.CHASNI_MAGNIFYING_GLASS = "발견을 위한 훌륭한 도구입니다"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MAGNIFYING_GLASS = "과학이 기다립니다!"
STRINGS.ACTIONS.CHASNI_RESEARCH = "연구"
STRINGS.CHARACTERS.GENERIC.CHASNI_MAGNIFYING_GLASS_FAIL_1 = "이미 최근에 그것을 조사했습니다."
STRINGS.CHARACTERS.GENERIC.CHASNI_MAGNIFYING_GLASS_FAIL_2 = "그것을 조사할 수 없습니다."
STRINGS.NAMES.WETPAPER = "젖은 고추"
STRINGS.RECIPE_DESC.WETPAPER = "젖은 파피루스"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WETPAPER = "연구 과정에서 발생한 오류를 지우기 위해."
STRINGS.ACTIONS.CHASNI_WIPE = "와이프"
STRINGS.NAMES.CAMPINGBAG = "등산용 배낭"
STRINGS.RECIPE_DESC.CAMPINGBAG = "캠핑용 가방."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CAMPINGBAG = "너무 많이 가질 수 없습니다!"
STRINGS.NAMES.ADVENTURE_HAT = "피스 헬멧"
STRINGS.RECIPE_DESC.ADVENTURE_HAT = "적절한 모험 모자."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ADVENTURE_HAT = "적절한 모험 모자."
STRINGS.NAMES.CHASNI_SLINGSHOT_SPLITSHOT = "Splitshot Slingshot"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOT_SPLITSHOT = "BFS slingshot"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOT_SPLITSHOT = "Peeeeew peeeeew!"
STRINGS.NAMES.CHASNI_SLINGSHOT_GEREMINATE = "Multishot Slingshot"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOT_GEREMINATE = "DFS slingshot."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOT_GEREMINATE = "Pew pew pew pew pew!"
-- AMMO
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_BOMB = "폭발탄"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_BOMB = "펑!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_BOMB = "폭발하세요!"
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_EGG = "둥근 부화"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_EGG = "안에 새가 있습니다"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_EGG = "부화할까?"
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_PILLS = "알약"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_PILLS = "동료의 전투를 돕습니다"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_PILLS = "쓴맛이야."
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_LUNAR = "달 알갱이"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_LUNAR = "밝은 조약돌로 만들어졌습니다"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_LUNAR = "이 작은 자갈에 엄청난 달의 힘이 담겨있어."
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_SHADOW = "그림자 알갱이"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_SHADOW = "이상한 조약돌로 만들어졌습니다"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_SHADOW = "이 작은 자갈에 엄청난 암흑의 힘이 담겨있어."
-- WX
STRINGS.NAMES.CHASNI_WX78_SCANNER = "바이오 스캔 분석기 프로"
STRINGS.NAMES.CHASNI_WX78_SCANNER_ITEM = "바이오 스캔 분석기 프로"
STRINGS.NAMES.CHASNI_WX78_SCANNER_SUCCEEDED = "바이오 스캔 분석기 프로"
STRINGS.RECIPE_DESC.CHASNI_WX78_SCANNER_ITEM = "J1M1 후속제품"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.GENERIC = "그의 이름은 제임스입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.HUNTING = "데이터를 가져와! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.SCANNING = "뭔가 발견한 것 같습니다."
STRINGS.NAMES.WX78MODULE_CHASNI_SAVE = "저장 보호회로"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SAVE = "무생물의 수호천사에요?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SAVE = "이 작은 장치에 너무나 많은 과학이 담겨있어요."
STRINGS.NAMES.WX78MODULE_CHASNI_EXP = "경험 회로"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_EXP = "더 빠른 경험을위해 향상된 AI"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_EXP = "이 작은 장치에 너무나 많은 과학이 담겨있어요."
STRINGS.NAMES.WX78MODULE_CHASNI_ACHIEV = "성취 회로"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_ACHIEV = "고성능 록봇용"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_ACHIEV = "이 작은 장치에 너무나 많은 과학이 담겨있어요."
STRINGS.NAMES.WX78MODULE_CHASNI_MOON_SOUL = "게슈탈트 회로"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_MOON_SOUL = "달의 영혼을 끌이들이곤 합니다"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_MOON_SOUL = "이 작은 장치에 너무나 많은 과학이 담겨있어요."
STRINGS.NAMES.WX78MODULE_CHASNI_MOON_SPEAR = "달의 창 회로"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_MOON_SPEAR = "달의 창이 공격하러 왔습니다"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_MOON_SPEAR = "이 작은 장치에 너무나 많은 과학이 담겨있어요."
STRINGS.NAMES.WX78MODULE_CHASNI_SHADOW_MONSTER = "그림자 회로"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SHADOW_MONSTER = "그림자를 피하세요"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SHADOW_MONSTER = "이 작은 장치에 너무나 많은 과학이 담겨있어요."
STRINGS.NAMES.WX78MODULE_CHASNI_SHADOW_SHIELD = "어둠의 방패 회로"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SHADOW_SHIELD = "어둠의 방패가 보호하러 왔습니다"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SHADOW_SHIELD = "이 작은 장치에 너무나 많은 과학이 담겨있어요."
-- WARLY
STRINGS.NAMES.CHEFHAT = "요리사의 모자"
STRINGS.RECIPE_DESC.CHEFHAT = "요리 전문가의 모습."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHEFHAT = "고든의 모자인가요?"
STRINGS.NAMES.CHEFPACKRED = "빨간 요리사 파우치"
STRINGS.RECIPE_DESC.CHEFPACKRED = "당신의 요리를 신선하게."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHEFPACKRED = "셰프의 비법이 담긴 빨간 가방!"
STRINGS.NAMES.FRYINGPAN = "프라이팬"
STRINGS.RECIPE_DESC.FRYINGPAN = "요리사 진미를 만들기 위해."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FRYINGPAN = "그네마다 맛있는 냄새가 난다."
STRINGS.NAMES.BENTOBOX = "Bento Box"
STRINGS.RECIPE_DESC.BENTOBOX = "A tidy little lunchbox. How organized!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BENTOBOX = "Who doesn't love a boxed meal?"
STRINGS.ACTIONS.CHASNI_BOX = "Put Inside"
-- FOOD
STRINGS.NAMES.CHASNI_PORTABLEGRILLER_ITEM = "휴대용 그릴"
STRINGS.RECIPE_DESC.CHASNI_PORTABLEGRILLER_ITEM = "다양한 요리에 능숙한 요리 전문가로서 정통 전통 요리법을 만듭니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.GENERIC = "요리해주세요!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.DONE = "정말 좋은 냄새가 나요!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.COOKING_LONG = "그 식사는 시간이 좀 걸릴 것 같습니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.COOKING_SHORT = "금방 준비됩니다!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.EMPTY = "그 안에 아무것도 없을 것 같아요."
STRINGS.NAMES.CHASNI_MOONCAKE = "빙피위빙"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOONCAKE = "중추절에 즐기는 중국 디저트"
STRINGS.NAMES.CHASNI_BALUT = "발롯"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BALUT = "필리핀의 삶은 오리알"
STRINGS.NAMES.CHASNI_POPCORN = "가렛 팝콘"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POPCORN = "시카고의 고급 팝콘"
STRINGS.NAMES.CHASNI_BRIGADEIRO = "여단"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRIGADEIRO = "브라질 스페셜 초콜릿 봉봉"
STRINGS.NAMES.CHASNI_TUMPENG = "텀펭"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TUMPENG = "인도네시아 원뿔 모양 쌀 요리"
STRINGS.NAMES.CHASNI_KYIVCAKE = "키예프스키"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KYIVCAKE = "우크라이나 버터로 채워진 케이크"
STRINGS.NAMES.CHASNI_EMPANADAS = "엠빠나다"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_EMPANADAS = "라틴 아메리카 풍미 가득한 페스트리"
STRINGS.NAMES.CHASNI_KIMCHI = "오고르키 키스존"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KIMCHI = "폴란드식 오이 절임"
STRINGS.NAMES.CHASNI_ANZAC = "안작 비스킷"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANZAC = "호주 및 뉴질랜드 달콤한 귀리 쿠키"
STRINGS.NAMES.CHASNI_MOPANE = "모파인 스튜"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOPANE = "아프리카 별미"
-- SONG
STRINGS.NAMES.CHASNI_BATTLESONG_INSTANT_RECHARGE = "보난자 스탠자"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_INSTANT_RECHARGE = "더 많은 충전으로 도구를 가득 채우세요."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_INSTANT_RECHARGE = "위그프리드 전용 "
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_INSTANT_RECHARGE_BUFF = "\"멜로디로 힘을 얻으세요\""
STRINGS.NAMES.CHASNI_BATTLESONG_INSTANT_STOPMOVE = "중단된 라이트모티프"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_INSTANT_STOPMOVE = "오늘은 앙코르가 없습니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_INSTANT_STOPMOVE = "위그프리드 전용 "
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_INSTANT_STOPMOVE_BUFF = "\"강렬하고 장황한 시, 어리둥절한 청중\""
STRINGS.NAMES.CHASNI_BATTLESONG_CHANNEL_LUNAR = "셀레메네 세레나데"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_CHANNEL_LUNAR = "셀레메네를 위해."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_CHANNEL_LUNAR = "위그프리드 전용 "
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_CHANNEL_LUNAR_BUFF = "\"달이 차오르고 나의 자비가 약해집니다\""
STRINGS.NAMES.CHASNI_BATTLESONG_CHANNEL_SHADOW = "소네트의 진혼곡"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_CHANNEL_SHADOW = "당신의 영혼을 소모하는 악마의 노래"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_CHANNEL_SHADOW = "위그프리드 전용 "
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_CHANNEL_SHADOW_BUFF = "\"Ozh gluth izh. Arkosh izh-domosh.\""
STRINGS.NAMES.CHASNI_BATTLESONG_SAILOR = "해적의 찬가"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_SAILOR = "해치를 강화하세요!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_SAILOR = "위그프리드 전용 "
STRINGS.NAMES.CHASNI_BATTLESONG_LIGHTNING = "에너지 넘치는 오버튠"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_LIGHTNING = "그랜드 오페라의 핵심!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_LIGHTNING = "위그프리드 전용 "
STRINGS.NAMES.SONGFOLDER = "악보 바인더"
STRINGS.RECIPE_DESC.SONGFOLDER = "멜로디 가득"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SONGFOLDER = "여기서 곡을 들을 수 있습니다."
-- 책
STRINGS.NAMES.CHASNI_BOOK_GATHER = "자동화 101"
STRINGS.RECIPE_DESC.CHASNI_BOOK_GATHER = "수작업을 줄입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_GATHER = "더 열심히 일하지 말고 더 똑똑하게 일하세요."
STRINGS.NAMES.CHASNI_BOOK_TELEPORT = "사라지는 소녀"
STRINGS.RECIPE_DESC.CHASNI_BOOK_TELEPORT = "함께 탭한 순간이동 두루마리로 구성됨"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_TELEPORT = "어디로 갈까요?"
STRINGS.NAMES.CHASNI_BOOK_SHIELD = "경쟁 프로그래밍 3"
STRINGS.RECIPE_DESC.CHASNI_BOOK_SHIELD = "전설에 따르면 이 책은 괴물로부터 당신을 지켜줍니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_SHIELD = "안심돼요"
STRINGS.NAMES.CHASNI_BOOK_SHADOW = "암흑의 요새"
STRINGS.RECIPE_DESC.CHASNI_BOOK_SHADOW = "지식과 저주가 만나는 곳.."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_SHADOW = "위험한 가격에 힘을 약속하는 저주받은 책입니다."
STRINGS.NAMES.CHASNI_BOOK_LUNAR = "비샨티의 책"
STRINGS.RECIPE_DESC.CHASNI_BOOK_LUNAR = "지혜와 보호는 서로 얽혀 있습니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_LUNAR = "어둠에 맞서는 빛의 등대"
STRINGS.NAMES.BOOKPACK = "책가방"
STRINGS.RECIPE_DESC.BOOKPACK = "사서 필수품."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BOOKPACK ="지식이 가득함"
-- 시계
STRINGS.NAMES.WATCHCASE = "시계 케이스"
STRINGS.RECIPE_DESC.WATCHCASE = "시계 보관함"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATCHCASE = "골동품 시계를 저장합니다."
STRINGS.NAMES.CHASNI_POCKETWATCH_BLOOM = "꽃 피는 시계"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_BLOOM = "봄날처럼."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_BLOOM_FAIL = "완다만 사용 가능"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_BLOOM_FAIL = "지금은 때가 아닙니다!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM.GENERIC = "내 안에 흥미로운 과학이 많이 있을 것입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM.RECHARGING = "아직 때가 아닙니다!"
STRINGS.NAMES.CHASNI_POCKETWATCH_BURNT = "불씨 감시"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_BURNT = "여름철에 유용합니다."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_BURNT_FAIL = "완다만 사용 가능"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_BURNT_FAIL = "지금은 때가 아닙니다!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT.GENERIC = "내 안에 흥미로운 과학이 많이 있을 것입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT.RECHARGING = "아직 때가 아닙니다!"
STRINGS.NAMES.CHASNI_POCKETWATCH_CORRUPT = "손상된 시계"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_CORRUPT = "시간의 연속성을 건드리지 마세요."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_CORRUPT_FAIL = "완다만 사용 가능"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_CORRUPT_FAIL = "지금은 때가 아닙니다!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT.GENERIC = "내 안에 흥미로운 과학이 많이 있을 것입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT.RECHARGING = "아직 때가 아닙니다!"
STRINGS.NAMES.CHASNI_POCKETWATCH_DECONSTRUCT = "분해 시계"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_DECONSTRUCT = "물건을 해체합니다."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_DECONSTRUCT_FAIL = "완다만 사용 가능"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_DECONSTRUCT_FAIL = "지금은 때가 아닙니다!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT.GENERIC = "내 안에 흥미로운 과학이 많이 있을 것입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT.RECHARGING = "아직 때가 아닙니다!"
STRINGS.NAMES.CHASNI_POCKETWATCH_REPAIR = "누수 방지 시계"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_REPAIR = "익사하기에 좋은 시기는 아닙니다."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_REPAIR_FAIL = "완다만 사용 가능"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_REPAIR_FAIL = "지금은 때가 아닙니다!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR.GENERIC = "내 안에 흥미로운 과학이 많이 있을 것입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR.RECHARGING = "아직 때가 아닙니다!"
STRINGS.NAMES.CHASNI_POCKETWATCH_REFRESHER = "재충전의 시계"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_REFRESHER = "기다리는 것이 더 이상 필요하지 않다면."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_REFRESHER_FAIL = "완다만 사용 가능"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_REFRESHER_FAIL = "지금은 때가 아닙니다!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REFRESHER = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REFRESHER.GENERIC = "내 안에는 흥미로운 과학이 많이 있을 것 같아요."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REFRESHER.RECHARGING = "지금은 때가 아닙니다!"
STRINGS.NAMES.CHASNI_POCKETWATCH_MULTIVERSE = "다중우주 시계"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_MULTIVERSE = "무한한 타임라인, 무한한 가능성."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_MULTIVERSE_FAIL = "완다만 사용 가능"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_MULTIVERSE_FAIL = "지금은 때가 아닙니다!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_MULTIVERSE = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_MULTIVERSE.GENERIC = "내 안에는 흥미로운 과학이 많이 있을 것 같아요."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_MULTIVERSE.RECHARGING = "지금은 때가 아닙니다!"
-- PERSEPHONE BLESSING 
STRINGS.NAMES.NATURE_HAT = "포레스트 크라운"
STRINGS.RECIPE_DESC.NATURE_HAT = "숲 관리인의 상징."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NATURE_HAT = "더 자연스러운 느낌"
STRINGS.NAMES.NATURE_STAFF = "광합성 지팡이"
STRINGS.RECIPE_DESC.NATURE_STAFF = "회춘과 성장의 스태프."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NATURE_STAFF = "숲의 변덕스러운 영혼을 소환하는 데 사용됩니다."
STRINGS.CHARACTERS.GENERIC.NATURE_STAFF_FAIL_1 = "나는 페르세포네의 축복을 받지 못했다."
STRINGS.NAMES.WORMWOOD_SALVE = "웜우드 점액"
STRINGS.RECIPE_DESC.WORMWOOD_SALVE = "어느 신체 부위에서 왔습니까?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WORMWOOD_SALVE = "끈적끈적하고 냄새나는"
STRINGS.NAMES.BRAMBLETOWER = "브램블 타워"
STRINGS.RECIPE_DESC.BRAMBLETOWER = "나무정령 수호자의 나무"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BRAMBLETOWER = "누구 또는 무엇을 보호해야 하는지 너무 확신할 수는 없습니다."
STRINGS.NAMES.BRAMBLECHEST = "가시덤불 상자"
STRINGS.RECIPE_DESC.BRAMBLECHEST = "도난 방지 시스템이 내장된 상자"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BRAMBLECHEST = "잘 보호된 저장소."
-- HADES BLESSING
STRINGS.NAMES.HELL_HAT = "지하세계의 투구"
STRINGS.RECIPE_DESC.HELL_HAT = "지옥에서 온 헤드피스."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_HAT = "죽은 자의 강력한 투구."
STRINGS.NAMES.HELL_ARMOR = "악마의 로브"
STRINGS.RECIPE_DESC.HELL_ARMOR = "황천의 깊은 곳에서 벼려졌습니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_ARMOR = "분쟁을 먹고 주인에게 힘을 실어주는 깨끗한 로브입니다."
STRINGS.NAMES.HELL_STAFF = "사우론의 눈 지팡이"
STRINGS.RECIPE_DESC.HELL_STAFF = "어둠의 군주의 상징."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_STAFF = "눈을 쳐다보지 마세요!"
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_1 = "지옥의 힘이 더 필요해."
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_2 = "나는 하데스의 축복을 받지 못했다."
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_3 = "나는 적을 가치가 없다고 본다."
-- POSEIDON BLESSING
STRINGS.NAMES.WATER_HAT = "바다왕의 왕관"
STRINGS.RECIPE_DESC.WATER_HAT = "바다 재료로 만든 것"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_HAT = "위험해 보이는 모자"
STRINGS.NAMES.WATER_SPEAR = "넵튠의 삼지창"
STRINGS.RECIPE_DESC.WATER_SPEAR = "바닷물을 뿌린다"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_SPEAR = "이 유물이 얼마나 오래된 것인지 궁금합니다."
-- WONKEY
STRINGS.NAMES.WONKEY_BURROW = ""
-- NEW MOBS
STRINGS.NAMES.MERMPROTECTOR = "어인 워든"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MERMPROTECTOR = "수상한 것은 시도하지 않는 것이 좋습니다."
STRINGS.NAMES.CHASNI_FLUFFY = "Fluffy"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FLUFFY = "짜낸 거미줄은 구름처럼 부드러워!"
STRINGS.NAMES.DEER_ORANGE = "주황색 보석 사슴"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_ORANGE = "저 짐승에게 조종당하고 있어!"
STRINGS.NAMES.DEER_YELLOW = "노란 보석 사슴"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_YELLOW = "저 짐승에게 조종당하고 있어!"
STRINGS.NAMES.DEER_GREEN = "녹색 보석 사슴"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_GREEN = "저 짐승이 조종하고 있습니다!"
STRINGS.NAMES.DEER_PURPLE = "Purple Gem Deer"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_PURPLE = "저 짐승이 조종하고 있습니다!"
STRINGS.NAMES.CHASNI_KLAUS_SACK = "마법이 부여된 전리품 보따리"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUS_SACK = "그 안에는 어떤 어두운 보물이 숨겨져 있습니까?"
STRINGS.NAMES.CHASNI_KLAUSSACKKEY = "황금 사슴뿔"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUSSACKKEY = "어떤 놀라운 일을 공개하시겠습니까?"
STRINGS.NAMES.CHASNI_KLAUS = "골든 클라우스"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUS = "도대체 저게 뭐야!"
STRINGS.NAMES.CHASNI_ANCIENTHERALD = "고대 잉크 역병"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENTHERALD = "형이상학적 종말성."
STRINGS.NAMES.CHASNI_ANCIENTHERALD_LAVAPOOL = "용암 웅덩이"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENTHERALD_LAVAPOOL = "내 취향에는 좀 매웠어요."
STRINGS.NAMES.CHASNI_SEALNADO = "실라도"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEALNADO = "이 근처에는 이상하게 바람이 많이 부는 것 같았어요."
STRINGS.NAMES.CHASNI_SEAL = "봉인"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEAL = "이런."
STRINGS.NAMES.CHASNI_ANCIENT_HULK = "철의 헐크"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENT_HULK = "이런 일을 일으킨 것을 후회합니다."
STRINGS.NAMES.CHASNI_HULK_ASSEMBLY = "????"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_ASSEMBLY = "좋네요."
STRINGS.NAMES.CHASNI_HULK_SPIDER = "거친 갈비뼈"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_SPIDER = "저게 뭐죠?"
STRINGS.NAMES.CHASNI_HULK_CLAW = "헐크 팔"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_CLAW = "특이한 기술입니다."
STRINGS.NAMES.CHASNI_HULK_LEG = "헐크 다리"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_LEG = "저거 다리인가요?"
STRINGS.NAMES.CHASNI_HULK_HEAD = "헐크 머리"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_HEAD = "미래적인 것인지 고대적인 것인지 결정할 수 없습니다."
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

STRINGS.NAMES.CHASNI_WARGFANT = "와그판트"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT = "저건 바그인가요 코알레판트인가요?"
STRINGS.NAMES.CHASNI_SNAPDRAGON = "스냅 드래곤"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON = "용과 식물의 잡종이야"
STRINGS.NAMES.CHASNI_SLIP = "슬립"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIP = "저것 봐! 나의 수면 마비 악마."
STRINGS.NAMES.CHASNI_SLIPSTOR = "Slipstor"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIPSTOR = "스몰 수면 마비 악마."
STRINGS.NAMES.CHASNI_BRRRD_SUMMER = "여름 브르드"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRRRD_SUMMER = "온혈 조류."
STRINGS.NAMES.CHASNI_BRRRD_WINTER = "겨울 브뤼"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRRRD_WINTER = "냉혈 조류."
STRINGS.NAMES.CHASNI_BLACKFLY = "대형 검은 파리"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BLACKFLY = "거대한 파리야!"
STRINGS.NAMES.CHASNI_FROG_POISON = "독개구리"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FROG_POISON = "걔는 삐걱거려."
STRINGS.NAMES.CHASNI_MOSQUITO_POISON = "독모기"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOSQUITO_POISON = "역겨운 작은 피빨이."
STRINGS.NAMES.CHASNI_SPIDER_POISON = "독거미"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPIDER_POISON = "나는 거미가 싫어."
STRINGS.NAMES.CHASNI_GIANTGRUB = "왕 애벌레"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GIANTGRUB = "나는 그 근처에 아무데도 가지 않을거야!"
STRINGS.NAMES.CHASNI_WEEVOLE = "바구미"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WEEVOLE = "위!"
STRINGS.NAMES.CHASNI_SPIDERMONKEY = "거미고릴라"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPIDERMONKEY = "꽤 커!"
STRINGS.NAMES.CHASNI_CROCODOG = "악어개"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CROCODOG = "차라리 그 바보에게서 멀리 떨어져."
STRINGS.NAMES.CHASNI_WATERCROCODOG = "파란 악어개"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERCROCODOG = "젖은 개 냄새가나."
STRINGS.NAMES.CHASNI_POISONCROCODOG = "노란 악어개"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POISONCROCODOG = "네 몸에 어떤 독이 흐를까??"
STRINGS.NAMES.CHASNI_PANGOLDEN = "천황"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PANGOLDEN = "풍부한 음식을 좋아합니다."
STRINGS.NAMES.CHASNI_ADULTFLYTRAP = "느슨한 파리지옥"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ADULTFLYTRAP = "과학은 이것을 할 수 없었습니다."
STRINGS.NAMES.CHASNI_GRABBINGVINE = "매달려 있는 덩굴"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRABBINGVINE = "항상 맴돌고 있습니다."
STRINGS.NAMES.CHASNI_TREEGUARD = "야자나무 가드"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TREEGUARD = "누가 이 손바닥으로 손을 뻗으세요!"
STRINGS.NAMES.CHASNI_HIPPOPOTAMOOSE = "하마"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPOPOTAMOOSE = "크고 머리가 뾰족합니다."
STRINGS.NAMES.CHASNI_WATERBISHOP = "Floaty Boaty Bishop"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERBISHOP = "Electricity and water? That's not a good mix!"
STRINGS.NAMES.CHASNI_MANDRAKEMAN = "장로 맨드레이크"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MANDRAKEMAN = "큰 비명을 지를 것 같아."
STRINGS.MANDRAKEMAN_BATTLECRY = {
    "썩음!",
    "토양!",
    "퇴비!",
    "곰팡이",
}
STRINGS.MANDRAKEMAN_MANDRAKE_BATTLECRY = {
    "도둑!",
    "강도!",
    "사기꾼!",
    "거짓말쟁이!",
}
STRINGS.MANDRAKEMAN_GIVEUP = {
    "무엇을하고 있습니다?",
    "피곤한",
    "졸린",
    "착용",
}
-- NEW ITEM
STRINGS.NAMES.DIRTPILE_BOSS = "수상한 보스 더미"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DIRTPILE_BOSS = "그것은 흙더미입니다... 아니면 그렇습니까?"
STRINGS.NAMES.ANIMAL_TRACK_BOSS = "보스 트랙"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ANIMAL_TRACK_BOSS = "음식이 남긴 흔적. 내 말은...동물."
STRINGS.NAMES.JELLYBEAN_YELLOW = "노란색 젤리빈"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_YELLOW = "노란색 젤리 하나, 노란 콩 하나."
STRINGS.NAMES.JELLYBEAN_GREEN = "그린젤리빈"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_GREEN = "녹색 젤리 하나, 초록색 콩 하나."
STRINGS.NAMES.JELLYBEAN_RED = "빨간 젤리빈"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_RED = "빨간 젤리 하나, 빨간 콩 하나."
STRINGS.NAMES.JELLYBEAN_WHITE = "White Jelly Bean"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_WHITE = "One part white jelly, one part white bean."
STRINGS.NAMES.CHASNI_DUNGPILE = "똥 더미"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_DUNGPILE = "거대한 똥이야!"
STRINGS.CHASNI_DUNGPILE = {
    SPAWN = "안 돼! 새가 응가했어",
    DESTORY = {
        DONE = "에휴, 그게 마지막 인가봐!",
        NOTDONE1 = "한 번 더 똥이 사라졌어, ",
        NOTDONE2 = "더 따라가야 해", -- should have number of poop ( exp : 1 poop gone, 2 more to go )
    }
}
STRINGS.NAMES.POISON_GLAND = "독선"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POISON_GLAND = "해독제를 만들기 위해 양조 할 수 있습니다."
STRINGS.NAMES.POISON_ANTIDOTE = "해독제"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POISON_ANTIDOTE = "가장 치명적인 독을 신속하게 치료할 수있는 마법의 약."
STRINGS.NAMES.CHASNI_MUTATOR_POISON = "독거미 변신과자"
STRINGS.RECIPE_DESC.CHASNI_MUTATOR_POISON = "살인적인 맛이 보장됩니다!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MUTATOR_POISON = "누가 이 과자를 원할까??"
STRINGS.NAMES.CHASNI_RO_BIN = "로빈"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_RO_BIN = "새를 가지고 다니세요."
STRINGS.NAMES.CHASNI_ROBIN_STONE = "로빈의 알"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ROBIN_STONE = "어떻게 이런 일이 일어나지??"
STRINGS.NAMES.CHASNI_ROBIN_EGG = "돌 알"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ROBIN_EGG = "아마 난 이걸 부화시켜야해."
STRINGS.NAMES.CHASNI_ICYWEED = "얼음 회전초"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ICYWEED = "얼어붙은 회전초."

-- NEW RoG item
STRINGS.NAMES.CHASNI_COCOONTREE = "고치나무"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_COCOONTREE = "저는 과일을 생산하는 나무를 선호합니다."
STRINGS.NAMES.CHASNI_COCOONTREESEED = "누에고치 나무 씨앗"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_COCOONTREESEED = "이상한 씨앗입니다."

STRINGS.NAMES.CHASNI_SNAPDRAGON_PETAL = "분홍색 꽃잎"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON_PETAL = "정말 매혹적인 향기네요."
STRINGS.NAMES.CHASNI_SNAPDRAGON_SEED = "스냅 드래곤 씨앗"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON_SEED = "이것을 심겠습니다."
STRINGS.NAMES.CHASNI_SNAPDRAGON_FLOWER = "스냅 드래곤 꽃"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON_FLOWER = "과즙이 가득합니다."
STRINGS.NAMES.UPGRADED_FARMPLOT = "마법에 걸린 농장"
STRINGS.RECIPE_DESC.UPGRADED_FARMPLOT = "마법적으로 씨앗이 자동으로 자랍니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_FARMPLOT = "가자 식물이여!"
STRINGS.NAMES.MEDICALKIT = "의료 키트"
STRINGS.RECIPE_DESC.MEDICALKIT = "즉시 치료를 위한 필수 의료 장비입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MEDICALKIT = "생명을 구하는 장비 컬렉션이 포함되어 있습니다."
STRINGS.NAMES.CHASNI_REPAIRKIT = "Tool Box"
STRINGS.RECIPE_DESC.CHASNI_REPAIRKIT = "Essential set of tools."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_REPAIRKIT = "This is handy."

STRINGS.NAMES.CHASNI_WARGFANT_FUR = "워그팬트 모피"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT_FUR = "불길한 예감을 전달합니다."
STRINGS.NAMES.CHASNI_WARGFANT_TOOTH = "거대한 사냥개 이빨"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT_TOOTH = "피어싱입니다!"
STRINGS.NAMES.UPGRADED_BATBAT = "저주받은 박쥐 박쥐"
STRINGS.RECIPE_DESC.UPGRADED_BATBAT = "강력한 박쥐 박쥐"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BATBAT = "흥미롭네요. 이 무기는 살아있는 것 같습니다."
STRINGS.NAMES.ROTTENPACK = "Rottenpack"
STRINGS.RECIPE_DESC.ROTTENPACK = "Infused with dark energies."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ROTTENPACK = "Looks like something you'd find in a garbage heap."

STRINGS.NAMES.CHASNI_GRUB_JAW = "그럽 턱"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRUB_JAW = "칼날보다 날카롭습니다."
STRINGS.NAMES.CHASNI_GRUB_SKULL = "그럽 해골"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRUB_SKULL = "방패보다 단단합니다."
STRINGS.NAMES.UPGRADED_SHOVEL = "그로블"
STRINGS.RECIPE_DESC.UPGRADED_SHOVEL = "강력한 삽"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_SHOVEL = "지하에서는 많은 일이 벌어지고 있습니다."
STRINGS.NAMES.UPGRADED_SHOVEL_GROUND = "임시 싱크홀"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_SHOVEL_GROUND = "저 아래에는 온갖 종류의 것들을 발견할 수 있을 것입니다."
STRINGS.NAMES.UPGRADED_MINERHAT = "업그레이드된 광부 모자"
STRINGS.RECIPE_DESC.UPGRADED_MINERHAT = "강력한 광부 모자"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_MINERHAT = "핸즈프리로 하루를 밝게 만들어보세요."

STRINGS.NAMES.CHASNI_EXORT_FEATHER = "깃털 내보내기"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_EXORT_FEATHER = "삼중태양 방출!"
STRINGS.NAMES.CHASNI_QUAS_FEATHER = "쿼스 깃털"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_QUAS_FEATHER = "콰스 프리고리스!"
STRINGS.NAMES.UPGRADED_AMULET = "부적 내보내기"
STRINGS.RECIPE_DESC.UPGRADED_AMULET = "사드론의 연장된 프리슨."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_AMULET = "훈훈한 느낌이 듭니다."
STRINGS.NAMES.UPGRADED_BLUEAMULET = "부적"
STRINGS.RECIPE_DESC.UPGRADED_BLUEAMULET = "할렉의 소각 주문."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BLUEAMULET = "서늘한 느낌이 듭니다."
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

STRINGS.NAMES.CHASNI_PANGOLDEN_SCALE = "황금 비늘"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PANGOLDEN_SCALE = "나는 부자입니다!"
STRINGS.NAMES.ARMORGOLD = "황금 비늘 갑옷"
STRINGS.RECIPE_DESC.ARMORGOLD = "금빛 성질을 지닌 갑옷"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ARMORGOLD = "골드메일!"
STRINGS.NAMES.UPGRADED_FENCEROTATOR = "황금 펜싱 검"
STRINGS.RECIPE_DESC.UPGRADED_FENCEROTATOR = "펜싱에 사용되는 검입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_FENCEROTATOR = "Enguard! 다시 게시하세요!"
STRINGS.NAMES.UPGRADED_BOOMERANG = "Doomerang"
STRINGS.RECIPE_DESC.UPGRADED_BOOMERANG = "This will probably come back to bite me later."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOOMERANG = "Your doom is inevitable."

STRINGS.NAMES.CHASNI_HIPPO_ANTLER = "하마 사슴뿔"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPO_ANTLER = "글쎄요, 모자걸이로 좋을 것 같아요."
STRINGS.NAMES.CHASNI_HIPPO_SKIN = "하마 피부"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPO_SKIN = "글쎄, 좋은 모자가 될 것 같아요."
STRINGS.NAMES.OAR_STOPPER = "앵커-노"
STRINGS.RECIPE_DESC.OAR_STOPPER = "이동식 닻처럼"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.OAR_STOPPER = "추진이 아닌 정지용으로 설계됨"

STRINGS.NAMES.TRAP_FLYTRAP = "박쿤"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TRAP_FLYTRAP = "아, 정말 귀여운 식물이군요!"
STRINGS.NAMES.DUG_TRAP_FLYTRAP = "팍쿤 함정"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DUG_TRAP_FLYTRAP = "놓을 곳을 찾아야 합니다."
STRINGS.NAMES.CHASNI_GAS = "LPG"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GAS = "This looks explosive."

STRINGS.NAMES.CHASNI_PALMTREEGUARD_LOG = "팜 로그"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PALMTREEGUARD_LOG = "일반 통나무보다 조금 더 튼튼합니다."
STRINGS.NAMES.UPGRADED_BOAT_ITEM = "강화 보트 키트"
STRINGS.RECIPE_DESC.UPGRADED_BOAT_ITEM = "바다를 당신의 영역으로 삼으세요."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOAT_ITEM = "물 위에서 더 많은 실험을 해보면 좋을 것 같습니다."
STRINGS.NAMES.UPGRADED_BOAT = "강화 보트"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOAT = "물 위에서 더 많은 실험을 해보면 좋을 것 같습니다."
STRINGS.NAMES.UPGRADED_TREASURECHEST = "넓은 상자"
STRINGS.RECIPE_DESC.UPGRADED_TREASURECHEST = "넓은 컨테이너입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_TREASURECHEST = "더 많은 쓰레기를 담을 수 있는 더 큰 트렁크입니다."

STRINGS.NAMES.CHASNI_CROCODOG_SKIN = "악어 가죽"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CROCODOG_SKIN = "디자이너 가방으로 좋을 것 같아요."
STRINGS.NAMES.CROCKIT = "도기 키트"
STRINGS.RECIPE_DESC.CROCKIT = "내구성 도크 키트"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CROCKIT = "아니요, 어디에나 부두를 건설할 수 있습니다."
STRINGS.NAMES.CROCPACK = "비싼 가죽 가방"
STRINGS.RECIPE_DESC.CROCPACK = "올인원 패션 및 보호"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CROCPACK = "먼저 물면 잔인하지 않습니다."

STRINGS.NAMES.CHASNI_SLIPSTOR_FUR = "슬립스터 모피"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIPSTOR_FUR = "부드러운 벨벳 터치!"
STRINGS.NAMES.UPGRADED_CATCOONHAT = "MystiCat 모자"
STRINGS.RECIPE_DESC.UPGRADED_CATCOONHAT = "따뜻하고 포근한 친구를 소중히 여기는 사람들을 위한 제품입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_CATCOONHAT = "마법의 귀 모자!"
STRINGS.NAMES.CHASNI_KITCOON_HEALER = "성직자 고양이"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KITCOON_HEALER = "아아아아아!"
STRINGS.NAMES.UPGRADED_WHIP = "야수지배자의 채찍"
STRINGS.RECIPE_DESC.UPGRADED_WHIP = "짐승을 지휘하는 채찍입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_WHIP = "메아리치는 채찍으로 생명체를 복종하게 만듭니다."
STRINGS.NAMES.SLIPSCRAFT = "슬립스크래프트"
STRINGS.RECIPE_DESC.SLIPSCRAFT = "가장 부드러운 모피로 만들어졌습니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SLIPSCRAFT = "내 목과 영혼을 따뜻하게 해주세요."

STRINGS.NAMES.CHASNI_PLASMABLOB_BLOB = "Electrict Blob"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PLASMABLOB_BLOB = "Have electric currents inside."
STRINGS.NAMES.BLOB_LANTERN = "Light Blob"
STRINGS.RECIPE_DESC.BLOB_LANTERN = "Light the way."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BLOB_LANTERN = "Looks squishy."
STRINGS.NAMES.CHASNI_ELECTRICDART = "Shock Dart"
STRINGS.RECIPE_DESC.CHASNI_ELECTRICDART = "Will shock you."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ELECTRICDART = "This is a shocking discovery."

STRINGS.NAMES.DARK_BEEGUARD = "저주받은 투덜거리는 벌"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DARK_BEEGUARD = "아. 소름끼치는 버즈"

STRINGS.NAMES.CHASNI_ANCIENT_REMNANT = "고대 누더기"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENT_REMNANT = "그림자 인물의 강력한 조각입니다."
STRINGS.NAMES.CHASNI_SEAL_FUR = "웩스 양모"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEAL_FUR = "웩스 마그네렉트로스!"
STRINGS.NAMES.CHASNI_HULK_METALBIT = "헐크 덩어리"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_METALBIT = "미래적입니다!"

STRINGS.NAMES.CHASNI_WOODENPIGSTATUE = "나무 돼지 조각상"
STRINGS.RECIPE_DESC.CHASNI_WOODENPIGSTATUE = "왕을 위한 완벽한 선물"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WOODENPIGSTATUE = "폐하께서는 이를 높이 평가하실 것입니다."
STRINGS.NAMES.CHASNI_WINDCONCH = "바람 소라"
STRINGS.RECIPE_DESC.CHASNI_WINDCONCH = "부드러운 바람을 불어넣고 허리케인에 대비하세요!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WINDCONCH = "내부에 갇힌 바람 소리가 들립니다."
STRINGS.NAMES.CHASNI_BIRDWHISTLE = "뿔 호루라기"
STRINGS.RECIPE_DESC.CHASNI_BIRDWHISTLE = "사냥용인지 아닌지"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BIRDWHISTLE = "짐승을 부르는 소리를 냅니다."
STRINGS.NAMES.CHASNI_BIRDWHISTLECORRUPTED = "악몽의 사슴뿔 호루라기"
STRINGS.RECIPE_DESC.CHASNI_BIRDWHISTLECORRUPTED = "사냥(?)을 위해? 아니면 사냥을 받기 위해?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BIRDWHISTLECORRUPTED = "가장 잊혀지지 않는 소리를 가지고 있습니다."
STRINGS.NAMES.TRINKET_CHASNI_1 = "미니 아케이드"
STRINGS.RECIPE_DESC.TRINKET_CHASNI_1 = "포켓 아케이드."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TRINKET_CHASNI_1 = "미래적인 것처럼 보이지만 복고풍으로 들립니다."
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
STRINGS.NAMES.TINKERTOWER = "팅커 작업장"
STRINGS.RECIPE_DESC.TINKERTOWER = "고민 중"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TINKERTOWER = "내가 생각하는 것을 당신도 생각하고 있습니까?"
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

STRINGS.NAMES.CHASNI_BOOK_VOKER = "카엘 신성한 성경"
STRINGS.RECIPE_DESC.CHASNI_BOOK_VOKER = "무지의 흑해를 가로질러 타오르는 지식의 횃불입니다."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_VOKER = "영광스러운 기원!"
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.READ.FAIL_VOKER = "이 주문은 이제 작동합니다!"
STRINGS.CHARACTERS.GENERIC.FAIL_VOKER = "이 주문은 이제 작동합니다!"
STRINGS.NAMES.VOKER_FORGESPIRIT = "제조 정신"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.VOKER_FORGESPIRIT = "Culween의 가장 교활한 조작."
STRINGS.NAMES.VOKER_ICEWALL = "얼음벽"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.VOKER_ICEWALL = "코릭스의 벽 파괴."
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
