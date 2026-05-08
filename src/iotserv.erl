-module(iotserv).
-export([start_link/0, start_link/1, stop/0]).
-export([init/1, terminate/2, handle_call/3, handle_cast/2, handle_info/2, code_change/3]).
-export([add/1, delete/1, change/2, lookup/1]).
-behavior(gen_server).

-include("iotserv.hrl").

-spec start_link() -> {ok, pid()}.
start_link() ->
    {ok, ConfigPath} = application:get_env(iotserv, dets_name),
    {ok, JsonBin} = file:read_file(ConfigPath),
    Json = jsx:decode(JsonBin, [return_maps]),
    FileName = binary_to_list(maps:get(<<"dets_file">>, Json)),
    start_link(FileName).

-spec start_link(string()) -> {ok, pid()}.
start_link(FileName) ->
    gen_server:start_link({local, ?MODULE}, ?MODULE, FileName, []).

-spec stop() -> ok.
stop() ->
    gen_server:cast(?MODULE, stop),
    ok.

-spec init(string()) -> {ok, _LoopData} | {ok, null}.
init(FileName) ->
    iotserv_db:create_tables(FileName),
    iotserv_db:restore_backup(),
    {ok, null}.

-spec add(#device{}) -> ok.
add(Device) ->
    gen_server:call(?MODULE, {add, Device}).

-spec delete(id()) -> ok.
delete(Id) ->
    gen_server:call(?MODULE, {delete, Id}).

-spec lookup(id()) -> #device{} | undefined.
lookup(Id) ->
    gen_server:call(?MODULE, {lookup, Id}).

-spec change(id(), #device{}) -> ok | not_found.
change(Id, NewDevice) ->
    gen_server:call(?MODULE, {change, Id, NewDevice}).

handle_call({add, Device}, _From, State) ->
    {reply, iotserv_db:add(Device), State};
handle_call({delete, Id}, _From, State) ->
    {reply, iotserv_db:delete(Id), State};
handle_call({lookup, Id}, _From, State) ->
    {reply, iotserv_db:lookup(Id), State};
handle_call({change, Id, NewDevice}, _From, State) ->
    {reply, iotserv_db:change(Id, NewDevice), State}.

handle_cast(stop, LoopData) ->
    {stop, normal, LoopData};
handle_cast(_Msg, State) ->
    {noreply, State}.

handle_info(_Info, State) ->
    {noreply, State}.
terminate(_Reason, _State) ->
    ok.
code_change(_OldVsn, State, _Extra) ->
    {ok, State}.