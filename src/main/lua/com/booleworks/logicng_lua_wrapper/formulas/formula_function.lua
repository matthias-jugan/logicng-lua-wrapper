local JavaFormulaFunction = java.import('com.booleworks.logicng.formulas.FormulaFunction');
local JavaVariablesFunction = java.import('com.booleworks.logicng.functions.VariablesFunction');

local FormulaFunction = {
    type_name_debug = "FormulaFunction",
}

local function construct_new_formula_function(o, return_type)
    o.generic_return_type = return_type
end

function FormulaFunction:variablesFunction(f)

end
