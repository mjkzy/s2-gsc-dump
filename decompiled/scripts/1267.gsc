// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_533A()
{
    level thread _id_791E();
    level thread _id_533D();
    level thread _id_5342();
}

_id_791E()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread _id_7920();
        var_0 thread _id_791F();
        var_0 _meth_8628( 0.0 );
        var_0 _id_02F2::_id_8A9D( "mp_war_default", 0.0, 1.0 );
        var_0 _id_02F2::_id_8A9D( "mp_init_mix", 0.0, 1.0 );
        var_0 _meth_862A( "mp_war_default" );
    }
}

_id_791F()
{
    self endon( "disconnect" );
    var_0 = self;

    for (;;)
    {
        self waittill( "spawned_player" );
        var_0 _meth_8627( "mp_pre_event_mix", 0.0 );
        var_0 _id_02F2::_id_8A9F( "mp_init_mix", 0.0 );
        var_0 _id_02F2::_id_8A9F( "mp_war_vehicle_turret", 0.0 );
        waittillframeend;
        var_0 _id_02F2::_id_8A9D( "mp_war_default", 0.1, 1.0 );
        var_0 _id_02F2::_id_8A9D( "mp_init_mix", 0.1, 1.0 );
        var_0 _meth_862A( "mp_war_default" );
    }
}

_id_7920()
{
    var_0 = self;
    var_0 waittill( "spawned_player" );

    if ( maps\mp\_utility::gameflag( "prematch_waitforplayers_done" ) == 0 )
        maps\mp\_utility::gameflagwait( "prematch_waitforplayers_done" );

    var_1 = self.team;

    if ( game["switchedsides"] == 1 )
        var_1 = maps\mp\_utility::getotherteam( var_1 );

    var_2 = isdefined( var_1 ) == 1 && ( var_1 == "allies" || var_1 == "axis" );

    if ( isdefined( level._id_0771 ) == 1 )
        return;

    if ( isdefined( var_1 ) == 1 && var_2 == 1 )
    {
        var_3 = 0;

        if ( isdefined( level._id_54D0 ) && isdefined( level._id_54D0[var_1].starttime ) == 1 )
        {
            var_4 = level._id_54D0[var_1].starttime;
            var_5 = gettime();
            var_6 = var_5 - var_4;

            if ( var_6 < 10000 )
            {
                _id_79CD( game["music"]["war_intro_" + var_1], var_0 );
                var_3 = 1;
            }
        }

        if ( var_3 == 0 )
            _id_79CD( game["music"]["war_spawn_" + var_1], var_0 );
    }
}

_id_A785()
{
    while ( !isdefined( game["music"] ) || !isdefined( game["music"]["suspense"] ) )
        waitframe();

    if ( game["switchedsides"] )
        waitframe();
}

_id_533D()
{
    _id_A785();
    game["music"]["spawn_allies"] = "mp_war_null_music";
    game["music"]["spawn_axis"] = "mp_war_null_music";
    game["music"]["halftime"] = "mp_war_null_music";
    game["music"]["draw"] = "mp_war_null_music";
    game["music"]["winning_allies"] = "mp_war_null_music";
    game["music"]["winning_axis"] = "mp_war_null_music";
    game["music"]["losing_allies"] = "mp_war_null_music";
    game["music"]["losing_axis"] = "mp_war_null_music";
    game["music"]["victory_allies"] = "mp_war_null_music";
    game["music"]["victory_axis"] = "mp_war_null_music";
    game["music"]["defeat_allies"] = "mp_war_null_music";
    game["music"]["defeat_axis"] = "mp_war_null_music";
    game["music"]["halftime_allies"] = "mp_war_null_music";
    game["music"]["halftime_axis"] = "mp_war_null_music";
    game["music"]["war_intro_allies"] = "mp_war_intro_allies_01";
    game["music"]["war_intro_axis"] = "mp_war_intro_axis_01";
    game["music"]["war_spawn_allies"] = "mp_war_spawn_allies";
    game["music"]["war_spawn_axis"] = "mp_war_spawn_axis";
    game["music"]["war_victory_allies"] = "mp_war_victory_allies";
    game["music"]["war_victory_axis"] = "mp_war_victory_axis";
    game["music"]["war_defeat_allies"] = "mp_war_defeat_allies";
    game["music"]["war_defeat_axis"] = "mp_war_defeat_axis";
    game["music"]["objective_gained"] = "mp_war_objective_allies";
    game["music"]["objective_lost"] = "mp_war_objective_axis";
    game["music"]["stinger_pos"] = "mp_war_stinger_pos";
    game["music"]["stinger_neg"] = "mp_war_stinger_neg";
    game["music"]["objective_bomb_planted"] = "mp_war_stinger_pos";
    game["music"]["objective_bomb_defused"] = "mp_war_stinger_neg";
    game["music"]["vehicle_checkpoint_pos"] = "mp_war_stinger_pos";
    game["music"]["vehicle_checkpoint_neg"] = "mp_war_stinger_neg";
    game["music"]["flag_pickedup_pos"] = "mp_war_stinger_pos";
    game["music"]["flag_pickedup_neg"] = "mp_war_stinger_neg";
    game["music"]["flag_dropped_pos"] = "mp_war_stinger_pos";
    game["music"]["flag_dropped_neg"] = "mp_war_stinger_neg";
    game["music"]["flag_returned_pos"] = "mp_war_stinger_pos";
    game["music"]["flag_returned_neg"] = "mp_war_stinger_neg";
    game["music"]["boundary_warning"] = "mp_war_stinger_neg";

    if ( isdefined( game["music"]["countdown"] ) == 0 )
    {
        game["music"]["countdown"] = "mp_war_countdown";
        game["music"]["countdown_offset"] = -470;
    }

    game["music"]["overtime_suspense_lp"] = "mp_war_overtime_suspense_lp";
    game["music"]["overtime_hit"] = "mp_war_overtime_hit";
    game["music"]["overtime_end_defeat"] = "mp_war_overtime_end_defeat";
    game["music"]["overtime_end_victory"] = "mp_war_overtime_end_victory";
    level thread _id_79A7();
    level thread _id_79AA();
    level thread _id_79A8();
}

raidmusicsetcountdown( var_0, var_1 )
{
    var_2 = [];
    var_2["default"] = -470;
    var_2["action_02"] = 1550;
    var_2["action_04"] = 0;
    var_2["action_05"] = 900;
    var_2["epic"] = 250;
    var_2["urban_02a"] = 1900;
    var_2["urban_02b"] = 600;
    var_2["winter_01"] = -50;
    var_2["winter_02"] = -2090;
    var_3 = undefined;
    _id_A785();

    if ( isdefined( var_0 ) == 0 )
    {
        var_3 = "mp_war_countdown";
        var_1 = -470;
    }
    else if ( _func_2A2( var_0 ) == 1 )
    {
        if ( var_0 < var_2.size )
        {
            var_4 = 0;

            foreach ( var_6, var_1 in var_2 )
            {
                if ( var_4 == var_0 )
                {
                    var_3 = "mp_war_countdown_" + var_6;
                    break;
                }

                var_4++;
            }
        }
        else
        {

        }
    }
    else if ( common_scripts\utility::_id_9467( "mp_war_countdown", var_0 ) == 0 && _func_344( "mp_war_countdown_" + var_0 ) == 1 )
        var_3 = "mp_war_countdown_" + var_0;
    else if ( var_0 == "" )
    {
        game["music"]["countdown"] = undefined;
        game["music"]["countdown_offset"] = undefined;
        return;
    }
    else
        var_3 = var_0;

    if ( isdefined( var_1 ) == 0 )
    {
        var_1 = 0;

        if ( isdefined( var_2[var_0] ) == 1 )
            var_1 = var_2[var_0];
    }

    if ( var_1 != 0 && var_1 < 10 && var_1 > -10 )
        var_1 = int( var_1 * 1000 );

    if ( isdefined( var_3 ) == 1 && _func_344( var_3 ) == 1 )
    {
        game["music"]["countdown"] = var_3;
        game["music"]["countdown_offset"] = var_1;
    }
    else
    {

    }
}

raidmusiconteam( var_0, var_1, var_2 )
{
    if ( var_0 != "allies" && var_0 != "axis" && var_0 != "attackers" && var_0 != "defenders" )
        return;

    if ( isdefined( var_0 ) == 0 || isdefined( var_1 ) == 0 )
        return;

    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = isdefined( game["switchedsides"] ) == 1 && game["switchedsides"] == 1;

    if ( var_6 == 1 )
    {
        if ( var_0 == "attackers" || var_0 == "defenders" )
        {
            var_0 = game[var_0];
            var_3 = maps\mp\_utility::getotherteam( var_0 );
        }
        else
        {
            var_3 = var_0;
            var_0 = maps\mp\_utility::getotherteam( var_3 );
        }

        var_4 = game["music"][var_1];
        var_5 = game["music"][var_2];
    }
    else
    {
        if ( var_0 == "attackers" || var_0 == "defenders" )
            var_0 = game[var_0];

        var_3 = maps\mp\_utility::getotherteam( var_0 );
        var_4 = game["music"][var_1];
        var_5 = game["music"][var_2];
    }

    if ( isdefined( var_4 ) )
        _id_79CE( var_4, var_0 );

    if ( isdefined( var_3 ) && isdefined( var_5 ) )
        _id_79CE( var_5, var_3 );
}

raidmusicobjectivecomplete()
{
    var_0 = maps\mp\gametypes\_gamelogic::_id_46E5();
    var_1 = isdefined( level._id_0774 );

    if ( var_0 > 0.0 && var_1 == 0 )
    {
        if ( isdefined( level._id_0771 ) && isdefined( level._warcountdownmusictime ) )
        {
            var_2 = 0.333;
            _id_79D0( level._id_0771, var_2 );
            level._id_0771 = undefined;
            level._warcountdownmusictime = undefined;
        }

        var_3 = level.players;
        raidmusiconteam( "attackers", "objective_gained", "objective_lost" );

        foreach ( var_5 in var_3 )
            var_5 _id_02F2::_id_8A9D( "mp_war_objective", 0.2 );

        maps\mp\gametypes\_hostmigration::_id_A6F5( 4.0 );

        foreach ( var_5 in var_3 )
            var_5 _id_02F2::_id_8A9F( "mp_war_objective", 4.0 );
    }
}

raidmusiccountdownrestart()
{
    var_0 = maps\mp\gametypes\_gamelogic::_id_46E5();

    if ( isdefined( game["music"]["countdown"] ) )
    {
        var_1 = 0;
        var_2 = game["music"]["countdown"];

        if ( isdefined( game["music"]["countdown_offset"] ) )
            var_1 = int( game["music"]["countdown_offset"] );

        if ( var_0 >= 60000 + var_1 )
        {
            if ( isdefined( level._id_0771 ) && isdefined( level._warcountdownmusictime ) )
            {
                var_3 = 0.333;
                _id_79D0( level._id_0771, var_3 );
                level._id_0771 = undefined;
                level._warcountdownmusictime = undefined;
            }
        }
        else
        {
            if ( isdefined( level._id_0771 ) && isdefined( level._warcountdownmusictime ) )
            {
                var_3 = 0.333;
                _id_79D0( level._id_0771, var_3 );
                level._id_0771 = undefined;
                level._warcountdownmusictime = -1;
            }

            wait 7;
            var_0 = maps\mp\gametypes\_gamelogic::_id_46E5();
            level._id_0771 = _id_79CE( var_2 );
            level._warcountdownmusictime = var_0;
        }
    }
}

_id_79A7()
{
    level endon( "game_ended" );

    for (;;)
    {
        var_0 = maps\mp\gametypes\_gamelogic::_id_46E5();

        if ( isdefined( game["music"]["countdown"] ) )
        {
            var_1 = 0;
            var_2 = game["music"]["countdown"];

            if ( isdefined( game["music"]["countdown_offset"] ) )
                var_1 = int( game["music"]["countdown_offset"] );

            if ( var_0 < 60000 + var_1 && var_0 > 59000 + var_1 && !isdefined( level._warcountdownmusictime ) )
            {
                level._warcountdownmusictime = var_0;
                level._id_0771 = _id_79CE( var_2 );
            }
        }

        if ( var_0 <= 0 && isdefined( level._warcountdownmusictime ) )
        {
            var_3 = 0.333;
            _id_79D0( level._id_0771, var_3 );
            level._id_0771 = undefined;
            level._warcountdownmusictime = undefined;
        }

        waitframe();
    }
}

_id_79AB()
{
    level endon( "stop_overtime" );
    var_0 = 10;
    var_1 = 0;
    var_2 = _id_04FF::_id_4645();

    for (;;)
    {
        var_3 = _id_04FF::_id_4645();
        var_4 = game["music"]["overtime_hit"];

        if ( var_3 > var_2 )
        {
            if ( var_1 >= var_0 )
                _id_79CE( var_4 );

            var_1 = 0;
        }
        else if ( var_3 == var_2 )
            var_1 = var_1 + 1;

        var_2 = var_3;
        waitframe();
    }
}

raidmusicovertimeplayer()
{
    var_0 = game["music"]["overtime_suspense_lp"];
    var_1 = game["music"]["overtime_end_victory"];
    var_2 = game["music"]["overtime_end_defeat"];
    var_3 = 0.333;
    var_4 = 0.333;

    while ( isdefined( level._id_0774 ) == 1 )
    {
        foreach ( var_6 in level.players )
        {
            var_7 = isdefined( var_6._id_0776 );
            var_6 _id_02F2::_id_8A9D( "mp_war_overtime", 3.0 );

            if ( var_7 == 0 )
                var_6._id_0776 = _id_79CD( [ var_0, var_3 ], var_6 );
        }

        waitframe();
    }

    foreach ( var_6 in level.players )
    {
        var_7 = isdefined( var_6._id_0776 );

        if ( var_7 == 1 )
        {
            _id_79D0( var_6._id_0776, var_4 );
            var_6._id_0776 = undefined;
        }
    }

    maps\mp\gametypes\_hostmigration::_id_A6F5( 4.5 );

    foreach ( var_6 in level.players )
        var_6 _id_02F2::_id_8A9F( "mp_war_overtime", 5.0 );
}

_id_79AA()
{
    for (;;)
    {
        level waittill( "start_overtime" );
        level._id_0774 = 1;
        level thread raidmusicovertimeplayer();
        level thread _id_79AB();
        level waittill( "stop_overtime" );
        waittillframeend;
        level._id_0774 = undefined;
        var_0 = "defenders";
        var_1 = maps\mp\gametypes\_gamelogic::_id_46E5() > 0;
        var_2 = level._id_79AE._id_08DB.size > 0;

        if ( var_1 == 1 || var_2 == 0 )
            var_0 = "attackers";

        raidmusiconteam( var_0, "overtime_end_victory", "overtime_end_defeat" );
    }
}

_id_79A8()
{
    level waittill( "game_ended" );
    var_0 = isdefined( level._id_0774 );
    var_1 = maps\mp\gametypes\_gamelogic::_id_46E5() <= 0;
    var_2 = 5.0;

    if ( var_1 == 1 && var_0 == 0 )
        var_2 = 3.0;

    _id_02F2::_id_8ABB( undefined, "mp_war_ending", var_2 );
    maps\mp\gametypes\_hostmigration::_id_A6F5( var_2 );
    var_3 = _id_0502::_id_797A();
    var_4 = undefined;
    var_5 = undefined;

    if ( var_3 == "allies" )
    {
        var_4 = "war_victory_allies";
        var_5 = "war_defeat_axis";
    }
    else if ( var_3 == "axis" )
    {
        var_4 = "war_victory_axis";
        var_5 = "war_defeat_allies";
    }

    if ( isdefined( var_3 ) == 1 && isdefined( var_4 ) == 1 )
        level thread raidmusiconteam( var_3, var_4, var_5 );

    level waittill( "game_end_vignette" );
    _id_02F2::_id_8ABD( undefined, "mp_war_ending", 20.0 );
}

_id_5342()
{
    level._id_0777["plane_stuka"] = 130.0;
    level._id_0777["tank_sherman"] = 8.0;
    level._id_0777["tank_tiger"] = 8.0;
    level._id_0777["truck_cckw"] = 6.666;
    level._id_0777["truck_opel_blitz"] = 6.666;
    level._warvehicledopplerscale["plane_stuka"] = 16.0;
    level._warvehicledopplerscale["tank_sherman"] = 16.0 * level._id_0777["tank_sherman"];
    level._warvehicledopplerscale["tank_tiger"] = 16.0 * level._id_0777["tank_tiger"];
    level._warvehicledopplerscale["truck_cckw"] = 12.0 * level._id_0777["truck_cckw"];
    level._warvehicledopplerscale["truck_opel_blitz"] = 12.0 * level._id_0777["truck_opel_blitz"];
}

_id_79F2( var_0 )
{
    var_1 = undefined;

    if ( common_scripts\utility::_id_9462( var_0.model, "bomber_stuka" ) >= 0 )
        var_1 = "plane_stuka";
    else if ( common_scripts\utility::_id_9462( var_0.model, "tank_sherman" ) >= 0 )
        var_1 = "tank_sherman";
    else if ( common_scripts\utility::_id_9462( var_0.model, "tank_king_tiger" ) > 0 || common_scripts\utility::_id_9462( var_0.model, "tank_tiger" ) > 0 )
        var_1 = "tank_tiger";
    else if ( common_scripts\utility::_id_9462( var_0.model, "trans_cckw" ) >= 0 )
        var_1 = "truck_cckw";
    else if ( common_scripts\utility::_id_9462( var_0.model, "trans_opel_blitz" ) >= 0 )
        var_1 = "truck_opel_blitz";
    else
    {

    }

    return var_1;
}

_id_79F1( var_0 )
{
    var_1 = 8.0;

    if ( common_scripts\utility::_id_9462( var_0.model, "bomber_stuka" ) >= 0 )
        var_1 = level._id_0777["plane_stuka"];
    else if ( common_scripts\utility::_id_9462( var_0.model, "tank_sherman" ) >= 0 )
        var_1 = level._id_0777["tank_sherman"];
    else if ( common_scripts\utility::_id_9462( var_0.model, "tank_king_tiger" ) > 0 || common_scripts\utility::_id_9462( var_0.model, "tank_tiger" ) > 0 )
        var_1 = level._id_0777["tank_tiger"];
    else if ( common_scripts\utility::_id_9462( var_0.model, "trans_cckw" ) >= 0 )
        var_1 = level._id_0777["truck_cckw"];
    else if ( common_scripts\utility::_id_9462( var_0.model, "trans_opel_blitz" ) >= 0 )
        var_1 = level._id_0777["truck_opel_blitz"];
    else
    {

    }

    return var_1;
}

raidvehiclegetdopplerscale( var_0 )
{
    var_1 = undefined;

    if ( common_scripts\utility::_id_9462( var_0.model, "bomber_stuka" ) >= 0 )
        var_1 = level._warvehicledopplerscale["plane_stuka"];
    else if ( common_scripts\utility::_id_9462( var_0.model, "tank_sherman" ) >= 0 )
        var_1 = level._warvehicledopplerscale["tank_sherman"];
    else if ( common_scripts\utility::_id_9462( var_0.model, "tank_king_tiger" ) > 0 || common_scripts\utility::_id_9462( var_0.model, "tank_tiger" ) > 0 )
        var_1 = level._warvehicledopplerscale["tank_tiger"];
    else if ( common_scripts\utility::_id_9462( var_0.model, "trans_cckw" ) >= 0 )
        var_1 = level._warvehicledopplerscale["truck_cckw"];
    else if ( common_scripts\utility::_id_9462( var_0.model, "trans_opel_blitz" ) >= 0 )
        var_1 = level._warvehicledopplerscale["truck_opel_blitz"];
    else
    {

    }

    return var_1;
}

_id_79F6( var_0 )
{
    var_1 = var_0 getentitynumber();
    var_2 = _id_79F2( var_0 );
    var_3 = _id_79F1( var_0 );
    var_4 = raidvehiclegetdopplerscale( var_0 );
    self _meth_85A7( "WarModeStartVehicle", var_1, var_2, var_3, var_4 );
}

_id_79F7( var_0, var_1 )
{
    var_2 = var_0 getentitynumber();
    self _meth_85A7( "WarModeStopVehicle", var_2, var_1 );
}

snd_fullscalesubmix( var_0, var_1 )
{
    var_2 = int( var_1 );

    foreach ( var_4 in level.players )
    {
        if ( var_2 == 0 )
        {
            var_4 _id_02F2::_id_8A9F( "mp_war_full_scale", 0.0 );
            continue;
        }

        var_4 _id_02F2::_id_8A9D( "mp_war_full_scale", 0.0, 1.0 );
    }

    return var_1;
}

snd_setcountdown( var_0, var_1 )
{
    var_2 = strtok( var_1, " " );
    var_3 = var_2[0];
    var_4 = var_2[1];
    raidmusicsetcountdown( var_3, var_4 );
    var_5 = game["music"]["countdown"];
    var_6 = game["music"]["countdown_offset"];
    var_7 = "countdown alias: " + var_5 + " offset: " + var_6;
    _func_18B( var_7 );
    _func_18C( var_7 );
    return var_1;
}

_id_79CB( var_0, var_1 )
{
    return _id_02F0::_id_8012( "sndentity", var_0, var_1 );
}

_id_79CC( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = undefined;
    var_4 = ( 0, 0, 0 );

    if ( _func_0C0( var_0 ) )
    {
        var_2 = var_0[1];
        var_0 = var_0[0];
    }

    if ( _func_0C0( var_1 ) )
    {
        if ( isdefined( var_1[1] ) && _func_296( var_1[1] ) )
            var_4 = var_1[1];
        else if ( isdefined( var_1[1] ) && _func_031( var_1[1] ) )
            var_3 = var_1[1];

        var_1 = var_1[0];
    }

    if ( !_func_344( var_0 ) )
        return;

    if ( !isdefined( var_1 ) )
        return;

    var_5 = ( 0, 0, 0 );

    if ( isdefined( var_3 ) )
    {
        var_6 = var_1 _meth_8445( var_3 );

        if ( var_6 >= 0 )
        {

        }
        else
            var_3 = undefined;
    }

    return _id_02F0::_id_8013( "sndentity", var_0, var_1, var_3, var_4, var_2 );
}

_id_79CF( var_0, var_1, var_2 )
{
    return _id_79CC( var_0, [ var_1, var_2 ] );
}

_id_79CD( var_0, var_1 )
{
    var_2 = undefined;

    if ( _func_0C0( var_0 ) )
    {
        var_2 = var_0[1];
        var_0 = var_0[0];
    }

    return _id_02F0::_id_8013( "clientsnd", var_0, var_1, undefined, undefined, var_2, [ var_1 ] );
}

_id_79CE( var_0, var_1, var_2 )
{
    var_3 = [];

    if ( level.splitscreen )
    {
        if ( isdefined( level.players[0] ) )
            var_3[var_3.size] = _id_79CD( var_0, level.players[0] );
    }
    else if ( isdefined( var_1 ) )
    {
        if ( isdefined( var_2 ) )
        {
            for ( var_4 = 0; var_4 < level.players.size; var_4++ )
            {
                var_5 = level.players[var_4];

                if ( var_5 _meth_82D0() && !var_5 _meth_82ED() )
                    continue;

                if ( isdefined( var_5.pers["team"] ) && var_5.pers["team"] == var_1 && !maps\mp\_utility::isexcluded( var_5, var_2 ) )
                    var_3[var_3.size] = _id_79CD( var_0, var_5 );
            }
        }
        else
        {
            for ( var_4 = 0; var_4 < level.players.size; var_4++ )
            {
                var_5 = level.players[var_4];

                if ( var_5 _meth_82D0() && !var_5 _meth_82ED() )
                    continue;

                if ( isdefined( var_5.pers["team"] ) && var_5.pers["team"] == var_1 )
                    var_3[var_3.size] = _id_79CD( var_0, var_5 );
            }
        }
    }
    else if ( isdefined( var_2 ) )
    {
        for ( var_4 = 0; var_4 < level.players.size; var_4++ )
        {
            var_5 = level.players[var_4];

            if ( var_5 _meth_82D0() && !var_5 _meth_82ED() )
                continue;

            if ( !maps\mp\_utility::isexcluded( var_5, var_2 ) )
                var_3[var_3.size] = _id_79CD( var_0, var_5 );
        }
    }
    else
    {
        for ( var_4 = 0; var_4 < level.players.size; var_4++ )
        {
            var_5 = level.players[var_4];

            if ( var_5 _meth_82D0() && !var_5 _meth_82ED() )
                continue;

            var_3[var_3.size] = _id_79CD( var_0, var_5 );
        }
    }

    if ( var_3.size == 0 )
        return undefined;

    return var_3;
}

_id_79D0( var_0, var_1 )
{
    _id_02F0::_id_800E( var_0, var_1 );
}
