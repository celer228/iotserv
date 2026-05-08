-module(iotserv_db).
-export([create_tables/1, restore_backup/0, add/1, delete/1, change/2, lookup/1]).
-include("iotserv.hrl").

create_tables(FileName) ->
    ets:new(iotserv_db, [named_table, public, set]),
    dets:open_file(iotserv_db, [{file, FileName}, {type, set}]).

restore_backup() ->
    Insert = fun({Id, Device}) ->
        ets:insert(iotserv_db, {Id, Device}),
        continue
    end,
    dets:traverse(iotserv_db, Insert).

add(Device) ->
    ets:insert(iotserv_db, {Device#device.id, Device}),
    dets:insert(iotserv_db, {Device#device.id, Device}).

delete(Id) ->
    ets:delete(iotserv_db, Id),
    dets:delete(iotserv_db, Id).

change(Id, NewDevice) ->
    case ets:lookup(iotserv_db, Id) of
        [{_, OldDevice}] ->
            UpdatedDevice =
                OldDevice#device{
                    name = NewDevice#device.name,
                    address = NewDevice#device.address,
                    temp = NewDevice#device.temp,
                    metrics = NewDevice#device.metrics
                },
            ets:insert(iotserv_db, {Id, UpdatedDevice}),
            dets:insert(iotserv_db, {Id, UpdatedDevice}),
            ok;
        [] -> not_found
    end.

lookup(Id) ->
    case ets:lookup(iotserv_db, Id) of
        [{_, Device}] -> Device;
        [] -> undefined
    end.