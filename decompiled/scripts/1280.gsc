// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_533F()
{
    _id_0502::_id_8671( "scorestreak_enabled_uav", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_carepackage", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_counter_uav", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_flamethrower", 1 );
    _id_0502::_id_8671( "scorestreak_enabled_fritzx", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_mortar_strike", 1 );
    _id_0502::_id_8671( "scorestreak_enabled_missile_strike", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_airstrike", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_firebomb", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_emergency_carepackage", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_fighter_strike", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_advanced_uav", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_attack_dogs", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_flak_gun", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_v2_rocket", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_plane_gunner", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_paratroopers", 0 );
    _id_0502::_id_8671( "scorestreak_enabled_molotovs", 1 );
    _id_0502::_id_8671( "scorestreak_enabled_raid_flak", 1 );
    _id_0502::_id_8671( "scorestreak_enabled_raid_fighters", 1 );
    _id_0502::_id_8671( "scorestreak_enabled_raid_superweapon", 1 );
    _id_0502::_id_8671( "scorestreak_enabled_raid_tesla_moon", 1 );
    _id_0502::_id_8671( "scorestreak_enabled_raid_ss_serum_a", 1 );
    _id_0502::_id_8671( "scorestreak_enabled_raid_ss_serum_b", 1 );
    _id_0502::_id_8671( "scorestreak_enabled_raid_ss_serum_c", 1 );
    level._id_79C2._id_80B0 = spawnstruct();
    level._id_79C2._id_80B0._id_0B98 = 0.333333;
    level._id_79C2._id_80B0._id_624A = 0.333333;
    level._id_79C2._id_80B0._id_4D10 = 1;
    level._id_79C2._id_80B0._id_0B9C = ::_id_0B9B;
    level._id_79C2._id_80B0._id_3AAF = ::_id_3AAE;
    level._id_791C = _id_0501::_id_4648( "raid_scorestreaks" );
    level thread _id_0526::_id_52F6();
    level thread _id_0527::_id_52F7();
    level thread _id_052A::_id_52F5();
    level thread _id_0520::init();
    level thread _id_0515::init();
    level thread _id_0522::init();
    level thread _id_0519::init();
    level thread _id_051C::init();
    level thread maps\mp\killstreaks\_raid_superweapon::init();
    level thread maps\mp\killstreaks\_raid_ss_serum_a::init();
    level thread maps\mp\killstreaks\_raid_ss_serum_b::init();
    level thread maps\mp\killstreaks\_raid_ss_serum_c::init();
    level thread maps\mp\gametypes\_raid_tesla_gun::init();
    level thread _id_0521::init();
    level thread _id_0517::init();

    if ( level._id_015D == "mp_raid_dlc2" )
    {
        level thread maps\mp\gametypes\_raid_tripwire::runtripwirelogic();
        level thread maps\mp\gametypes\_raid_bomber_scorestreaks::init_bomber_killstreaks();
    }

    if ( level._id_015D == "mp_raid_dlc3" )
    {
        level thread maps\mp\gametypes\_raid_tripwire::runtripwirelogic();
        level thread maps\mp\gametypes\_raid_incendiary_can::runincendiarycanlogic();
    }

    var_0 = [];
    var_0 = common_scripts\utility::_id_0F6F( var_0, [ "flamethrower", 85, "support", &"MP_FLAMETHROWER_PICKUP" ] );
    var_0 = common_scripts\utility::_id_0F6F( var_0, [ "mortar_strike", 85, "support", &"MP_MORTAR_STRIKE_PICKUP" ] );
    _id_0529::_id_52F4( var_0 );
}

_id_1E8A( var_0, var_1, var_2 )
{
    if ( var_0 == "fighter_strike" )
        thread _id_0519::_id_1E83( -1, undefined, var_2[0].origin, var_2[0].angles[1], "fighter_strike", var_1 );
    else if ( var_0 == "mortar_strike" )
        thread _id_052A::_id_9303( -1, [ var_2[0].origin, var_2[1].origin, var_2[2].origin ], "mortar_strike", 1, var_1 );
    else if ( var_0 == "missile_strike" )
        thread _id_052A::_id_9303( -1, [ var_2[0].origin ], "missile_strike", 1, var_1 );
    else if ( var_0 == "airstrike" )
        thread _id_0515::_id_0B9A( -1, "airstrike", undefined, var_1, var_2[0].origin, var_2[0].angles[1] );
    else
    {

    }
}

_id_4678( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = level._id_79AE._id_08DB[0] [[ level._id_79AE._id_08DB[0]._id_6940 ]]();
    var_6 = [];

    foreach ( var_8 in level._id_1B69 )
    {
        if ( var_8._id_931A == "active" )
            var_6[var_6.size] = var_8._id_9D65;
    }

    for ( var_10 = []; var_10.size < var_0; var_10[var_10.size] = var_22 )
    {
        var_11 = undefined;

        if ( isdefined( var_4 ) )
        {
            var_12 = randomint( var_4.size );
            var_11 = ( 0, _func_0A5( var_4[var_12]._id_61BC, var_4[var_12]._id_6076 ), 0 );
        }
        else
            var_11 = ( 0, _func_0A3( 360 ), 0 );

        var_13 = anglestoforward( var_11 );
        var_14 = var_5.origin;
        var_15 = _func_0B9( var_5.origin, 256, 0 );

        if ( var_15.size > 0 )
            var_14 = ( var_14[0], var_14[1], var_15[0].origin[2] );

        var_16 = 0;

        while ( !var_16 )
        {
            var_14 = var_14 + var_13 * _func_0A3( 2000 );
            var_17 = _func_0B9( var_14, 256, 0 );

            if ( var_17.size == 0 )
            {
                if ( _func_211( var_14, var_5.origin ) > 1000000 )
                    var_16 = 1;
            }
            else
            {
                var_18 = 1;

                if ( var_18 && _func_211( var_14, var_5.origin ) > 4000000 )
                {
                    foreach ( var_20 in var_6 )
                    {
                        if ( var_20 _meth_858B( var_14 ) )
                        {
                            var_16 = 1;
                            break;
                        }
                    }
                }
            }

            var_17 = _func_0B9( var_14, 256, 0 );

            if ( var_17.size == 0 )
            {
                var_17 = _func_0B9( var_14, 512, 0 );

                if ( var_17.size == 0 )
                    var_17 = _func_0B9( var_14, 1024, 0 );
            }

            if ( var_17.size > 0 )
                var_14 = ( var_14[0], var_14[1], var_17[0].origin[2] );
        }

        var_22 = spawnstruct();
        var_22.origin = var_14;
        var_22.angles = var_3;
    }

    return var_10;
}

_id_0B9B( var_0 )
{
    thread _id_04F3::_id_79CB( "mp_war_ks_air_raid_siren", ( -12288, -4096, 1024 ) );
    maps\mp\gametypes\_hostmigration::_id_A6F5( var_0 );
    thread _id_04F3::_id_79CB( "mp_war_ks_air_raid_siren", level._id_5FEB + ( 4096, 8192, 1024 ) );
}

_id_3AAE( var_0 )
{
    var_0 endon( "death" );
    var_0 endon( "delete" );
    var_0 endon( "deathOrTimeout" );
    var_0 endon( "leavingPlayspace" );
    var_0 endon( "startPullUp" );
    _id_0502::_id_8671( "scr_fighter_fire_rate", "0.10" );
    _id_0502::_id_8671( "scr_fighter_burst_min", "0.50" );
    _id_0502::_id_8671( "scr_fighter_burst_max", "2.00" );
    _id_0502::_id_8671( "scr_fighter_pause_min", "0.25" );
    _id_0502::_id_8671( "scr_fighter_pause_max", "0.80" );
    var_1 = max( 0.05, getdvarfloat( "scr_fighter_fire_rate" ) );
    var_2 = getdvarfloat( "scr_fighter_burst_min" );
    var_3 = getdvarfloat( "scr_fighter_burst_max" );
    var_4 = getdvarfloat( "scr_fighter_pause_min" );
    var_5 = getdvarfloat( "scr_fighter_pause_max" );
    var_6 = var_0.angles + ( 4, 0, 0 );

    for (;;)
    {
        var_7 = int( 1000 * _func_0A5( var_2, var_3 ) );

        for ( var_8 = _func_0A5( var_4, var_5 ); var_7 > 0; var_7 = var_7 - var_9 )
        {
            var_0.angles = var_6;
            var_0._id_1EB5.angles = var_6;
            _id_0519::_id_3AAB( var_0, undefined );
            wait( var_1 );
            var_6 = var_6 - ( 0.25, 0, 0 );
            var_9 = int( 1000.0 * var_1 );
        }

        wait( var_8 );
    }
}

_id_5A6C( var_0, var_1 )
{
    if ( !isdefined( level._id_79C2._id_5A5D ) )
        level._id_79C2._id_5A5D = [];

    level._id_79C2._id_5A5D[var_0] = var_1;
}

_id_83B1( var_0, var_1, var_2, var_3 )
{
    var_4 = [ "airstrike", "attack_dogs", "carepackage", "flak_gun", "flamethrower", "fighter_strike", "firebomb", "fritzx", "missile_strike", "molotovs", "mortar_strike", "paratroopers", "plane_gunner", "uav", "v2_rocket" ];

    if ( !isdefined( level._id_79C2._id_5A5D ) )
        return "no_killstreak_available";

    if ( !isdefined( level._id_79C2._id_5A5D[var_0] ) )
        return "no_killstreak_available";

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    if ( _func_0C0( level._id_79C2._id_5A5D[var_0] ) )
    {
        var_5 = level._id_79C2._id_5A5D[var_0].size - 1;

        if ( !isdefined( var_1 ) )
            var_1 = 1.0;

        var_6 = int( _func_0D6( _func_0AF( 1.0, var_1 ) * var_5 ) );

        if ( isdefined( var_2 ) && var_2 == 1 )
            var_6 = int( max( 0, _func_0AF( var_5, var_6 + ( randomint( 5 ) - 2 ) ) ) );

        var_7 = level._id_79C2._id_5A5D[var_0][var_6];

        if ( var_3 == 1 && level._id_79C2._id_5A5D[var_0].size > 1 )
            level._id_79C2._id_5A5D[var_0] = _id_0F99( level._id_79C2._id_5A5D[var_0], var_7 );
    }
    else
        var_7 = level._id_79C2._id_5A5D[var_0];

    if ( common_scripts\utility::_id_0F79( var_4, var_7 ) == 0 )
        return "no_killstreak_available";

    return var_7;
}

_id_0F99( var_0, var_1 )
{
    var_2 = 0;
    var_3 = [];

    foreach ( var_5 in var_0 )
    {
        if ( var_5 != var_1 || var_2 == 1 )
            var_3[var_3.size] = var_5;

        if ( var_5 == var_1 )
            var_2 = 1;
    }

    return var_3;
}

_id_1E85( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_2 ) || !common_scripts\utility::_id_0F79( level._id_696E, var_2 ) )
    {
        _func_18C( "attempting to call in air drop for non existent objective" );
        return;
    }

    if ( !isdefined( var_0 ) )
        return;

    if ( !isdefined( var_3 ) )
        var_3 = "flamethrower";

    if ( !level._id_791C )
        return;

    if ( isdefined( var_1 ) )
    {
        if ( !_func_30D( var_1 ) )
            var_1 = 0;

        wait( var_1 );
    }

    var_4 = _id_444B( var_0, var_2 );

    if ( !isdefined( var_4 ) )
        return;

    var_5 = undefined;
    var_6 = common_scripts\utility::array_randomize( level.players );

    foreach ( var_8 in var_6 )
    {
        if ( var_8.team != var_0 )
            continue;

        var_5 = var_8;
        break;
    }

    if ( !isdefined( var_5 ) )
        return;

    var_10 = _id_0527::_id_4570();
    var_5 thread _id_0527::_id_9302( var_5._id_5CC6, [ var_4 ], [ var_10 ], "carepackage", undefined, _id_0502::_id_7979( var_0 ), var_3 );
    var_11 = level common_scripts\utility::_id_A74D( "airdropInbound", 20 );

    if ( isdefined( var_11 ) && var_11 == "timeout" )
        return;

    if ( var_0 == game["attackers"] )
        thread _id_0506::_id_A618( "attacker_airdrop" );
    else
        thread _id_0506::_id_A618( "defender_airdrop" );

    thread maps\mp\_utility::teamplayercardsplash( "raids_airdrop_incoming", var_5, var_0 );
}

_id_444B( var_0, var_1 )
{
    var_2 = undefined;

    if ( isdefined( level._id_79C2._id_693B[var_1]._id_0B7F ) && level._id_79C2._id_693B[var_1]._id_0B7F.size > 0 )
    {
        var_3["none"] = [];
        var_3[game["attackers"]] = [];
        var_3[game["defenders"]] = [];

        foreach ( var_5 in level._id_79C2._id_693B[var_1]._id_0B7F )
        {
            if ( isdefined( var_5._id_8260 ) && var_5._id_8260 == "attackers" )
            {
                var_3[game["attackers"]][var_3[game["attackers"]].size] = var_5;
                continue;
            }

            if ( isdefined( var_5._id_8260 ) && var_5._id_8260 == "defenders" )
            {
                var_3[game["defenders"]][var_3[game["defenders"]].size] = var_5;
                continue;
            }

            var_3["none"][var_3["none"].size] = var_5;
        }

        if ( !var_3[var_0].size )
            return var_3["none"][randomint( var_3["none"].size )].origin;
        else
            return var_3[var_0][randomint( var_3[var_0].size )].origin;
    }

    return undefined;
}

_id_9917( var_0, var_1 )
{
    var_2 = _id_050D::_id_44F9( var_0 );
    var_3 = [];
    var_4 = _func_2EA( var_0 );

    foreach ( var_6 in var_2 )
    {
        if ( var_6.targetname == var_4 && var_6._id_9849 == var_0 && var_6._id_6C97 )
        {
            var_7 = _id_0527::_id_4570();
            var_1 _id_0527::_id_9302( var_1, [ var_6.origin ], [ var_7 ], "raid_carepackage", undefined, _id_0502::_id_7979( var_0 ) );
        }
    }
}

_id_2AAD( var_0, var_1 )
{
    self endon( "disconnect" );
    level endon( "game_ended" );
    var_2 = 1;

    while ( var_2 )
    {
        if ( !maps\mp\_utility::isreallyalive( var_0 ) )
        {
            wait 1;
            continue;
        }

        var_0 _id_051E::_id_478D( var_1, 0, 0, var_0 );
        var_0 thread maps\mp\gametypes\_hud_message::_id_9102( var_1 );
        var_2 = 0;
    }
}
