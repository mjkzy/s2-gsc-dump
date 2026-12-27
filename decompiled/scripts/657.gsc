// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8759( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = var_0;

    if ( _func_031( var_0 ) )
        var_5 = _func_18E( var_0, "script_noteworthy" );

    var_6 = getentarray( var_5.targetname, "target" );
    var_7 = common_scripts\utility::_id_46B7( var_5.targetname, "target" );
    var_6 = common_scripts\utility::_id_0F73( var_6, var_7 );
    var_8 = [];
    var_9 = [];
    var_10 = [];
    var_11 = [];
    var_12 = [];
    var_13 = [];
    var_14 = [];
    var_15 = [];
    var_16 = [];

    if ( !isdefined( var_6 ) )
        return;

    foreach ( var_18 in var_6 )
    {
        if ( var_18 _id_0323::_id_5845() & !( _func_194( var_18 ) || isdefined( var_18._id_01C8 ) && var_18 _id_0323::_id_570E() ) )
            var_10[var_10.size] = var_18;
        else if ( var_18 _id_0323::_id_5845() && _func_194( var_18 ) & !var_18 _id_0323::_id_570E() )
            var_11[var_11.size] = var_18;
        else if ( _func_0C1( var_18 ) )
            var_8[var_8.size] = var_18;
        else if ( isdefined( var_18.spawnflags ) && var_18.spawnflags & 1 && isdefined( var_18._id_003B ) && !issubstr( var_18._id_003B, "vehicle" ) )
            var_9[var_9.size] = var_18;
        else if ( isdefined( var_18.targetname ) && var_18.targetname == "heli_chaser_spawner" )
            var_12[var_12.size] = var_18;
        else if ( isdefined( var_18.targetname ) && var_18.targetname == "heli_spawn_location" )
            var_13[var_13.size] = var_18;

        if ( isdefined( var_18._id_0165 ) && var_18._id_0165 == "trigger_spawn" )
            var_14[var_14.size] = var_18;

        if ( isdefined( var_18._id_0165 ) && var_18._id_0165 == "trigger_drone" )
            var_16[var_16.size] = var_18;

        if ( isdefined( var_18._id_0165 ) && var_18._id_0165 == "trigger_cleanup" )
            var_15[var_15.size] = var_18;

        var_18._id_78B0 = var_5;
    }

    var_5._id_0A66 = var_8;
    var_5._id_904D = var_9;
    var_5._id_A2DC = var_10;
    var_5._id_A3BD = var_11;
    var_5._id_4C81 = var_13;
    var_5._id_4C82 = var_12;
    var_5._id_9D62 = var_14;
    var_5._id_9D61 = var_16;
    var_5._id_9D60 = var_15;
    var_5._id_9D5F = [];
    var_5._id_9D63 = [];

    if ( isdefined( var_1 ) )
        var_5._id_20F8 = var_1;

    if ( isdefined( var_2 ) )
        var_5._id_20F9 = var_2;

    var_5._id_3DFA = var_3;
    var_5._id_3620 = var_4;
    thread _id_5E85( var_5 );
}

_id_5E85( var_0 )
{
    var_0._id_931A = "";
    var_0._id_9325 = "";

    if ( !isdefined( level._id_0AB3 ) )
        level._id_0AB3 = 0;
    else
        level._id_0AB3++;

    var_0._id_0AB3 = level._id_0AB3;
    thread _id_67EF( var_0, var_0._id_9D60, "cleanup_trigger_enter", "cleanup_trigger_exit" );
    thread _id_67EF( var_0, var_0._id_9D61, "drone_trigger_enter", "drone_trigger_exit" );
    thread _id_67EF( var_0, var_0._id_9D62, "spawn_trigger_enter", "spawn_trigger_exit" );

    for (;;)
    {
        if ( var_0._id_931A != var_0._id_9325 )
        {
            switch ( var_0._id_931A )
            {
                case "":
                    break;
                case "spawn_trigger_enter":
                    _id_93DC( var_0 );
                    _id_30EA( var_0 );
                    break;
                case "spawn_trigger_exit":
                    break;
                case "drone_trigger_enter":
                    _id_93DC( var_0 );
                    _id_30AD( var_0 );
                    break;
                case "drone_trigger_exit":
                    _id_93DC( var_0 );
                    _id_3094( var_0, ::_id_0A73, ::_id_0A74 );
                    break;
                case "cleanup_trigger_enter":
                    _id_93DC( var_0 );
                    _id_30E1( var_0 );
                    break;
                case "cleanup_trigger_exit":
                    _id_93DC( var_0 );
                    _id_30A6( var_0 );
                    break;
            }
        }

        var_0._id_9325 = var_0._id_931A;
        waitframe();
    }
}

_id_93DC( var_0 )
{
    var_0 notify( "ai_lod_stop_action" );

    if ( isdefined( var_0._id_3620 ) && var_0._id_3620 )
    {
        foreach ( var_2 in var_0._id_904D )
            var_2 _id_02FC::_id_3D84();
    }
}

_id_558B( var_0 )
{
    if ( isdefined( var_0 ) && _func_279( var_0 ) )
        return 1;
    else
        return 0;
}

_id_558D( var_0 )
{
    if ( isdefined( var_0 ) && !_func_279( var_0 ) )
        return 1;
    else
        return 0;
}

_id_5589( var_0 )
{
    if ( isdefined( var_0 ) && isdefined( var_0.classname ) && _func_0C1( var_0 ) )
        return 1;
    else
        return 0;
}

_id_558C( var_0 )
{
    if ( isdefined( var_0 ) && isdefined( var_0.classname ) && var_0.classname == "script_model" )
        return 1;
    else
        return 0;
}

_id_558A( var_0 )
{
    if ( isdefined( var_0 ) && !isdefined( var_0.classname ) )
        return 1;
    else
        return 0;
}

_id_67EF( var_0, var_1, var_2, var_3 )
{
    foreach ( var_5 in var_1 )
        thread _id_67F0( var_0, var_5, var_2, var_3 );
}

_id_67F0( var_0, var_1, var_2, var_3 )
{
    var_4 = 0;
    var_1 endon( "death" );
    var_5 = "";

    for (;;)
    {
        var_6 = level.player istouching( var_1 );

        if ( var_4 != var_6 )
        {
            if ( var_6 == 0 )
                var_5 = var_3;
            else
                var_5 = var_2;

            var_1 notify( var_5 );
            var_0._id_931A = var_5;
            var_4 = var_6;
        }

        waitframe();
    }
}

_id_30EA( var_0 )
{
    var_0 endon( "ai_lod_stop_action" );

    for ( var_1 = 0; var_1 < var_0._id_904D.size; var_1++ )
    {
        if ( !isdefined( var_0._id_9D63[var_1] ) )
        {
            var_0._id_9D63[var_1] = [];
            var_0._id_904D[var_1]._id_268A = var_0._id_904D[var_1]._id_005C;
        }

        if ( isdefined( var_0._id_3620 ) && var_0._id_3620 )
        {
            thread _id_8FC0( var_0, var_1 );
            continue;
        }

        thread _id_8FC1( var_0, var_1 );
    }
}

_id_8FC0( var_0, var_1 )
{
    var_0 endon( "ai_lod_stop_action" );
    var_2 = var_1;
    var_3 = var_0._id_904D[var_2];
    var_3._id_81B2 = 1;

    if ( var_3._id_005C > 0 )
    {
        var_4 = undefined;

        for ( var_5 = 0; var_5 < var_3._id_268A; var_5++ )
        {
            var_6 = var_0._id_9D63[var_2][var_5];

            if ( _id_558D( var_6 ) )
            {
                var_4 = var_6;
                break;
            }
        }

        _id_0321::_id_2CC1( 0.05, _id_02FC::_id_3D83, [ var_3 ], var_4 );
    }

    while ( var_3._id_005C > 0 )
    {
        var_5 = var_3._id_268A - var_3._id_005C;
        var_3 waittill( "flood_spawn_single", var_7 );

        if ( !isdefined( var_0._id_9D63[var_2][var_5] ) )
        {
            var_0._id_9D63[var_2][var_5] = var_7;
            _id_75DC( var_0, var_7 );
            continue;
        }
    }
}

_id_8FC1( var_0, var_1 )
{
    var_0 endon( "ai_lod_stop_action" );
    var_2 = var_1;

    for ( var_3 = 0; var_3 < var_0._id_904D[var_2]._id_268A; var_3++ )
    {
        if ( !isdefined( var_0._id_9D63[var_2][var_3] ) )
        {
            var_4 = var_0._id_904D[var_2] _id_0321::_id_8F71( 1 );
            var_0._id_9D63[var_2][var_3] = var_4;
            _id_75DC( var_0, var_4 );
            waitframe();
        }
    }
}

_id_75DC( var_0, var_1 )
{

}

_id_30AD( var_0 )
{
    var_0 endon( "ai_lod_stop_action" );

    for ( var_1 = 0; var_1 < var_0._id_9D63.size; var_1++ )
    {
        if ( !isdefined( var_0._id_9D63[var_1] ) )
            continue;

        thread _id_3434( var_0, var_1 );
    }
}

_id_3434( var_0, var_1 )
{
    var_0 endon( "ai_lod_stop_action" );
    var_2 = var_1;

    for ( var_3 = 0; var_3 < var_0._id_904D[var_2]._id_268A; var_3++ )
    {
        var_4 = var_0._id_9D63[var_2][var_3];

        if ( _id_558C( var_4 ) )
        {
            var_5 = _id_02FC::_id_9058( var_4 );
            var_0._id_9D63[var_2][var_3] = var_5;
            waitframe();
        }
    }
}

_id_0A74( var_0 )
{
    if ( isdefined( var_0._id_98D1 ) )
    {
        foreach ( var_2 in var_0._id_98D1 )
            var_2 thread _id_0321::_id_731E();

        level notify( "spawn_chase_vehicle", var_0 );
        var_0._id_98D1 = undefined;
    }
}

_id_420F( var_0 )
{
    var_1 = 0;

    foreach ( var_3 in var_0._id_904D )
    {
        if ( isdefined( var_3._id_268A ) )
        {
            var_1 = var_1 + var_3._id_268A;
            continue;
        }

        if ( isdefined( var_3._id_005C ) )
        {
            var_1 = var_1 + var_3._id_005C;
            continue;
        }

        var_1 = var_1 + 1;
    }

    return var_1;
}

_id_302C()
{
    var_0 = _func_0AE( self.origin[2] - level.player.origin[2] ) * 1.5;
    var_1 = var_0 * var_0;
    return var_1 + _func_211( self.origin, level.player.origin );
}

_id_0A73( var_0, var_1 )
{
    if ( !isdefined( var_0._id_98D1 ) )
    {
        if ( !isdefined( var_0._id_20F4 ) )
            var_0._id_20F4 = 0;

        var_2 = 0.2;
        var_3 = 0.4;

        if ( isdefined( var_0._id_20F8 ) )
            var_2 = var_0._id_20F8;

        if ( isdefined( var_0._id_20F9 ) )
            var_3 = var_0._id_20F9;

        var_4 = _id_420F( var_0 );
        var_5 = int( var_4 * var_2 );
        var_6 = int( var_4 * var_3 );
        var_7 = var_6 - var_0._id_20F4;
        var_5 = _func_0AF( var_7, var_5 );

        if ( var_5 > 0 )
        {
            var_8 = [];

            for ( var_9 = 0; var_9 < var_0._id_9D63.size; var_9++ )
            {
                if ( !isdefined( var_0._id_9D63[var_9] ) )
                    continue;

                for ( var_10 = 0; var_10 < var_0._id_904D[var_9]._id_268A; var_10++ )
                {
                    var_11 = var_0._id_9D63[var_9][var_10];

                    if ( _id_5589( var_11 ) )
                        var_8[var_8.size] = var_11;
                }
            }

            var_8 = common_scripts\utility::_id_0FA4( var_8, ::_id_302C );
            var_0._id_98D1 = common_scripts\utility::_id_0F88( var_8, var_5 );
        }
        else
            var_0._id_98D1 = [];
    }

    if ( common_scripts\utility::_id_0F79( var_0._id_98D1, var_1 ) )
    {
        var_0._id_20F4++;
        return 1;
    }
    else
        return 0;
}

_id_3094( var_0, var_1, var_2 )
{
    var_0 endon( "ai_lod_stop_action" );

    for ( var_3 = 0; var_3 < var_0._id_9D63.size; var_3++ )
    {
        if ( !isdefined( var_0._id_9D63[var_3] ) )
            continue;

        for ( var_4 = 0; var_4 < var_0._id_904D[var_3]._id_268A; var_4++ )
        {
            var_5 = var_0._id_9D63[var_3][var_4];

            if ( _id_5589( var_5 ) )
            {
                var_6 = isdefined( var_1 ) && [[ var_1 ]]( var_0, var_5 );

                if ( var_6 == 0 )
                    var_7 = thread _id_0B1E( var_0, var_5, var_3, var_4 );
            }
        }
    }

    if ( isdefined( var_2 ) )
        thread [[ var_2 ]]( var_0 );
}

_id_0B1E( var_0, var_1, var_2, var_3 )
{
    var_0 endon( "ai_lod_stop_action" );
    var_1 endon( "death" );
    var_1 endon( "cleanup_trigger_enter" );
    var_1 endon( "drone_trigger_enter" );

    for (;;)
    {
        if ( isdefined( var_1._id_0108 ) && var_1._id_0108 == "stop" )
        {
            if ( var_1 _meth_81B9( level.player ) )
            {

            }
            else
                break;
        }
        else
        {

        }

        waitframe();
    }

    thread _id_0B1F( var_0, var_1, var_2, var_3 );
}

_id_0B1F( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_02FC::_id_9056( var_1 );
    var_0._id_9D63[var_2][var_3] = var_4;
}

_id_30A6( var_0 )
{
    var_0 endon( "ai_lod_stop_action" );

    for ( var_1 = 0; var_1 < var_0._id_9D63.size; var_1++ )
    {
        if ( !isdefined( var_0._id_9D63[var_1] ) )
            continue;

        for ( var_2 = 0; var_2 < var_0._id_904D[var_1]._id_268A; var_2++ )
        {
            var_3 = var_0._id_9D63[var_1][var_2];

            if ( _id_558D( var_3 ) )
            {
                var_4 = _id_02FC::_id_9057( var_3 );
                var_0._id_9D63[var_1][var_2] = var_4;
            }
        }
    }
}

_id_30E1( var_0 )
{
    var_0 endon( "ai_lod_stop_action" );

    for ( var_1 = 0; var_1 < var_0._id_9D63.size; var_1++ )
    {
        if ( !isdefined( var_0._id_9D63[var_1] ) )
            continue;

        for ( var_2 = 0; var_2 < var_0._id_904D[var_1]._id_268A; var_2++ )
        {
            var_3 = var_0._id_9D63[var_1][var_2];

            if ( _id_558A( var_3 ) )
            {
                var_4 = _id_02FC::_id_9059( var_3 );
                var_0._id_9D63[var_1][var_2] = var_4;
            }
        }
    }
}
