// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_52BF()
{
    level._id_1676["wall_built"] = "mp_war_cover_constructed";
    level._id_1676["wall_destroyed"] = "mp_war_cover_destroyed";
    level._id_1676["turret_repaired"] = "mp_war_turret_repaired";
    level._id_1676["turret_disabled"] = "mp_war_turret_disabled";
    level._id_1676["fallback"] = "mp_war_move_back";
    level._id_1676["retreat"] = "mp_war_move_retreat";
    level._id_1676["advance"] = "mp_war_move_forward";
}

_id_52C0()
{
    game["dialog"]["attacker_out_of_bounds1"] = "sticktotheobjective";
    game["dialog"]["attacker_out_of_bounds2"] = "getbackinthebattle";
    game["dialog"]["attacker_out_of_bounds3"] = "whereareyougoingsoldier";
    game["dialog"]["attacker_out_of_bounds4"] = "getbacktothefront";
    game["dialog"]["attacker_out_of_bounds5"] = "focusontheobjective";
    game["dialog"]["attacker_out_of_bounds6"] = "wrongwaysoldier";
    game["dialog"]["defender_out_of_bounds1"] = "sticktotheobjective";
    game["dialog"]["defender_out_of_bounds2"] = "getbackinthebattle";
    game["dialog"]["defender_out_of_bounds3"] = "whereareyougoingsoldier";
    game["dialog"]["defender_out_of_bounds4"] = "getbacktothefront";
    game["dialog"]["defender_out_of_bounds5"] = "focusontheobjective";
    game["dialog"]["defender_out_of_bounds6"] = "wrongwaysoldier";
    var_0 = undefined;

    if ( game["attackers"] == "allies" )
        var_0 = "attacker";
    else if ( game["defenders"] == "allies" )
        var_0 = "defender";

    if ( isdefined( var_0 ) )
    {
        game["dialog"][var_0 + "_out_of_bounds1"] = "stick2totheobjective";
        game["dialog"][var_0 + "_out_of_bounds2"] = "get2backinthebattle";
        game["dialog"][var_0 + "_out_of_bounds3"] = "where2areyougoingsoldier";
        game["dialog"][var_0 + "_out_of_bounds4"] = "return2tothefrontimmediat";
        game["dialog"][var_0 + "_out_of_bounds5"] = "focus2ontheobjective";
        game["dialog"][var_0 + "_out_of_bounds6"] = "wrong2waysoldier";
    }

    game["dialog"]["attacker_attacker_airdrop"] = "airdropincoming";
    game["dialog"]["defender_attacker_airdrop"] = "enemyairdropincoming";
    game["dialog"]["attacker_defender_airdrop"] = "enemyairdropincoming";
    game["dialog"]["defender_defender_airdrop"] = "airdropincoming";
    game["dialog"]["attacker_attacker_cpkg_destroyed"] = "ss_cpkg_destroyed";
    game["dialog"]["defender_attacker_cpkg_destroyed"] = "";
    game["dialog"]["attacker_defender_cpkg_destroyed"] = "";
    game["dialog"]["defender_defender_cpkg_destroyed"] = "ss_cpkg_destroyed";
    game["dialog"]["attacker_attacker_cpkg_enemysteal"] = "ss_cpkg_enemysteal";
    game["dialog"]["defender_attacker_cpkg_enemysteal"] = "";
    game["dialog"]["attacker_defender_cpkg_enemysteal"] = "";
    game["dialog"]["defender_defender_cpkg_enemysteal"] = "ss_cpkg_enemysteal";
    initkillstreakvo();
    level.hijackeventfunc = ::hijackeventfunc;
}

initkillstreakvo()
{
    var_0 = 0;

    for (;;)
    {
        var_1 = _func_1AE( "mp/killstreakTable.csv", var_0, 1 );

        if ( !isdefined( var_1 ) || var_1 == "" )
            break;

        if ( var_1 == "b1" || var_1 == "none" )
        {

        }
        else if ( !isdefined( level._id_275F[var_1] ) )
        {

        }
        else
        {
            var_2 = _func_1AE( "mp/killstreakTable.csv", var_0, 12 );
            game["dialog"]["attacker_" + var_1] = var_2;
            game["dialog"]["defender_" + var_1] = var_2;
            var_3 = _func_1AE( "mp/killstreakTable.csv", var_0, 13 );
            game["dialog"]["allies_friendly_" + var_1 + "_inbound"] = "ss_" + var_3 + "_allyuse";
            game["dialog"]["allies_enemy_" + var_1 + "_inbound"] = "ss_" + var_3 + "_enemyuse";
            var_4 = _func_1AE( "mp/killstreakTable.csv", var_0, 14 );
            game["dialog"]["axis_friendly_" + var_1 + "_inbound"] = "ss_" + var_4 + "_allyuse";
            game["dialog"]["axis_enemy_" + var_1 + "_inbound"] = "ss_" + var_4 + "_enemyuse";
        }

        var_0++;
    }
}

_id_7977( var_0 )
{
    if ( common_scripts\utility::_id_562E( level._id_79C1 ) )
        var_1 = maps\mp\_utility::getotherteam( var_0 );
    else
        var_1 = var_0;

    return _id_0510::_id_46D9( var_1 );
}

_id_166E( var_0, var_1 )
{
    level thread _id_04C2::_id_8079( var_0, var_1 );
}

_id_A618( var_0, var_1, var_2, var_3, var_4 )
{
    level endon( "game_ended" );

    if ( isdefined( var_2 ) )
        level endon( var_2 );

    return _id_A619( var_0, var_1, var_3, var_4 );
}

_id_A619( var_0, var_1, var_2, var_3 )
{
    var_4 = "_" + var_0;
    var_5 = "_" + var_0;

    if ( game["attackers"] == "allies" )
    {
        var_4 = "attacker" + var_4;
        var_5 = "defender" + var_5;
    }
    else
    {
        var_5 = "attacker" + var_5;
        var_4 = "defender" + var_4;
    }

    if ( isdefined( var_1 ) )
    {
        if ( var_1 < 0 )
            return 0;

        maps\mp\gametypes\_hostmigration::_id_A6F5( var_1 );
    }

    if ( !isdefined( level._id_A5E6 ) )
    {
        level._id_A5E6 = [];
        level._id_A5E7 = "";
    }

    if ( common_scripts\utility::_id_562E( var_2 ) && level._id_A5E6.size )
        return 0;

    if ( !isdefined( var_3 ) )
    {
        level._id_A5E6[level._id_A5E6.size] = var_0;
        maps\mp\_utility::leaderdialogbothteams( var_4, "allies", var_5, "axis" );
    }
    else if ( var_3.team == "allies" )
        var_3 maps\mp\_utility::leaderdialogonplayer( var_4 );
    else
        var_3 maps\mp\_utility::leaderdialogonplayer( var_5 );

    return 1;
}

_id_A61D( var_0, var_1, var_2, var_3 )
{
    _id_A618( var_0, var_1, var_2, var_3 );
    level waittill( "vo_done_" + var_0 );
}

_id_A61A( var_0 )
{
    _id_A61D( var_0, 6.0 );
}

_id_A61C( var_0, var_1, var_2, var_3, var_4 )
{
    _id_A623( var_1 );
    _id_A61D( var_1, var_2, var_3, var_4 );
    level._id_A5E4 = var_0;
}

_id_A61B( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_3 ) )
        var_3 = 3;

    var_4 = var_3;

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    if ( !isdefined( level._id_A5E5 ) )
        level._id_A5E5 = [];

    if ( !isdefined( level._id_A5E5[var_0] ) )
        level._id_A5E5[var_0] = 1;

    var_5 = var_0 + level._id_A5E5[var_0];
    thread _id_A618( var_5, var_1, undefined, var_2 );
    level._id_A5E5[var_0]++;

    if ( level._id_A5E5[var_0] > var_4 )
        level._id_A5E5[var_0] = 1;
}

_id_A623( var_0 )
{
    game["dialog"]["offense_obj"] = game["dialog"]["attacker_" + var_0];
    game["dialog"]["defense_obj"] = game["dialog"]["defender_" + var_0];

    foreach ( var_2 in level.players )
    {
        if ( !isdefined( var_2.team ) )
            continue;

        if ( var_2.team == game["attackers"] )
        {
            var_2._id_5BA8 = game["dialog"]["offense_obj"];
            continue;
        }

        var_2._id_5BA8 = game["dialog"]["defense_obj"];
    }
}

_id_2EC2()
{
    wait( level._id_2E8F );
}

_id_A5F8()
{
    if ( self _meth_82D0() && !self _meth_82ED() )
        return;

    _id_2EC2();

    if ( self.team == game["attackers"] )
    {
        if ( !isdefined( self._id_5BA8 ) || self._id_5BA8 != game["dialog"]["offense_obj"] )
            maps\mp\_utility::leaderdialogonplayer( "offense_obj", "introboost" );
    }
    else if ( !isdefined( self._id_5BA8 ) || self._id_5BA8 != game["dialog"]["defense_obj"] )
        maps\mp\_utility::leaderdialogonplayer( "defense_obj", "introboost" );
}

_id_2EDC( var_0, var_1 )
{
    var_2 = _func_35D( var_1 );
    var_2 = var_2 + 0.5;
    maps\mp\gametypes\_hostmigration::_id_A6F5( var_2 );

    if ( isdefined( level._id_A5E6 ) && level._id_A5E6.size > 0 && ( level._id_A5E7 == "" || !issubstr( var_0, level._id_A5E7 ) ) )
    {
        foreach ( var_4 in level._id_A5E6 )
        {
            if ( issubstr( var_0, var_4 ) )
            {
                level._id_A5E7 = var_4;
                level._id_A5E6 = common_scripts\utility::_id_0F93( level._id_A5E6, var_4 );
                level notify( "vo_done_" + var_4 );
                break;
            }
        }
    }
}

_id_7FE0( var_0, var_1, var_2, var_3 )
{
    thread _id_7FC2( var_1, var_2, var_3 );

    if ( isdefined( level._id_7939 ) )
        thread [[ level._id_7939 ]]( var_0, var_1, var_2 );
    else
        thread _id_7FBF( var_0, var_1, var_2 );

    thread _id_7FA4( var_1, var_2 );
    thread _id_7FA3( var_1, var_2 );
}

_id_7FC2( var_0, var_1, var_2 )
{
    level endon( var_1 );
    var_3 = 0;
    var_4 = 0;
    var_5 = 0;
    var_6 = 0;
    var_7 = common_scripts\utility::_id_562E( var_2 );

    for (;;)
    {
        var_8 = maps\mp\gametypes\_gamelogic::_id_46E5();

        if ( var_3 == 0 && var_8 < 121000 && var_8 > 120000 )
        {
            thread _id_A618( "2min", 0.0, var_1 );

            if ( !var_7 )
                var_3 = 1;
            else
                wait 1;
        }

        if ( var_4 == 0 && var_8 < 61000 && var_8 > 60000 )
        {
            thread _id_A618( "1min", 0.0, var_1 );

            if ( !var_7 )
                var_4 = 1;
            else
                wait 1;
        }

        if ( var_5 == 0 && var_8 < 31000 && var_8 > 30000 )
        {
            thread _id_A618( "30sec", 0.0, var_1 );

            if ( !var_7 )
                var_5 = 1;
            else
                wait 1;
        }

        if ( var_6 == 0 && var_8 < 11000 && var_8 > 10000 )
        {
            thread _id_A618( "10sec", 0.0, var_1 );

            if ( !var_7 )
                var_6 = 1;
            else
                wait 1;
        }

        waitframe();
    }
}

_id_7FBF( var_0, var_1, var_2 )
{
    var_3 = var_1 + "_nag";
    var_4 = 1;

    if ( var_0 >= 225.0 )
    {
        var_5 = var_0 - 210.0;
        thread _id_A618( var_3 + var_4, var_5, var_2 );
        var_4++;
    }

    if ( var_0 >= 210.0 )
    {
        var_5 = var_0 - 180;
        thread _id_A618( var_3 + var_4, var_5, var_2 );
        var_4++;
    }

    if ( var_0 >= 180 )
    {
        var_5 = var_0 - 150.0;
        thread _id_A618( var_3 + var_4, var_5, var_2 );
        var_4++;
    }

    if ( var_0 >= 120 )
    {
        var_5 = var_0 - 90.0;
        thread _id_A618( var_3 + var_4, var_5, var_2 );
        var_4++;
    }

    if ( var_0 >= 90.0 )
    {
        var_5 = var_0 - 45.0;
        thread _id_A618( var_3 + var_4, var_5, var_2 );
    }
}

_id_7FA3( var_0, var_1 )
{
    level endon( var_1 );
    level endon( "game_ended" );
    level waittill( "start_overtime" );
    var_2 = 3;
    var_3 = var_0 + "_overtime";
    var_4 = 1;

    for (;;)
    {
        thread _id_A618( var_3 + var_4, 1.5 );
        var_4 = var_4 + 1;

        if ( var_4 > var_2 )
            var_4 = 1;

        maps\mp\gametypes\_hostmigration::_id_A6F5( 10 );
    }
}

_id_7FA4( var_0, var_1 )
{
    level endon( var_1 );
    level waittill( "game_ended", var_2 );

    if ( var_2 == game["attackers"] )
        var_3 = var_0 + "_success";
    else
        var_3 = var_0 + "_failure";

    var_4 = 0.5;
    thread _id_A618( var_3, var_4 );
}

hijackeventfunc()
{
    if ( self.team == game["attackers"] )
        thread _id_A618( "attacker_cpkg_enemysteal" );
    else
        thread _id_A618( "defender_cpkg_enemysteal" );
}
