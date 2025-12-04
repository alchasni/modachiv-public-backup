require "constants/leveldata"

local levelfuncs = {}

function levelfuncs.getlevel(self,level) self.inst.currentlevel:set(level) end
function levelfuncs.getlevelxp(self,levelxp) self.inst.currentlevelxp:set(levelxp) end
function levelfuncs.getoverallxp(self,overallxp) self.inst.currentoverallxp:set(overallxp) end
function levelfuncs.getattributepoints(self,attributepoints) self.inst.currentattributepoints:set(attributepoints) end

function levelfuncs.currenthungerlevel(self,hungerlevelamount) self.inst.currenthungerlevel:set(hungerlevelamount) end
function levelfuncs.currentsanitylevel(self,sanitylevelamount) self.inst.currentsanitylevel:set(sanitylevelamount) end
function levelfuncs.currenthealthlevel(self,healthlevelamount) self.inst.currenthealthlevel:set(healthlevelamount) end
function levelfuncs.currentspeedlevel(self,speedlevelamount) self.inst.currentspeedlevel:set(speedlevelamount) end
function levelfuncs.currentabsorblevel(self,absorblevelamount) self.inst.currentabsorblevel:set(absorblevelamount) end
function levelfuncs.currentdamagelevel(self,damagelevelamount) self.inst.currentdamagelevel:set(damagelevelamount) end

function levelfuncs.currenthungerlevelcost(self,hungerlevelcost) self.inst.currenthungerlevelcost:set(hungerlevelcost) end
function levelfuncs.currentsanitylevelcost(self,sanitylevelcost) self.inst.currentsanitylevelcost:set(sanitylevelcost) end
function levelfuncs.currenthealthlevelcost(self,healthlevelcost) self.inst.currenthealthlevelcost:set(healthlevelcost) end
function levelfuncs.currentspeedlevelcost(self,speedlevelcost) self.inst.currentspeedlevelcost:set(speedlevelcost) end
function levelfuncs.currentabsorblevelcost(self,absorblevelcost) self.inst.currentabsorblevelcost:set(absorblevelcost) end
function levelfuncs.currentdamagelevelcost(self,damagelevelcost) self.inst.currentdamagelevelcost:set(damagelevelcost) end

function levelfuncs.currenthungerlevelmax(self,hungerlevelmax) self.inst.currenthungerlevelmax:set(hungerlevelmax) end
function levelfuncs.currentsanitylevelmax(self,sanitylevelmax) self.inst.currentsanitylevelmax:set(sanitylevelmax) end
function levelfuncs.currenthealthlevelmax(self,healthlevelmax) self.inst.currenthealthlevelmax:set(healthlevelmax) end
function levelfuncs.currentspeedlevelmax(self,speedlevelmax) self.inst.currentspeedlevelmax:set(speedlevelmax) end
function levelfuncs.currentabsorblevelmax(self,absorblevelmax) self.inst.currentabsorblevelmax:set(absorblevelmax) end
function levelfuncs.currentdamagelevelmax(self,damagelevelmax) self.inst.currentdamagelevelmax:set(damagelevelmax) end

function levelfuncs.currentzoomlevel(self,zoomlevel) self.inst.currentzoomlevel:set(zoomlevel) end
function levelfuncs.currentmainhudtype(self,mainhudtype) self.inst.currentmainhudtype:set(mainhudtype) end
function levelfuncs.currentwidgetxpos(self,widgetxpos) self.inst.currentwidgetxpos:set(widgetxpos) end

function levelfuncs.getlevelfunction()
    local data = {
        level = levelfuncs.getlevel,
        levelxp = levelfuncs.getlevelxp,
        overallxp = levelfuncs.getoverallxp,

        attributepoints = levelfuncs.getattributepoints,

        zoomlevel = levelfuncs.currentzoomlevel,
        mainhudtype = levelfuncs.currentmainhudtype,
        widgetXpos = levelfuncs.currentwidgetxpos,
    }
    for _, lvl in pairs(level_lists) do
        data[lvl.name.."amount"] = levelfuncs["current"..lvl.name]
        data[lvl.name.."cost"] = levelfuncs["current"..lvl.name.."cost"]
        data[lvl.name.."max"] = levelfuncs["current"..lvl.name.."max"]
    end
    return data
end

return levelfuncs