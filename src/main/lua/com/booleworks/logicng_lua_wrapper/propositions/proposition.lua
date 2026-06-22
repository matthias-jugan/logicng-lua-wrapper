local JavaStandardProposition = java.import('com.booleworks.logicng.proposition.StandardProposition');
local OM = require("./src/main/lua/com/booleworks/logicng_lua_wrapper/object_management");

local Proposition = {
    type_name_debug = "Proposition"
}

function Proposition:from_string(description, formula)
    if type(description) ~= "string" or OM.lng_type(formula) ~= "Formula" then
        --TODO: panic
    end
    return OM.new_from_prototype(Proposition, function()
        return JavaStandardProposition(description, formula)
    end)
end

return Proposition
