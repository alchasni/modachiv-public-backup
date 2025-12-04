GLOBAL.setmetatable(env,{__index=function(_,k) return GLOBAL.rawget(GLOBAL,k) end})

STRINGS.GUI = {
    ["complA"] = "Hoàn thành Thành tựu [",
    ["br2"] = "]",
    ["space"] = "   ",
    ["obt"] = "Nhận. ",
    ["points"] = " Điểm",
    ["br1"] = "[",
    ["viewA"] = "Xem thành tựu",
    ["viewR"] = "Xem phần thưởng",
    ["viewT"] = "View Tasks",
    ["viewL"] = "View Levels",
    ["comp"] = "Hoàn thành: ",
    ["obta"] = "Obtained：x",
    ["dgnfly"] = "Dragonfly:",
    ["bqueen"] = "Bee Queen:",
    ["mallbt"] = "Malbatross:",
    ["crabkg"] = "Crab King:",
    ["ancgua"] = "Ancient Guardian:",
    ["ancfue"] = "Ancient Fuelweaver:",
    ["sknig"] = "Knight:",
    ["sbish"] = "Bishop:",
    ["srook"] = "Rook:",
    ["twin1"] = "Retinazor:",
    ["twin2"] = "Spazmatism:",
    ["werep1"] = "Nightmare Werepig:",
    ["werep2"] = "Scrappy Werepig:",
    ["season1"] = "Moose/Goose:",
    ["season2"] = "Antlion:",
    ["season3"] = "Bearger:",
    ["season4"] = "Deerclops:",
    ["mutated1"] = "Varg:",
    ["mutated2"] = "Bearger:",
    ["mutated3"] = "Deerclops:",
    ["set"] = "Settings",
    ["zoomI"] = "Zoom in",
    ["zoomO"] = "Zoom out",
    ["minim"] = "Toggle Minimalist",
    ["achievementTitle"] = "Achievement Stars",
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
    ["close"] = "Close",
    ["resetR"] = "Reset Rewards",
    ["resetL"] = "Reset Attribute",
    ["reset"] = "Reset",
    ["resetinfo"] = "Đặt lại sẽ xóa tất cả nâng cấp và hoàn lại "..math.ceil(reset_refund_percentage*100).."% điểm. Bạn cũng nhận được một hình phạt sức khỏe tạm thời.",
    ["claimtask"] = "Claim all",
    ["taskprize1"] = "Restore stats",
    ["taskprize2"] = "Char skill",
    ["taskprize3"] = "1 Star",
    ["taskprize4"] = "Char skill 2",
    ["unknowntask"] = "Expired Task.",
    ["food"] = "Ăn",
    ["life"] = "Sống",
    ["hurt"] = "Hurt",
    ["work"] = "Làm",
    ["have"] = "Có",
    ["stat"] = "Stat",
    ["bond"] = "Thích",
    ["talk"] = "Talk",
    ["vile"] = "Hèn",
    ["slay"] = "Giết",
    ["duel"] = "Săn",
    ["boss"] = "Boss",
    ["misc"] = "Misc",
    ["mile"] = "Đi",
    ["task"] = "Task",
    ["attributes"] = "Thuộc tính",
    ["abilities"] = "Khả năng",
    ["expert"] = "Chuyên môn",
    ["expert2"] = "Chuyên môn 2",
    ["expert3"] = "Chuyên môn 3",
    ["crafting"] = "Sản xuất",
    ["single"] = "Lập tức",
    ["global"] = "Toàn cầu",
    ["attributelabels"] = "Hunger:\nSanity:\nHealth:\nDamage:\nDefence:\nSpeed:\n",
    ["attributeunits"] = "\n\n\n\n%\n%\n%\n",
    ["levelinfo"] = "Nâng cấp được áp dụng cho các giá trị mặc định trừ vật phẩm.\nGiá trị hiển thị ở đây là giá trị cuối cùng sau khi áp dụng tất cả các hiệu ứng.",
    ["availablePoints"] = "Điểm Khả dụng: ",
    ["overallxp"] = "Tổng XP: ",
    ["eatkitschyidol"] = "Danh sách Kitschy Idols",
    ["foodwarly"] = "Món ăn Warly's",
    ["feedwebber"] = "Danh sách nhện",
    ["giantplant"] = "Danh sách cây khổng lồ",
    ["glassmaker"] = "Giant Glasses",
    ["wickerbook"] = "Uncrafted Book:",
    ["walkturf"] = "Turf đã đi được",
    ["oceanfish"] = "Catched Fish:",
    ["attributecost"] = "Giá",
    ["attributecurrent"] = "Current",
}

STRINGS.ACHIEVEMENTS={
    -- # FOOD
    ["supereat"] = {
        ["name"] = "Sành ăn",
        ["description"] = "Đớp "..ach_lists.supereat.current.." đồ ăn",
        ["info"] = "Đớp "..ach_lists.supereat.current.." đồ ăn",
    },
    ["eathot"] = {
        ["name"] = "Đêm Gió Lạnh",
        ["description"] = "Ăn một món ăn để tăng nhiệt",
        ["info"] = "Ăn thức ăn và làm ấm bản thân khỏi bị đóng băng",
    },
    ["eatcold"] = {
        ["name"] = "Ngày Nắng Nóng",
        ["description"] = "Ăn một món ăn để hạ nhiệt",
        ["info"] = "Ăn thức ăn và làm mát bản thân khỏi quá nóng",
    },
    ["eatmandrake"] = {
        ["name"] = "Bú cần time 420",
        ["description"] = "Ăn Nhân Săm nấu chín",
        ["info"] = "Ăn Nhân Sâm nấu chín",
    },
    ["eatguardianhorn"] = {
        ["name"] = "Hụt tay hở?",
        ["description"] = "Ăn sừng của Guardian's",
        ["info"] = "Ăn sừng của Guardian's",
    },
    ["eatnightberry"] = {
        ["name"] = "Why Am I Not Glowing?",
        ["description"] = "Eat a cooked nightberry",
        ["info"] = "ate a cooked nightberry",
    },
    ["eatmonsterlasagna"] = {
        ["name"] = "Ngấu nghiến",
        ["description"] = "Ăn "..ach_lists.eatmonsterlasagna.current.." monster lasagna trong 60 giây",
        ["info"] = "Ăn "..ach_lists.eatmonsterlasagna.current.." Monster Lasagna trong 60 giây",
    },
    ["eatfavourite"] = {
        ["name"] = "Ngon vãi",
        ["description"] = "Ăn "..ach_lists.eatfavourite.current.." món ăn yêu thích của nhân vật",
        ["info"] = "Ăn "..ach_lists.eatfavourite.current.." món ăn yêu thích của nhân vật",
    },
    ["eatgear"] = {
        ["name"] = "Nâng cấp",
        ["description"] = "Ăn "..ach_lists.eatgear.current.." Gears",
        ["info"] = "Ăn "..ach_lists.eatgear.current.." Gears",
    },
    ["eatkitschyidol"] = {
        ["name"] = "Đồ ăn tẩm đớ",
        ["description"] = "Ăn tất cả Kitschy Idols",
        ["info"] = "ăn tất cả Kitschy Idols type",
    },
    ["feedplayer"] = {
        ["name"] = "Đút cho tớ ăn đi",
        ["description"] = "Đút cho người khác "..ach_lists.feedplayer.current.." lần với món ăn",
        ["info"] = "Đút cho người khác "..ach_lists.feedplayer.current.." lần",
    },
    ["feedwebber"] = {
        ["name"] = "Búp bê tình cho bé",
        ["description"] = "Cho nhện lang thang ăn tất cả Switcherdoodle",
        ["info"] = "Cho nhện lang thang ăn switcherdoodle và biến nó thành mọi loài Nhện",
    },
    ["foodwarly"] = {
        ["name"] = "5-Star Fine Dining",
        ["description"] = "Cook all of Warly's special dishes",
        ["info"] = "cooked every warly's special dish",
    },
    -- # LIFE
    ["diecharlie"] = {
        ["name"] = "Ma mới?",
        ["description"] = "Chết bởi bóng tối",
        ["info"] = "Chết bởi bóng tối",
    },
    ["diemeteor"] = {
        ["name"] = "Meteor Doom",
        ["description"] = "Get killed by a meteor shower",
        ["info"] = "got killed by meteor shower",
    },
    ["dierose"] = {
        ["name"] = "Beautiful Goodbye",
        ["description"] = "Die from a rose",
        ["info"] = "got killed when picking rose",
    },
    ["diepoison"] = {
        ["name"] = "Cái chết tiều tụy",
        ["description"] = "Mục nát trong một đám mây bào tử",
        ["info"] = "mục nát trong một đám mây bào tử",
    },
    ["death"] = {
        ["name"] = "Thần chết quá quen",
        ["description"] = "Chết "..ach_lists.death.current.." lần",
        ["info"] = "Chết "..ach_lists.death.current.." lần",
    },
    ["reviveeffigy"] = {
        ["name"] = "Bù nhìn ma ám",
        ["description"] = "Hồi sinh với một bù nhìn thịt",
        ["info"] = "Hồi sinh bởi bù nhìn thịt",
    },
    ["revivewanda"] = {
        ["name"] = "Cơ hội thứ 2",
        ["description"] = "Hồi sinh với một Second Chance Watch",
        ["info"] = "Hồi sinh bởi second chance watch",
    },
    ["reviveamulet"] = {
        ["name"] = "Hồi quang phản chiếu",
        ["description"] = "Hồi sinh "..ach_lists.reviveamulet.current.."lần với một dây chuyền",
        ["info"] = "Hồi sinh "..ach_lists.reviveamulet.current.." lần với một dây chuyền",
    },
    ["revive"] = {
        ["name"] = "ĐẤNG!!!",
        ["description"] = "Hồi sinh người khác "..ach_lists.revive.current.." lần",
        ["info"] = "Hồi sinh người khác "..ach_lists.revive.current.." lần",
    },
    ["healtillweed"] = {
        ["name"] = "Phương thuốc ĐẦU ĐẤT",
        ["description"] = "Chữa bệnh bằng Bông Tillweed",
        ["info"] = "Chữa bệnh bằng Bông Tillweed",
    },
    ["healwortox"] = {
        ["name"] = "Máu từ địa ngục",
        ["description"] = "Hồi máu với Linh Hồn Wortox "..ach_lists.healwortox.current.." lần",
        ["info"] = "Hồi máu với Linh Hồn Wortox"..ach_lists.healwortox.current.." lần",
    },
    -- # HURT
    ["pacifist"] = {
        ["name"] = "Hòa Bình",
        ["description"] = "Không nhận sát thương trong "..(ach_lists.pacifist.current/60).." phút",
        ["info"] = "không làm hại ai trong "..(ach_lists.pacifist.current/60).." phút",
    },
    ["damagedeal"] = {
        ["name"] = "Độc ác",
        ["description"] = "Gây "..ach_lists.damagedeal.current.." sát thương",
        ["info"] = "Gây tổng "..ach_lists.damagedeal.current.." sát thương",
    },
    ["tank"] = {
        ["name"] = "Da dày",
        ["description"] = "Nhận "..ach_lists.tank.current.." sát thương",
        ["info"] = "Nhận tổng "..ach_lists.tank.current.." sát thương",
    },
    ["dmgnodmg"] = {
        ["name"] = "Thánh né",
        ["description"] = "Gây "..(ach_lists.dmgnodmg.current/1000).."k sát thương khi không nhận sát thương",
        ["info"] = "Né tất cả cách đòn đánh và gây "..ach_lists.dmgnodmg.current.." sát thương",
    },
    ["burn"] = {
        ["name"] = "Nóng cháy đít",
        ["description"] = "Bắt lửa",
        ["info"] = "Bị cháy bởi lửa",
    },
    ["freeze"] = {
        ["name"] = "Lạnh thấu xương",
        ["description"] = "Bị đóng băng",
        ["info"] = "Bị đóng băng",
    },
    ["drown"] = {
        ["name"] = "Sung quanh toàn là nước Êi",
        ["description"] =  "Thử bơi ngoài biển",
        ["info"] = "Chết đúi ngoài biển",
    },
    ["lightning"] = {
        ["name"] = "Trời đánh",
        ["description"] = "Bị đánh trúng bởi sấm sét",
        ["info"] = "Bị đánh trúng bởi sấm sét",
    },
    -- # WORK
    ["plantmaster"] = {
        ["name"] = "Làm vườn",
        ["description"] = "Trồng "..ach_lists.plantmaster.current.." cây hoặc hạt giống",
        ["info"] = "Đã "..ach_lists.plantmaster.current.." cây hoặc hạt giống trên mặt đất",
    },
    ["fishmaster"] = {
        ["name"] = "Ngư ông",
        ["description"] = "Bắt "..ach_lists.fishmaster.current.." cá",
        ["info"] = "Đã bắt "..ach_lists.fishmaster.current.." con cá",
    },
    ["pickmaster"] = {
        ["name"] = "Tích trữ",
        ["description"] = "Thu hoạch "..ach_lists.pickmaster.current.." lần",
        ["info"] = "Thu hoạch "..ach_lists.pickmaster.current.." lần",
    },
    ["chopmaster"] = {
        ["name"] = "Bổ củi",
        ["description"] = "Bổ hoặc đào "..ach_lists.chopmaster.current.." cây",
        ["info"] = "Đã Bổ hoặc đào "..ach_lists.chopmaster.current.." cây",
    },
    ["minemaster"] = {
        ["name"] = "Đập đá",
        ["description"] = "Đập đá "..ach_lists.minemaster.current.." lần",
        ["info"] = "Đã đập đá "..ach_lists.minemaster.current.." lần",
    },
    ["cookmaster"] = {
        ["name"] = "Bếp trưởng",
        ["description"] = "Làm "..ach_lists.cookmaster.current.." món ăn nồi hầm",
        ["info"] = "Làm "..ach_lists.cookmaster.current.." món ăn nồi hầm",
    },
    ["buildmaster"] = {
        ["name"] = "Nghệ nhân",
        ["description"] = "Chế tạo "..ach_lists.buildmaster.current.." lần",
        ["info"] = "Đã chế tạo "..ach_lists.buildmaster.current.." lần",
    },
    ["honeymaster"] = {
        ["name"] = "Nuôi ong",
        ["description"] = "Thu hoạch mật ong từ một hộp ong đầy "..ach_lists.honeymaster.current.." lần",
        ["info"] = "Thu hoạch mật ong từ một hộp ong đầy "..ach_lists.honeymaster.current.." lần",
    },
    ["jerkymaster"] = {
        ["name"] = "Sunbather",
        ["description"] = "Harvest drying rack "..ach_lists.jerkymaster.current.." times",
        ["info"] = "Harvest drying rack "..ach_lists.jerkymaster.current.." times",
    },
    ["flowermaster"] = {
        ["name"] = "Gái bán hoa",
        ["description"] = "Trồng hoa "..ach_lists.flowermaster.current.." lần",
        ["info"] = "Đã trồng hoa "..ach_lists.flowermaster.current.." lần",
    },
    ["fertilizemaster"] = {
        ["name"] = "Bón cây",
        ["description"] = "Bón phân cho cây "..ach_lists.fertilizemaster.current.." lần",
        ["info"] = "bón phân cho cây "..ach_lists.fertilizemaster.current.." lần",
    },
    ["fertilizebigmaster"] = {
        ["name"] = "Bón cây to",
        ["description"] = "Bón phân cho cây lớn "..ach_lists.fertilizebigmaster.current.." lần",
        ["info"] = "Bón phân cho cây lớn "..ach_lists.fertilizebigmaster.current.." lần",
    },
    ["wallmaster"] = {
        ["name"] = "Chủ tịch",
        ["description"] = "Xây tường "..ach_lists.wallmaster.current.." lần",
        ["info"] = "xây tường "..ach_lists.wallmaster.current.." lần",
    },
    ["picktumbleweed"] = {
        ["name"] = "Tấn công trại cỏ",
        ["description"] = "nhặt "..ach_lists.picktumbleweed.current.." Tumbleweed",
        ["info"] = "nhặt "..ach_lists.picktumbleweed.current.." Tumbleweed",
    },
    -- # HAVE
    ["logs"] = {
        ["name"] = "Nhặt nhạnh",
        ["description"] = "Có "..ach_lists.logs.current.." Twigs, Logs and Cut Grass",
        ["info"] = "Đã có "..ach_lists.logs.current.." twigs, logs and cut grass",
    },
    ["rocks"] = {
        ["name"] = "Trữ đớ",
        ["description"] = "Có "..ach_lists.rocks.current.." Rocks and Flints",
        ["info"] = "Đã có "..ach_lists.rocks.current.." rock and flint",
    },
    ["spore"] = {
        ["name"] = "Phê đến ngày mai",
        ["description"] = "Có "..ach_lists.spore.current.." red, green and blue spores",
        ["info"] = "Đã có "..ach_lists.spore.current.." red, green and blue Spores",
    },
    ["cursedtrinket"] = {
        ["name"] = "HÚ Hú KHẸC Khẹc",
        ["description"] = "Có "..ach_lists.cursedtrinket.current.." Accursed Trinket",
        ["info"] = "Đã có "..ach_lists.cursedtrinket.current.." Accursed Trinket",
    },
    ["equipingkrampussack"] = {
        ["name"] = "Phú bà phú ông",
        ["description"] = "Có một Krampus Sack",
        ["info"] = "Đã có một Krampus Sack",
    },
    ["equipingskin"] = {
        ["name"] = "Nạp lần đầu",
        ["description"] = "Sử dụng vật phẩm skin",
        ["info"] = "Sử dụng vật phẩm skin",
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
        ["name"] = "Bàn tay xanh lá",
        ["description"] = "Giữ toàn bộ các cây khổng lồ trên lưng",
        ["info"] = "Có toàn bộ cây khổng lồ",
    },
    ["glassmaker"] = {
        ["name"] = "Glassblower",
        ["description"] = "Hold all glass spikes and castle in your hands",
        ["info"] = "had all giant glass",
    },
    ["craftnet"] = {
        ["name"] = "High Net Worth",
        ["description"] = "Craft a thulecite bug net",
        ["info"] = "crafted a thulecite bug net",
    },
    ["iridescentgems"] = {
        ["name"] = "7 Sắc cầu vồng",
        ["description"] = "Chế tạo gem 7 màu",
        ["info"] = "Chế tạo gem 7 màu",
    },
    ["wickerbook"] = {
        ["name"] = "Librarian",
        ["description"] = "Craft all Wickerbottom books",
        ["info"] = "crafted every Wickerbottom book",
    },
    -- # STAT
    ["fullsanity"] = {
        ["name"] = "Thông thái",
        ["description"] = "Có trên 95% sanity trong "..(ach_lists.fullsanity.current/60).." phút",
        ["info"] = "Có trên 95% sanity trong "..(ach_lists.fullsanity.current/60).." phút",
    },
    ["fullhunger"] = {
        ["name"] = "Đầy bụng",
        ["description"] = "Có trên 95% hunger trong "..(ach_lists.fullhunger.current/60).." phút",
        ["info"] = "Có trên 95% hunger trong "..(ach_lists.fullhunger.current/60).." phút",
    },
    ["fullmighty"] = {
        ["name"] = "Thể thao",
        ["description"] = "Có trên 95% mightiness trong "..(ach_lists.fullmighty.current/60).." phút",
        ["info"] = "có đầy đủ sức mạnh trong "..(ach_lists.fullmighty.current/60).." phút",
    },
    ["fullsinginsp"] = {
        ["name"] = "Ca sĩ hàng hiệu",
        ["description"] = "Có trên 95% Inspiration trong "..(ach_lists.fullsinginsp.current/60).." phút",
        ["info"] = "Inspired trong "..(ach_lists.fullsinginsp.current/60).." phút",
    },
    ["sanitymaxwell"] = {
        ["name"] = "Tâm thần",
        ["description"] = "Giảm tối đa 50% sanity trong "..(ach_lists.sanitymaxwell.current/60).." phút",
        ["info"] = "Giảm tối đa sanity trong  "..(ach_lists.sanitymaxwell.current/60).." phút",
    },
    ["nosanity"] = {
        ["name"] = "Bại não",
        ["description"] = "Điên trong "..(ach_lists.nosanity.current/60).." phút",
        ["info"] = "ở trong trạng thái điên trong "..(ach_lists.nosanity.current/60).." phút",
    },
    ["lunacy"] = {
        ["name"] = "Giác ngộ",
        ["description"] = "Lunatic trong "..(ach_lists.lunacy.current/60).." phút",
        ["info"] = "ở trong trạng thái lunatic trong "..(ach_lists.lunacy.current/60).." phút",
    },
    ["starve"] = {
        ["name"] = "Chết đói cùng nhau",
        ["description"] = "Đói trong "..(ach_lists.starve.current/60).." phút",
        ["info"] = "ở trong trạng thái đói trong "..(ach_lists.starve.current/60).." phút",
    },
    ["icebody"] = {
        ["name"] = "Cô bé bán diêm",
        ["description"] = "Đóng băng trong "..(ach_lists.icebody.current/60).." phút",
        ["info"] = "Vẫn đóng băng trong "..(ach_lists.icebody.current/60).." phút",
    },
    ["firebody"] = {
        ["name"] = "Quá Nhiệt",
        ["description"] = "Quá nhiệt trong "..(ach_lists.firebody.current/60).." phút",
        ["info"] = "Vẫn quá nhiệt trong "..(ach_lists.firebody.current/60).." phút",
    },
    ["moistbody"] = {
        ["name"] = "Con mèo ướt át",
        ["description"] = "Bị ướt trong "..(ach_lists.moistbody.current/60).." phút",
        ["info"] = "Vẫn bị ướt trong "..(ach_lists.moistbody.current/60).." phút",
    },
    -- # BOND
    ["friendbunny"] = {
        ["name"] = "Đại đội thỏ",
        ["description"] = "Làm bạn với "..ach_lists.friendbunny.current.." bunnymen",
        ["info"] = "Làm bạn với Bunnymen "..ach_lists.friendbunny.current.." lần",
    },
    ["friendmerm"] = {
        ["name"] = "Đại ka lũ cá",
        ["description"] = "Làm bạn với "..ach_lists.friendbunny.current.." Merm",
        ["info"] = "Làm bạn với Merm "..ach_lists.friendbunny.current.." lần",
    },
    ["friendcat"] = {
        ["name"] = "Băng đảng mèo",
        ["description"] = "Làm bạn với "..ach_lists.friendcat.current.." catcoons",
        ["info"] = "Làm bạn với catcoons "..ach_lists.friendcat.current.." lần",
    },
    ["friendrocky"] = {
        ["name"] = "Đội trưởng đá thủ",
        ["description"] = "Làm bạn với "..ach_lists.friendrocky.current.." rock lobsters",
        ["info"] = "Làm bạn với Rock Lobster "..ach_lists.friendrocky.current.." lần",
    },
    ["friendclockwork"] = {
        ["name"] = "Thuần hóa Xe Tăng",
        ["description"] = "Làm bạn với "..ach_lists.friendclockwork.current.." Clockwork Rook",
        ["info"] = "Làm bạn với Clockwork Rook "..ach_lists.friendclockwork.current.." lần",
    },
    ["mandrake"] = {
        ["name"] = "Người buôn đớ",
        ["description"] = "Làm bạn với "..ach_lists.mandrake.current.." mandrakes",
        ["info"] = "Làm bạn với "..ach_lists.mandrake.current.." Mandrakes",
    },
    ["snowchester"] = {
        ["name"] = "Lạnh như tủ lạnh",
        ["description"] = "Biến chester thành tủ đông",
        ["info"] = "biến chester thành tủ đông",
    },
    ["musichutch"] = {
        ["name"] = "Lên Nhạc",
        ["description"] = "Biến hutch thành máy nghe nhạc",
        ["info"] = "biến hutch thành máy nghe nhạc",
    },
    ["smallbird"] = {
        ["name"] = "Trẻ trâu",
        ["description"] = "Ấp trứng chim cao",
        ["info"] = "Ấp trứng chim cao",
    },
    ["friendlylavae"] = {
        ["name"] = "Coi chừng cháy nhà",
        ["description"] = "Ấp trứng dung nham nóng",
        ["info"] = "Ấp trứng dung nham nóng",
    },
    -- # TALK
    ["pigkingtrading"] = {
        ["name"] = "Trader",
        ["description"] = "Give "..ach_lists.pigkingtrading.current.." trinkets to Pig King",
        ["info"] = "Give "..ach_lists.pigkingtrading.current.." trinkets to Pig King",
    },
    ["icetrading"] = {
        ["name"] = "Trader But Cold",
        ["description"] = "Give "..ach_lists.icetrading.current.." big fish to Frostjaw",
        ["info"] = "Give "..ach_lists.icetrading.current.." big fish to Frostjaw",
    },
    ["pearltrading"] = {
        ["name"] = "She Sells Seashells",
        ["description"] = "Give "..ach_lists.pearltrading.current.." stuff other than fish to Pearl",
        ["info"] = "Give "..ach_lists.pearltrading.current.." stuff to Pearl",
    },
    ["wagstafftrading"] = {
        ["name"] = "Reliable Assistant",
        ["description"] = "Give "..ach_lists.wagstafftrading.current.." tools to Grainy Transmission",
        ["info"] = "Give "..ach_lists.wagstafftrading.current.." tools to Grainy Transmission",
    },
    ["dance"] = {
        ["name"] = "Ngôi sao nhảy múa",
        ["description"] = "Vui vẻ cùng bạn bè (Chat Wheel)",
        ["info"] = "Thể hiện tình cảm của bạn với những người khác",
    },
    ["pipspook"] = {
        ["name"] = "Linh hồn Siêu Thoát",
        ["description"] = "Giúp "..ach_lists.pipspook.current.." Pipspooks",
        ["info"] = "Giúp "..ach_lists.pipspook.current.." pipspooks",
    },
    ["dodgecharlie"] = {
        ["name"] = "Chị chị em em",
        ["description"] = "Né "..ach_lists.dodgecharlie.current.." Charlie Attack bằng Winona",
        ["info"] = "Né "..ach_lists.dodgecharlie.current.." charlie attack",
    },
    -- # VILE
    ["killbutterfly"] = {
        ["name"] = "Diệt cả lò Bướm",
        ["description"] = "Giết "..ach_lists.killbutterfly.current.." bướm",
        ["info"] = "Giết "..ach_lists.killbutterfly.current.." bướm",
    },
    ["killbird"] = {
        ["name"] = "Chim thuyệt chủng",
        ["description"] = "Giết "..ach_lists.killbird.current.." chim không thù địch",
        ["info"] = "giết "..ach_lists.killbird.current.." chim",
    },
    ["killgloomer"] = {
        ["name"] = "First Blood",
        ["description"] = "Giết Glommer",
        ["info"] = "Giết Glommer",
    },
    ["killchester"] = {
        ["name"] = "Double Kill",
        ["description"] = "Giết Chester",
        ["info"] = "murdered Chester",
    },
    ["killhutch"] = {
        ["name"] = "Tripple Kill",
        ["description"] = "Giết Fugu Hutch trong khi chết",
        ["info"] = "giết Fugu Hutch trong khi ít hơn 10 máu",
    },
    ["killfriendlyfruitfly"] = {
        ["name"] = "Ultra Kill",
        ["description"] = "giết Friendly Fruit Fly",
        ["info"] = "giết Friendly Fruit Fly",
    },
    ["killotterhouse"] = {
        ["name"] = "Home Wrecker",
        ["description"] = "Destroy marotter den",
        ["info"] = "Destroyed marotter den",
    },
    ["hitstagehand"] = {
        ["name"] = "Oh No.. Our Table, It's Broken",
        ["description"] = "Hits Stagehand till it gave up",
        ["info"] = "Got the endtable blueprint, violently...",
    },
    ["hauntpig"] = {
        ["name"] = "Người Sói biến hình",
        ["description"] = "Ám "..ach_lists.hauntpig.current.." Pigman",
        ["info"] = "Ám "..ach_lists.hauntpig.current.." pigman",
    },
    ["passtrinket"] = {
        ["name"] = "Trăn trối",
        ["description"] = "Chuyển Cursed trinket cho người chơi khác",
        ["info"] = "Chuyển cursed trinket cho người chơi khác",
    },
    ["waterballoon"] = {
        ["name"] = "Cuộc chiến ướt át",
        ["description"] = "Ném "..ach_lists.waterballoon.current.." bóng nước cho người chơi khác",
        ["info"] = "Ném "..ach_lists.waterballoon.current.." bóng nước cho người chơi khác",
    },
    ["vilewormwood"] = {
        ["name"] = "Chơi khăm",
        ["description"] = "Phá hủy "..ach_lists.vilewormwood.current.." cây gần WormWood",
        ["info"] = "Phá hủy "..ach_lists.vilewormwood.current.." cây gần WormWood",
    },
    ["playwes"] = {
        ["name"] = "Chúa Hề",
        ["description"] = "Chơi nhân vật wes",
        ["info"] = "Chơi nhân vật",
    },
    -- # SLAY
    ["lightninggoat"] = {
        ["name"] = "100 ngàn Volt",
        ["description"] = "Giết "..ach_lists.lightninggoat.current.." charged volt goats",
        ["info"] = "Giết "..ach_lists.lightninggoat.current.." Charged Volt Goat",
    },
    ["beefalo"] = {
        ["name"] = "Khát máu",
        ["description"] = "Giết "..ach_lists.beefalo.current.." Bò đít đỏ",
        ["info"] = "Giết "..ach_lists.beefalo.current.." Bò đít đỏ",
    },
    ["koalefant"] = {
        ["name"] = "Săn ngà",
        ["description"] = "Giết "..ach_lists.koalefant.current.." winter Koalefants",
        ["info"] = "Giết "..ach_lists.koalefant.current.." winter Koalefants",
    },
    ["saladmander"] = {
        ["name"] = "Hoa quả nổi giận",
        ["description"] = "Giết "..ach_lists.saladmander.current.." thạch sùng đỏ",
        ["info"] = "Giết "..ach_lists.saladmander.current.." thạch sùng nổi giận",
    },
    ["horrorhound"] = {
        ["name"] = "Xác sống",
        ["description"] = "Giết "..ach_lists.horrorhound.current.." chó luna",
        ["info"] = "Giết "..ach_lists.horrorhound.current.." chó luna",
    },
    ["werepig"] = {
        ["name"] = "Người Sói",
        ["description"] = "Giết "..ach_lists.werepig.current.." heo sói",
        ["info"] = "Giết "..ach_lists.werepig.current.." heo sói",
    },
    ["beardlord"] = {
        ["name"] = "Phản Quốc",
        ["description"] = "Giết "..ach_lists.beardlord.current.." Beardlords",
        ["info"] = "Giết "..ach_lists.beardlord.current.." Beardlords",
    },
    ["mosling"] = {
        ["name"] = "Gà quay",
        ["description"] = "Giết "..ach_lists.mosling.current.." Enraged Moslings",
        ["info"] = "Giết "..ach_lists.mosling.current.." Enraged Moslings",
    },
    ["birchnut"] = {
        ["name"] = "Bóng cười",
        ["description"] = "Chặt "..ach_lists.birchnut.current.." poison birchnut trees",
        ["info"] = "chặt "..ach_lists.birchnut.current.." posion birchnut trees",
    },
    -- # DUEL
    ["lavae"] = {
        ["name"] = "Đùa với lửa",
        ["description"] = "Một mình đánh bại "..ach_lists.lavae.current.." lavaes",
        ["info"] = "Một mình đánh bại "..ach_lists.lavae.current.." lavaes",
    },
    ["spiderqueen"] = {
        ["name"] = "Chúa nhện",
        ["description"] = "Một mình đánh bại "..ach_lists.spiderqueen.current.." spiderqueens",
        ["info"] = "Một mình đánh bại "..ach_lists.spiderqueen.current.." spiderqueens",
    },
    ["pengul"] = {
        ["name"] = "Xác sống 2",
        ["description"] = "Một mình đánh bại "..ach_lists.pengul.current.." Moonrock Pengull",
        ["info"] = "Một mình đánh bại "..ach_lists.pengul.current.." Moonrock Pengull",
    },
    ["tentapillar"] = {
        ["name"] = "Bộ sưu tập Hentai",
        ["description"] = "Một mình đánh bại "..ach_lists.tentapillar.current.." tentapillars",
        ["info"] = "Một mình đánh bại "..ach_lists.tentapillar.current.." Tentapillars without followers",
    },
    ["seaweed"] = {
        ["name"] = "Cưới nước",
        ["description"] = "Một mình đánh bại "..ach_lists.seaweed.current.." Sea Weed",
        ["info"] = "Một mình đánh bại "..ach_lists.seaweed.current.." Sea Weed",
    },
    ["grassgator"] = {
        ["name"] = "Chinh phục Florida",
        ["description"] = "Một mình đánh bại "..ach_lists.grassgator.current.." Grass Gator",
        ["info"] = "Một mình đánh bại "..ach_lists.grassgator.current.." Grass Gator",
    },
    ["ewecus"] = {
        ["name"] = "Cái gì dính thế?",
        ["description"] = "Một mình đánh bại an Ewecus",
        ["info"] = "Một mình đánh bại an Ewecus",
    },
    ["ghost"] = {
        ["name"] = "Thợ Săn Ma",
        ["description"] = "Một mình đánh bại a Ghost",
        ["info"] = "Một mình đánh bại a Ghost",
    },
    ["gnarwail"] = {
        ["name"] = "Hỏny",
        ["description"] = "Một mình đánh bại a Gnarwail",
        ["info"] = "Một mình đánh bại a Gnarwail",
    },
    ["rockjaw"] = {
        ["name"] = "Tiệc cá mập",
        ["description"] = "Một mình đánh bại a Rockjaw",
        ["info"] = "Một mình đánh bại a Rockjaw",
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
        ["name"] = "Nghiến Răng",
        ["description"] = "Giết Klaus",
        ["info"] = "Giết the Klaus",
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
        ["name"] = "Chinh phục bóng tối",
        ["description"] = "Giết all the level 3 Shadow Knight, Bishop and Rook",
        ["info"] = "Giết all the Level 3 Shadow Knight, Bishop and Rook",
    },
    ["ancientguardianancientfuelweaver"] = {
        ["name"] = "Ancient Killer",
        ["description"] = "Defeat ancient bosses",
        ["info"] = "defeated ancient guardian and ancient fuelweaver",
    },
    ["celestialchampion"] = {
        ["name"] = "Nhật Thực",
        ["description"] = "Giết the Celestial Champion",
        ["info"] = "Giết the Celestial Champion",
    },
    ["werepigs"] = {
        ["name"] = "Homo Troglodytes",
        ["description"] = "Defeat the werepigs",
        ["info"] = "defeated nightmare and scrappy werepig",
    },
    ["toadstool"] = {
        ["name"] = "Con cóc ghẻ",
        ["description"] = "Giết Misery Toadstool",
        ["info"] = "Giết the Misery Toadstool",
    },
    ["twinterror"] = {
        ["name"] = "TERRARIA!!",
        ["description"] = "Giết Retinazor and Spazmatism",
        ["info"] = "defeated Retinazor and Spazmatism",
    },
    ["seasonboss"] = {
        ["name"] = "Chiến binh thực thụ",
        ["description"] = "Giết all seasonal bosses",
        ["info"] = "defeated all seasonal bosses",
    },
    ["mutationboss"] = {
        ["name"] = "Mutational Fighter",
        ["description"] = "Kill all mutated bosses",
        ["info"] = "defeated all mutated bosses",
    },
    -- # MISC
    ["opentreasure"] = {
        ["name"] = "Kho báu X",
        ["description"] = "Mở một Sunken Chest",
        ["info"] = "Mở một sunken chest",
    },
    ["piratechest"] = {
        ["name"] = "X marks the spot",
        ["description"] = "Dig a Pirate Stash",
        ["info"] = "Dug a pirate stash",
    },
    ["sitting"] = {
        ["name"] = "Witnessing Chair",
        ["description"] = "Sit",
        ["info"] = "Sat",
    },
    ["sacrificecotl"] = {
        ["name"] = "Cult Member",
        ["description"] = "Cook rabit in Lamb Idol",
        ["info"] = "Cooked rabbit in Lamb Idol",
    },
    ["sewing"] = {
        ["name"] = "Thợ may?",
        ["description"] = "Sử dụng Sewing Kit",
        ["info"] = "Sử dụng Sewing Kit",
    },
    ["wither"] = {
        ["name"] = "Bông hoa bị lãng quên",
        ["description"] = "Nhặt "..ach_lists.wither.current.." Withered Flowers",
        ["info"] = "Nhặt "..ach_lists.wither.current.." Withered Flowers",
    },
    ["aquarium"] = {
        ["name"] = "Functional Aquarium",
        ["description"] = "Fill icker preserve with usefull fish",
        ["info"] = "perserved a usefull fish",
    },
    ["bernie"] = {
        ["name"] = "Búp bê Asley",
        ["description"] = "Biến bernie thành bernie lớn",
        ["info"] = "Biến bernie thành bernie lớn",
    },
    -- # MILE
    ["intogame"] = {
        ["name"] = "Khởi đầu mới",
        ["description"] = "Bước vào thế giới",
        ["info"] = "Thành công bước vào thế giới",
    },
    ["starspent"] = {
        ["name"] = "Siêu Sao",
        ["description"] = "Xài "..ach_lists.starspent.current.." sao",
        ["info"] = "Xài "..ach_lists.starspent.current.." sao trên thanh phần thưởng",
    },
    ["didtask"] = {
        ["name"] = "Super Star",
        ["description"] = "Finish "..ach_lists.didtask.current.." seasonal task achievements",
        ["info"] = "finished "..ach_lists.didtask.current.." seasonal task achievements",
    },
    ["oldage"] = {
        ["name"] = "Sống lâu trăm tuổi",
        ["description"] = "Sống "..ach_lists.oldage.current.." ngày",
        ["info"] = "Đã sống được "..ach_lists.oldage.current.." ngày",
    },
    ["walkalot"] = {
        ["name"] = "Leo núi",
        ["description"] = "Đi bộ "..(ach_lists.walkalot.current/60).." phút",
        ["info"] = "đã đi được "..(ach_lists.walkalot.current/60).." phút",
    },
    ["stopalot"] = {
        ["name"] = "TƯỢNG!",
        ["description"] = "Đứng im trong "..(ach_lists.stopalot.current/60).." phút",
        ["info"] = "vẫn bất động trong "..(ach_lists.stopalot.current/60).." phút",
    },
    ["caveage"] = {
        ["name"] = "Gái cave",
        ["description"] = "Ở "..(ach_lists.caveage.current/60).." phút trong hang",
        ["info"] = "Chui vô hang trong "..(ach_lists.caveage.current/60).." phút",
    },
    ["waterage"] = {
        ["name"] = "Thủy thủ",
        ["description"] = "Ở "..(ach_lists.waterage.current/60).." phút không trên đất liền",
        ["info"] = "Không ở trên đất liển trong "..(ach_lists.waterage.current/60).." phút",
    },
    ["rider"] = {
        ["name"] = "Cao bồi",
        ["description"] = "Cưỡi bò trong "..(ach_lists.rider.current/60).." phút",
        ["info"] = "đã cưới bò trong "..(ach_lists.rider.current/60).." phút",
    },
    ["riderwoby"] = {
        ["name"] = "Con chó này lớn quá",
        ["description"] = "Cưỡi Woby trong "..(ach_lists.riderwoby.current/60).." phút",
        ["info"] = "đã cưỡi Woby trong "..(ach_lists.riderwoby.current/60).." phút",
    },
    ["walkturf"] = {
        ["name"] = "Nhà thám hiểm",
        ["description"] = "Đi được "..ach_lists.walkturf.current.." turfs khác nhau",
        ["info"] = "Đi được "..ach_lists.walkturf.current.." turfs khác nhau",
    },
    ["oceanfish"] = {
        ["name"] = "Aquarists",
        ["description"] = "Fish over "..ach_lists.oceanfish.current.." different ocean fish",
        ["info"] = "fished over "..ach_lists.oceanfish.current.." different ocean fish",
    },
    ["complete"] = {
        ["name"] = "Tốt nghiệp",
        ["description"] = "Hoàn thành tất cả các thành tựu",
        ["info"] = "Hoàn thành tất cả các thành tựu",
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
        ["name"]="Hunger +",
        ["description"]="Tăng hunger lên "..allachiv_coindata["hungerup"],
    },
    ["healthup"] = {
        ["name"]="Health +",
        ["description"]="Tăng health lên "..allachiv_coindata["healthup"],
    },
    ["sanityup"] = {
        ["name"]="Sanity +",
        ["description"]="Tăng sanity lên "..allachiv_coindata["sanityup"],
    },
    ["healthregenup"] = {
        ["name"]="Health Regen +",
        ["description"]="Tăng health regen lên "..allachiv_coindata["healthregenup"].."/s",
    },
    ["hungerrateup"] = {
        ["name"]="Hunger Rate -",
        ["description"]="Giảm hunger rate xuống "..(math.ceil(allachiv_coindata["hungerrateup"]*100)).."%",
    },
    ["sanityregenup"] = {
        ["name"]="Sanity Regen +",
        ["description"]="Tăng sanity regen lên "..allachiv_coindata["sanityregenup"].."/s",
    },
    ["speedup"] = {
        ["name"]="Speed +",
        ["description"]="Tăng movement speed lên "..(math.ceil(allachiv_coindata["speedup"]*100)).."%",
    },
    ["absorbup"] = {
        ["name"]="Defense +",
        ["description"]="Tăng defense lên "..(math.ceil(allachiv_coindata["absorbup"]*100)).."%",
    },
    ["damageup"] = {
        ["name"]="Damage +",
        ["description"]="Tăng damage lên "..(math.ceil(allachiv_coindata["damageup"]*100)).."%",
    },
    ["planarabsorbup"] = {
        ["name"]="Planar Defense +",
        ["description"]="Increase planar defense by "..allachiv_coindata["planarabsorbup"],
    },
    ["planardamageup"] = {
        ["name"]="Planar Damage +",
        ["description"]="Increase planar damage by "..allachiv_coindata["planardamageup"],
    },
    ["criticalup"] = {
        ["name"]="Critical Hit +",
        ["description"]="Tăng tỉ lệ nhân đôi damage lên "..(math.ceil(allachiv_coindata["criticalup"]*100)).."%",
    },
    ["criticaldmgup"] = {
        ["name"]="Critical Damage +",
        ["description"]="Increase critical damage by "..(math.ceil(allachiv_coindata["criticaldmgup"]*100)).."%",
    },
    ["lifestealup"] = {
        ["name"]="Lifesteal +",
        ["description"]="Tăng lifesteal lên "..(math.ceil(allachiv_coindata["lifestealup"]*1000)/10).."% of your damage",
    },
    ["fireflylightup"] = {
        ["name"]="Dim Light +",
        ["description"]="Tỏa ánh sáng xung quanh bạn với bán kính ngày càng tăng.",
    },
    ["scaleup"] = {
        ["name"]="Scale +",
        ["description"]="Tăng kích thước của nhân vật lên "..(math.ceil(allachiv_coindata["scaleup"]*100)).."%",
    },
    ["xpmultup"] = {
        ["name"]="XP Multiplier +",
        ["description"]="Increase the XP gained by "..(math.ceil(allachiv_coindata["xpmultup"]*100)).."%",
    },
    ["repairitemup"] = {
        ["name"]="Giả kim",
        ["description"]="Vũ khí, áo giáp và quần áo được trang bị dần được sửa chữa",
    },
    ["repairmagiup"] = {
        ["name"]="Pháp sư",
        ["description"]="Các vật phẩm ma thuật được trang bị dần được sửa chữa",
    },
    ["repairfoodup"] = {
        ["name"]="Tinh linh",
        ["description"]="spoilage items in your inventory slowly refreshed",
    },
    ["krampussackup"] = {
        ["name"]="Sack Seeker",
        ["description"]="Increase the drop chance of Krampus Sack by "..(math.ceil(allachiv_coindata["krampussackup"]*100)).."%",
    },
    -- # ABILITY
    ["nomoist"] = {
        ["name"]="Kháng mưa",
        ["description"]="Không bị ướt từ mưa",
    },
    ["icemaster"] = {
        ["name"]="Kháng lạnh",
        ["description"]="Miễn nhiễm với lạnh",
    },
    ["firemaster"] = {
        ["name"]="Kháng nóng",
        ["description"]="Miễn nhiễm với quá nhiệt",
    },
    ["fastworker"] = {
        ["name"]="Tay nhanh",
        ["description"]="Nhặt và chế tạo nhanh hơn",
    },
    ["minefaster"] = {
        ["name"]="Búa tạ",
        ["description"]="Đào đá ngay lập tức",
    },
    ["chopfaster"] = {
        ["name"]="Máy cưa",
        ["description"]="Chặt cây ngay lập tức",
    },
    ["fishfaster"] = {
        ["name"]="Ngư thần",
        ["description"]="Bắt cá ngay lập tức",
    },
    ["cookfaster"] = {
        ["name"]="Siêu đầu bếp",
        ["description"]="làm món ăn trên nồi hầm lập tức",
    },
    ["warlychef"] = {
        ["name"]="Michelin 5 Sao",
        ["description"]="Có được khả năng sử dụng đồ dùng nhà bếp màu đỏ",
    },
    ["trinketowner"] = {
        ["name"]="Enchantmemento",
        ["description"]="Able to equip trinkets to gain ability",
    },
    ["strongergrip"] = {
        ["name"]="Strong Grip",
        ["description"]="Stronger grip, Cannot be disarmed",
    },
    ["doublehealed"] = {
        ["name"]="Trị liệu Sư",
        ["description"]="Vật phẩm hồi máu, hồi máu x2",
    },
    ["doublepick"] = {
        ["name"]="Thu hoạch",
        ["description"]="Vật phẩm thu hoạch được gấp đôi",
    },
    ["doubledrop"] = {
        ["name"]="Khát máu",
        ["description"]="Nhận gấp đôi chiến lợi phẩm khi tiêu diệt quái vật",
    },
    ["doubleworkdrop"] = {
        ["name"]="Effective worker",
        ["description"]="Gain double loot from tree and boulders",
    },
    ["buildcheaper"] = {
        ["name"]="Bậc thầy chế tác",
        ["description"]="Chế tạo vật phẩm yêu cầu một nửa nguyên liệu",
    },
    ["supercritter"] = {
        ["name"]="Super Pet",
        ["description"]="Critter following you will gain additional passives",
    },
    ["blueprintextractor"] = {
        ["name"]="Human Cartographer",
        ["description"]="Able to deconstructs some paper into some materials",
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
        ["name"]="Kẻ ăn Moonlens",
        ["description"]="Có thể ăn Moonlens để nhận           vĩnh viễn chỉ số",
    },
    ["expertwilson2"] = {
        ["name"]="Đá vô cực",
        ["description"]="Có đá quý trong kho đồ            mang lại lợi ích",
    },
    ["expertwes1"] = {
        ["name"]="Nhân vật chúa hề",
        ["description"]="Nhận 100% Thêm XP",
    },
    ["expertwes2"] = {
        ["name"]="Đùa không vui",
        ["description"]="Có thể chế tạo thêm bong bóng",
    },
    ["expertwoodie1"] = {
        ["name"]="Thuần Thú",
        ["description"]="Kiểm soát hoàn toàn con thú trong người",
    },
    ["expertwoodie2"] = {
        ["name"]="Người Bearver",
        ["description"]="Có thể ăn các loại gỗ để nhận chỉ số",
    },
    ["expertwoodie3"] = {
        ["name"]="Dạng kích thích",
        ["description"]="Những dạng biến hình mạnh hơn",
    },
    ["expertwinona1"] = {
        ["name"]="Thợ xây Bob",
        ["description"]="Có thể xây công trình nâng cấp",
    },
    ["expertwinona2"] = {
        ["name"]="Flagbearer",
        ["description"]="Can build Flags banners structure",
    },
    ["expertwebber1"] = {
        ["name"]="Crawlers Caller",
        ["description"]="Spawns Random Spider         while using Spiderhat",
    },
    ["expertwebber2"] = {
        ["name"]="Fluffy Whisperer",
        ["description"]="Can craft Fluffy house       and befriend Fluffy",
    },
    ["expertwebber3"] = {
        ["name"]="Arachne Blessing",
        ["description"]="Can craft special masks",
    },
    ["expertwx1"] = {
        ["name"]="WX-24",
        ["description"]="Tăng lượng pin module lên 24",
    },
    ["expertwx2"] = {
        ["name"]="WX-99",
        ["description"]="Độ bền của các mạch vĩnh viễn",
    },
    ["expertwx4"] = {
        ["name"]="J4-M5",
        ["description"]="Can craft upgraded J1-M1 that can scan new creature data",
    },
    ["expertwillow3"] = {
        ["name"]="Phước lành Hephaestus",
        ["description"]="Có thể chế tạo vật phẩm đặc biệt",
    },
    ["expertwillow4"] = {
        ["name"]="Ember Spirit",
        ["description"]="Can use Ethereal Embers to cast new spells",
    },
    ["expertwathg1"] = {
        ["name"]="Phước lành Zeus",
        ["description"]="Có thể chế tạo vật phẩm đặc biệt",
    },
    ["expertwathg2"] = {
        ["name"]="Diva hàng hiệu",
        ["description"]="Có thể chế tạo thêm sách chiến đấu",
    },
    ["expertwendy1"] = {
        ["name"]="(Un)Stable Concoction",
        ["description"]="Stronger ghostly elixirs",
    },
    ["expertwendy2"] = {
        ["name"]="José Valim",
        ["description"]="Can craft new elixirs",
    },
    ["expertwendy3"] = {
        ["name"]="Ghostly Bond",
        ["description"]="Sisturn gain additional          effects",
    },
    ["expertwolf1"] = {
        ["name"]="Giga Chad",
        ["description"]="Dễ dàng trở nên khỏe mạnh",
    },
    ["expertwolf2"] = {
        ["name"]="Phước lành Ares",
        ["description"]="Có thể chế tạo các vật phẩm đặc biệt",
    },
    ["expertwalter1"] = {
        ["name"]="Sức mạnh Tình bạn",
        ["description"]="Woby lớn mãi mãi (?)",
    },
    ["expertwalter3"] = {
        ["name"]="Hermes Blessing",
        ["description"]="Có thể chế tạo các vật phẩm đặc biệt",
    },
    ["expertwalter4"] = {
        ["name"]="Projectile Prodigy",
        ["description"]="Can craft special slingshot ammo",
    },
    ["expertwicker2"] = {
        ["name"]="Ma pháp chương I",
        ["description"]="Sách ma pháp mạnh hơn",
    },
    ["expertwicker3"] = {
        ["name"]="Ma pháp chương II",
        ["description"]="Có thể chế tạo sách mới",
    },
    ["expertwaxwell2"] = {
        ["name"]="Quỷ dữ",
        ["description"]="Gây - Nhận ít sát thương         từ bóng tối, nhưng...",
    },
    ["expertwaxwell3"] = {
        ["name"]="Phước lành Erebus",
        ["description"]="Có thể chế tạo những công cụ đặc biệt",
    },
    ["expertwaxwell4"] = {
        ["name"]="Cursed knowledge",
        ["description"]="Can use codex umbra to cast new spells",
    },
    ["expertwarly3"] = {
        ["name"]="Đầu bếp kỹ tính",
        ["description"]="Có thể chế tạo vũ khí đặc biệt",
    },
    ["expertwarly4"] = {
        ["name"]="Cultured Chef",
        ["description"]="Can craft new portable griller that can cook new stuff",
    },
    ["expertworm1"] = {
        ["name"]="Phước lành Persephone",
        ["description"]="Có thể chế tạo những công cụ đặc biệt",
    },
    ["expertworm2"] = {
        ["name"]="Bàn tay cứt",
        ["description"]="Có thể bón cây bằng tay",
    },
    ["expertwortox1"] = {
        ["name"]="Tốc biến",
        ["description"]="Soul-hopping bản đồ luôn luôn                 tốn tối đa 5",
    },
    ["expertwortox3"] = {
        ["name"]="Phước lành Hades",
        ["description"]="Can craft special weapon",
    },
    ["expertwanda1"] = {
        ["name"]="Giờ giải lao",
        ["description"]="Có thể chế tạo thêm đồng hồ",
    },
    ["expertwanda2"] = {
        ["name"]="Thêm giờ nghỉ",
        ["description"]="Túi đồng hồ mạnh hơn",
    },
    ["expertwurt1"] = {
        ["name"]="Phước lành Poseidon",
        ["description"]="Có thể chế tạo vũ khí đặc biệt",
    },
    ["expertwurt2"] = {
        ["name"]="Nữ hoàng Merm",
        ["description"]="Hiệu ứng của King mạnh hơn và             có vệ sĩ",
    },
    ["expertwonk1"] = {
        ["name"]="Vuốt khỉ",
        ["description"]="Wonkey có thể đào và di chuyển dưới            lòng đất",
    },
    ["expertwonk2"] = {
        ["name"]="Sức mạnh thực thụ",
        ["description"]="Wonkey mạnh hơn mỗi             Accursed Trinket trong kho đồ",
    },
    -- # CRAFT
    ["ancientstation"] = {
        ["name"]="Ancient Builder",
        ["description"]="Có thể chế tạo vật phẩm The Ancient Pseudoscience ",
    },
    ["lunarcraft"] = {
        ["name"]="Kỵ sĩ ánh trăng",
        ["description"]="Có thể chế tạo vật phẩm tab Lunar",
    },
    ["pearlcraft"] = {
        ["name"]="Pearl BFF",
        ["description"]="Có thể chế tạo vật phẩm tab Pearls trading",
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
        ["name"]="Nhà khoa học điên",
        ["description"]="Có thể chế tạo vật phẩm tab Experiments",
    },
    ["eventcraft"] = {
        ["name"]="Celebrate!",
        ["description"]="Có thể chế tạo vật phẩm new year event",
    },
    ["carnivalcraft"] = {
        ["name"]="Festive!",
        ["description"]="Có thể chế tạo vật phẩm Carnival event",
    },
    ["klaussackbuilder"] = {
        ["name"]="Quà giáng sinh",
        ["description"]="Có thể chế tạo Loot Stash và Deer Antler",
    },
    ["bossitemcraft"] = {
        ["name"]="Thợ rèn huyền thoại",
        ["description"]="Có thể chế tạo vật phẩm Bosses",
    },
    ["dencraft"] = {
        ["name"]="Pokeball",
        ["description"]="Có thể chế tạo animal den và nest",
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
        ["name"]="Khởi đầu thuận lợi",
        ["description"]="Đặt Hunger, Health, và Sanity lên tối đa",
    },
    ["reviveall"] = {
        ["name"]="Triệu hồi",
        ["description"]="Hồi sinh toàn bộ người chơi",
    },
    ["levelup"] = {
        ["name"]="Mạo hiểm giả kinh nghiệm",
        ["description"]="Ngay lập tức nhận 500 XP",
    },
    ["material"] = {
        ["name"]="Mạo hiểm giả dày dặn",
        ["description"]="Nhận những nguyên liệu cơ bản và thức ăn.",
    },
    ["robinegg"] = {
        ["name"]="Filial Imprinting",
        ["description"]="Get robin egg",
    },
    ["killhound"] = {
        ["name"]="Hound Be Gone!",
        ["description"]="Kill all nearby hounds",
    },
    ["openrift"] = {
        ["name"]="The Other Dimension",
        ["description"]="Spawn a rift",
    },
    -- # GLOBAL
    ["eternalcage"] = {
        ["name"]="Phước lành Fawkes",
        ["description"]="Chim trong lồng bất tử",
    },
    ["eternalicebox"] = {
        ["name"]="Tủ lạnh ngưng đọng",
        ["description"]="Thực phẩm trong tủ lạnh lấy lại độ tươi",
    },
    ["eternalthermal"] = {
        ["name"]="Đá thuần khiết",
        ["description"]="(Gần như) Sử dụng đá nhiệt không giới hạn",
    },
    ["easyfarm"] = {
        ["name"]="Phân bón tốt",
        ["description"]="Cây trồng dễ trở thành khổng lồ hơn",
    },
    ["easybeef"] = {
        ["name"]="Beefalo Educator",
        ["description"]="Beefalos are easier to be tamed",
    },
    ["icyweed"] = {
        ["name"]="Icy-Breezy",
        ["description"]="Spawn Icy Tumbleweed randomly from tree/stump on winter",
    },
    ["bosshunting"] = {
        ["name"]="Reign of Giants",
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
        ["name"]="To hơn",
        ["description"]="Bosses HP chia tỷ lệ theo ngày sống được",
    },
    ["bossdmg"] = {
        ["name"]="Mạnh hơn",
        ["description"]="Bosses Damage chia tỷ lệ theo ngày sống được",
    },
    ["mermbuff"] = {
        ["name"]="Merm Trỗi dậy",
        ["description"]="Merms HP và Damage chia tỷ lệ theo ngày sống được",
    },
    ["spiderbuff"] = {
        ["name"]="Nhện phá hoại",
        ["description"]="Spiders HP và Damage chia tỷ lệ theo ngày sống được",
    },
    ["riftcontroller"] = {
        ["name"]="Rift Manager",
        ["description"]="World behave like a there are rifts open",
    },
}

STRINGS.UI.CRAFTING_FILTERS.REWARD = "Phần thưởng"
STRINGS.CHEAT_ACTIVATED = "CHEAT ACTIVATED! auto get 9999 points"
STRINGS.CHARACTERS.GENERIC.NOT_BLESSED = "I am not blessed to use this"
-- KLAUS_SACK
STRINGS.RECIPE_DESC.KLAUS_SACK = "Chứa đựng chương thứ tư"
STRINGS.RECIPE_DESC.DEER_ANTLER1 = "Sừng của hươu 1 mắt"
-- DENCRAFT
STRINGS.RECIPE_DESC.RABBITHOLE = "Hố thỏ"
STRINGS.RECIPE_DESC.TALLBIRDNEST = "Tổ chim chân cao"
STRINGS.RECIPE_DESC.HOUNDMOUND = "Gò đất sói"
STRINGS.RECIPE_DESC.MOLEHILL = "Hang chuột chũi"
STRINGS.RECIPE_DESC.CATCOONDEN = "Gốc Rỗng"
STRINGS.RECIPE_DESC.MONKEYBARREL = "Khoang khỉ"
STRINGS.RECIPE_DESC.SLURTLEHOLE = "Gò đất Slurtle"
STRINGS.RECIPE_DESC.WALRUS_CAMP = " Trại Walrus"
STRINGS.RECIPE_DESC.WASPHIVE = "Tổ ong sát thủ"
STRINGS.RECIPE_DESC.OCEANVINE_COCOON = "Sea Strider Nest"
STRINGS.RECIPE_DESC.SPIDERHOLE = "Spilagmite"
STRINGS.RECIPE_DESC.MOONSPIDERDEN = "Shattered Spider Hole"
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
STRINGS.NAMES.BALLOON_BEEFALO = "Bóng bay Bò"
STRINGS.RECIPE_DESC.BALLOON_BEEFALO = "Bất ngờ trên đống cứt!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BEEFALO = "Chúng nổi như thế nào?"
STRINGS.NAMES.BALLOON_BUNNYMAN = "Bóng bay Thỏ"
STRINGS.RECIPE_DESC.BALLOON_BUNNYMAN = "Một đội quân đang đến!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BUNNYMAN = "Chúng nổi như thế nào?"
STRINGS.NAMES.BALLOON_BUTTERFLY = "Bóng bay Bướm"
STRINGS.RECIPE_DESC.BALLOON_BUTTERFLY = "Bong bóng hoa có mùi thơm!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_BUTTERFLY = "Chúng nổi như thế nào?"
STRINGS.NAMES.BALLOON_HOUND = "Bóng bay Chó"
STRINGS.RECIPE_DESC.BALLOON_HOUND = "Một trò đùa nhỏ không đau!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_HOUND = "Chúng nổi như thế nào?"
STRINGS.NAMES.BALLOON_MERM = "Bóng bay Merm"
STRINGS.RECIPE_DESC.BALLOON_MERM = "Có lẽ ai đó thích nó?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_MERM = "Chúng nổi như thế nào?"
STRINGS.NAMES.BALLOON_PIG = "Bóng bay Lợn"
STRINGS.RECIPE_DESC.BALLOON_PIG = "Món quà tuyệt vời cho vua lợn!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_PIG = "Chúng nổi như thế nào?"
STRINGS.NAMES.BALLOON_TENTACLE = "Bóng bay HEntai"
STRINGS.RECIPE_DESC.BALLOON_TENTACLE = "Là một loại vũ khí nào đó?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_TENTACLE = "Chúng nổi như thế nào?"
STRINGS.NAMES.BALLOON_SPIDER = "Bóng bay Nhện"
STRINGS.RECIPE_DESC.BALLOON_SPIDER = "Tôi có thể lẻn qua mạng nhện với cái này"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BALLOON_SPIDER = "Chúng nổi như thế nào?"
-- WEBBER MASKS
STRINGS.NAMES.FLUFFYHOUSE = "Fluffy House"
STRINGS.RECIPE_DESC.FLUFFYHOUSE = "A royal fluff."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FLUFFYHOUSE = "I wonder What lurk inside it?"
STRINGS.ACTIONS.CALLFLUFFY = "Call Fluffy"
STRINGS.CHARACTERS.GENERIC.CALLFLUFFYFAIL1 = "Fluffy need more time to rest"
STRINGS.CHARACTERS.GENERIC.CALLFLUFFYFAIL2 = "Fluffy is out of town"
STRINGS.ACTIONS.WEBBERMASKING = "Domain Masking"
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.CAST_SPELLBOOK.NO_RECIPE = "I need to research that species first"
STRINGS.NAMES.WEBBERMASK_NORMAL = "Spider Mask"
STRINGS.RECIPE_DESC.WEBBERMASK_NORMAL = "Blend in with the web crawler."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_NORMAL = "Is it Halloween already?"
STRINGS.NAMES.WEBBERMASK_WARRIOR = "Spider Warrior Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_WARRIOR = "I hope this gives me spidey-sense."
STRINGS.NAMES.WEBBERMASK_DROPPER = "Dangling Depth Dweller Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_DROPPER = "Perfect for trick or treating."
STRINGS.NAMES.WEBBERMASK_HIDER = "Cave Spider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_HIDER = "To cover ugly faces."
STRINGS.NAMES.WEBBERMASK_SPITTER = "Spitter Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_SPITTER = "that's a spitting image of a spider."
STRINGS.NAMES.WEBBERMASK_MOON = "Shattered Spider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_MOON = "Woah! that's scary!"
STRINGS.NAMES.WEBBERMASK_HEALER = "Nurse Spider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_HEALER = "this one is calming."
STRINGS.NAMES.WEBBERMASK_WATER = "Sea Strider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_WATER = "Uh! why is it wet?"
STRINGS.NAMES.WEBBERMASK_POISON = "Venomous Spider Mask"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WEBBERMASK_POISON = "My face is itchy wearing this"
-- WENDY
STRINGS.NAMES.GHOSTLYELIXIR_TEMPERATURE = "Thermoregulator Serum"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_TEMPERATURE = "Its warm but also cold in some degrees."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_TEMPERATURE = "Like a iced hot coffee."
STRINGS.NAMES.GHOSTLYELIXIR_SLOW = "Kinetic Brew"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_SLOW = "Contain electrical charges that decelerates motion."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_SLOW = "Will come in handy when chasing or being chased."
STRINGS.NAMES.GHOSTLYELIXIR_CHASNILUNAR = "Moonlight Salve"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_CHASNILUNAR = "Celestial enchanted liquid."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_CHASNILUNAR = "This to commune with the otherworldly."
STRINGS.NAMES.GHOSTLYELIXIR_CHASNISHADOW = "Umbral Tonic"
STRINGS.RECIPE_DESC.GHOSTLYELIXIR_CHASNISHADOW = "Confront the shadows that lurk within."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.GHOSTLYELIXIR_CHASNISHADOW = "Glimmering with the essence of perpetual darkness."
STRINGS.CHARACTERS.GENERIC.SISTURN_TELE_FAIL = "I can't do that."
-- WOODIE
STRINGS.CHARACTERS.GENERIC.WOODIE_TRANSFORM_FAIL = "I can't transform yet."
-- ZEUS BLESSING
STRINGS.NAMES.THUNDER_HAT = "Vương miện kim tuyến"
STRINGS.RECIPE_DESC.THUNDER_HAT = "Mũ lấp lánh"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_HAT = "Sức mạnh được ban bởi các thần"
STRINGS.NAMES.THUNDER_SPEAR = "Thương Sấm Sét"
STRINGS.RECIPE_DESC.THUNDER_SPEAR = "Một cây thương lung linh"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_SPEAR = "Tôi tự hỏi món cổ vật này đã bao nhiêu tuổi?"
STRINGS.CHARACTERS.GENERIC.THUNDER_SPEAR_FAIL = "Cần nhiều sung điện hơn để sạc."
STRINGS.NAMES.THUNDER_ARMOR = "Áo choàng Thor's"
STRINGS.RECIPE_DESC.THUNDER_ARMOR = "Một chiếc áo lung linh"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.THUNDER_ARMOR = "Một chiếc áo xứng đáng cho một chiến binh"
-- HEPHAESTUS BLESSING
STRINGS.NAMES.FIRE_HAT = "Mũ đầu rồng"
STRINGS.RECIPE_DESC.FIRE_HAT = "Xác đầu của một con rồng lửa"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_HAT = "Là ai có sức mạnh như vậy để giết một con rồng?"
STRINGS.NAMES.FIRE_SPEAR = "Kiếm của Hephaestus"
STRINGS.RECIPE_DESC.FIRE_SPEAR = "Thanh kiếm được rèn bởi nguyên liệu đặc biệt"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_SPEAR = "Rèn bởi chính Hephaestus"
STRINGS.NAMES.FIRE_ARMOR = "Khăn Natsu"
STRINGS.RECIPE_DESC.FIRE_ARMOR = "Khăn sát long lửa"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_ARMOR = "Nó được sử dụng bởi kẻ diệt rồng lửa"
STRINGS.NAMES.FIRE_STAFF = "Gậy Thiên Thạch"
STRINGS.RECIPE_DESC.FIRE_STAFF = "Gậy lửa mạnh mẽ"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_STAFF = "Nhãn ghi: Để xa tầm tay trẻ em."
STRINGS.CHARACTERS.GENERIC.FIRE_STAFF_FAIL_1 = "Cần nhiều sức mạnh lửa hơn nữa."
STRINGS.CHARACTERS.GENERIC.FIRE_STAFF_FAIL_2 = "Ta không được ban phước bởi thần Hephaestus."
STRINGS.NAMES.FIRE_ROCK = "Kim loại của Hephaestus"
STRINGS.RECIPE_DESC.FIRE_ROCK = "Kim loại quý để rèn vũ khí mạnh mẽ."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FIRE_ROCK = "Đó là một tảng đá lửa."
-- EXPERTWILLOW4
STRINGS.WILLOW_SPELL_REMNANT = "Fire Remnant (3 Embers)"
STRINGS.WILLOW_SPELL_BLINK = "Activate Near Remnant (0 Ember)"
STRINGS.WILLOW_SPELL_TELEPORT = "Activate Far Remnant (0 Ember)"
STRINGS.WILLOW_SPELL_SHIELD = "Flame Guard (2 Embers)"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NO_EMBER = "Cannot find active remnant"
-- ARES BLESSING
STRINGS.NAMES.MARBLED_SPEAR = "Chùy cẩm thạch"
STRINGS.RECIPE_DESC.MARBLED_SPEAR = "Nó cần thức ăn để chế tạo vũ khí"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_SPEAR = "Dành cho những cú giáng."
STRINGS.NAMES.MARBLED_ARMOR = "Giáp thần Ares"
STRINGS.RECIPE_DESC.MARBLED_ARMOR = "Giáp cực kì nặng"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_ARMOR = "Nâng lên.. nặng quá"
STRINGS.NAMES.MARBLED_HAT = "Đấu sĩ Galea"
STRINGS.RECIPE_DESC.MARBLED_HAT = "Mũ để chiến đấu trong Đấu Trường Máu."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MARBLED_HAT = "Mũ bảo hiểm trông dữ dằn"
-- EREBUS BLESSING
STRINGS.NAMES.SHADOW_AXE = "Rìu Bóng tối"
STRINGS.RECIPE_DESC.SHADOW_AXE = "Bổ xuống bởi tâm trí"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_AXE = "Tại sao bất cứ ai cũng sử dụng thứ này? Thật đáng sợ."
STRINGS.NAMES.SHADOW_PICKAXE = "Cúp Bóng tối"
STRINGS.RECIPE_DESC.SHADOW_PICKAXE = "Break down your mind."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_PICKAXE = "Tại sao bất cứ ai cũng sử dụng thứ này? Thật đáng sợ."
STRINGS.NAMES.SHADOW_HAMMER = "Búa Bóng tối"
STRINGS.RECIPE_DESC.SHADOW_HAMMER = "Smashes your mind."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_HAMMER = "Tại sao bất cứ ai cũng sử dụng thứ này? Thật đáng sợ."
STRINGS.NAMES.SHADOW_SHOVEL = "Shadow Shovel"
STRINGS.RECIPE_DESC.SHADOW_SHOVEL = "Digs your mind."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_SHOVEL = "Why would anyone use this? It's terrifying."
STRINGS.NAMES.SHADOW_PITCHFORK = "Shadow Pitchfork"
STRINGS.RECIPE_DESC.SHADOW_PITCHFORK = "Stabs your mind."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_PITCHFORK = "Why would anyone use this? It's terrifying."
STRINGS.NAMES.SHADOW_OAR = "Shadow Oar"
STRINGS.RECIPE_DESC.SHADOW_OAR = "Splashes your mind."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_OAR = "Why would anyone use this? It's terrifying."
STRINGS.NAMES.SHADOW_SCYTHE = "Shadow Scythe"
STRINGS.RECIPE_DESC.SHADOW_SCYTHE = "Cuts your mind."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SHADOW_SCYTHE = "Why would anyone use this? It's terrifying."
-- EXPERTWAXWELL4
STRINGS.WAXWELL_SPELL_HEAL = "Shadow Wave"
STRINGS.WAXWELL_SPELL_LIGHT = "Shadow Wisp"
STRINGS.WAXWELL_SPELL_INVULNERABILITY = "Shadow Realm"
STRINGS.WAXWELL_SPELL_ACHIEVEMENT = "Shadow Ambition"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_CHASNI_NOT_ENOUGH_SANITY = "Im not sane enough to do that"
-- WINONA
STRINGS.NAMES.CHASNI_BASEFAN = "Quạt dao động"
STRINGS.RECIPE_DESC.CHASNI_BASEFAN = "Giảm sốt cỏ khô, giữ cho bạn khô ráo."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPRINKLER = "Nước.. mày nghĩ mày là ai?"
STRINGS.NAMES.CHASNI_SPRINKLER = "Vòi phun nước"
STRINGS.RECIPE_DESC.CHASNI_SPRINKLER = "Cây nước."
STRINGS.NAMES.CHASNI_CITY_LAMP = "Cột đèn"
STRINGS.RECIPE_DESC.CHASNI_CITY_LAMP = "Ta không thể tin rằng ta có thể làm điều này."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP.GENERIC = "Lửa tự nhiên. Không có khoa học liên quan."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CITY_LAMP.ON = "Không bóng."
STRINGS.NAMES.CHASNI_PUGALISK_TRAPDOOR = "Hố Pugalisk"
STRINGS.RECIPE_DESC.CHASNI_PUGALISK_TRAPDOOR = "Dịch chuyển tài nguyên"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PUGALISK_TRAPDOOR = "Ờ, điều đó có vẻ đáng ngại"
STRINGS.ROPEMAKER = "Dây 3000"
STRINGS.NAMES.ROPEMAKER = "Làm dây 3000"
STRINGS.RECIPE_DESC.ROPEMAKER = "Máy làm dây cho thợ xây"
STRINGS.BOARDSMAKER = "Ván gỗ 3000"
STRINGS.NAMES.BOARDSMAKER = "Làm ván gỗ 3000"
STRINGS.RECIPE_DESC.BOARDSMAKER = "Máy làm gỗ cho thợ xây"
STRINGS.CUTSTONEMAKER = "Đá cắt 3000"
STRINGS.NAMES.CUTSTONEMAKER = "Làm đá cắt 3000"
STRINGS.RECIPE_DESC.CUTSTONEMAKER = "Máy làm đá cắt cho thợ xây"
STRINGS.GEMMAKER = "Ngọc 3000"
STRINGS.NAMES.GEMMAKER = "Làm ngọc 3000"
STRINGS.RECIPE_DESC.GEMMAKER = "Máy chế tạo đá quý cho thợ xây dựng"
STRINGS.NAMES.CHASNI_TELEBRELLA = "Ô dịch chuyển"
STRINGS.NAMES.CHASNI_TELIPAD = "Tấm dịch chuyển"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TELIPAD = "Làm việc với khoa học."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TELEBRELLA = "Nào-bắn tôi ra khỏi đây!"
STRINGS.RECIPE_DESC.CHASNI_TELEBRELLA = "Một cuộc cách mạng di chuyển"
STRINGS.RECIPE_DESC.CHASNI_TELIPAD = "Một nền tảng mang tính cách mạng"
STRINGS.NAMES.CHASNI_THUMPER = "Máy dập"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_THUMPER = "Làm tất cả các công việc khó khăn cho ta."
STRINGS.RECIPE_DESC.CHASNI_THUMPER = "Một máy dập cách mạng"
STRINGS.ACTIONS.CHASNI_SMELT = "Smelt"
STRINGS.NAMES.CHASNI_SMELTER = "Smelter"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SMELTER = "I smelt that!"
STRINGS.RECIPE_DESC.CHASNI_SMELTER = "For cooking weapons and armors"
STRINGS.NAMES.PROPELOMATIC = "Salt Scentomatic"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.PROPELOMATIC = "Smells salty"
STRINGS.RECIPE_DESC.PROPELOMATIC = "Artificial smells that attract beast"
STRINGS.NAMES.CHRONOFLUX = "Cosmiguration Artifact"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHRONOFLUX = "Looks scientifically apocalyptic."
STRINGS.RECIPE_DESC.CHRONOFLUX = "A complex form of clockwork."
STRINGS.NAMES.ACCOMPLISHRINE = "Accomploshrine "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ACCOMPLISHRINE = "I want to use it, and I want the world to know that I did."
STRINGS.RECIPE_DESC.ACCOMPLISHRINE = "A timer for speed runners."
STRINGS.CHARACTERS.GENERIC.ACCOMPLISHRINESUCCESS = "Lets start the grind!"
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
STRINGS.NAMES.CHASNI_MAGNIFYING_GLASS = "Kính lúp"
STRINGS.RECIPE_DESC.CHASNI_MAGNIFYING_GLASS = "Một công cụ tốt để khám phá"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MAGNIFYING_GLASS = "Khoa học đang chờ đợi!"
STRINGS.ACTIONS.CHASNI_RESEARCH = "Nghiên cứu"
STRINGS.CHARACTERS.GENERIC.CHASNI_MAGNIFYING_GLASS_FAIL_1 = "Ta đã nghiên cứu nó gần đây."
STRINGS.CHARACTERS.GENERIC.CHASNI_MAGNIFYING_GLASS_FAIL_2 = "Ta không thể nghiên cứu thứ đó."
STRINGS.NAMES.WETPAPER = "Wet Papper"
STRINGS.RECIPE_DESC.WETPAPER = "Drenched papyrus"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WETPAPER = "For wiping an error encountered along our research journey."
STRINGS.ACTIONS.CHASNI_WIPE = "Wipe"
STRINGS.NAMES.CAMPINGBAG = "Rucksack"
STRINGS.RECIPE_DESC.CAMPINGBAG = "Một chiếc túi để cắm trại."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CAMPINGBAG = "Ngươi không bao giờ có thể có quá nhiều túi!"
STRINGS.NAMES.ADVENTURE_HAT = "Mũ bảo hiểm Pith"
STRINGS.RECIPE_DESC.ADVENTURE_HAT = "Một chiếc mũ phiêu lưu phù hợp."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ADVENTURE_HAT = "Một chiếc mũ phiêu lưu phù hợp."
STRINGS.NAMES.CHASNI_SLINGSHOT_SPLITSHOT = "Splitshot Slingshot"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOT_SPLITSHOT = "BFS slingshot"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOT_SPLITSHOT = "Peeeeew peeeeew!"
STRINGS.NAMES.CHASNI_SLINGSHOT_GEREMINATE = "Multishot Slingshot"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOT_GEREMINATE = "DFS slingshot."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOT_GEREMINATE = "Pew pew pew pew pew!"
-- AMMO
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_BOMB = "Explosive Rounds"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_BOMB = "This goes boom!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_BOMB = "Blast off!"
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_EGG = "Hatchling Rounds"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_EGG = "There's a bird inside"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_EGG = "Will it hatch?"
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_PILLS = "Pills"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_PILLS = "For aiding your friends in battle"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_PILLS = "This taste bitter."
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_LUNAR = "Lunar Pellets"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_LUNAR = "Made from rnlightened Pebblestones"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_LUNAR = "Such small cobbles contains huge Moon power."
STRINGS.NAMES.CHASNI_SLINGSHOTAMMO_SHADOW = "Shadow Pellets"
STRINGS.RECIPE_DESC.CHASNI_SLINGSHOTAMMO_SHADOW = "Made from benighted Pebblestones"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLINGSHOTAMMO_SHADOW = "Such small cobbles contains huge Shadow power."
-- WX
STRINGS.NAMES.CHASNI_WX78_SCANNER = "Bio Scanalyzer Pro"
STRINGS.NAMES.CHASNI_WX78_SCANNER_ITEM = "Bio Scanalyzer Pro"
STRINGS.NAMES.CHASNI_WX78_SCANNER_SUCCEEDED = "Bio Scanalyzer Pro"
STRINGS.RECIPE_DESC.CHASNI_WX78_SCANNER_ITEM = "J1M1 successor"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.GENERIC = "His name is James."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.HUNTING = "Get that data! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WX78_SCANNER_ITEM.SCANNING = "Seems like it's found something."
STRINGS.NAMES.WX78MODULE_CHASNI_SAVE = "Save-guard circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SAVE = "A guardian angel for inanimate objects?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SAVE = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_EXP = "Experience circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_EXP = "Enhanced AI for a faster experience"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_EXP = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_ACHIEV = "Achievist circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_ACHIEV = "Intended for the high-achieving robots"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_ACHIEV = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_MOON_SOUL = "Gestalt circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_MOON_SOUL = "This is said to draw in the souls of the moon"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_MOON_SOUL = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_MOON_SPEAR = "Lunar Spear circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_MOON_SPEAR = "The lunar spear come to attacc"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_MOON_SPEAR = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_SHADOW_MONSTER = "Shadow circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SHADOW_MONSTER = "Ward away the shadows"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SHADOW_MONSTER = "So much science packed into one tiny gizmo."
STRINGS.NAMES.WX78MODULE_CHASNI_SHADOW_SHIELD = "Dark Shield circuits"
STRINGS.RECIPE_DESC.WX78MODULE_CHASNI_SHADOW_SHIELD = "The dark shield come to protecc"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WX78MODULE_CHASNI_SHADOW_SHIELD = "So much science packed into one tiny gizmo."
-- WARLY
STRINGS.NAMES.CHEFHAT = "Toque Blanche"
STRINGS.RECIPE_DESC.CHEFHAT = "Trông như một đầu bếp chuyên nghiệp"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHEFHAT = "Đó có phải là mũ của Gordon không?"
STRINGS.NAMES.CHEFPACKRED = "Túi đầu bếp đỏ"
STRINGS.RECIPE_DESC.CHEFPACKRED = "Làm mới món ăn của bạn."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHEFPACKRED = "Túi màu đỏ của mánh khóe đầu bếp!"
STRINGS.NAMES.FRYINGPAN = "Chảo chiên"
STRINGS.RECIPE_DESC.FRYINGPAN = "Để tạo ra món ngon đầu bếp."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.FRYINGPAN = "Hương vị thơm ngon trên mỗi cú vung."
STRINGS.NAMES.BENTOBOX = "Bento Box"
STRINGS.RECIPE_DESC.BENTOBOX = "A tidy little lunchbox. How organized!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BENTOBOX = "Who doesn't love a boxed meal?"
STRINGS.ACTIONS.CHASNI_BOX = "Put Inside"
-- FOOD
STRINGS.NAMES.CHASNI_PORTABLEGRILLER_ITEM = "Portable Griller"
STRINGS.RECIPE_DESC.CHASNI_PORTABLEGRILLER_ITEM = "Culinary experts adept in diverse cuisines, crafting authentic traditional recipes."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.GENERIC = "Lemme cook!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.DONE = "Smells insanely good! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.COOKING_LONG = "That meal is going to take a while."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.COOKING_SHORT = "It'll be ready in no-time! "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PORTABLEGRILLER_ITEM.EMPTY = "I bet there's nothing in there."
STRINGS.NAMES.CHASNI_MOONCAKE = "Bīng Pí Yuè Bǐng"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOONCAKE = "A Chinese dessert enjoyed during the Moon Festival"
STRINGS.NAMES.CHASNI_BALUT = "Balut"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BALUT = "Filipino's boiled duck embryo"
STRINGS.NAMES.CHASNI_POPCORN = "Garret Popcorn"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POPCORN = "A Gourmet popcorn from Chicago"
STRINGS.NAMES.CHASNI_BRIGADEIRO = "Brigadeiro"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRIGADEIRO = "Brazilian special's chocolate bonbons"
STRINGS.NAMES.CHASNI_TUMPENG = "Tumpeng"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TUMPENG = "Indonesian cone-shaped rice dish"
STRINGS.NAMES.CHASNI_KYIVCAKE = "Kievsky"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KYIVCAKE = "Ukrainian butter-filled cakes"
STRINGS.NAMES.CHASNI_EMPANADAS = "Empanadas"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_EMPANADAS = "Latin American savory pastries"
STRINGS.NAMES.CHASNI_KIMCHI = "Ogórki kiszone"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KIMCHI = "Polish pickled cucumbers"
STRINGS.NAMES.CHASNI_ANZAC = "Anzac Biscuits"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANZAC = "Australian and  New Zealand sweet oat cookies"
STRINGS.NAMES.CHASNI_MOPANE = "Mopane stew"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOPANE = "An eccentric African delicacy"
-- SONG
STRINGS.NAMES.CHASNI_BATTLESONG_INSTANT_RECHARGE = "Stanza Bonanza"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_INSTANT_RECHARGE = "Soak up your tools with more charges."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_INSTANT_RECHARGE = "only_used_by_wathgrithr "
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_INSTANT_RECHARGE_BUFF = "\"Get all the strength thru melody\""
STRINGS.NAMES.CHASNI_BATTLESONG_INSTANT_STOPMOVE = "Interrupted Leitmotif"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_INSTANT_STOPMOVE = "No encore today."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_INSTANT_STOPMOVE = "only_used_by_wathgrithr "
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_INSTANT_STOPMOVE_BUFF = "\"Strong verbose poetry, dazed audience\""
STRINGS.NAMES.CHASNI_BATTLESONG_CHANNEL_LUNAR = "Selemene Serenades"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_CHANNEL_LUNAR = "For the service of Selemene."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_CHANNEL_LUNAR = "only_used_by_wathgrithr "
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_CHANNEL_LUNAR_BUFF = "\"The moon waxes, and my mercy wanes\""
STRINGS.NAMES.CHASNI_BATTLESONG_CHANNEL_SHADOW = "Requiem of Sonnets"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_CHANNEL_SHADOW = "Demonic tunes that consume your soul"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_CHANNEL_SHADOW = "only_used_by_wathgrithr "
STRINGS.CHARACTERS.WATHGRITHR.ANNOUNCE_CHASNI_BATTLESONG_CHANNEL_SHADOW_BUFF = "\"Ozh gluth izh. Arkosh izh-domosh.\""
STRINGS.NAMES.CHASNI_BATTLESONG_SAILOR = "Hymns of the Pirates"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_SAILOR = "Batten the hatches!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_SAILOR = "only_used_by_wathgrithr "
STRINGS.NAMES.CHASNI_BATTLESONG_LIGHTNING = "Energized Overtune"
STRINGS.RECIPE_DESC.CHASNI_BATTLESONG_LIGHTNING = "Core of a grand opera!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BATTLESONG_LIGHTNING = "only_used_by_wathgrithr "
STRINGS.NAMES.SONGFOLDER = "Tập kết hợp bản nhạc"
STRINGS.RECIPE_DESC.SONGFOLDER = "Tràn đầy giai điệu"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SONGFOLDER = "Ta có thể nghe các giai điệu ở đây"
-- BOOK
STRINGS.NAMES.CHASNI_BOOK_GATHER = "Tự động 101"
STRINGS.RECIPE_DESC.CHASNI_BOOK_GATHER = "Giảm lao động thủ công."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_GATHER = "Work smarter not harder."
STRINGS.NAMES.CHASNI_BOOK_TELEPORT = "Cô gái du hành"
STRINGS.RECIPE_DESC.CHASNI_BOOK_TELEPORT = "Made of teleportation scrolls tapped together"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_TELEPORT = "Ta sẽ đi đâu đây?"
STRINGS.NAMES.CHASNI_BOOK_SHIELD = "Ánh sáng hộ vệ"
STRINGS.RECIPE_DESC.CHASNI_BOOK_SHIELD = "Truyền thuyết kể rằng, cuốn sách này bảo vệ ngươi khỏi quái vật."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_SHIELD = "I feel save"
STRINGS.NAMES.CHASNI_BOOK_SHADOW = "The Darkhold"
STRINGS.RECIPE_DESC.CHASNI_BOOK_SHADOW = "Where knowledge meets damnation.."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_SHADOW = "A cursed tome, promising power at a perilous price."
STRINGS.NAMES.CHASNI_BOOK_LUNAR = "Book of the Vishanti"
STRINGS.RECIPE_DESC.CHASNI_BOOK_LUNAR = "Wisdom and protection intertwined."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_LUNAR = "A beacon of light against the darkness"
STRINGS.NAMES.BOOKPACK = "Túi đựng sách"
STRINGS.RECIPE_DESC.BOOKPACK = "Thủ thư phải có."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BOOKPACK = "I feel save"
-- WATCHES
STRINGS.NAMES.WATCHCASE = "Hộp đồng hồ"
STRINGS.RECIPE_DESC.WATCHCASE = "Hộp đựng đồng hồ của bạn"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATCHCASE = "Bảo quản những đồng hồ cổ"
STRINGS.NAMES.CHASNI_POCKETWATCH_BLOOM = "Đồng hồ sinh sôi"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_BLOOM = "Cũng giống như khi xuân sang"
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_BLOOM_FAIL = "Chỉ có thể sử dụng bởi Wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_BLOOM_FAIL = "Giờ chưa phải lúc!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM.GENERIC = "Ta cá là có rất nhiều khoa học thú vị bên trong đấy "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BLOOM.RECHARGING = "Nó đang sạc.. không thấy à? "
STRINGS.NAMES.CHASNI_POCKETWATCH_BURNT = "Đồng hồ âm ỉ"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_BURNT = "Tiện dụng vào mùa hè."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_BURNT_FAIL = "Chỉ có thể sử dụng bởi Wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_BURNT_FAIL = "Giờ chưa phải lúc!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT.GENERIC = "Ta cá là có rất nhiều khoa học thú vị bên trong đấy "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_BURNT.RECHARGING = "Nó đang sạc.. không thấy à? "
STRINGS.NAMES.CHASNI_POCKETWATCH_CORRUPT = "Đồng hồ nguyền rủa"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_CORRUPT = "Đừng đùa với dòng chảy thời gian."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_CORRUPT_FAIL = "Chỉ có thể sử dụng bởi Wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_CORRUPT_FAIL = "Giờ chưa phải lúc!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT.GENERIC = "Ta cá là có rất nhiều khoa học thú vị bên trong đấy "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_CORRUPT.RECHARGING = "Nó đang sạc.. không thấy à? "
STRINGS.NAMES.CHASNI_POCKETWATCH_DECONSTRUCT = "Đồng hồ ngưng đọng"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_DECONSTRUCT = "Công cụ không cấu trúc."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_DECONSTRUCT_FAIL = "Chỉ có thể sử dụng bởi Wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_DECONSTRUCT_FAIL = "Giờ chưa phải lúc!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT.GENERIC = "Ta cá là có rất nhiều khoa học thú vị bên trong đấy "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_DECONSTRUCT.RECHARGING = "Nó đang sạc.. không thấy à? "
STRINGS.NAMES.CHASNI_POCKETWATCH_REPAIR = "Đồng hồ vá thuyền"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_REPAIR = "Giờ không phải lúc chết đuối."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_REPAIR_FAIL = "Chỉ có thể sử dụng bởi Wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_REPAIR_FAIL = "Giờ chưa phải lúc!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR.GENERIC = "Ta cá là có rất nhiều khoa học thú vị bên trong đấy "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REPAIR.RECHARGING = "Nó đang sạc.. không thấy à? "
STRINGS.NAMES.CHASNI_POCKETWATCH_REFRESHER = "Refresher Watch"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_REFRESHER = "If waiting isn't your cup of tea."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_REFRESHER_FAIL = "only_used_by_wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_REFRESHER_FAIL = "It's not the time!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REFRESHER = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REFRESHER.GENERIC = "I bet there's a lot of interesting science inside "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_REFRESHER.RECHARGING = "It's not the time yet! "
STRINGS.NAMES.CHASNI_POCKETWATCH_MULTIVERSE = "Multiverse Watch"
STRINGS.RECIPE_DESC.CHASNI_POCKETWATCH_MULTIVERSE = "Infinite timelines, infinite possibilities."
STRINGS.CHARACTERS.GENERIC.CHASNI_POCKETWATCH_MULTIVERSE_FAIL = "only_used_by_wanda"
STRINGS.CHARACTERS.WANDA.CHASNI_POCKETWATCH_MULTIVERSE_FAIL = "It's not the time!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_MULTIVERSE = {}
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_MULTIVERSE.GENERIC = "I bet there's a lot of interesting science inside "
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POCKETWATCH_MULTIVERSE.RECHARGING = "It's not the time yet! "
-- PERSEPHONE BLESSING 
STRINGS.NAMES.NATURE_HAT = "Vương miện rừng già"
STRINGS.RECIPE_DESC.NATURE_HAT = "Một biểu tượng của người quản lý của khu rừng."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NATURE_HAT = "Cảm thấy tự nhiên hơn"
STRINGS.NAMES.NATURE_STAFF = "Gậy tinh linh"
STRINGS.RECIPE_DESC.NATURE_STAFF = "Cây trượng của sự hồi phục và sinh trưởng"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.NATURE_STAFF = "Được sử dụng để triệu hồi các tinh linh mộc của khu rừng"
STRINGS.CHARACTERS.GENERIC.NATURE_STAFF_FAIL_1 = "Ta không được ban phước bởi Persephone"
STRINGS.NAMES.WORMWOOD_SALVE = "Nhầy Wormwood"
STRINGS.RECIPE_DESC.WORMWOOD_SALVE = "Nó đến từ bộ phận cơ thể nào?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WORMWOOD_SALVE = "Nhớp và thơm"
STRINGS.NAMES.BRAMBLETOWER = "Tháp dây gai"
STRINGS.RECIPE_DESC.BRAMBLETOWER = "Một cái cây bảo vệ khu rừng"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BRAMBLETOWER = "Người ta không bao giờ có thể quá chắc chắn ai, hoặc cái gì, có thể cần được bảo vệ."
STRINGS.NAMES.BRAMBLECHEST = "Rương dây gai"
STRINGS.RECIPE_DESC.BRAMBLECHEST = "Rương tích hợp hệ thống chống trộm"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BRAMBLECHEST = "Ờ.. nó bảo vệ đồ."
-- HADES BLESSING
STRINGS.NAMES.HELL_HAT = "Mũ địa ngục"
STRINGS.RECIPE_DESC.HELL_HAT = "Mũ sắt từ địa ngục."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_HAT = "Chiếc mũ bảo hiểm mạnh mẽ của người chết."
STRINGS.NAMES.HELL_ARMOR = "Áo choàng ma quỷ"
STRINGS.RECIPE_DESC.HELL_ARMOR = "Được rèn trong vực sâu của âm phủ."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_ARMOR = "Một chiếc áo choàng nguyên sơ ăn các xung đột để trao quyền cho chủ nhân của nó."
STRINGS.NAMES.HELL_STAFF = "Quyền trượng Con mắt của Sauron"
STRINGS.RECIPE_DESC.HELL_STAFF = "Một biểu tượng của Chúa tể bóng tối."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.HELL_STAFF = "Đừng nhìn vào mắt nó!"
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_1 = "Cần thêm năng lượng địa ngục."
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_2 = "Ta không được ban phước bởi Hades."
STRINGS.CHARACTERS.GENERIC.HELL_STAFF_FAIL_3 = "Ta thấy không đáng là kẻ thù."
-- POSEIDON BLESSING
STRINGS.NAMES.WATER_HAT = "Vương miện biển cả"
STRINGS.RECIPE_DESC.WATER_HAT = "Làm bằng chất liệu biển"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_HAT = "Thật là một chiếc mũ trông nguy hiểm"
STRINGS.NAMES.WATER_SPEAR = "Đinh ba Neptune"
STRINGS.RECIPE_DESC.WATER_SPEAR = "Vỗ một vài cũng nước của biển"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.WATER_SPEAR = "Ta tự hỏi cổ vật này bao nhiêu tuổi?"
-- WONKEY
STRINGS.NAMES.WONKEY_BURROW = ""
-- NEW MOBS
STRINGS.NAMES.MERMPROTECTOR = "Merm Warden"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MERMPROTECTOR = "Ngươi tốt hơn không nên thử bất cứ thứ gì tanh."
STRINGS.NAMES.CHASNI_FLUFFY = "Fluffy"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FLUFFY = "The web it weaves is as soft as a cloud!"
STRINGS.NAMES.DEER_ORANGE = "Orange Gem Deer"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_ORANGE = "Nó đang bị kiểm soát bởi con thú đó!"
STRINGS.NAMES.DEER_YELLOW = "Yellow Gem Deer"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_YELLOW = "Nó đang bị kiểm soát bởi con thú đó!"
STRINGS.NAMES.DEER_GREEN = "Green Gem Deer"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_GREEN = "Nó đang bị kiểm soát bởi con thú đó!"
STRINGS.NAMES.DEER_PURPLE = "Purple Gem Deer"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DEER_PURPLE = "It's being controlled by that beast!"
STRINGS.NAMES.CHASNI_KLAUS_SACK = "Enchanted Loot Stash"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUS_SACK = "What dark treasures lie within?"
STRINGS.NAMES.CHASNI_KLAUSSACKKEY = "Golden Stag Antler"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUSSACKKEY = "What wonders will you reveal?"
STRINGS.NAMES.CHASNI_KLAUS = "Golden Klaus"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KLAUS = "Cái quái gì thế này!"
STRINGS.NAMES.CHASNI_ANCIENTHERALD = "Ancient Ink Blight"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENTHERALD = "Metaphisical end-ity."
STRINGS.NAMES.CHASNI_ANCIENTHERALD_LAVAPOOL = "Lava Pool"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENTHERALD_LAVAPOOL = "A bit hot for my tastes."
STRINGS.NAMES.CHASNI_SEALNADO = "Sealnado"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEALNADO = "I thought it was strangely windy around here."
STRINGS.NAMES.CHASNI_SEAL = "Seal"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEAL = "D'aww."
STRINGS.NAMES.CHASNI_ANCIENT_HULK = "Iron Hulk"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENT_HULK = "I regret causing that."
STRINGS.NAMES.CHASNI_HULK_ASSEMBLY = "????"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_ASSEMBLY = "Well that's cool."
STRINGS.NAMES.CHASNI_HULK_SPIDER = "Hulk Ribs"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_SPIDER = "What is that thing?"
STRINGS.NAMES.CHASNI_HULK_CLAW = "Hulk Arm"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_CLAW = "Its an unusual tech."
STRINGS.NAMES.CHASNI_HULK_LEG = "Hulk Leg"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_LEG = "Is that a leg?"
STRINGS.NAMES.CHASNI_HULK_HEAD = "Hulk Head"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_HEAD = "Cant decide if its futuristic or ancient"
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

STRINGS.NAMES.CHASNI_WARGFANT = "Wargfant"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT = "Is that a varg or a Koalefant?"
STRINGS.NAMES.CHASNI_SNAPDRAGON = "Snap Dragon"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON = "Một con rồng lai thực vật"
STRINGS.NAMES.CHASNI_SLIP = "Slip"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIP = "Nhìn kìa! Đó là con quỷ làm tê liệt giấc mơ"
STRINGS.NAMES.CHASNI_SLIPSTOR = "Slipstor"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIPSTOR = "Một con quỷ gây tê liệt khi ngủ."
STRINGS.NAMES.CHASNI_BRRRD_SUMMER = "Summer Brrrd"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRRRD_SUMMER = "Loài chim máu nóng"
STRINGS.NAMES.CHASNI_BRRRD_WINTER = "Winter Brrrd"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BRRRD_WINTER = "Loài chim máu lạnh."
STRINGS.NAMES.CHASNI_BLACKFLY = "Big Black Fly"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BLACKFLY = "Đó là một con ruồi khổng lồ!"
STRINGS.NAMES.CHASNI_FROG_POISON = "Venomous Frog"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_FROG_POISON = "Nó đang quằn quại."
STRINGS.NAMES.CHASNI_MOSQUITO_POISON = "Venomous Mosquito"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MOSQUITO_POISON = "Thứ nhỏ nhắn hút máu đáng ghê tởm."
STRINGS.NAMES.CHASNI_SPIDER_POISON = "Venomous Spider"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPIDER_POISON = "Ta ghét bọn nhện."
STRINGS.NAMES.CHASNI_GIANTGRUB = "Giant Grub"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GIANTGRUB = "Ta sẽ không bén mảng lại gần thứ đó!"
STRINGS.NAMES.CHASNI_WEEVOLE = "Weevole"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WEEVOLE = "Whee!"
STRINGS.NAMES.CHASNI_SPIDERMONKEY = "Spiderilla"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SPIDERMONKEY = "Thứ đó khá lớn.!"
STRINGS.NAMES.CHASNI_CROCODOG = "Crocodog"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CROCODOG = "Ta thà tránh xa công việc kinh doanh của tên khốn đó."
STRINGS.NAMES.CHASNI_WATERCROCODOG = "Blue Crocodog"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERCROCODOG = "Mùi như một con chó ưới vậy."
STRINGS.NAMES.CHASNI_POISONCROCODOG = "Yellow Crocodog"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_POISONCROCODOG = "Nọc độc nào chảy qua tĩnh mạch của thứ đó?"
STRINGS.NAMES.CHASNI_PANGOLDEN = "Pangolden"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PANGOLDEN = "It likes rich food."
STRINGS.NAMES.CHASNI_ADULTFLYTRAP = "Snaptooth Flytrap"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ADULTFLYTRAP = "Science could not have done this."
STRINGS.NAMES.CHASNI_GRABBINGVINE = "Hanging Vine"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRABBINGVINE = "Always hanging around."
STRINGS.NAMES.CHASNI_TREEGUARD = "Palm Treeguard"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_TREEGUARD = "Someone gimme a hand with this palm!"
STRINGS.NAMES.CHASNI_HIPPOPOTAMOOSE = "Hippopotamoose"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPOPOTAMOOSE = "Large and pointy-headed."
STRINGS.NAMES.CHASNI_WATERBISHOP = "Floaty Boaty Bishop"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WATERBISHOP = "Electricity and water? That's not a good mix!"
STRINGS.NAMES.CHASNI_MANDRAKEMAN = "Elder Mandrake"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MANDRAKEMAN = "To lớn và vang vọng."
STRINGS.MANDRAKEMAN_BATTLECRY = {
    "MỤC RỮA!",
    "ĐẤT!",
    "TRỘN!",
    "KHUÔN!",
}
STRINGS.MANDRAKEMAN_MANDRAKE_BATTLECRY = {
    "CƯỚP!",
    "TÊN CƯỚP!",
    "LỪA ĐẢO!",
    "GIAN LẬN!",
}
STRINGS.MANDRAKEMAN_GIVEUP = {
    "LÀM GÌ?",
    "MỆT",
    "NGỦ",
    "RÁCH NÁT",
}
-- NEW ITEM
STRINGS.NAMES.DIRTPILE_BOSS = "Suspicious Boss Pile"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DIRTPILE_BOSS = "It's a pile of dirt... or IS it?"
STRINGS.NAMES.ANIMAL_TRACK_BOSS = "Boss Track"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ANIMAL_TRACK_BOSS = "Tracks left by food. I mean... an animal."
STRINGS.NAMES.JELLYBEAN_YELLOW = "Yellow Jelly bean"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_YELLOW = "Một phần thạch vàng, một phần đậu vàng."
STRINGS.NAMES.JELLYBEAN_GREEN = "Green Jelly bean"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_GREEN = "Một phần thạch xanh, một phần đậu xanh."
STRINGS.NAMES.JELLYBEAN_RED = "Red Jelly bean"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_RED = "Một phần thạch đỏ, một phần đậu đỏ."
STRINGS.NAMES.JELLYBEAN_WHITE = "White Jelly Bean"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.JELLYBEAN_WHITE = "One part white jelly, one part white bean."
STRINGS.NAMES.CHASNI_DUNGPILE = "Dungpile"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_DUNGPILE = "Đó là một bãi cỏ khổng lồ!"
STRINGS.CHASNI_DUNGPILE = {
    SPAWN = "Oh no! the birdddd just make a poo-lution",
    DESTORY = {
        DONE = "Phew, it seems that was the last one!",
        NOTDONE1 = "One poop gone, ",
        NOTDONE2 = " more to go", -- should have number of poop ( exp : 1 poop gone, 2 more to go )
    }
}
STRINGS.NAMES.POISON_GLAND = "Poison Gland"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POISON_GLAND = "Ngươi có thể ủ nó, để làm thuốc giải độc."
STRINGS.NAMES.POISON_ANTIDOTE = "Antidote"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.POISON_ANTIDOTE = "Một loại băng bó ma thuật có thể nhanh chóng chữa lành ngay cả chất độc nguy hiểm nhất."
STRINGS.NAMES.CHASNI_MUTATOR_POISON = "Venomous Switcherdoodle"
STRINGS.RECIPE_DESC.CHASNI_MUTATOR_POISON = "Guaranteed to have a killer taste!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_MUTATOR_POISON = "Who wants a cookie?"
STRINGS.NAMES.CHASNI_RO_BIN = "Ro Bin"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_RO_BIN = "Carryin' bird."
STRINGS.NAMES.CHASNI_ROBIN_STONE = "Ro Bin Gizzard Stone"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ROBIN_STONE = "How does this even happen?"
STRINGS.NAMES.CHASNI_ROBIN_EGG = "Stone Egg"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ROBIN_EGG = "Perhaps I should incubate this."
STRINGS.NAMES.CHASNI_ICYWEED = "Icy Tumbleweed"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ICYWEED = "A frozen Tumbleweed."

-- NEW RoG item
STRINGS.NAMES.CHASNI_COCOONTREE = "Cocoon Tree"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_COCOONTREE = "I prefer fruit producing tree."
STRINGS.NAMES.CHASNI_COCOONTREESEED = "Cocoon Tree Seed"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_COCOONTREESEED = "It's an odd seed."

STRINGS.NAMES.CHASNI_SNAPDRAGON_PETAL = "Pink Petal"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON_PETAL = "What an alluring fragrance."
STRINGS.NAMES.CHASNI_SNAPDRAGON_SEED = "Snap Dragon Seed"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON_SEED = "I shall plant this."
STRINGS.NAMES.CHASNI_SNAPDRAGON_FLOWER = "Snap Dragon Flower"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SNAPDRAGON_FLOWER = "It's full of nectar."
STRINGS.NAMES.UPGRADED_FARMPLOT = "Enchanted Farm"
STRINGS.RECIPE_DESC.UPGRADED_FARMPLOT = "Grows seeds auto-magically"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_FARMPLOT = "Go plants go!"
STRINGS.NAMES.MEDICALKIT = "Med-Kit"
STRINGS.RECIPE_DESC.MEDICALKIT = "Essential medical gear for immediate care."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.MEDICALKIT = "Contains a life-saving equipment collection"
STRINGS.NAMES.CHASNI_REPAIRKIT = "Tool Box"
STRINGS.RECIPE_DESC.CHASNI_REPAIRKIT = "Essential set of tools."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_REPAIRKIT = "This is handy."

STRINGS.NAMES.CHASNI_WARGFANT_FUR = "Wargfant Fur"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT_FUR = "It conveys a sense of foreboding."
STRINGS.NAMES.CHASNI_WARGFANT_TOOTH = "Huge Hound's Tooth"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WARGFANT_TOOTH = "It's Piercing!"
STRINGS.NAMES.UPGRADED_BATBAT = "Cursed Bat Bat"
STRINGS.RECIPE_DESC.UPGRADED_BATBAT = "A mighty bat bat"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BATBAT = "Interesting. This weapon appears to be alive."
STRINGS.NAMES.ROTTENPACK = "Rottenpack"
STRINGS.RECIPE_DESC.ROTTENPACK = "Infused with dark energies."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ROTTENPACK = "Looks like something you'd find in a garbage heap."

STRINGS.NAMES.CHASNI_GRUB_JAW = "Grub Jaw"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRUB_JAW = "Sharper than a blade."
STRINGS.NAMES.CHASNI_GRUB_SKULL = "Grub Skull"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GRUB_SKULL = "Harder than a shield."
STRINGS.NAMES.UPGRADED_SHOVEL = "Grovel"
STRINGS.RECIPE_DESC.UPGRADED_SHOVEL = "A mighty shovel"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_SHOVEL = "There's a lot going on underground."
STRINGS.NAMES.UPGRADED_SHOVEL_GROUND = "Temporary Sinkhole"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_SHOVEL_GROUND = "I bet there's all sorts of things to discover down there."
STRINGS.NAMES.UPGRADED_MINERHAT = "Majer Hat"
STRINGS.RECIPE_DESC.UPGRADED_MINERHAT = "A mighty miner hat"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_MINERHAT = "A hands-free way to brighten your day."

STRINGS.NAMES.CHASNI_EXORT_FEATHER = "Exort Feather"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_EXORT_FEATHER = "Exort Tri-Solar!"
STRINGS.NAMES.CHASNI_QUAS_FEATHER = "Quas Feather"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_QUAS_FEATHER = "Quas Frigoris!"
STRINGS.NAMES.UPGRADED_AMULET = "Exort Amulet"
STRINGS.RECIPE_DESC.UPGRADED_AMULET = "Sadron's Protracted Frisson."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_AMULET = "I feel Toasty."
STRINGS.NAMES.UPGRADED_BLUEAMULET = "Quas Amulet"
STRINGS.RECIPE_DESC.UPGRADED_BLUEAMULET = "Harlek's Incantation of Incineration."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BLUEAMULET = "I feel Frosty."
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

STRINGS.NAMES.CHASNI_PANGOLDEN_SCALE = "Golden Scale"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PANGOLDEN_SCALE = "I am rich!"
STRINGS.NAMES.ARMORGOLD = "Golden Scalemail"
STRINGS.RECIPE_DESC.ARMORGOLD = "Armor with goldy temper"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.ARMORGOLD = "Gold mail!"
STRINGS.NAMES.UPGRADED_FENCEROTATOR = "Golden Fencing Sword"
STRINGS.RECIPE_DESC.UPGRADED_FENCEROTATOR = "A sword, used for fencing."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_FENCEROTATOR = "Enguard! Re-post!"
STRINGS.NAMES.UPGRADED_BOOMERANG = "Doomerang"
STRINGS.RECIPE_DESC.UPGRADED_BOOMERANG = "This will probably come back to bite me later."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOOMERANG = "Your doom is inevitable."

STRINGS.NAMES.CHASNI_HIPPO_ANTLER = "Hippopotamoose Antler"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPO_ANTLER = "Well, it'd make a good hat rack."
STRINGS.NAMES.CHASNI_HIPPO_SKIN = "Hippopotamoose Skin"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HIPPO_SKIN = "Well, it'd make a good hat."
STRINGS.NAMES.OAR_STOPPER = "Anch-Oar"
STRINGS.RECIPE_DESC.OAR_STOPPER = "Like a portable anchor"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.OAR_STOPPER = "Designed for cessation, not propulsion"

STRINGS.NAMES.TRAP_FLYTRAP = "Pakkun"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TRAP_FLYTRAP = "Aw, what a cute little plant!"
STRINGS.NAMES.DUG_TRAP_FLYTRAP = "Pakkun trap"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DUG_TRAP_FLYTRAP = "I should find a place to put it."
STRINGS.NAMES.CHASNI_GAS = "LPG"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_GAS = "This looks explosive."

STRINGS.NAMES.CHASNI_PALMTREEGUARD_LOG = "Palm Log"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PALMTREEGUARD_LOG = "A bit more sturdy than usual log."
STRINGS.NAMES.UPGRADED_BOAT_ITEM = "Reinforced Boat Kit"
STRINGS.RECIPE_DESC.UPGRADED_BOAT_ITEM = "Let the ocean be your domain."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOAT_ITEM = "It would be nice to do more experiments on the water."
STRINGS.NAMES.UPGRADED_BOAT = "Reinforced Boats"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_BOAT = "It would be nice to do more experiments on the water."
STRINGS.NAMES.UPGRADED_TREASURECHEST = "Spacious Chest"
STRINGS.RECIPE_DESC.UPGRADED_TREASURECHEST = "A spacious container."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_TREASURECHEST = "It's a bigger trunk for more junk."

STRINGS.NAMES.CHASNI_CROCODOG_SKIN = "Crocodog Skin"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_CROCODOG_SKIN = "This'll be good as a designer bags."
STRINGS.NAMES.CROCKIT = "Crock Kit"
STRINGS.RECIPE_DESC.CROCKIT = "Durable dock kit"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CROCKIT = "No i can build a dock everywhere."
STRINGS.NAMES.CROCPACK = "Expensive leather bag"
STRINGS.RECIPE_DESC.CROCPACK = "All in 1 fashion and protection"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CROCPACK = "Its not cruelty if they bite you first."

STRINGS.NAMES.CHASNI_SLIPSTOR_FUR = "Slipstor Fur"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SLIPSTOR_FUR = "Soft velvety touch!"
STRINGS.NAMES.UPGRADED_CATCOONHAT = "MystiCat Cap"
STRINGS.RECIPE_DESC.UPGRADED_CATCOONHAT = "For those who value warm cuddly friends."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_CATCOONHAT = "Magical Ears hat!"
STRINGS.NAMES.CHASNI_KITCOON_HEALER = "Cleric Kitten"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_KITCOON_HEALER = "Awwwww!"
STRINGS.NAMES.UPGRADED_WHIP = "Beastmaster's Whip"
STRINGS.RECIPE_DESC.UPGRADED_WHIP = "A beast-commanding lash."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.UPGRADED_WHIP = "Its echoing lash, taming the creatures to obedience."
STRINGS.NAMES.SLIPSCRAFT = "Slipscraft"
STRINGS.RECIPE_DESC.SLIPSCRAFT = "Made out of the softest fur."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SLIPSCRAFT = "Warm my neck, and my soul."

STRINGS.NAMES.CHASNI_PLASMABLOB_BLOB = "Electrict Blob"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_PLASMABLOB_BLOB = "Have electric currents inside."
STRINGS.NAMES.BLOB_LANTERN = "Light Blob"
STRINGS.RECIPE_DESC.BLOB_LANTERN = "Light the way."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.BLOB_LANTERN = "Looks squishy."
STRINGS.NAMES.CHASNI_ELECTRICDART = "Shock Dart"
STRINGS.RECIPE_DESC.CHASNI_ELECTRICDART = "Will shock you."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ELECTRICDART = "This is a shocking discovery."

STRINGS.NAMES.DARK_BEEGUARD = "Cursed Grumble Bee"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DARK_BEEGUARD = "Oh. Creepy Buzz"

STRINGS.NAMES.CHASNI_ANCIENT_REMNANT = "Ancient Tatters"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_ANCIENT_REMNANT = "A potent fragment of a shadowy figure."
STRINGS.NAMES.CHASNI_SEAL_FUR = "Wex Wool"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_SEAL_FUR = "Wex magnelectros!"
STRINGS.NAMES.CHASNI_HULK_METALBIT = "Hulk Chunk"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_HULK_METALBIT = "Futuristic!"

STRINGS.NAMES.CHASNI_WOODENPIGSTATUE = "Wooden Pig Statue"
STRINGS.RECIPE_DESC.CHASNI_WOODENPIGSTATUE = "A perfect give for the king"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WOODENPIGSTATUE = "His majesty might appreciate it."
STRINGS.NAMES.CHASNI_WINDCONCH = "Wind Conch"
STRINGS.RECIPE_DESC.CHASNI_WINDCONCH = "Whisper a gentle wind into it, and brace for the hurricane!"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_WINDCONCH = "I can hear the wind trapped within."
STRINGS.NAMES.CHASNI_BIRDWHISTLE = "Antler Whistle"
STRINGS.RECIPE_DESC.CHASNI_BIRDWHISTLE = "For hunting and what not"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BIRDWHISTLE = "It produces a sound that beckons beasts."
STRINGS.NAMES.CHASNI_BIRDWHISTLECORRUPTED = "Nightmarish Antler Whistle"
STRINGS.RECIPE_DESC.CHASNI_BIRDWHISTLECORRUPTED = "For hunting(?) or being hunted?"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BIRDWHISTLECORRUPTED = "It has a most haunting sound."
STRINGS.NAMES.TRINKET_CHASNI_1 = "Mini Arcade"
STRINGS.RECIPE_DESC.TRINKET_CHASNI_1 = "A pocket arcade."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TRINKET_CHASNI_1 = "Looks futuristic, but sounds retro."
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
STRINGS.NAMES.TINKERTOWER = "Tinker Workshop"
STRINGS.RECIPE_DESC.TINKERTOWER = "Tinkering about"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.TINKERTOWER = "Are you thinking what I'm thinking?"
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

STRINGS.NAMES.CHASNI_BOOK_VOKER = "Ka'el Sacred Scriptures"
STRINGS.RECIPE_DESC.CHASNI_BOOK_VOKER = "Beacon of knowledge blazing out across a black sea of ignorance."
STRINGS.CHARACTERS.GENERIC.DESCRIBE.CHASNI_BOOK_VOKER = "Glorious invocation!"
STRINGS.CHARACTERS.GENERIC.ACTIONFAIL.READ.FAIL_VOKER = "This spell works nowise!"
STRINGS.CHARACTERS.GENERIC.FAIL_VOKER = "This spell works nowise!"
STRINGS.NAMES.VOKER_FORGESPIRIT = "Forge Spirit"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.VOKER_FORGESPIRIT = "Culween's Most Cunning Fabrications."
STRINGS.NAMES.VOKER_ICEWALL = "Ice Wall"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.VOKER_ICEWALL = "Killing Wall of Koryx."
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
