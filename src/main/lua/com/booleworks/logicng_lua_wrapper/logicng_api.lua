client:debug("Load LogicNG Lua Library");
local OM = require("./src/main/lua/com/booleworks/logicng_lua_wrapper/object_management")

local function package(pkg)
    return "./src/main/lua/com/booleworks/logicng_lua_wrapper/" .. pkg
end

lng = {
    FormulaFactory = require(package("formulas/formula_factory"));
    Formula = require(package("formulas/formula"));
    FType = require(package("formulas/ftype"));
    SatSolver = require(package("solvers/sat_solver"));
}

util = {
    debug = OM.debug_obj,
}
