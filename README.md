iotserv
=====

An OTP application

Build
-----

    $ rebar3 compile

```bash
celer@HP-ENVY-dv6:~/Desktop/erlang/erlang-labs$ rebar3 shell
===> Verifying dependencies...
===> Analyzing applications...
===> Compiling iotserv
Erlang/OTP 25 [erts-13.2.2.5] [source] [64-bit] [smp:8:8] [ds:8:8:10] [async-threads:1] [jit:ns]

Eshell V13.2.2.5  (abort with ^G)
1> ===> Booted iotserv
whereis(iotserv).
<0.185.0>
2> iotserv:add({device,1,"sensor1","Room A",21.2,[{water_consumption, 100}]}).
ok
3> iotserv:lookup(1).
{device,1,"sensor1","Room A",21.2,[{water_consumption,100}]}
4> iotserv:delete(1).
ok
5> iotserv:lookup(1).
undefined
6> iotserv:add({device,2,"sensor2","Room B",32,[{temp, 43}]}).
ok
7> iotserv:lookup(2).
{device,2,"sensor2","Room B",32,[{temp,43}]}
8> iotserv:change(2, {device,1,"sensor1","Room A",21.2,[{water_consumption, 100}]}).
ok
9> iotserv:lookup(2).
{device,2,"sensor1","Room A",21.2,[{water_consumption,100}]}
10> iotserv:lookup(1).
undefined
11> q().
ok
12> celer@HP-ENVY-dv6:~/Desktop/erlang/erlang-labs$ rebar3 shell
===> Verifying dependencies...
===> Analyzing applications...
===> Compiling iotserv
Erlang/OTP 25 [erts-13.2.2.5] [source] [64-bit] [smp:8:8] [ds:8:8:10] [async-threads:1] [jit:ns]

Eshell V13.2.2.5  (abort with ^G)
1> ===> Booted iotserv
iotserv:lookup(2).
{device,2,"sensor1","Room A",21.2,[{water_consumption,100}]}