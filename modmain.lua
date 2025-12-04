local _G = GLOBAL
local require = GLOBAL.require
local Profile = require("playerprofile")()
_G.INTEGRATEDBACKPACK_CONFIG 	= Profile:GetIntegratedBackpack() --GetModConfigData('WXWIDGET')

_G.TESTING_CONFIG 		= GetModConfigData('TESTING')
_G.LOGING_CONFIG 		= GetModConfigData('LOGING')
_G.ASSISTRANGE_CONFIG 	= GetModConfigData('ASSISTRANGE')
_G.REFUND_CONFIG 		= GetModConfigData('REFUND')
_G.INITALSTARS_CONFIG 	= GetModConfigData('INITALSTARS')
_G.STARSLEVEL_CONFIG 	= GetModConfigData('STARSLEVEL')
_G.HPPENALTY_CONFIG 	= GetModConfigData('HPPENALTY')
_G.HIDEPERK_CONFIG 		= GetModConfigData('HIDEPERK')
_G.COSTRAISE_CONFIG 	= GetModConfigData('COSTRAISE')
_G.PLAYS_CONFIG 		= GetModConfigData('PLAYS')
_G.LEVEL_LIMIT 			= GetModConfigData('LEVEL_LIMIT')
_G.EXP_MULT 			= GetModConfigData('EXP_MULT')
_G.LEVELPOINTS 			= GetModConfigData('LEVELPOINTS')
_G.NOTIFICATION 		= GetModConfigData('NOTIFICATION')
_G.NOAWARDS 			= GetModConfigData('NOAWARDS')
_G.FOODXP 				= GetModConfigData('FOODXP')
_G.BUILDXP 				= GetModConfigData('BUILDXP')
_G.KILLXP 				= GetModConfigData('KILLXP')
_G.WORKXP 				= GetModConfigData('WORKXP')
_G.COOKXP 				= GetModConfigData('COOKXP')
_G.PLANTXP 				= GetModConfigData('PLANTXP')
_G.FISHXP 				= GetModConfigData('FISHXP')
_G.HEALTHGAIN 			= GetModConfigData('HEALTHGAIN')
_G.SANITYGAIN 			= GetModConfigData('SANITYGAIN')
_G.HUNGERGAIN 			= GetModConfigData('HUNGERGAIN')
_G.SPEEDGAIN 			= GetModConfigData('SPEEDGAIN')
_G.ABSORBGAIN 			= GetModConfigData('ABSORBGAIN')
_G.DAMAGEGAIN 			= GetModConfigData('DAMAGEGAIN')
_G.MAX_ABSORBGAIN 		= GetModConfigData('MAX_ABSORBGAIN')
_G.UI_ACH_TOGGLE		= GetModConfigData('UI_ACH') or 122
_G.UI_PERK_TOGGLE		= GetModConfigData('UI_PERK') or 120
_G.UI_LEVEL_TOGGLE		= GetModConfigData('UI_LEVEL') or 118
_G.KEYBOARD_SHORTCUT    = GetModConfigData('SHORTCUT')

PrefabFiles = require 'system/prefabs'
Assets = require 'system/assets'

require 'system/balance'
require 'system/main_rpc'
require 'system/rpc'
require 'system/woodieperkrpc'
require 'system/wendyperkrpc'
require 'system/extraperkrpc'
require 'system/bookvokerrpc'
require "constants/bossxplistdata"
require "constants/achievementdata"
require "constants/achievementlistdata"
require "constants/perkdata"
require "constants/leveldata"

_G.ACHLANGUAGE = GetModConfigData('LANGUAGE')
if _G.ACHLANGUAGE == "kr" then
	modimport("main_strings_kr.lua")
elseif _G.ACHLANGUAGE == "chs" then
	modimport("main_strings_cn.lua")
elseif _G.ACHLANGUAGE == "sp" then
	modimport("main_strings_sp.lua")
elseif _G.ACHLANGUAGE == "vi" then
	modimport("main_strings_vi.lua")
elseif _G.ACHLANGUAGE == "ru" then
	modimport("main_strings_ru.lua")
elseif _G.ACHLANGUAGE == "en" then
	modimport("main_strings.lua")
else
	modimport("main_strings.lua")
end

modimport("main_globalpostInits.lua")
modimport("main_achivpostInits.lua")
modimport("main_perkpostInits.lua")
modimport("main_levelpostInits.lua")
modimport("main_RoGpostInit.lua")
modimport("main_trinketslotpostInit.lua")
modimport("main_initialize.lua")
modimport("main_taskskillpostInits.lua")
modimport("main_recipes.lua")
modimport("main_containers.lua")
modimport("main_winonaexpert.lua")
modimport("main_wxexpert.lua")
modimport("main_warlyexpert.lua")
modimport("main_walterexpert.lua")
modimport("main_wortoxexpert.lua")
modimport("scripts/functions/customtechtree.lua")
modimport("main_fx.lua")
modimport("scripts/brains/postinit/animallover.lua")
modimport("scripts/brains/postinit/crabkingbrain.lua")
modimport("scripts/system/registeratlas.lua")

AddPlayerPostInit(function(inst)
	-- ach
	inst.currenttask1code = GLOBAL.net_shortint(inst.GUID,"currenttask1code")
	inst.currenttask2code = GLOBAL.net_shortint(inst.GUID,"currenttask2code")
	inst.currenttask3code = GLOBAL.net_shortint(inst.GUID,"currenttask3code")
	inst.currenttask4code = GLOBAL.net_shortint(inst.GUID,"currenttask4code")
	inst.currenttask5code = GLOBAL.net_shortint(inst.GUID,"currenttask5code")
	inst.currenttask6code = GLOBAL.net_shortint(inst.GUID,"currenttask6code")
	inst.taskprize1 = GLOBAL.net_bool(inst.GUID,"taskprize1")
	inst.taskprize2 = GLOBAL.net_bool(inst.GUID,"taskprize2")
	inst.taskprize3 = GLOBAL.net_bool(inst.GUID,"taskprize3")
	inst.taskprize4 = GLOBAL.net_bool(inst.GUID,"taskprize4")
	for achname, ach in pairs(ach_lists) do
		inst["check"..achname] = GLOBAL.net_shortint(inst.GUID,"check"..achname)
		if ach.current then
			if ach.type == "int" then
				inst["current"..achname] = GLOBAL.net_int(inst.GUID,"current"..achname)
			else
				inst["current"..achname] = GLOBAL.net_shortint(inst.GUID,"current"..achname)
			end
		end
		if ach.list then
			inst["current"..achname.."list"] = GLOBAL.net_string(inst.GUID,"current"..achname.."list")
		end
	end

	-- perk
	inst.currentcoinamount = GLOBAL.net_int(inst.GUID,"currentcoinamount")
	for _, perk in pairs(perk_lists) do
		if perk.single ~= true then
			inst["current"..perk.name] = GLOBAL.net_shortint(inst.GUID,"current"..perk.name)
			if perk.multi then
				inst[perk.name.."cost"] = GLOBAL.net_shortint(inst.GUID,perk.name.."cost")
			end
		end
	end

	-- level system
	inst.currentlevel = GLOBAL.net_uint(inst.GUID,"currentlevel")
	inst.currentlevelxp = GLOBAL.net_uint(inst.GUID,"currentlevelxp")
	inst.currentoverallxp = GLOBAL.net_uint(inst.GUID,"currentoverallxp")
	inst.currentattributepoints = GLOBAL.net_uint(inst.GUID,"currentattributepoints")
	for _, lvl in pairs(level_lists) do
		inst["current"..lvl.name] = GLOBAL.net_shortint(inst.GUID,"current"..lvl.name)
		inst["current"..lvl.name.."cost"] = GLOBAL.net_shortint(inst.GUID,"current"..lvl.name.."cost")
		inst["current"..lvl.name.."max"] = GLOBAL.net_shortint(inst.GUID,"current"..lvl.name.."max")
	end

	-- ui
	inst.currentzoomlevel = GLOBAL.net_float(inst.GUID,"currentzoomlevel")
	inst.currentmainhudtype = GLOBAL.net_bool(inst.GUID,"currentmainhudtype")
	inst.currentwidgetxpos = GLOBAL.net_float(inst.GUID,"currentwidgetxpos")

	inst:AddComponent("allachivevent")
	inst:AddComponent("allachivcoin")
	inst:AddComponent("levelsystem")
	if not GLOBAL.TheNet:GetIsClient() then
		inst.components.allachivevent:Init(inst)
		inst.components.allachivcoin:Init(inst)
		inst.components.levelsystem:Init(inst)
	end
end)

local function PositionUI(self, screensize)
	local hudscale = self.top_root:GetScale()
	local screenw_full, _ = GLOBAL.unpack(screensize)
	self.uiachievement:SetScale(.6*hudscale.x,.6*hudscale.y,1)
	self.uiachievement.mainbutton.hudscale = self.top_root:GetScale()
	self.uiachievement.mainbutton:SetScale(hudscale.x,hudscale.y,1)
	local pos = self.uiachievement.mainbutton:GetPosition()
	pos = self.uiachievement.mainbutton:GetPosition()
	if self.uiachievement.menuposition == nil then
		self.uiachievement.mainbutton:SetPosition(screenw_full*0.09, pos.y, pos.z)
	else
		if self.uiachievement.menuposition.x > screenw_full then
			self.uiachievement.mainbutton:SetPosition(screenw_full-256, pos.y, pos.z)
		end
	end
end

--UI
local uiachievement = require("widgets/uiachievement")
local uiachievementWidget
local function hideMenus()
	if type(GLOBAL.ThePlayer) ~= "table" or type(GLOBAL.ThePlayer.HUD) ~= "table" then return end
	uiachievementWidget:hideAll()
end
local function showAch()
	if not TheInput:IsKeyDown(GLOBAL.KEY_ALT) or type(GLOBAL.ThePlayer) ~= "table" or type(GLOBAL.ThePlayer.HUD) ~= "table" then return end
	if uiachievementWidget.mainbutton.achievementbutton.onclickfn then
		uiachievementWidget.mainbutton.achievementbutton.onclickfn()
	end
end
local function showPerk()
	if not TheInput:IsKeyDown(GLOBAL.KEY_ALT) or type(GLOBAL.ThePlayer) ~= "table" or type(GLOBAL.ThePlayer.HUD) ~= "table" then return end
	if uiachievementWidget.mainbutton.perkbutton.onclickfn then
		uiachievementWidget.mainbutton.perkbutton.onclickfn()
	end
end
local function showLevel()
	if not TheInput:IsKeyDown(GLOBAL.KEY_ALT) or type(GLOBAL.ThePlayer) ~= "table" or type(GLOBAL.ThePlayer.HUD) ~= "table" then return end
	if uiachievementWidget.mainbutton.levelbutton.onclickfn then
		uiachievementWidget.mainbutton.levelbutton.onclickfn()
	end
end
local function Adduiachievement(self)
	self.uiachievement = self.top_root:AddChild(uiachievement(self.owner))
	uiachievementWidget = self.uiachievement
	local screensize = {GLOBAL.TheSim:GetScreenSize()}
	PositionUI(self, screensize)
	self.uiachievement:SetHAnchor(0)
	self.uiachievement:SetVAnchor(0)
	self.uiachievement:MoveToFront()
	local OnUpdate_base = self.OnUpdate
	self.OnUpdate = function(self_, dt, ...)
		OnUpdate_base(self_, dt, ...)
		local curscreensize = {GLOBAL.TheSim:GetScreenSize()}
		if curscreensize[1] ~= screensize[1] or curscreensize[2] ~= screensize[2] then
			PositionUI(self_, curscreensize)
			screensize = curscreensize
		end
	end

	self.owner:WatchWorldState("season", function()
		SendModRPCToServer(MOD_RPC["AchievementUI"]["refreshSeasonalTask"])
		self.owner:DoTaskInTime(0.5, function()
			uiachievementWidget:rebuild()
		end)
	end)

	GLOBAL.TheInput:AddKeyUpHandler(GLOBAL.KEY_ESCAPE, hideMenus)
	if _G.KEYBOARD_SHORTCUT then
		GLOBAL.TheInput:AddKeyUpHandler(_G.UI_ACH_TOGGLE, showAch)
		GLOBAL.TheInput:AddKeyUpHandler(_G.UI_PERK_TOGGLE, showPerk)
		GLOBAL.TheInput:AddKeyUpHandler(_G.UI_LEVEL_TOGGLE, showLevel)
	end
end

AddClassPostConstruct("widgets/controls", Adduiachievement)

local function epress()
	if not TheNet:IsServerPaused() then
		SendModRPCToServer(MOD_RPC["InvokerBook"]["E"])
	end
end
local function qpress()
	if not TheNet:IsServerPaused() then
		SendModRPCToServer(MOD_RPC["InvokerBook"]["Q"])
	end
end
local function wpress()
	if not TheNet:IsServerPaused() then
		SendModRPCToServer(MOD_RPC["InvokerBook"]["W"])
	end
end
GLOBAL.TheInput:AddKeyUpHandler(101, epress)
GLOBAL.TheInput:AddKeyUpHandler(113, qpress)
GLOBAL.TheInput:AddKeyUpHandler(119, wpress)

GLOBAL.EQUIPSLOTS.CHASNI_TRINKET_CONTAINERS = "chasni_trinket_container"
GLOBAL.EQUIPMENTSETNAMES.EXPERTWILLOW3 = "expertwillow3"
GLOBAL.EQUIPMENTSETNAMES.EXPERTWATHG1 = "expertwathg1"
GLOBAL.EQUIPMENTSETNAMES.EXPERTWORTOX1 = "expertwortox1"
