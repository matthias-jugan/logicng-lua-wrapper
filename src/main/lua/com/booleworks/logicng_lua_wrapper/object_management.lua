local next_java_obj_index = 0;
local lng_objects = {};

local function debug_all_objects()
    for k, v in pairs(lng_objects) do
        client:debug(tostring(k) .. "->" .. v:toString())
    end
    client:debug("")
end

function debug_obj(obj)
    client:debug(obtain_java_object(obj));
end

function get(index)
    return lng_objects[index];
end

function obtain_java_object(obj)
    if type(obj) == "table" then
        return get(obj.obj_index)
    elseif type(obj) == "number" then
        return get(obj)
    else
        error("'obtain_java_object()' called with invalid object");
    end
end

function new_obj(obj)
    lng_objects[next_java_obj_index] = obj;
    next_java_obj_index = next_java_obj_index + 1;
    return next_java_obj_index - 1;
end

function map_to_java_objects(idxs)
    res = {}
    for i, idx in ipairs(idxs) do
        res[i] = obtain_java_object(idx)
    end
    return res;
end

function map_to_lua_objects(prototype, objs)
    res = {}
    local len = #objs;
    for i = 1, len do
        res[i] = new_from_prototype(prototype, i);
    end
    return res;
end

function new_from_prototype(prototype, init_java_obj)
    local o = {};
    setmetatable(o, prototype)
    prototype.__index = prototype
    local jobj
    if type(init_java_obj) == "function" then
        jobj = init_java_obj()
    else
        jobj = init_java_obj
    end
    o.obj_index = new_obj(jobj)
    return o
end

function preload_enum(java_enum)

    local objects = {}
    local values = java_enum:values()
    local numValues = #values

    for i = 1, numValues do
        objects[values[i]:name()] = new_obj(values[i])
    end
    return objects
end

return {
    debug_obj = debug_obj,
    get = get,
    obtain_java_object = obtain_java_object,
    new_obj = new_obj,
    map_to_java_objects = map_to_java_objects,
    map_to_lua_objects = map_to_lua_objects,
    new_from_prototype = new_from_prototype,
    preload_enum = preload_enum,
}
