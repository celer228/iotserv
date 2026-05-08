-type temp() :: float().
-type metric() :: {atom(), integer()}.
-type metrics() :: [metric()].
-type id() :: integer().
-type name() :: string().
-type address() :: string().

-record(device, {id :: id(),
                 name :: name(),
                 address :: address(),
                 temp :: temp(),
                 metrics :: metrics()}).