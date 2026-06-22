package com.booleworks.logicng_lua_wrapper;

import com.booleworks.logicng_lua_wrapper.lua.LuaSession;
import org.junit.jupiter.api.Test;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;

public class RunTest {
    @Test
    public void run() throws IOException {
        final String script = Files.readString(Path.of("./test.lua"));

        final LuaSession L = LuaSession.create();
        L.run_sandboxed(script);
        L.close();
    }
}
