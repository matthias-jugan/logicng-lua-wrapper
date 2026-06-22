package com.booleworks.logicng_lua_wrapper.lua;

import party.iroiro.luajava.lua54.Lua54;
import party.iroiro.luajava.value.LuaValue;

import java.io.IOException;


public class LuaSession {
    final private Lua54 state;

    private LuaSession() {
        state = new Lua54();
    }

    public static LuaSession create() throws IOException {
        final LuaSession session = new LuaSession();
        session.state.openLibraries(); //TODO: Should be fine because we sandbox the code anyway, but it's not great.
        session.state.set("LUA_PATH", System.getProperty("user.dir"));
        session.run("require('./src/main/lua/com/booleworks/logicng_lua_wrapper/session_setup')");
        return session;
    }


    private void run(final String script) {
        state.run(script);
    }

    public void run_sandboxed(final String script) {
        state.set("untrusted_code", script);
        final LuaValue[] result = state.eval(
                "local untrusted_function, message = load(untrusted_code, nil, 't', env)\n"
                        + "if not untrusted_function then print(message) end\n"
                        + "print(pcall(untrusted_function))");
    }

    public void close() {
        state.close();
    }
}
