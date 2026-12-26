package shim.function;
public interface Predicate { boolean test(Object o); default Predicate negate(){return null;} }
