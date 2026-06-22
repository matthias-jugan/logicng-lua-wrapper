local JavaFormula = java.import('com.booleworks.logicng.formulas.Formula');
local FType = require("./src/main/lua/com/booleworks/logicng_lua_wrapper/formulas/ftype");
local OM = require("./src/main/lua/com/booleworks/logicng_lua_wrapper/object_management");

local Formula = {
    type_name_debug = "Formula"
}

function Formula:get_type()
    local ftype = OM.obtain_java_object(self):getType()
    return FType[ftype:name()]
end

function Formula:number_of_atoms(f)
    return OM.obtain_java_object(self):numberOfAtoms(OM.obtain_java_object(f))
end

function Formula:number_of_nodes(f)
    return OM.obtain_java_object(self):numberOfNodes(OM.obtain_java_object(f))
end

function Formula:number_of_operands()
    return OM.obtain_java_object(self):numberOfOperands()
end

function Formula:number_of_internal_nodes()
    return OM.obtain_java_object(self):numberOfInternalNodes()
end

function Formula:is_constant_formula()
    return OM.obtain_java_object(self):is_constant_formula()
end

function Formula:is_atomic_formula()
    return OM.obtain_java_object(self):is_atomic_formula()
end

function Formula:variables(f)
    return OM.map_to_lua_objects(OM.obtain_java_object(self):variables(OM.obtain_java_object(f)))
end

function Formula:literals(f)
    return OM.map_to_lua_objects(OM.obtain_java_object(self):literals(OM.obtain_java_object(f)))
end

function Formula:containsVariable(variable)
    return OM.obtain_java_object(self):containsVariable(OM.obtain_java_object(variable))
end

function Formula:evaluate(assignment)
    return OM.obtain_java_object(self):evaluate(OM.obtain_java_object(assignment))
end

function Formula:restrict(f, assignment)
    local restricted = OM.obtain_java_object(self):restrict(OM.obtain_java_object(f), OM.obtain_java_object(assignment))
    return OM.new_from_prototype(Formula, restricted)
end

function Formula:containsNode(formula)
    return OM.obtain_java_object(self):containsVariable(OM.obtain_java_object(formula))
end

function Formula:isNnf(f)
    return OM.obtain_java_object(self):isNnf(OM.obtain_java_object(f))
end

function Formula:isDnf(f)
    return OM.obtain_java_object(self):isDnf(OM.obtain_java_object(f))
end

function Formula:isCnf(f)
    return OM.obtain_java_object(self):isCnf(OM.obtain_java_object(f))
end

function Formula:substitute_variable(f, variable, formula)
    local javaFunction = java.method(OM.obtain_java_object(self), "substitute", "com.booleworks.logicng.formulas.FormulaFactory,com.booleworks.logicng.formulas.Variable,com.booleworks.logicng.formulas.Formula")
    local substituted = javaFunction(OM.obtain_java_object(f), OM.obtain_java_object(variable), OM.obtain_java_object(formula))
    return OM.new_from_prototype(Formula, substituted)
end

function Formula:substitute_variables(f, substitution_table)
    local javaFunction = java.method(OM.obtain_java_object(self), "substitute", "com.booleworks.logicng.formulas.FormulaFactory,com.booleworks.logicng.datastructures.Substitution")
    local substituted = javaFunction(OM.obtain_java_object(f), OM.obtain_java_object(substitution_table))
    return OM.new_from_prototype(Formula, substituted)
end

function Formula:negate(f)
    return OM.new_from_prototype(Formula, OM.obtain_java_object(self):negate(OM.obtain_java_object(f)))
end

function Formula:nnf(f)
    return OM.new_from_prototype(Formula, OM.obtain_java_object(self):nnf(OM.obtain_java_object(f)))
end

function Formula:cnf(f)
    return OM.new_from_prototype(Formula, OM.obtain_java_object(self):cnf(OM.obtain_java_object(f)))
end

function Formula:is_satisfiable(f)
    return OM.obtain_java_object(self):isSatisfiable(OM.obtain_java_object(f))
end

function Formula:is_tautology(f)
    return OM.obtain_java_object(self):isTautology(OM.obtain_java_object(f))
end

function Formula:is_contradiction(f)
    return OM.obtain_java_object(self):isContradiction(OM.obtain_java_object(f))
end

function Formula:implies(f, other_formula)
    return OM.obtain_java_object(self):implies(OM.obtain_java_object(f), OM.obtain_java_object(other_formula))
end

function Formula:is_implied_by(f, other_formula)
    return OM.obtain_java_object(self):isImpliedBy(OM.obtain_java_object(f), OM.obtain_java_object(other_formula))
end

function Formula:is_equivalent_to(f, other_formula)
    return OM.obtain_java_object(self):isEquivalentTo(OM.obtain_java_object(f), OM.obtain_java_object(other_formula))
end

function Formula:bdd_with_order(f, provider)
    local javaFunction = java.method(OM.obtain_java_object(self), "bdd", "com.booleworks.logicng.formulas.FormulaFactory,com.booleworks.logicng.knowledgecompilation.bdds.orderings.VariableOrderingProvider")
    local bdd = javaFunction(OM.obtain_java_object(f), OM.obtain_java_object(provider))
    return OM.new_from_prototype(Bdd, bdd); --TODO
end

function Formula:bdd(f)
    local javaFunction = java.method(OM.obtain_java_object(self), "bdd", "com.booleworks.logicng.formulas.FormulaFactory")
    local bdd = javaFunction(OM.obtain_java_object(f))
    return OM.new_from_prototype(Bdd, bdd); --TODO
end

function Formula:transform(transformation)
    local javaFunction = java.method(OM.obtain_java_object(self), "transform", "com.booleworks.logicng.formulas.FormulaTransformation")
    local transformed = javaFunction(OM.obtain_java_object(transformation))
    return OM.new_from_prototype(Formula, transformed)
end

function Formula:transform_with_handler(transformation, handler)
    local javaFunction = java.method(OM.obtain_java_object(self), "transform", "com.booleworks.logicng.formulas.FormulaTransformation,com.booleworks.logicng.handlers.ComputationHandler")
    local transformed = javaFunction(OM.obtain_java_object(transformation), OM.obtain_java_object(handler))
    return OM.new_from_prototype(LngResult, transformed) --TODO: Deal with LngResult
end

function Formula:holds(predicate)
    return OM.obtain_java_object(self):holds(OM.obtain_java_object(predicate))
end

--function Formula:apply(func)
--  local javaFunction = java.method(OM.obtain_java_object(self), "apply", "com.booleworks.logicng.formulas.FormulaFunction")
--  local applied = javaFunction(OM.obtain_java_object(func))
--    return OM.new_from_prototype(func.return_type, applied)
--end

return Formula
