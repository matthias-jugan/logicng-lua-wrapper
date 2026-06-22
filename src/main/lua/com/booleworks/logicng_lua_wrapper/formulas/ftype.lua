local JavaFType = java.import('com.booleworks.logicng.formulas.FType');
local OM = require("./src/main/lua/com/booleworks/logicng_lua_wrapper/object_management");

local FType = OM.preload_enum(JavaFType)

return FType

