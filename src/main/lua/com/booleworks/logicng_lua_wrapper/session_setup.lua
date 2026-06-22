client = java.import('com.booleworks.logicng_lua_wrapper.Client');
lng_wrapper = java.import('com.booleworks.logicng_lua_wrapper.lua.Wrapper');
require("./src/main/lua/com/booleworks/logicng_lua_wrapper/logicng_api");

env = {
    lng = lng,
    util = util,
    client = client,
    -- assert = assert,
    -- error = error,
    ipairs = ipairs,
    -- next = next,
    pairs = pairs,
    -- pcall = pcall,
    print = print,
    -- select = select,
    -- tonumber = tonumber,
    -- tostring = tostring,
    -- type = type,
    -- unpack = unpack,
    -- _VERSION = _VERSION,
    -- xpcall = xpcall
};
