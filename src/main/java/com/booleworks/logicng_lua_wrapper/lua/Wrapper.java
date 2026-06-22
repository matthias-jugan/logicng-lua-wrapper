package com.booleworks.logicng_lua_wrapper.lua;

import com.booleworks.logicng.datastructures.Model;
import com.booleworks.logicng.formulas.Formula;
import com.booleworks.logicng.formulas.FormulaFactory;
import com.booleworks.logicng.formulas.Variable;
import com.booleworks.logicng.solvers.SatSolver;

import java.util.Collection;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class Wrapper {
    public static Formula w_and(final Map<Object, Object> args) {
        final List<Formula> ops = castList(args.get("ops"));
        final FormulaFactory f = (FormulaFactory) args.get("f");
        return f.and(ops);
    }

    public static Formula w_or(final Map<Object, Object> args) {
        final List<Formula> ops = castList(args.get("ops"));
        final FormulaFactory f = (FormulaFactory) args.get("f");
        return f.or(ops);
    }

    public static Model w_solver_model(final Map<Object, Object> args) {
        final List<Variable> vars = castList(args.get("variables"));
        final SatSolver solver = (SatSolver) args.get("solver");
        return solver.satCall().model(vars);
    }

    public static <R> List<R> castList(final Object list) {
        assert list instanceof Map;
        return castList((Map<Object, Object>) list);
    }

    public static <R> List<R> castList(final Map<Object, Object> list) {
        return castList(list.values());
    }

    public static <R> List<R> castList(final Collection<Object> list) {
        return list.stream().map(l -> (R) l).collect(Collectors.toList());
    }

}
