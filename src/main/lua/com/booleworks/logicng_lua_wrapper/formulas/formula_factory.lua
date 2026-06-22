local JavaFormulaFactory = java.import('com.booleworks.logicng.formulas.FormulaFactory');
local OM = require("./src/main/lua/com/booleworks/logicng_lua_wrapper/object_management");
local Formula = require("./src/main/lua/com/booleworks/logicng_lua_wrapper/formulas/Formula");

local FormulaFactory = {
    type_name_debug = "FormulaFactory"
}

function FormulaFactory:new(o)
    return OM.new_from_prototype(self, function()
        return JavaFormulaFactory:caching()
    end)
end

function FormulaFactory:verum()
    local v = OM.obtain_java_object(self):verum()
    return OM.new_from_prototype(Formula, v)
end

function FormulaFactory:falsum()
    local v = OM.obtain_java_object(self):falsum()
    return OM.new_from_prototype(Formula, v)
end

function FormulaFactory:variable(name)
    local v = OM.obtain_java_object(self):variable(name)
    return OM.new_from_prototype(Formula, v)
end

function FormulaFactory:nary_operator(type, ops)
    local formula = OM.obtain_java_object(self):naryOperator(
            OM.obtain_java_object(type),
            OM.map_to_java_objects(ops)
    )
    return OM.new_from_prototype(Formula, formula)
end

function FormulaFactory:conjunction(ops)
    local formula = lng_wrapper:w_and({ ops = OM.map_to_java_objects(ops), f = OM.obtain_java_object(self) })
    return OM.new_from_prototype(Formula, formula)
end

function FormulaFactory:disjunction(ops)
    local formula = lng_wrapper:w_or({ ops = OM.map_to_java_objects(ops), f = OM.obtain_java_object(self) })
    return OM.new_from_prototype(Formula, formula)
end

function FormulaFactory:binary_operator(type, left, right)
    local formula = OM.obtain_java_object(self):binaryOperator(
            OM.obtain_java_object(type),
            OM.obtain_java_object(left),
            OM.obtain_java_object(right)
    )
    return OM.new_from_prototype(Formula, formula)
end

function FormulaFactory:implication(left, right)
    local impl = OM.obtain_java_object(self):implication(OM.obtain_java_object(left), OM.obtain_java_object(right))
    return OM.new_from_prototype(Formula, impl)
end

function FormulaFactory:equivalence(left, right)
    local equiv = OM.obtain_java_object(self):equivalence(OM.obtain_java_object(left), OM.obtain_java_object(right))
    return OM.new_from_prototype(Formula, equiv)
end

function FormulaFactory:negation(op)
    local negMethod = java.method(OM.obtain_java_object(self), "not", "com.booleworks.logicng.formulas.Formula")
    local neg = negMethod(OM.obtain_java_object(op))
    return OM.new_from_prototype(Formula, neg)
end

function FormulaFactory:get_name()
    return OM.obtain_java_object(self):getName();
end

return FormulaFactory
