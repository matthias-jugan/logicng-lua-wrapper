local Type = {
}

function new_lua_type(type)
    local ty = {};
    setmetatable(ty, Type);
    Type.__index = Type;
    ty.kind = "lua";
    ty.lua_type = type;
    return ty;
end

function new_java_type(type)
    local ty = {};
    setmetatable(ty, Type);
    Type.__index = Type
    ty.kind = "java"
    ty.java_type = type
    return ty
end

function Type:is_lua_type()
    return self.kind == "lua"
end

function Type:get_lua_type()
    assert(self.kind == "lua", "Accessed `lua_type` of non-lua type")
    return self.lua_type;
end

function Type:get_java_type()
    assert(self.kind == "java", "Accessed `java_type` of non-java type")
    return self.java_type;
end

function Type:is_java_type()
    return self.kind == "java"
end

return {
    Type = Type,
}
