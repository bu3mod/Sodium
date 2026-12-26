package shim.time.chrono;
import shim.time.Instant;
import shim.time.temporal.TemporalAccessor;
public interface ChronoZonedDateTime extends TemporalAccessor { Instant toInstant(); }
