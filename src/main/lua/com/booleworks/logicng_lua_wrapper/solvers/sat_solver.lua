local JavaSatSolver = java.import('com.booleworks.logicng.solvers.SatSolver');
local OM = require("./src/main/lua/com/booleworks/logicng_lua_wrapper/object_management");

local SatSolver = {
    type_name_debug = "SatSolver"
}

function SatSolver:new(f, o)
    o = o or {}
    return OM.new_from_prototype(SatSolver, function()
        return JavaSatSolver:newSolver(OM.obtain_java_object(f))
    end)
end

function SatSolver:add_formula(formula)
    OM.obtain_java_object(self):add(OM.obtain_java_object(formula));
end

function SatSolver:sat()
    return OM.obtain_java_object(self):sat();
end

function SatSolver:model(variables)
    return OM.new_obj(lng_wrapper:w_solver_model({ solver = OM.obtain_java_object(self), variables = OM.map_to_java_objects(variables) }));
end

return SatSolver
