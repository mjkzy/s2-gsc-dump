// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_29E5()
{
    if ( !isdefined( level._id_05A5 ) )
        level._id_05A5 = spawnstruct();

    if ( !isdefined( level._id_05A5._id_29E3 ) )
    {
        level._id_05A5._id_29E3 = spawnstruct();
        level._id_05A5._id_29E3._id_5EE3 = 0;
        level._id_05A5._id_29E3._id_8C61 = 0;
        level._id_05A5._id_29E3._id_6B0A = 0;
        level._id_05A5._id_29E3._id_83F0 = 1;
        level._id_05A5._id_29E3._id_74AD = [];
        level._id_05A5._id_29E3._id_74AD["zone"] = [];
        level._id_05A5._id_29E3._id_74AD["free"] = [];
        level._id_05A5._id_29E3._id_256E = [];
        level._id_05A5._id_29E3._id_1E7E = [];
        level._id_05A5._id_29E3._id_76A9 = [];
        level._id_05A5._id_29E3._id_256D = [];
        level._id_05A5._id_29E3._id_5ED9 = [];
        level._id_05A5._id_29E3._id_A1F2 = 0;
        level._id_05A5._id_29E3._id_37CF = 0;
        level._id_05A5._id_29E3._id_5EDC = 0;
        level._id_05A5._id_29E3._id_6054 = 15;
    }
}

_id_29EB( var_0 )
{
    level._id_05A5._id_29E3._id_6054 = var_0;
}

_id_29F6()
{
    level._id_05A5._id_29E3._id_A1F2 = 1;
}

_id_29F7( var_0, var_1 )
{
    _id_2A16( "zone", var_0, undefined, var_1 );
}

_id_29EE( var_0, var_1, var_2, var_3 )
{
    _id_2A16( "free", var_0, var_1, var_2, undefined, undefined, undefined, var_3 );
}

_id_29EF( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( isdefined( var_3 ) )
        thread _id_2A0C( var_0, var_1, var_2, var_3, var_4, var_5 );
    else
        _id_2A16( "free", var_0, var_2, undefined, var_1, undefined, undefined, var_5 );
}

_id_29F3( var_0, var_1, var_2 )
{
    if ( _func_031( var_1 ) )
        var_3 = var_1;
    else
        var_3 = var_0;

    level notify( var_3 + "dist_monitor_stop" );
    _id_29F2( var_3, var_2 );
}

_id_29E7( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = spawnstruct();
    var_5.name = var_0;
    var_5._id_7538 = var_1;
    var_5.label = var_2;
    var_5._id_61A1 = var_3;
    var_5._id_6049 = var_4;
    return var_5;
}

_id_2A0C( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( _func_031( var_2 ) )
        level endon( var_2 + "dist_monitor_stop" );
    else
        level endon( var_0 + "dist_monitor_stop" );

    var_6 = 1.0;

    if ( isdefined( var_4 ) )
        var_6 = var_4;

    var_7 = 1;

    for (;;)
    {
        var_8 = distance( level.player.origin + ( 0, 0, 64 ), var_1 );

        if ( var_8 < var_3 )
        {
            if ( var_7 )
            {
                var_7 = 0;
                _id_2A16( "free", var_0, var_2, undefined, var_1, undefined, undefined, var_5 );
            }
        }
        else if ( !var_7 )
        {
            var_7 = 1;

            if ( isdefined( var_2 ) )
                _id_2A17( "free", var_2, var_6 );
            else
                _id_2A17( "free", var_0, var_6 );
        }

        wait 1;
    }
}

_id_29F0( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = "attach";

    if ( isdefined( var_3 ) )
        var_5 = var_3;

    _id_2A16( "free", var_0, var_2, var_4, undefined, var_1, var_5 );
}

_id_29F1( var_0, var_1 )
{
    var_2 = 2.0;

    if ( isdefined( var_0 ) )
        var_2 = var_0;

    var_3 = "all";

    if ( isdefined( var_1 ) )
        var_3 = var_1;

    if ( var_3 == "free" || var_3 == "all" )
    {
        foreach ( var_6, var_5 in level._id_05A5._id_29E3._id_74AD["free"] )
            _id_29F2( var_6, var_2 );
    }

    if ( var_3 == "zone" || var_3 == "all" )
    {
        foreach ( var_6, var_5 in level._id_05A5._id_29E3._id_74AD["zone"] )
            _id_29F8( var_6, var_2 );
    }
}

_id_29F4( var_0 )
{
    _id_2A17( "zone", undefined, var_0 );
}

_id_29F8( var_0, var_1 )
{
    _id_2A17( "zone", var_0, var_1 );
}

_id_29F2( var_0, var_1 )
{
    _id_2A17( "free", var_0, var_1 );
}

_id_29EA( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_0 ) && var_0 != "none" )
    {
        if ( var_1 == 0 )
            _id_29F8( var_0, 2.0 );
        else
            _id_29F7( var_0, var_1 );
    }

    if ( isdefined( var_2 ) && var_2 != "none" )
    {
        if ( var_3 == 0 )
            _id_29F8( var_2, 2.0 );
        else
            _id_29F7( var_2, var_3 );
    }
}

_id_29EC( var_0, var_1 )
{
    if ( !isdefined( level._id_05A5._id_29E3._id_1E61 ) )
        level._id_05A5._id_29E3._id_1E61 = [];

    level._id_05A5._id_29E3._id_1E61[var_0] = var_1;
}

_id_29ED( var_0, var_1 )
{
    var_2 = [];

    if ( isdefined( level._id_05A5._id_29E3._id_76A9[var_0] ) )
        var_2 = level._id_05A5._id_29E3._id_76A9[var_0];
    else if ( level._id_05A5._id_29E3._id_A1F2 )
    {
        var_2 = _id_2A08( var_0, 1 );
        level._id_05A5._id_29E3._id_76A9[var_0] = var_2;
    }
    else
    {
        var_2 = _id_2A08( var_0, 0 );
        level._id_05A5._id_29E3._id_76A9[var_0] = var_2;
    }

    foreach ( var_4 in var_2["components"] )
        _id_29EC( var_4, var_1 );
}

_id_29E9( var_0, var_1 )
{
    var_2 = "free";

    if ( isdefined( var_1 ) )
        var_2 = var_1;

    if ( isdefined( level._id_05A5._id_29E3._id_74AD[var_2][var_0] ) )
        level._id_05A5._id_29E3._id_74AD[var_2][var_0]["paused"] = 1;
}

_id_29F5( var_0, var_1 )
{
    var_2 = "free";

    if ( isdefined( var_1 ) )
        var_2 = var_1;

    if ( isdefined( level._id_05A5._id_29E3._id_74AD[var_2][var_0] ) )
    {
        level._id_05A5._id_29E3._id_74AD[var_2][var_0]["paused"] = 0;
        level notify( var_2 + "_" + var_0 + "_event" );
    }
}

_id_29E8( var_0, var_1 )
{
    var_2 = "free";

    if ( isdefined( var_1 ) )
        var_2 = var_1;

    if ( isdefined( level._id_05A5._id_29E3._id_74AD[var_2][var_0] ) )
        level notify( var_2 + "_" + var_0 + "_event" );
}

_id_29E6( var_0, var_1, var_2, var_3 )
{
    var_4 = "free";

    if ( isdefined( level._id_05A5._id_29E3._id_74AD[var_4][var_0] ) && isdefined( level._id_05A5._id_29E3._id_74AD[var_4][var_1] ) )
    {
        var_2 = _func_0AF( var_2, var_3 );
        var_3 = max( var_2, var_3 );

        if ( !isdefined( level._id_05A5._id_29E3._id_74AD[var_4][var_0]["linked_dambs"] ) )
            level._id_05A5._id_29E3._id_74AD[var_4][var_0]["linked_dambs"] = [];

        var_5 = level._id_05A5._id_29E3._id_74AD[var_4][var_0]["linked_dambs"].size;
        level._id_05A5._id_29E3._id_74AD[var_4][var_0]["linked_dambs"][var_5] = spawnstruct();
        level._id_05A5._id_29E3._id_74AD[var_4][var_0]["linked_dambs"][var_5].name = var_1;
        level._id_05A5._id_29E3._id_74AD[var_4][var_0]["linked_dambs"][var_5]._id_61A1 = max( var_2, 0 );
        level._id_05A5._id_29E3._id_74AD[var_4][var_0]["linked_dambs"][var_5]._id_6049 = max( var_3, 0 );
    }
}

_id_2A16( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    var_8 = 1.0;

    if ( isdefined( var_3 ) )
        var_8 = var_3;

    var_9 = var_1;

    if ( _func_031( var_2 ) )
        var_9 = var_2;

    if ( !isdefined( level._id_05A5._id_29E3._id_74AD[var_0][var_9] ) )
    {
        var_10 = _id_2A03( var_1 );

        if ( !isdefined( var_10 ) )
            return;

        level._id_05A5._id_29E3._id_74AD[var_0][var_9] = var_10;
        level._id_05A5._id_29E3._id_74AD[var_0][var_9]["prob_scale"] = var_8;
        level._id_05A5._id_29E3._id_74AD[var_0][var_9]["paused"] = 0;

        if ( isdefined( var_7 ) )
            _id_2A15( var_9, var_7 );

        if ( isdefined( var_5 ) )
        {
            level._id_05A5._id_29E3._id_74AD[var_0][var_9]["entity"] = var_5;
            level._id_05A5._id_29E3._id_74AD[var_0][var_9]["mode"] = var_6;
        }

        thread _id_2A13( var_0, var_9, var_4 );
    }
    else if ( level._id_05A5._id_29E3._id_74AD[var_0][var_9]["prob_scale"] != var_8 )
        level._id_05A5._id_29E3._id_74AD[var_0][var_9]["prob_scale"] = var_8;
}

_id_2A15( var_0, var_1 )
{
    if ( _func_0C0( var_1 ) )
    {
        foreach ( var_3 in var_1 )
        {
            _id_2A16( "free", var_3.name, var_3.label, undefined, var_3._id_7538 );
            _id_29E9( var_3.label );
            _id_29E6( var_0, var_3.label, var_3._id_61A1, var_3._id_6049 );
        }
    }
    else
    {
        _id_2A16( "free", var_1.name, var_1.label, undefined, var_1._id_7538 );
        _id_29E9( var_1.label );
        _id_29E6( var_0, var_1.label, var_1._id_61A1, var_1._id_6049 );
    }
}

_id_2A17( var_0, var_1, var_2 )
{
    var_3 = 2.0;

    if ( isdefined( var_2 ) )
        var_3 = var_2;

    if ( var_0 == "zone" && !isdefined( var_1 ) )
    {
        if ( isdefined( level._id_05A5._id_29E3._id_74AD[var_0] ) )
        {
            foreach ( var_1, var_5 in level._id_05A5._id_29E3._id_74AD[var_0] )
            {
                level._id_05A5._id_29E3._id_74AD[var_0][var_1]["fade"] = var_3;
                level notify( var_0 + "_" + var_1 + "_stop" );
            }
        }
    }
    else if ( isdefined( level._id_05A5._id_29E3._id_74AD[var_0][var_1] ) )
    {
        level._id_05A5._id_29E3._id_74AD[var_0][var_1]["fade"] = var_3;
        level notify( var_0 + "_" + var_1 + "_stop" );
    }
}

_id_2A1A( var_0, var_1, var_2 )
{
    level endon( var_0 + "_" + var_1 + "_stop" );
    var_3 = level._id_05A5._id_29E3._id_74AD[var_0][var_1]["event_time"];
    var_4 = _func_0AF( var_3[0], var_3[1] );
    var_5 = max( var_3[0], var_3[1] );
    var_6 = undefined;
    var_7 = undefined;

    if ( isdefined( level._id_05A5._id_29E3._id_74AD[var_0][var_1]["first_event"] ) )
    {
        var_3 = level._id_05A5._id_29E3._id_74AD[var_0][var_1]["first_event"];
        var_6 = _func_0AF( var_3[0], var_3[1] );
        var_7 = max( var_3[0], var_3[1] );
    }

    var_8 = undefined;

    if ( isdefined( var_6 ) )
        var_8 = _func_0A5( var_6, var_7 );
    else
        var_8 = _func_0A5( var_4, var_5 );

    for (;;)
    {
        if ( !level._id_05A5._id_29E3._id_74AD[var_0][var_1]["paused"] )
            wait( var_8 );

        if ( level._id_05A5._id_29E3._id_74AD[var_0][var_1]["paused"] )
            level waittill( var_0 + "_" + var_1 + "_event" );

        var_9 = _id_2A12( var_0, var_1 );

        if ( !isdefined( var_9 ) )
            continue;

        var_10 = _id_29FF( var_0, var_1, var_9, var_1 );

        if ( var_10._id_A252 )
        {
            if ( var_10._id_A250 && !isdefined( var_10._id_378F ) )
            {
                level notify( var_0 + "_" + var_1 + "_stop" );
                break;
            }

            var_11 = _id_29FC( var_10, var_1, var_9 );

            if ( var_11._id_94D4 )
            {
                if ( level._id_05A5._id_29E3._id_83F0 )
                    _id_2A10( var_0, var_1, var_11 );
                else
                    thread _id_2A10( var_0, var_1, var_11 );
            }
        }
        else
            _id_0359::_id_12A8( "Dynamic ambience is playing back serially and using components which do not define oneshots or loops" );

        var_8 = _func_0A5( var_4, var_5 );
    }
}

_id_2A14( var_0, var_1, var_2, var_3, var_4 )
{
    if ( isdefined( var_2["single_loops"] ) )
    {
        foreach ( var_6 in var_2["single_loops"] )
        {
            var_7 = undefined;

            if ( isdefined( var_4 ) )
                var_7 = spawn( "script_origin", var_4.origin );
            else if ( isdefined( var_3 ) )
                var_7 = spawn( "script_origin", var_3 );
            else
                var_7 = spawn( "script_origin", level.player.origin + ( 0, 0, 64 ) );

            level._id_05A5._id_29E3._id_5EDC++;
            var_7 _meth_861D( var_6 );

            if ( isdefined( var_4 ) )
                var_7 _meth_8055( var_4 );

            var_8 = level._id_05A5._id_29E3._id_8C61;
            level._id_05A5._id_29E3._id_74AD[var_0][var_1]["single_loops"][var_8] = var_7;
            level._id_05A5._id_29E3._id_8C61++;
        }
    }
}

_id_29FF( var_0, var_1, var_2, var_1 )
{
    var_3 = spawnstruct();
    var_3._id_A252 = 0;

    if ( !isdefined( var_2["single_loops"] ) )
        var_3._id_8C62 = 0;
    else
        var_3._id_8C62 = 1;

    if ( isdefined( var_2["oneshots"] ) || isdefined( var_2["loops"] ) )
    {
        var_3._id_A252 = 1;

        if ( !isdefined( var_2["radius"] ) )
            var_2["radius"] = [ 0.0, 0.01 ];

        var_3._id_61B2 = _func_0AF( var_2["radius"][0], var_2["radius"][1] );
        var_3._id_6060 = max( var_2["radius"][0], var_2["radius"][1] );

        if ( _func_0C0( var_2["event_time"] ) )
        {
            var_3._id_61B7 = _func_0AF( var_2["event_time"][0], var_2["event_time"][1] );
            var_3._id_6067 = max( var_2["event_time"][0], var_2["event_time"][1] );
        }

        if ( _func_0C0( var_2["first_event"] ) )
        {
            var_3._id_3C49 = 1;
            var_3._id_3C4B = _func_0AF( var_2["first_event"][0], var_2["first_event"][1] );
            var_3._id_3C4A = max( var_2["first_event"][0], var_2["first_event"][1] );
        }

        if ( _func_0C0( var_2["pitch"] ) )
        {
            var_3._id_61AE = _func_0AF( var_2["pitch"][0], var_2["pitch"][1] );
            var_3._id_605C = max( var_2["pitch"][0], var_2["pitch"][1] );
        }

        if ( _func_0C0( var_2["travel_time"] ) )
        {
            var_3._id_61BA = _func_0AF( var_2["travel_time"][0], var_2["travel_time"][1] );
            var_3._id_606A = max( var_2["travel_time"][0], var_2["travel_time"][1] );

            if ( _func_0C0( var_2["delta"] ) )
            {
                var_3._id_61A2 = _func_0AF( var_2["delta"][0], var_2["delta"][1] );
                var_3._id_604A = max( var_2["delta"][0], var_2["delta"][1] );
            }
            else
            {
                var_3._id_61A3 = _func_0AF( var_2["delta_angle"][0], var_2["delta_angle"][1] );
                var_3._id_604B = max( var_2["delta_angle"][0], var_2["delta_angle"][1] );
            }
        }

        if ( _func_0C0( var_2["pitch_time"] ) )
        {
            var_3._id_61AF = _func_0AF( var_2["pitch_time"][0], var_2["pitch_time"][1] );
            var_3._id_605D = max( var_2["pitch_time"][0], var_2["pitch_time"][1] );
        }

        if ( isdefined( var_2["cone"] ) )
        {
            var_3._id_61B5 = _func_0AF( var_2["cone"][0], var_2["cone"][1] );
            var_3._id_6065 = max( var_2["cone"][0], var_2["cone"][1] );
        }
    }
    else
        var_3._id_A252 = 0;

    var_3._id_A250 = 0;

    if ( isdefined( level._id_05A5._id_29E3._id_74AD[var_0][var_1]["entity"] ) )
    {
        var_3._id_A250 = 1;
        var_3._id_378F = level._id_05A5._id_29E3._id_74AD[var_0][var_1]["entity"];
        var_3._id_627E = level._id_05A5._id_29E3._id_74AD[var_0][var_1]["mode"];
    }

    var_3._id_7740 = level._id_05A5._id_29E3._id_74AD[var_0][var_1]["prob_scale"];
    return var_3;
}

_id_2A0D( var_0, var_1, var_2 )
{
    for (;;)
    {
        if ( !isdefined( var_2 ) )
            level notify( var_0 + "_" + var_1 + "_stop" );

        wait 1.0;
    }
}

_id_29FC( var_0, var_1, var_2, var_3 )
{
    var_4 = spawnstruct();

    if ( _func_0A3( 1.0 ) < var_0._id_7740 )
    {
        var_4._id_94D4 = 1;

        if ( isdefined( level._id_05A5._id_29E3._id_1E7E[var_1] ) )
            thread [[ level._id_05A5._id_29E3._id_1E61[var_1] ]]();
        else
        {
            var_4._id_0BB4 = _id_2A11( var_2 );
            var_4._id_7538 = var_3;
            var_4._id_378F = var_0._id_378F;
            var_4._id_627E = var_0._id_627E;
            var_5 = _func_0A5( var_0._id_61B2, var_0._id_6060 );
            var_6 = undefined;

            if ( isdefined( var_0._id_61B5 ) )
                var_6 = _func_0A5( var_0._id_61B5, var_0._id_6065 );
            else
                var_6 = _func_0A5( 0, 360 );

            var_7 = var_5 * _func_0A7( var_6 );
            var_8 = var_5 * _func_0A6( var_6 );
            var_4._id_926A = ( var_7, var_8, 0 );

            if ( isdefined( var_0._id_61BA ) )
            {
                var_4._id_9D00 = _func_0A5( var_0._id_61BA, var_0._id_606A );

                if ( isdefined( var_0._id_61A2 ) )
                {
                    var_5 = _func_0A5( var_0._id_61A2, var_0._id_604A );
                    var_6 = _func_0A5( 0, 360 );
                    var_7 = var_5 * _func_0A7( var_6 );
                    var_8 = var_5 * _func_0A6( var_6 );
                    var_4._id_369B = var_4._id_926A + ( var_7, var_8, 0 );
                }
                else
                {
                    var_9 = _func_0A5( var_0._id_61A3, var_0._id_604B );
                    var_9 = var_9 * 0.5;
                    var_10 = level.player.origin + ( 0, 0, 64 );

                    if ( isdefined( var_3 ) )
                        var_10 = var_3;

                    var_11 = var_4._id_926A - var_10;
                    var_7 = var_11[0] * _func_0A7( var_9 ) - var_11[1] * _func_0A6( var_9 );
                    var_8 = var_11[0] * _func_0A6( var_9 ) + var_11[1] * _func_0A7( var_9 );
                    var_4._id_369B = var_4._id_926A + ( var_7, var_8, 0 );
                }
            }

            if ( isdefined( var_0._id_61AE ) )
                var_4._id_9265 = _func_0A5( var_0._id_61AE, var_0._id_605C );

            if ( isdefined( var_0._id_61AF ) )
            {
                var_4._id_3696 = _func_0A5( var_0._id_61AE, var_0._id_605C );
                var_4._id_6FFA = _func_0A5( var_0._id_61AF, var_0._id_605D );
            }
        }
    }
    else
        var_4._id_94D4 = 0;

    return var_4;
}

_id_2A18( var_0, var_1 )
{
    wait( var_1 );
    _id_29E8( var_0 );
}

_id_2A0B( var_0 )
{
    var_1 = undefined;

    if ( isdefined( var_0._id_3C49 ) )
        var_1 = _func_0A5( var_0._id_3C4B, var_0._id_3C4A );
    else
        var_1 = _func_0A5( var_0._id_61B7, var_0._id_6067 );

    return var_1;
}

_id_2A19( var_0, var_1, var_2, var_3 )
{
    level endon( var_0 + "_" + var_1 + "_stop" );
    var_4 = _id_29FF( var_0, var_1, var_2, var_1 );

    if ( var_4._id_8C62 )
    {
        _id_2A14( var_0, var_1, var_2, var_3, var_4._id_378F );

        if ( var_4._id_A250 && !var_4._id_A252 )
            thread _id_2A0D( var_0, var_1, var_4._id_378F );
    }

    if ( var_4._id_A252 )
    {
        var_5 = _id_2A0B( var_4 );

        for (;;)
        {
            if ( !level._id_05A5._id_29E3._id_74AD[var_0][var_1]["paused"] )
                wait( var_5 );

            if ( level._id_05A5._id_29E3._id_74AD[var_0][var_1]["paused"] )
                level waittill( var_0 + "_" + var_1 + "_event" );

            if ( var_4._id_A250 && !isdefined( var_4._id_378F ) )
            {
                level notify( var_0 + "_" + var_1 + "_stop" );
                break;
            }

            if ( isdefined( level._id_05A5._id_29E3._id_74AD[var_0][var_1]["linked_dambs"] ) )
            {
                foreach ( var_7 in level._id_05A5._id_29E3._id_74AD[var_0][var_1]["linked_dambs"] )
                {
                    var_8 = _func_0A5( var_7._id_61A1, var_7._id_6049 );
                    thread _id_2A18( var_7.name, var_8 );
                }
            }

            var_4._id_7740 = level._id_05A5._id_29E3._id_74AD[var_0][var_1]["prob_scale"];
            var_10 = _id_29FC( var_4, var_1, var_2, var_3 );

            if ( var_10._id_94D4 )
                thread _id_2A10( var_0, var_1, var_10 );

            var_5 = _func_0A5( var_4._id_61B7, var_4._id_6067 );
        }
    }
}

_id_2A1B( var_0, var_1, var_2, var_3 )
{
    level endon( var_0 + "_" + var_1 + "_stop" );
    var_3 waittill( "sounddone" );

    if ( isdefined( level._id_05A5._id_29E3._id_74AD[var_0][var_1]["oneshots"][var_2] ) )
    {
        var_3 delete();
        _id_2B76();
        level._id_05A5._id_29E3._id_74AD[var_0][var_1]["oneshots"][var_2] = undefined;
    }
}

_id_2A10( var_0, var_1, var_2 )
{
    level endon( var_0 + "_" + var_1 + "_stop" );

    if ( var_2._id_0BB4["type"] == "loop" )
        _id_2A0E( var_0, var_1, var_2 );
    else
        _id_2A0F( var_0, var_1, var_2 );
}

_id_2A0F( var_0, var_1, var_2 )
{
    level endon( var_0 + "_" + var_1 + "_stop" );
    var_3 = level.player.origin + ( 0, 0, 64 );

    if ( isdefined( var_2._id_378F ) )
        var_3 = var_2._id_378F.origin;
    else if ( isdefined( var_2._id_7538 ) )
        var_3 = var_2._id_7538;

    if ( level._id_05A5._id_29E3._id_37CF < level._id_05A5._id_29E3._id_6054 )
    {
        var_4 = spawn( "script_origin", var_3 + var_2._id_926A );

        if ( isdefined( var_2._id_378F ) && var_2._id_627E == "attach" )
            var_4 _meth_8055( var_2._id_378F );

        var_4 playsound( var_2._id_0BB4["name"], "sounddone" );
        var_4 thread _id_0359::_id_11F3();

        if ( !var_4._id_8F3F )
        {
            var_5 = level._id_05A5._id_29E3._id_6B0A;
            level._id_05A5._id_29E3._id_74AD[var_0][var_1]["oneshots"][var_5] = var_4;
            level._id_05A5._id_29E3._id_6B0A++;
            _id_50F6();

            if ( isdefined( var_2._id_369B ) && !isdefined( var_2.entity ) )
            {
                var_6 = 0.1 * var_2._id_9D00;
                var_4 _meth_82B1( var_3 + var_2._id_369B, var_2._id_9D00, var_6, var_6 );
            }

            if ( isdefined( var_2._id_9265 ) )
                var_4 _meth_861A( var_2._id_9265 );

            if ( isdefined( var_2._id_6FFA ) )
            {
                waitframe();

                if ( isdefined( var_4 ) && !var_4._id_8F3F )
                    var_4 _meth_861A( var_2._id_3696, var_2._id_6FFA );
            }

            thread _id_2A1B( var_0, var_1, var_5, var_4 );
            var_4 waittill( "sounddone" );
            return;
        }

        var_4 delete();
        return;
    }
    else
        _id_0359::_id_12A8( "TRYING TO PLAY ONESHOT WITH DAMB REF COUNT AT MAXIMUM!" );
}

_id_2A0E( var_0, var_1, var_2 )
{
    level endon( var_0 + "_" + var_1 + "_stop" );

    if ( level._id_05A5._id_29E3._id_37CF < level._id_05A5._id_29E3._id_6054 )
    {
        var_3 = level.player.origin + ( 0, 0, 64 );

        if ( isdefined( var_2._id_378F ) )
            var_3 = var_2._id_378F.origin;
        else if ( isdefined( var_2._id_7538 ) )
            var_3 = var_2._id_7538;

        var_4 = var_2._id_0BB4["name"];
        var_5 = _id_2A07( var_4 );

        if ( !isdefined( var_5 ) )
            return;

        var_6 = _func_0AF( var_5["duration"][0], var_5["duration"][1] );
        var_7 = max( var_5["duration"][0], var_5["duration"][1] );
        var_8 = _func_0A5( var_6, var_7 );
        var_9 = var_5["loop_alias"];
        var_10 = var_5["fade_in"];
        var_11 = var_5["fade_out"];
        var_12 = undefined;

        if ( isdefined( var_5["end_alias"] ) )
            var_12 = var_5["end_alias"];

        var_13 = spawn( "script_origin", var_3 + var_2._id_926A );

        if ( isdefined( var_2._id_378F ) && var_2._id_627E == "attach" )
            var_13 _meth_8055( var_2._id_378F );

        var_13 _meth_861D( var_9 );

        if ( isdefined( var_10 ) )
        {
            var_13 _meth_861B( 0.0 );
            waitframe();
            var_13 _meth_861B( 1.0, var_10 );
        }

        var_13 thread _id_0359::_id_11F3();

        if ( !var_13._id_8F3F )
        {
            var_14 = level._id_05A5._id_29E3._id_5EE3;
            level._id_05A5._id_29E3._id_74AD[var_0][var_1]["loops"][var_14] = var_13;
            _id_50F6();
            level._id_05A5._id_29E3._id_5EE3++;
            var_15 = 0;

            if ( isdefined( var_2._id_627E ) && var_2._id_627E == "free" && isdefined( var_2._id_369B ) )
                var_15 = 1;
            else if ( !isdefined( var_2._id_627E ) && isdefined( var_2._id_369B ) )
                var_15 = 1;

            if ( var_15 )
            {
                var_16 = 0.1 * var_2._id_9D00;
                var_13 _meth_82B1( var_3 + var_2._id_369B, var_2._id_9D00, var_16, var_16 );
            }

            if ( isdefined( var_2._id_9265 ) )
                var_13 _meth_861A( var_2._id_9265 );

            if ( isdefined( var_2._id_6FFA ) )
            {
                waitframe();

                if ( isdefined( var_13 ) && !var_13._id_8F3F )
                    var_13 _meth_861A( var_2._id_3696, var_2._id_6FFA );
            }

            wait( var_8 );

            if ( !var_13._id_8F3F )
            {
                if ( isdefined( level._id_05A5._id_29E3._id_74AD[var_0][var_1]["loops"][var_14] ) )
                {
                    if ( isdefined( var_12 ) )
                    {
                        var_17 = spawn( "script_origin", var_13.origin );
                        var_17 playsound( var_12, "sounddone" );
                        var_18 = level._id_05A5._id_29E3._id_6B0A;
                        level._id_05A5._id_29E3._id_6B0A++;
                        level._id_05A5._id_29E3._id_74AD[var_0][var_1]["oneshots"][var_18] = var_17;
                        _id_50F6();
                        thread _id_2A1B( var_0, var_1, var_18, var_17 );
                    }

                    if ( isdefined( var_11 ) )
                        thread _id_0359::_id_1218( var_13, var_11 );
                    else
                    {
                        var_13 _meth_8612();
                        waitframe();
                        var_13 delete();
                    }

                    _id_2B76();
                    level._id_05A5._id_29E3._id_74AD[var_0][var_1]["loops"][var_14] = undefined;
                    return;
                }

                return;
            }

            var_13 _meth_8612();
            var_13 delete();
            _id_2B76();
            level._id_05A5._id_29E3._id_74AD[var_0][var_1]["loops"][var_14] = undefined;
            return;
            return;
        }

        var_13 delete();
        return;
    }
    else
        _id_0359::_id_12A8( "TRYING TO PLAY LOOP WITH DAMB REF COUNT AT MAXIMUM!" );
}

_id_2A12( var_0, var_1 )
{
    var_2 = 0;

    foreach ( var_4 in level._id_05A5._id_29E3._id_74AD[var_0][var_1]["components"] )
    {
        var_5 = var_4[1];
        var_2 = var_2 + var_5;
    }

    var_7 = _func_0A3( var_2 );
    var_8 = 0.0;
    var_9 = undefined;

    foreach ( var_4 in level._id_05A5._id_29E3._id_74AD[var_0][var_1]["components"] )
    {
        var_11 = var_8 + var_4[1];

        if ( var_7 >= var_8 && var_7 < var_11 )
        {
            var_9 = var_4[0];
            break;
        }

        var_8 = var_11;
    }

    var_13 = _id_2A02( var_9 );

    if ( !isdefined( var_13 ) )
        return;

    var_13["name"] = var_9;
    return var_13;
}

_id_2A11( var_0 )
{
    var_1 = var_0["loops"];
    var_2 = var_0["oneshots"];
    var_3 = undefined;

    if ( !isdefined( level._id_05A5._id_29E3._id_256E[var_0["name"]] ) )
    {
        var_3 = 0;

        if ( isdefined( var_1 ) )
        {
            if ( _func_031( var_1[0] ) )
                var_3 = var_3 + var_1[1];
            else
            {
                foreach ( var_5 in var_1 )
                    var_3 = var_3 + var_5[1];
            }
        }

        if ( isdefined( var_2 ) )
        {
            if ( _func_031( var_2[0] ) )
                var_3 = var_3 + var_2[1];
            else
            {
                foreach ( var_5 in var_2 )
                    var_3 = var_3 + var_5[1];
            }
        }

        level._id_05A5._id_29E3._id_256E[var_0["name"]] = var_3;
    }
    else
        var_3 = level._id_05A5._id_29E3._id_256E[var_0["name"]];

    var_9 = _func_0A5( 0.0, var_3 );
    var_10 = undefined;
    var_11 = undefined;
    var_12 = 0.0;

    if ( isdefined( var_1 ) )
    {
        if ( _func_031( var_1[0] ) )
        {
            var_13 = var_12 + var_1[1];

            if ( var_9 >= var_12 && var_9 < var_13 )
            {
                var_10 = var_1[0];
                var_11 = "loop";
            }
            else
                var_12 = var_13;
        }
        else
        {
            foreach ( var_5 in var_1 )
            {
                var_13 = var_12 + var_5[1];

                if ( var_9 >= var_12 && var_9 < var_13 )
                {
                    var_10 = var_5[0];
                    var_11 = "loop";
                    break;
                }
                else
                    var_12 = var_13;
            }
        }
    }

    if ( !isdefined( var_10 ) && isdefined( var_2 ) )
    {
        if ( _func_0C0( var_2 ) )
        {
            foreach ( var_5 in var_2 )
            {
                var_13 = var_12 + var_5[1];

                if ( var_9 >= var_12 && var_9 < var_13 )
                {
                    var_10 = var_5[0];
                    var_11 = "oneshot";
                    break;
                }
                else
                    var_12 = var_13;
            }
        }
        else
        {
            var_13 = var_12 + var_2[1];

            if ( var_9 >= var_12 && var_9 < var_13 )
            {
                var_10 = var_2[0];
                var_11 = "oneshot";
            }
            else
                var_12 = var_13;
        }
    }

    var_18 = [];
    var_18["name"] = var_10;
    var_18["type"] = var_11;
    return var_18;
}

_id_2A07( var_0 )
{
    var_1 = [];

    if ( isdefined( level._id_05A5._id_29E3._id_5ED9[var_0] ) )
        var_1 = level._id_05A5._id_29E3._id_5ED9[var_0];
    else
        var_1 = _id_2A05( var_0, 1 );

    if ( !isdefined( var_1 ) || var_1.size == 0 )
        return;

    level._id_05A5._id_29E3._id_5ED9[var_0] = var_1;
    return var_1;
}

_id_2A02( var_0 )
{
    if ( !isdefined( level._id_05A5._id_29E3._id_256D ) )
        level._id_05A5._id_29E3._id_256D = [];

    var_1 = [];

    if ( isdefined( level._id_05A5._id_29E3._id_256D[var_0] ) )
        var_1 = level._id_05A5._id_29E3._id_256D[var_0];

    var_1 = _id_2A00( var_0, 1 );

    if ( !isdefined( var_1 ) || var_1.size == 0 )
        return;

    level._id_05A5._id_29E3._id_256D[var_0] = var_1;
    return var_1;
}

_id_2A13( var_0, var_1, var_2 )
{
    level._id_05A5._id_29E3._id_74AD[var_0][var_1]["loops"] = [];
    level._id_05A5._id_29E3._id_74AD[var_0][var_1]["single_loops"] = [];
    level._id_05A5._id_29E3._id_74AD[var_0][var_1]["oneshots"] = [];

    if ( !isdefined( level._id_05A5._id_29E3._id_74AD[var_0][var_1]["event_time"] ) )
    {
        foreach ( var_4 in level._id_05A5._id_29E3._id_74AD[var_0][var_1]["components"] )
        {
            var_5 = _id_2A02( var_4 );

            if ( !isdefined( var_5 ) )
                return;

            var_5["name"] = var_4;
            thread _id_2A19( var_0, var_1, var_5, var_2 );
        }
    }
    else
        thread _id_2A1A( var_0, var_1, var_2 );

    level waittill( var_0 + "_" + var_1 + "_stop" );
    wait 0.1;

    foreach ( var_8 in level._id_05A5._id_29E3._id_74AD[var_0][var_1]["loops"] )
        thread _id_29FD( var_8, level._id_05A5._id_29E3._id_74AD[var_0][var_1]["fade"], 0 );

    foreach ( var_8 in level._id_05A5._id_29E3._id_74AD[var_0][var_1]["single_loops"] )
        thread _id_29FD( var_8, level._id_05A5._id_29E3._id_74AD[var_0][var_1]["fade"], 1 );

    foreach ( var_8 in level._id_05A5._id_29E3._id_74AD[var_0][var_1]["oneshots"] )
        thread _id_29FE( var_8, level._id_05A5._id_29E3._id_74AD[var_0][var_1]["fade"] );

    level._id_05A5._id_29E3._id_74AD[var_0][var_1] = undefined;
}

_id_29FE( var_0, var_1 )
{
    if ( isdefined( var_0 ) )
    {
        var_0 _meth_861B( 0.0, var_1 );
        wait( var_1 );
        var_0 _meth_8614();
        waitframe();
        var_0 delete();
        _id_2B76();
    }
}

_id_29FD( var_0, var_1, var_2 )
{
    var_0 _meth_861B( 0.0, var_1 );
    wait( var_1 );

    if ( isdefined( var_0 ) )
    {
        var_0 _meth_8612();
        waitframe();
        var_0 delete();
    }

    if ( var_2 )
        level._id_05A5._id_29E3._id_5EDC--;
    else
        _id_2B76();
}

_id_2A04( var_0, var_1, var_2, var_3 )
{
    var_4 = 0;

    if ( isdefined( var_3 ) )
        var_4 = var_3;

    var_5 = [];
    var_6 = 0;
    var_7 = strtok( var_0, "+" );
    var_8 = 0;

    for ( var_9 = 0; var_9 < var_7.size; var_9++ )
    {
        var_10 = strtok( var_7[var_9], " " );

        if ( var_10.size == 1 && var_10[0] != "" )
            var_5[var_5.size] = var_10[0];
        else
        {
            var_11 = var_5.size;
            var_5[var_11] = [];
            var_5[var_11][0] = var_10[0];
            var_5[var_11][1] = _func_0AD( var_10[1] );
        }
    }

    if ( !var_6 && var_4 )
    {
        var_12 = [];

        for ( var_9 = 0; var_9 < var_5.size; var_9++ )
        {
            var_13 = var_12.size;
            var_12[var_13] = [];
            var_12[var_13][0] = var_5[var_9];
            var_12[var_13][1] = 1.0;
        }

        var_5 = var_12;
    }

    return var_5;
}

_id_2A05( var_0, var_1 )
{
    var_2 = "soundtables/sp_defaults.csv";
    var_3 = _id_0359::_id_413E();
    var_4 = [];

    if ( var_1 )
        var_4 = _id_2A06( var_3, var_0 );

    if ( !isdefined( var_4 ) || var_4.size == 0 )
        var_4 = _id_2A06( var_2, var_0 );

    if ( !isdefined( var_4 ) || var_4.size == 0 )
        return;

    return var_4;
}

_id_2A06( var_0, var_1 )
{
    var_2 = [];
    var_3 = 8;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = undefined;
    var_8 = [];
    var_9 = _func_274( var_0, "loop_defs", "zone_names;reverb_names;filter_names;occlusion_names;timescale_names;dynamic_ambience_names;components;loop_defs;whizby_preset_names;mix_names;healthfx_params" );

    if ( isdefined( var_9 ) )
    {
        for ( var_10 = 0; var_10 < var_3; var_10++ )
        {
            var_11 = _func_275( var_0, 0, "loop_defs", var_10, var_9[0], var_9[1] );

            if ( !isdefined( var_11 ) || var_11 == "" )
                return;

            var_12 = _func_275( var_0, 0, var_1, var_10, var_9[0], var_9[1] );

            if ( var_12 != "" && var_11 != "comments" )
            {
                switch ( var_11 )
                {
                    case "loop_alias":
                        var_4 = var_12;
                        break;
                    case "fade_in":
                        if ( isdefined( var_12 ) && var_12 != "" )
                            var_6 = max( _func_0AD( var_12 ), 0.0 );

                        break;
                    case "fade_out":
                        if ( isdefined( var_12 ) && var_12 != "" )
                            var_7 = max( _func_0AD( var_12 ), 0.0 );

                        break;
                    case "end_alias":
                        if ( isdefined( var_12 ) && var_12 != "" )
                            var_5 = var_12;

                        break;
                    case "duration_min":
                        if ( isdefined( var_12 ) && var_12 != "" )
                            var_8[0] = _func_0AD( var_12 );

                        break;
                    case "duration_max":
                        if ( isdefined( var_12 ) && var_12 != "" )
                            var_8[1] = _func_0AD( var_12 );

                        break;
                    default:
                        break;
                }
            }
        }

        var_2["loop_alias"] = var_4;

        if ( isdefined( var_6 ) )
            var_2["fade_in"] = var_6;

        if ( isdefined( var_7 ) )
            var_2["fade_out"] = var_7;

        if ( isdefined( var_5 ) )
            var_2["end_alias"] = var_5;

        if ( isdefined( var_8[0] ) )
            var_2["duration"] = _id_2A0A( var_8 );

        return var_2;
    }
}

_id_2A0A( var_0 )
{
    var_1 = [];
    var_1[0] = _func_0AD( var_0[0] );
    var_1[1] = _func_0AD( var_0[1] );
    return var_1;
}

_id_2A01( var_0, var_1 )
{
    var_2 = [];
    var_3 = 21;
    var_4 = 8;
    var_5 = [];
    var_6 = [];
    var_7 = [];
    var_8 = [];
    var_9 = [];
    var_10 = [];
    var_11 = [];
    var_12 = [];
    var_13 = [];
    var_14 = [];
    var_15 = [];
    var_16 = 0;
    var_17 = _func_274( var_0, "components", "zone_names;reverb_names;filter_names;occlusion_names;timescale_names;dynamic_ambience_names;components;loop_defs;whizby_preset_names;mix_names;healthfx_params" );

    if ( isdefined( var_17 ) )
    {
        for ( var_18 = 1; var_18 < var_3; var_18++ )
        {
            var_19 = _func_275( var_0, 0, "components", var_18, var_17[0], var_17[1] );

            if ( !isdefined( var_19 ) )
                return;

            var_20 = _func_275( var_0, 0, var_1, var_18, var_17[0], var_17[1] );

            if ( var_20 != "" && var_19 != "comments" )
            {
                var_16++;

                switch ( var_19 )
                {
                    case "oneshots":
                        var_5 = _id_2A04( var_20, "component definition", "oneshots", 1 );
                        break;
                    case "loops":
                        var_6 = _id_2A04( var_20, "component definition", "loops", 1 );
                        break;
                    case "single_loops":
                        var_7 = _id_2A04( var_20, "component definition", "single_loops", 0 );
                        break;
                    case "first_event_min":
                        var_8[0] = _func_0AD( var_20 );
                        break;
                    case "first_event_max":
                        var_8[1] = _func_0AD( var_20 );
                        break;
                    case "event_time_min":
                        var_9[0] = _func_0AD( var_20 );
                        break;
                    case "event_time_max":
                        var_9[1] = _func_0AD( var_20 );
                        break;
                    case "dist_min":
                        var_10[0] = _func_0AD( var_20 );
                        break;
                    case "dist_max":
                        var_10[1] = _func_0AD( var_20 );
                        break;
                    case "cone_min":
                        var_11[0] = _func_0AD( var_20 );
                        break;
                    case "cone_max":
                        var_11[1] = _func_0AD( var_20 );
                        break;
                    case "travel_min":
                        var_12[0] = _func_0AD( var_20 );
                        break;
                    case "travel_max":
                        var_12[1] = _func_0AD( var_20 );
                        break;
                    case "travel_time_min":
                        var_13[0] = _func_0AD( var_20 );
                        break;
                    case "travel_time_max":
                        var_13[1] = _func_0AD( var_20 );
                        break;
                    case "pitch_min":
                        var_14[0] = _func_0AD( var_20 );
                        break;
                    case "pitch_max":
                        var_14[1] = _func_0AD( var_20 );
                        break;
                    case "pitch_time_min":
                        var_15[0] = _func_0AD( var_20 );
                        break;
                    case "pitch_time_max":
                        var_15[1] = _func_0AD( var_20 );
                        break;
                    default:
                        break;
                }
            }
        }

        if ( var_16 > 0 )
        {
            if ( isdefined( var_5[0] ) )
            {
                if ( _func_031( var_5[0] ) )
                    var_5[1] = 1.0;

                var_2["oneshots"] = var_5;
            }

            if ( isdefined( var_6[0] ) )
                var_2["loops"] = var_6;

            if ( isdefined( var_7[0] ) )
                var_2["single_loops"] = var_7;

            if ( isdefined( var_8[0] ) )
                var_2["first_event"] = _id_2A0A( var_8 );

            if ( isdefined( var_9[0] ) )
                var_2["event_time"] = _id_2A0A( var_9 );

            if ( isdefined( var_10[0] ) )
                var_2["radius"] = _id_2A0A( var_10 );

            if ( isdefined( var_11[0] ) )
                var_2["cone"] = _id_2A0A( var_11 );

            if ( isdefined( var_12[0] ) )
                var_2["delta"] = _id_2A0A( var_12 );

            if ( isdefined( var_13[0] ) )
                var_2["travel_time"] = _id_2A0A( var_13 );

            if ( isdefined( var_14[0] ) )
                var_2["pitch"] = _id_2A0A( var_14 );

            if ( isdefined( var_15[0] ) )
                var_2["pitch_time"] = _id_2A0A( var_15 );

            if ( !isdefined( var_2["radius"] ) )
                var_2["radius"] = [ 0.0, 0.01 ];
        }

        return var_2;
    }
}

_id_2A00( var_0, var_1 )
{
    var_2 = _id_0359::_id_413D();
    var_3 = "soundtables/sp_defaults.csv";
    var_4 = [];

    if ( var_1 )
        var_4 = _id_2A01( var_2, var_0 );

    if ( !isdefined( var_4 ) || var_4.size == 0 )
        var_4 = _id_2A01( var_3, var_0 );

    if ( !isdefined( var_4 ) || var_4.size == 0 )
        return;

    return var_4;
}

_id_2A09( var_0, var_1 )
{
    var_2 = 7;
    var_3 = [];
    var_4 = [];
    var_5 = [];
    var_6 = [];
    var_7 = _func_274( var_0, "dynamic_ambience_names", "zone_names;reverb_names;filter_names;occlusion_names;timescale_names;dynamic_ambience_names;components;loop_defs;whizby_preset_names;mix_names;healthfx_params" );

    if ( isdefined( var_7 ) )
    {
        for ( var_8 = 1; var_8 < var_2; var_8++ )
        {
            var_9 = _func_275( var_0, 0, "dynamic_ambience_names", var_8, var_7[0], var_7[1] );
            var_10 = _func_275( var_0, 0, var_1, var_8, var_7[0], var_7[1] );
            var_11 = 0;

            if ( var_10 != "" && var_9 != "comments" )
            {
                switch ( var_9 )
                {
                    case "components":
                        var_4 = _id_2A04( var_10, "preset definition", "components" );
                        break;
                    case "first_event_min":
                        if ( isdefined( var_10 ) && var_10 != "" )
                            var_5[0] = _func_0AD( var_10 );

                        break;
                    case "first_event_max":
                        if ( isdefined( var_10 ) && var_10 != "" )
                            var_5[1] = _func_0AD( var_10 );

                        break;
                    case "event_time_min":
                        if ( isdefined( var_10 ) && var_10 != "" )
                            var_6[0] = _func_0AD( var_10 );

                        break;
                    case "event_time_max":
                        if ( isdefined( var_10 ) && var_10 != "" )
                            var_6[1] = _func_0AD( var_10 );
                    case "comment":
                        break;
                    default:
                        break;
                }
            }
        }

        var_11 = 0;

        if ( isdefined( var_5[0] ) )
        {
            var_11 = 1;
            var_3["first_event"] = var_5;
        }

        if ( isdefined( var_6[0] ) )
        {
            var_11 = 1;
            var_3["event_time"] = var_6;
        }

        if ( var_11 )
        {
            if ( isdefined( var_4[0][1] ) )
                var_3["components"] = var_4;
            else
            {
                var_3["components"] = [];

                for ( var_8 = 0; var_8 < var_4.size; var_8++ )
                    var_3["components"][var_3["components"].size] = [ var_4[0], 1.0 ];

                if ( var_3["components"].size == 0 )
                    var_3["components"] = undefined;
            }
        }
        else if ( var_4.size != 0 )
            var_3["components"] = var_4;

        return var_3;
    }
}

_id_2A08( var_0, var_1 )
{
    var_2 = _id_0359::_id_413F();
    var_3 = "soundtables/sp_defaults.csv";
    var_4 = [];

    if ( var_1 )
        var_4 = _id_2A09( var_2, var_0 );

    if ( !isdefined( var_4 ) || var_4.size == 0 )
        var_4 = _id_2A09( var_3, var_0 );

    if ( !isdefined( var_4 ) || var_4.size == 0 )
        return;

    return var_4;
}

_id_2A03( var_0 )
{
    var_1 = [];

    if ( isdefined( level._id_05A5._id_29E3._id_76A9[var_0] ) )
        var_1 = level._id_05A5._id_29E3._id_76A9[var_0];
    else
        var_1 = _id_2A08( var_0, 1 );

    if ( !isdefined( var_1 ) || var_1.size == 0 )
        return;

    level._id_05A5._id_29E3._id_76A9[var_0] = var_1;
    var_1["name"] = var_0;
    return var_1;
}

_id_50F6()
{
    level._id_05A5._id_29E3._id_37CF++;
}

_id_2B76()
{
    level._id_05A5._id_29E3._id_37CF--;
}
