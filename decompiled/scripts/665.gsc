// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level._id_5B71 = 0;
    common_scripts\utility::flag_init( "game_saving" );
    common_scripts\utility::flag_init( "can_save" );
    common_scripts\utility::flag_set( "can_save" );

    if ( !isdefined( level._id_0625 ) )
        level._id_0625 = [];

    level._id_1399 = ::_id_1399;
}

_id_1399( var_0 )
{
    foreach ( var_2 in level.players )
    {
        var_3 = distance( var_0.origin, var_2.origin );

        if ( var_3 < 200 )
            return "return_even_if_low_accuracy";
        else if ( var_3 < 360 )
            return "return";
        else if ( var_3 < 1000 )
            return "threat_exists";
    }

    return "none";
}

_id_4148()
{
    return &"AUTOSAVE_AUTOSAVE";
}

_id_1714()
{
    common_scripts\utility::_id_3C9F( "introscreen_complete" );

    if ( isdefined( level._id_54CA ) )
        wait( level._id_54CA );

    if ( isdefined( level._id_6256 ) && level._id_6256 )
        return;

    if ( common_scripts\utility::_id_3C77( "game_saving" ) )
        return;

    if ( level._id_015D == "mission_select" )
        return;

    common_scripts\utility::flag_set( "game_saving" );
    var_0 = "levelshots / autosave / autosave_" + level._id_015D + "start";
    _func_076( "levelstart", &"AUTOSAVE_LEVELSTART", var_0, 1 );
    setdvar( "ui_grenade_death", "0" );
    waitframe();
    common_scripts\utility::_id_3C7B( "game_saving" );
}

_id_9D67( var_0 )
{
    _id_13A7( var_0, 0 );
}

_id_9D66( var_0 )
{
    _id_13A7( var_0, 1 );
}

_id_13A7( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( !isdefined( var_0._id_811D ) )
        var_0._id_811D = 0;

    wait 1;
    var_0 waittill( "trigger" );
    var_2 = var_0._id_811D;
    var_3 = "levelshots / autosave / autosave_" + level._id_015D + var_2;
    var_4 = undefined;
    var_5 = undefined;

    if ( !var_1 )
    {
        if ( isdefined( var_0._id_82B8 ) )
            var_4 = var_0._id_82B8;

        if ( isdefined( var_0._id_82A2 ) )
            var_5 = var_0._id_82A2;
    }

    var_6 = undefined;

    if ( isdefined( var_0._id_8260 ) && var_0._id_8260 == "suppress_text" )
        var_6 = 1;

    _id_13A3( var_2, var_3, var_4, var_1, var_5, var_6 );

    if ( isdefined( var_0 ) )
        var_0 delete();
}

_id_13A3( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    level endon( "nextmission" );
    level endon( "missionfailed" );

    if ( !common_scripts\utility::_id_3C77( "can_save" ) )
        return 0;

    for ( var_6 = 0; var_6 < level.players.size; var_6++ )
    {
        if ( !isalive( level.players[var_6] ) )
            return 0;

        level.players[var_6] endon( "death" );
    }

    if ( level._id_015D == "mission_select" )
        return 0;

    if ( isdefined( level._id_6256 ) && level._id_6256 )
        return 0;

    if ( isdefined( level._id_66C7 ) )
        return 0;

    if ( common_scripts\utility::_id_3C77( "game_saving" ) )
        return 0;

    if ( common_scripts\utility::_id_562E( level._id_1B5B ) )
        return 0;

    common_scripts\utility::flag_set( "game_saving" );

    if ( !isdefined( var_0 ) )
        var_0 = "save_now";

    if ( !isdefined( var_1 ) )
        var_1 = "$default";

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    if ( !isdefined( var_4 ) )
        var_4 = 0;

    if ( !isdefined( var_5 ) )
        var_5 = 0;

    var_7 = _id_4148();
    var_8 = 1.25;
    var_9 = 1.25;

    if ( !var_3 && isdefined( var_2 ) )
    {
        level endon( "autosave_timedout" );
        level thread _id_13A4( var_2 );
    }

    for (;;)
    {
        var_10 = 0;

        if ( var_3 || _id_1391( var_4 ) )
            var_10 = 1;

        if ( var_10 )
        {
            var_11 = _func_079( var_0, var_7, var_1, var_5 );
            waitframe();

            if ( var_11 < 0 )
            {
                common_scripts\utility::_id_3C7B( "game_saving" );
                return 0;
            }

            if ( _func_078() )
            {
                level._id_5B71 = gettime();
                common_scripts\utility::_id_3C7B( "game_saving" );
                return 0;
            }

            if ( !_func_077() )
            {
                common_scripts\utility::_id_3C7B( "game_saving" );
                return 0;
            }

            if ( var_3 )
                break;

            wait( var_8 );

            if ( !_id_1391( var_4 ) )
                continue;

            wait( var_9 );

            if ( !_id_1391( 0 ) )
                continue;

            break;
        }

        wait 0.1;
    }

    if ( !_func_07B( var_11 ) )
    {
        common_scripts\utility::_id_3C7B( "game_saving" );
        return 0;
    }

    _id_02DC::_id_8059();
    _id_139A( var_11 );
    _func_07A( var_11 );
    level notify( "game_saved" );
    level._id_5BD9 = gettime();
    setdvar( "ui_grenade_death", "0" );
    wait 0.1;
    common_scripts\utility::_id_3C7B( "game_saving" );
    return 1;
}

_id_13A4( var_0 )
{
    level endon( "game_saved" );
    var_1 = gettime();

    for (;;)
    {
        if ( gettime() > var_1 + var_0 * 1000 )
            break;

        waitframe();
    }

    level notify( "autosave_timedout" );
    waitframe();
    common_scripts\utility::_id_3C7B( "game_saving" );
}

_id_1391( var_0 )
{
    if ( var_0 )
    {
        if ( ![[ level._id_47D3["_autosave_stealthcheck"] ]]() )
            return 0;
    }

    for ( var_1 = 0; var_1 < level.players.size; var_1++ )
    {
        if ( getdvarint( "disable_player_regen", 0 ) == 0 )
        {
            if ( !level.players[var_1] _id_1394() )
                return 0;
        }

        if ( !level.players[var_1] _id_138C() )
            return 0;
    }

    if ( level._id_13A6 )
    {
        if ( !_id_13A5() )
            return 0;
    }

    if ( !_id_1393() )
        return 0;

    for ( var_1 = 0; var_1 < level.players.size; var_1++ )
    {
        if ( !level.players[var_1] _id_1398() )
            return 0;
    }

    if ( _id_3982() )
        return 0;

    return 1;
}

_id_1394()
{
    if ( common_scripts\utility::_id_3798( "laststand_downed" ) && common_scripts\utility::_id_3794( "laststand_downed" ) )
        return 0;

    var_0 = self.health / self.maxhealth;

    if ( var_0 < 0.5 )
        return 0;

    if ( common_scripts\utility::_id_3794( "player_has_red_flashing_overlay" ) )
        return 0;

    return 1;
}

_id_138C()
{
    var_0 = self getweaponlistprimaries();

    if ( var_0.size == 0 )
        return 1;

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        var_2 = self _meth_8338( var_0[var_1] );

        if ( var_2 > 0.1 )
            return 1;
    }

    _id_13A9( "autosave failed: ammo too low" );
    return 0;
}

_id_13A5()
{
    var_0 = _func_0CC( "bad_guys", "all" );

    foreach ( var_2 in var_0 )
    {
        if ( !isdefined( var_2._id_0088 ) )
            continue;

        if ( !isplayer( var_2._id_0088 ) )
            continue;

        if ( var_2.type == "dog" )
        {
            foreach ( var_4 in level.players )
            {
                if ( distance( var_2.origin, var_4.origin ) < 384 )
                    return 0;
            }

            continue;
        }

        if ( isdefined( var_2._id_0101 ) && isdefined( var_2._id_0101.target ) && isplayer( var_2._id_0101.target ) )
            return 0;

        var_6 = [[ level._id_1399 ]]( var_2 );

        if ( var_6 == "return_even_if_low_accuracy" )
            return 0;

        if ( var_2._id_0096 < 0.021 && var_2._id_0096 > -1 )
            continue;

        if ( var_6 == "return" )
            return 0;

        if ( var_6 == "none" )
            continue;

        var_7 = var_2 _id_0290::_id_0AA4();

        if ( gettime() - var_7 < 500 || var_2 animscripts\shg_asm\soldier\common\aim_and_fire::_id_8F00() )
            return 0;
    }

    if ( _id_0321::_id_72C5() )
        return 0;

    var_9 = getentarray( "destructible", "classname" );

    foreach ( var_11 in var_9 )
    {
        if ( !isdefined( var_11._id_4C18 ) )
            continue;

        foreach ( var_4 in level.players )
        {
            if ( distance( var_11.origin, var_4.origin ) < 400 )
                return 0;
        }
    }

    return 1;
}

_id_1393()
{
    var_0 = _func_0CC( "allies" );

    foreach ( var_2 in var_0 )
    {
        if ( var_2._id_0068 )
            continue;

        if ( isdefined( var_2._id_0063 ) && var_2._id_0063 == level.player )
        {
            if ( var_2 _meth_81CD() )
            {
                _id_13A9( "autosave failed: burning friendly fire" );
                return 0;
            }

            if ( var_2._id_015D == "pain" )
            {
                if ( var_2._id_0066 == "MOD_BURNED" || var_2._id_0066 == "MOD_BURNED_OVER_TIME" )
                {
                    _id_13A9( "autosave failed: burning friendly fire" );
                    return 0;
                }
            }
        }
    }

    return 1;
}

_id_1398()
{
    if ( self _meth_8128() )
        return 0;

    if ( self _meth_8126() )
        return 0;

    if ( self _meth_8127() )
        return 0;

    if ( isdefined( self._id_8AEF ) && self._id_8AEF )
        return 0;

    if ( common_scripts\utility::_id_56F4() )
        return 0;

    return 1;
}

_id_3982()
{
    foreach ( var_1 in level._id_0625 )
    {
        if ( ![[ var_1["func"] ]]() )
            return 1;
    }

    return 0;
}

_id_139A( var_0 )
{
    if ( !_id_0321::_id_5564() )
        return;

    var_1 = _id_0322::_id_41EA();
    var_2 = var_1;

    if ( isdefined( level._id_7ADB ) )
        var_2 = var_1 - level._id_7ADB;

    level._id_7ADB = var_1;
    _func_0F5( "script_checkpoint: id %d, leveltime %d, deltatime %d", var_0, var_1, var_2 );
}

_id_13A9( var_0 )
{

}
