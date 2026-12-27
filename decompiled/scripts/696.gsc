// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level._id_3EC4["min_participation"] = -200;
    level._id_3EC4["max_participation"] = 1000;
    level._id_3EC4["enemy_kill_points"] = 250;
    level._id_3EC4["friend_kill_points"] = -650;
    level._id_3EC4["point_loss_interval"] = 1.25;
    level.player._id_6E98 = 0;
    level._id_3ECE = 0;
    level._id_3ECF = 0;
    setdvarifuninitialized( "friendlyfire_dev_disabled", "0" );
    common_scripts\utility::flag_init( "friendly_fire_warning" );
    thread _id_2AE8();
    thread _id_6E9A();
}

_id_2AE8()
{

}

_id_0F29( var_0 )
{
    level._id_3EC5 = var_0;
}

_id_7C89( var_0 )
{
    level._id_3EC5 = undefined;
}

_id_3EAE( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    if ( !isdefined( var_0.team ) )
        var_0.team = "allies";

    if ( isdefined( level._id_66E8 ) )
        return;

    level endon( "mission failed" );
    level thread _id_6806( var_0 );
    level thread _id_6808( var_0 );
    level thread _id_6809( var_0 );

    for (;;)
    {
        if ( !isdefined( var_0 ) )
            return;

        if ( var_0.health <= 0 )
            return;

        var_1 = undefined;
        var_2 = undefined;
        var_3 = undefined;
        var_4 = undefined;
        var_5 = undefined;
        var_6 = undefined;
        var_7 = undefined;
        var_0 waittill( "friendlyfire_notify", var_1, var_2, var_3, var_4, var_5, var_6 );

        if ( !isdefined( var_0 ) )
            return;

        if ( !isdefined( var_2 ) )
            continue;

        if ( isdefined( level._id_3EC5 ) )
        {
            var_1 = var_1 * level._id_3EC5;
            var_1 = int( var_1 );
        }

        var_8 = 0;

        if ( !isdefined( var_6 ) )
            var_6 = var_0._id_006C;

        if ( isdefined( level._id_3EC6 ) )
        {
            if ( isdefined( var_2._id_29D4 ) )
            {
                var_7 = 1;
                var_2 = var_2._id_29D4;
            }
        }

        if ( isdefined( level._id_3EC7 ) )
        {
            if ( isdefined( var_2 ) && isdefined( var_2._id_0117 ) && var_2._id_0117 == level.player )
                var_8 = 1;
        }

        if ( isplayer( var_2 ) )
        {
            var_8 = 1;

            if ( !isdefined( var_6 ) || isdefined( var_6 ) && var_6 == "none" )
                var_8 = 0;

            if ( var_2 _meth_8347() )
                var_8 = 1;

            if ( isdefined( var_7 ) )
                var_8 = 1;
        }
        else if ( isdefined( var_2._id_003B ) && var_2._id_003B == "script_vehicle" )
        {
            var_9 = var_2 _meth_8251();

            if ( isdefined( var_9 ) && isplayer( var_9 ) )
                var_8 = 1;
        }

        if ( !var_8 )
            continue;

        var_10 = var_0.team;

        if ( !isdefined( var_10 ) )
            continue;

        var_11 = var_10 == level.player.team;
        var_12 = undefined;

        if ( isdefined( var_0.classname ) && isdefined( var_0.team ) )
            var_12 = issubstr( var_0.classname, "civ_" ) || issubstr( var_0.classname, "civilian" ) || var_0.team == "neutral";
        else
            var_12 = 0;

        var_13 = var_0 _id_0317::_id_5620();
        var_14 = var_1 == -1;

        if ( !var_11 && !var_12 && !var_13 )
        {
            if ( var_14 )
            {
                level.player._id_6E98 = level.player._id_6E98 + level._id_3EC4["enemy_kill_points"];
                _id_6E99();
                return;
            }
        }
        else
        {
            if ( isdefined( var_0._id_66E8 ) )
                continue;

            if ( var_5 == "MOD_PROJECTILE_SPLASH" && isdefined( level._id_66E9 ) )
                continue;

            if ( !var_13 && isdefined( var_6 ) && ( var_6 == "claymore" || var_6 == "m1a1_mine_sp" ) )
                continue;

            if ( var_14 )
            {
                if ( isdefined( var_0._id_3E9F ) )
                    level.player._id_6E98 = level.player._id_6E98 + var_0._id_3E9F;
                else
                    level.player._id_6E98 = level.player._id_6E98 + level._id_3EC4["friend_kill_points"];
            }
            else
            {
                var_15 = 1;

                if ( var_5 == "MOD_BURNED" || var_5 == "MOD_BURNED_OVER_TIME" )
                    var_15 = var_15 * 3;

                if ( isdefined( var_0._id_5F6E ) && var_0._id_5F6E && issubstr( var_5, "BULLET" ) )
                    var_15 = var_15 * 5;

                level.player._id_6E98 = level.player._id_6E98 - var_1 * var_15;
            }

            _id_6E99();

            if ( _id_216C( var_0, var_5 ) && _id_805E() )
            {
                if ( var_14 )
                    return;
                else
                    continue;
            }

            if ( isdefined( level._id_3EAD ) )
            {
                [[ level._id_3EAD ]]( var_0, var_1, var_2, var_3, var_4, var_5, var_6 );
                continue;
            }

            _id_3EAC( var_12, var_13 );
        }
    }
}

_id_3EAC( var_0, var_1 )
{
    if ( isdefined( level._id_39E8 ) && level._id_39E8 )
    {
        level thread _id_6255( var_0 );
        return;
    }

    if ( isdefined( var_1 ) && var_1 )
    {
        level thread _id_6255( var_0, var_1 );
        return;
    }

    var_2 = level._id_3ECF;

    if ( isdefined( level._id_3EC6 ) && var_0 )
        var_2 = 0;

    if ( var_2 )
        return;

    if ( level._id_3ECE == 1 )
        return;

    if ( level.player._id_6E98 <= level._id_3EC4["min_participation"] )
        level thread _id_6255( var_0 );
}

_id_216C( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    var_2 = 0;

    if ( isdefined( var_0._id_006C ) && var_0._id_006C == "none" )
        var_2 = 1;

    if ( isdefined( var_1 ) && var_1 == "MOD_GRENADE_SPLASH" )
        var_2 = 1;

    return var_2;
}

_id_805E()
{
    var_0 = gettime();

    if ( var_0 < 4500 )
        return 1;
    else if ( var_0 - level._id_5B71 < 4500 )
        return 1;

    return 0;
}

_id_6E99()
{
    if ( level.player._id_6E98 > level._id_3EC4["max_participation"] )
        level.player._id_6E98 = level._id_3EC4["max_participation"];

    if ( level.player._id_6E98 < level._id_3EC4["min_participation"] )
        level.player._id_6E98 = level._id_3EC4["min_participation"];
}

_id_6E9A()
{
    level endon( "mission failed" );

    for (;;)
    {
        if ( level.player._id_6E98 > 0 )
            level.player._id_6E98--;
        else if ( level.player._id_6E98 < 0 )
            level.player._id_6E98++;

        wait( level._id_3EC4["point_loss_interval"] );
    }
}

_id_9EA1()
{
    level._id_3ECE = 0;
}

_id_9EC9()
{
    level._id_3ECE = 1;
}

_id_6255( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( getdvar( "friendlyfire_dev_disabled" ) == "1" )
        return;

    level.player endon( "death" );
    level.player _id_02DC::_id_7BAC();

    if ( !isalive( level.player ) )
        return;

    level endon( "mine death" );
    level notify( "mission failed" );
    level notify( "friendlyfire_mission_fail" );
    waittillframeend;
    _func_0C8( "2866", 1 );
    level.player _id_02FA::_id_4CFE();
    level.player _id_02FA::_id_4CDF();

    if ( isdefined( level.player._id_39E7 ) )
        return;

    if ( var_1 )
        _id_02E3::_id_8455( &"SCRIPT_MISSIONFAIL_UNARMED_COMBATANT_KILLED" );
    else if ( var_0 )
        _id_02E3::_id_8455( &"SCRIPT_MISSIONFAIL_CIVILIAN_KILLED" );
    else if ( isdefined( level._id_2968 ) )
        _id_02E3::_id_8455( level._id_2968 );
    else if ( level._id_1EF4 == "british" )
        _id_02E3::_id_8455( &"SCRIPT_MISSIONFAIL_KILLTEAM_BRITISH" );
    else if ( level._id_1EF4 == "russian" )
        _id_02E3::_id_8455( &"SCRIPT_MISSIONFAIL_KILLTEAM_RUSSIAN" );
    else
        _id_02E3::_id_8455( &"SCRIPT_MISSIONFAIL_KILLTEAM_AMERICAN" );

    if ( isdefined( level._id_2969 ) )
        thread _id_02E3::_id_8457( level._id_2969, 64, 64, 0 );

    _func_0F6( level.player.origin, "script_friendlyfire: civilian %d", var_0 );
    _id_0321::_id_6257();
}

_id_6806( var_0 )
{
    level endon( "mission failed" );
    var_0 endon( "death" );

    for (;;)
    {
        var_1 = undefined;
        var_2 = undefined;
        var_3 = undefined;
        var_4 = undefined;
        var_5 = undefined;
        var_6 = undefined;
        var_7 = undefined;
        var_8 = undefined;
        var_9 = undefined;
        var_10 = undefined;
        var_0 waittill( "damage", var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );
        var_0 notify( "friendlyfire_notify", var_1, var_2, var_3, var_4, var_5, var_10 );
    }
}

_id_6808( var_0 )
{
    level endon( "mission failed" );
    var_0 waittill( "damage_notdone", var_1, var_2, var_3, var_4, var_5 );
    var_0 notify( "friendlyfire_notify", -1, var_2, undefined, undefined, var_5 );
}

_id_6809( var_0 )
{
    level endon( "mission failed" );
    var_0 waittill( "death", var_1, var_2, var_3 );
    var_0 notify( "friendlyfire_notify", -1, var_1, undefined, undefined, var_2, var_3 );
}

_id_2E52( var_0 )
{

}
