// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_6574()
{
    _id_0DC0();

    if ( !isdefined( level._id_05A5 ) )
        level._id_05A5 = spawnstruct();

    level._id_05A5._id_65B0 = spawnstruct();
    level._id_05A5._id_65B0._id_28BC = [];
    level._id_05A5._id_65B0._id_28D9 = "";
    level._id_05A5._id_65B0._id_76B9 = "";
    level._id_05A5._id_65B0._id_3608 = 0;
    level._id_05A5._id_65B0._id_37EC = [ [ 0.0, 0.5 ], [ 0.9, 1.0 ], [ 1.0, 1.0 ] ];
    thread _id_65C4();
}

_id_6575()
{
    return isdefined( level._id_05A5._id_65B0._id_28D9 ) && level._id_05A5._id_65B0._id_28D9 != "";
}

_id_6553()
{
    var_0 = undefined;

    if ( _id_6575() )
        var_0 = _id_65C3( level._id_05A5._id_65B0._id_28D9 );

    return var_0;
}

_id_65C1( var_0 )
{
    var_1 = _id_65C3( var_0 );

    if ( !isdefined( var_1 ) )
    {
        var_1 = [];
        var_1["alias"] = var_0;
        var_1["volume"] = 1.0;
        var_1["fade_in_time"] = 1.5;
        var_1["fade_out_time"] = 1.5;
        var_1["auto_mix"] = 0;
        var_1["name"] = var_0;
        _id_65C0( var_1 );
    }

    return var_1;
}

_id_65C5( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = 0;

    if ( isdefined( var_4 ) )
        var_5 = var_4;

    if ( var_0 == level._id_05A5._id_65B0._id_28D9 && !var_5 )
        return;
    else
    {
        var_6 = level._id_05A5._id_65B0._id_76B9;
        var_7 = level._id_05A5._id_65B0._id_28D9;
        level._id_05A5._id_65B0._id_76B9 = level._id_05A5._id_65B0._id_28D9;
        level._id_05A5._id_65B0._id_28D9 = var_0;
        var_8 = _id_65C3( level._id_05A5._id_65B0._id_28D9 );
        var_9 = _id_65C3( level._id_05A5._id_65B0._id_76B9 );
        var_10 = undefined;

        if ( isdefined( var_9 ) )
            var_10 = var_9["alias"];

        _id_035F::_id_8CC5( var_8["alias"], var_1, var_2, var_3, var_10 );
    }
}

_id_65C6( var_0 )
{
    _id_035F::_id_8CC9( var_0 );
}

_id_65C2()
{
    return level._id_05A5._id_65B0._id_3608;
}

_id_65C3( var_0 )
{
    return level._id_05A5._id_65B0._id_28BC[var_0];
}

_id_65C0( var_0 )
{
    level._id_05A5._id_65B0._id_28BC[var_0["name"]] = var_0;
}

_id_65C4()
{
    if ( _id_65C2() )
    {
        var_0 = 1.0;

        for (;;)
        {
            wait( var_0 );

            if ( _id_65C2() )
            {
                var_1 = _id_0359::_id_1229();
                var_2 = _id_0359::_id_2D76( var_1, level._id_05A5._id_65B0._id_37EC );
            }
        }
    }
}

_id_0DC0()
{
    level._id_071D._id_059A = spawnstruct();
    level._id_071D._id_059A._id_28DE = 0;
    level._id_071D._id_059A._id_28E5 = "";
    _id_0363::_id_8DC7( "ams_start", ::_id_0DC7 );
    _id_0363::_id_8DC7( "ams_stop", ::_id_0DC8 );
    _id_0363::_id_8DC7( "ams_set_state", ::_id_0DC6 );
    _id_0363::_id_8DC7( "ams_set_proxy_vehicle", ::_id_0DC5 );
    _id_0363::_id_8DC7( "ams_set_intensity", ::_id_0DC4 );
    _id_0360::_id_13E1( "ams_intensity", ::_id_0DC1 );
    _id_0360::_id_13E1( "ams_proxy_vehicle_speed", ::_id_0DC3 );
}

_id_0DC7( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_0DC9();
    var_4._id_779B = _id_0360::_id_13D2();
    var_5 = 3;
    var_6 = 3;

    if ( isdefined( var_0 ) && !_func_031( var_0 ) )
    {
        var_7 = var_0;
        var_0 = var_7._id_76AB;
        var_1 = var_7._id_52D6;
        var_2 = var_7._id_39C5;
        var_3 = var_7._id_39CA;
    }
    else
    {

    }

    _id_0DC6( var_1 );
    var_8 = spawnstruct();
    var_8._id_76AB = var_0;
    var_8._id_39C5 = _id_0359::_id_1225( var_5, var_2 );
    var_8._id_39CA = _id_0359::_id_1225( var_6, var_3 );
    var_4._id_779B _id_0363::_id_8D74( "snd_start_vehicle", var_8 );
}

_id_0DC8( var_0 )
{
    var_0 = _id_0359::_id_1225( 3.0, var_0 );
    var_1 = _id_0DCA();
    var_1 _id_0363::_id_8D74( "snd_stop_vehicle", var_0 );
    var_1 delete();
}

_id_0DBF()
{
    return level._id_071D._id_059A._id_28E5;
}

_id_0DC6( var_0 )
{
    level._id_071D._id_059A._id_28E5 = var_0;
}

_id_0DC4( var_0 )
{
    var_1 = _id_0DC9();
    var_1._id_28DE = var_0;
}

_id_0DC5( var_0 )
{
    level._id_071D._id_059A._id_779B._id_A2C3 = var_0;
}

_id_0DC1()
{
    return _id_0DC9()._id_28DE;
}

_id_0DC2()
{
    return level.player.health;
}

_id_0DC3()
{
    var_0 = 0;
    var_1 = _id_0360::_id_140A();
    var_2 = _id_0DCB();

    if ( isdefined( var_2 ) )
        var_0 = var_2 _meth_8283();

    return var_0;
}

_id_0DC9()
{
    return level._id_071D._id_059A;
}

_id_0DCA()
{
    return level._id_071D._id_059A._id_779B;
}

_id_0DCB()
{
    var_0 = undefined;
    var_1 = _id_0DCA();

    if ( isdefined( var_1 ) )
        var_0 = level._id_071D._id_059A._id_779B._id_A2C3;

    return var_0;
}
