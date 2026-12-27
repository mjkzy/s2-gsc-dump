// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( getdvar( "1673" ) == "mp_background" )
        return;

    _id_04D4::init();
    maps\mp\gametypes\_callbacksetup::setupcallbacks();
    _id_04D4::setupcallbacks();

    if ( _func_133() )
    {
        level._id_5300 = ::_id_5300;
        [[ level._id_5300 ]]();
        level thread maps\mp\_utility::_id_7C13();
    }
    else
    {
        maps\mp\_utility::registerroundswitchdvar( level.gametype, 0, 0, 9 );
        maps\mp\_utility::registertimelimitdvar( level.gametype, 0 );
        maps\mp\_utility::registerscorelimitdvar( level.gametype, 0 );
        maps\mp\_utility::registerroundlimitdvar( level.gametype, 1 );
        maps\mp\_utility::registerwinlimitdvar( level.gametype, 1 );
        maps\mp\_utility::registernumlivesdvar( level.gametype, 0 );
        maps\mp\_utility::registerhalftimedvar( level.gametype, 0 );
        level._id_6031 = 0;
        level._id_6035 = 0;
    }

    maps\mp\_utility::_id_873B( 1 );
    _id_0501::_id_5340();
    setdvar( "raid_allow_scorestreaks", 0 );
    level._id_579A = 1;
    level._id_5A6F = 0;
    level._id_79A1 = 0;
    level._id_2FAB = 0;
    level._id_2F8B = 1;
    level._id_80A8 = 1;
    level._id_79C2 = spawnstruct();
    level._id_79C2._id_09DE = 0;
    level._id_9565 = 1;
    level._id_2FA1 = 0;
    level._id_0A16 = 0;
    level._id_2E8F = 0.5;
    level._id_7DB3 = _id_0501::_id_4648( "raid_respawnType" );
    level.attackersrespawndelay = _id_0501::_id_4647( "raid_attackersRespawn" );
    level.defendersrespawndelay = _id_0501::_id_4647( "raid_defendersRespawn" );
    level._id_6BAF = ::_id_6BAF;
    level._id_6BA7 = ::_id_6BA7;
    level._id_62AD = ::_id_62AE;
    level._id_6B96 = ::_id_4665;
    level._id_6BB6 = ::_id_6BB6;
    level._id_6B7F = ::_id_6B80;
    level._id_6B7B = ::_id_6B7C;
    level._id_2EC3 = _id_0506::_id_A5F8;
    level._id_3FC7 = ::_id_79A5;
    level.gamemodehandledroppedweapon = ::raidmodehandledroppedweapon;
    level._id_3FD1 = _id_0502::_id_79EC;
    level._id_3FCE = _id_0502::_id_79EB;
    level._id_2EBB = _id_0506::_id_2EDC;
    level._id_469A = ::_id_469A;
    level._id_36C3 = ::_id_36C3;
    level._id_36C0 = ::_id_36C0;
    level.spectatorspawnedforintrovignettesfunc = _id_0505::spectatorspawnedforintrovignettes;
    level._id_21ED = ::_id_21ED;
    level thread _id_8A26();
    level thread _id_535B();
    setdvarifuninitialized( "trailer_disable_boundaries", 0 );
    setdvarifuninitialized( "trailer_disable_borders", 0 );
    _id_04FF::_id_5321();
    _id_04F4::_id_767F();
    _id_0506::_id_52BF();
    level._id_79E9 = [];
    _id_0502::_id_8671( "scr_raid_playerrespawndelay", 3 );
    game["dialog"]["defense_obj"] = "gbl_start";
    game["dialog"]["offense_obj"] = "gbl_start";
    setdvarifuninitialized( "raid_auto_advance", 0 );
}

_id_8A26()
{
    level endon( "game_ended" );
    level._id_4E06 = [];

    for (;;)
    {
        _id_0502::_id_A781();
        maps\mp\gametypes\_hostmigration::_id_A782();

        foreach ( var_2, var_1 in level._id_4E06 )
            setdvar( var_2, var_1 );
    }
}

_id_535B()
{
    level._id_9A6B = [ "0", "1", "2", "3", "4" ];
    level._id_201B = 0;
    level._id_2945 = 1;
    level._id_2946 = 0;

    if ( !common_scripts\utility::_id_562E( game["switchedsides"] ) )
    {
        foreach ( var_1 in level._id_985B )
        {
            game[var_1 + "_raids"]["time_split_1"] = 0;
            game[var_1 + "_raids"]["time_split_2"] = 0;
            game[var_1 + "_raids"]["time_split_3"] = 0;
            game[var_1 + "_raids"]["time_split_4"] = 0;
            game[var_1 + "OBJ"] = 0;
        }

        game["raids_time_limit_objective_1"] = 0;
        game["raids_time_limit_objective_2"] = 0;
        game["raids_time_limit_objective_3"] = 0;
        game["raids_time_limit_objective_4"] = 0;
    }
    else
    {
        for (;;)
        {
            if ( isdefined( level.starttime ) && gettime() > level.starttime + 1000 )
            {
                var_1 = game["defenders"];
                var_3 = var_1 + "_raids";
                _func_226( &"set_prev_round_objective_times", 4, game[var_3]["time_split_1"], game[var_3]["time_split_2"], game[var_3]["time_split_3"], game[var_3]["time_split_4"] );
                var_4 = var_1 + "GameModeData";
                var_5 = game[var_3]["time_split_1"];
                var_6 = var_5 + game[var_3]["time_split_2"];
                var_7 = var_6 + game[var_3]["time_split_3"];
                var_8 = var_7 + game[var_3]["time_split_4"];

                if ( !isdefined( game["clientMatchDataDef"] ) )
                {
                    game["clientMatchDataDef"] = "mp/ddl/clientmatchdata.ddl";
                    _func_12D( game["clientMatchDataDef"] );
                }

                _func_12B( var_1 + "OBJ", game[var_1 + "OBJ"] );
                _func_12B( var_4, 0, var_5 );
                _func_12B( var_4, 1, var_6 );
                _func_12B( var_4, 2, var_7 );
                _func_12B( var_4, 3, var_8 );
                break;
            }

            waitframe();
        }
    }
}

_id_4665()
{
    if ( level._id_7DB3 == 1 )
    {
        if ( self.team == game["defenders"] )
            return level.defendersrespawndelay;
        else
            return level.attackersrespawndelay;
    }
    else
        return 0;
}

_id_6B80( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = maps\mp\gametypes\_rank::getscoreinfovalue( var_0 );

    if ( isdefined( var_5 ) && var_5 > 0 && !getdvarint( "raid_allow_scorestreaks", 0 ) )
        var_1 _id_051E::_id_300F( var_0, var_5 );

    return var_5;
}

_id_6B7C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = self;

    if ( maps\mp\gametypes\_damage::_id_118E( var_1, var_4 ) )
        return;

    if ( !isplayer( var_1 ) )
        return;

    if ( var_1 == var_10 )
        return;

    if ( maps\mp\gametypes\_damage::_id_56FA( var_10, var_1 ) )
        return;

    if ( common_scripts\utility::_id_562E( var_10._id_581C ) )
    {
        var_1 thread _id_047A::_id_2C80( var_10, var_9, var_4 );
        var_1 thread maps\mp\gametypes\_missions::_id_80BB( var_4, var_3 );
    }

    foreach ( var_12 in level._id_695E )
        [[ var_12 ]]( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
}

_id_6BB6()
{
    if ( _id_04FF::_id_79B0() )
        return;

    if ( level._id_79AE._id_08DB.size )
    {
        var_0 = level._id_79AE._id_08DB[0];

        if ( level._id_0A16 )
        {
            _func_18C( "Auto Advance Objective" );
            level._id_99F5 = 1;
            wait 1;
            level thread _id_2CC5( 1 );
            _id_04FF::_id_6935( var_0._id_695A );
            return;
        }

        if ( isdefined( var_0._id_6BB6 ) )
        {
            var_0 [[ var_0._id_6BB6 ]]();
            return;
        }
    }

    if ( maps\mp\_utility::_id_5CBA( "raid_victory" ) )
        return;

    _id_0502::raidobjectivefailure();
}

_id_2CC5( var_0 )
{
    wait( var_0 );
    level._id_99F5 = 0;
}

_id_469A()
{
    if ( !isdefined( level._id_541E ) )
    {
        level._id_541E = [];
        var_0 = getentarray( "mp_global_intermission", "classname" );

        foreach ( var_2 in var_0 )
        {
            if ( isdefined( var_2._id_0165 ) )
            {
                var_3 = int( var_2._id_0165 );
                var_4 = var_2._id_8260;

                if ( !isdefined( var_4 ) )
                    var_4 = "attackers";

                if ( !isdefined( level._id_541E[var_3] ) )
                    level._id_541E[var_3] = [];

                if ( !isdefined( level._id_541E[var_3][var_4] ) )
                    level._id_541E[var_3][var_4] = [];

                level._id_541E[var_3][var_4] = var_2;
            }
        }
    }

    var_6 = _func_033( "ui_war_active_sector" );

    if ( isdefined( level._id_541E[var_6] ) )
    {
        var_7 = level._id_541E[var_6];
        var_8 = self.pers["team"];

        if ( isdefined( var_7["defenders"] ) && isdefined( var_8 ) && var_8 == game["defenders"] )
        {
            return var_7["defenders"];
            return;
        }

        return var_7["attackers"];
        return;
    }
    else
    {
        var_0 = getentarray( "mp_global_intermission", "classname" );
        return var_0[0];
    }
}

_id_5300()
{
    maps\mp\_utility::_id_8653();
    _func_035( "scr_raid_roundswitch", 0 );
    maps\mp\_utility::registerroundswitchdvar( "raid", 0, 0, 9 );
    _func_035( "scr_raid_roundlimit", 1 );
    maps\mp\_utility::registerroundlimitdvar( "raid", 1 );
    _func_035( "scr_raid_winlimit", 1 );
    maps\mp\_utility::registerwinlimitdvar( "raid", 1 );
    _func_035( "scr_raid_halftime", 0 );
    maps\mp\_utility::registerhalftimedvar( "raid", 0 );
}

_id_6BAF()
{
    _func_157( "auto_change" );
    _id_0502::_id_8671( "scr_raid_timelimit", 0 );
    _func_032( "ui_war_attacker_team", maps\mp\_utility::_id_46D4( game["attackers"] ) );

    if ( !isdefined( game["switchedsides"] ) )
        game["switchedsides"] = 0;

    if ( game["switchedsides"] )
    {
        var_0 = game["attackers"];
        var_1 = game["defenders"];
        game["attackers"] = var_1;
        game["defenders"] = var_0;
        level._id_79C1 = 1;
        _func_032( "ui_war_attacker_sector1_completion_time", 0 );
        _func_032( "ui_war_attacker_sector2_completion_time", 0 );
        _func_032( "ui_war_attacker_sector3_completion_time", 0 );
        _func_032( "ui_war_attacker_sector4_completion_time", 0 );
        _func_032( "ui_current_round", 2 );
    }

    _id_050D::_id_10E4();
    var_2 = _id_050D::_id_46A0( game["attackers"] );
    maps\mp\_utility::levelflaginit( "raid_victory", 0 );
    _id_04F9::_id_52C6();
    _id_04F8::_id_52B4();
    _id_04F7::_id_533C();
    _id_0504::_id_5341();
    thread _id_0500::_id_533F();
    _id_04F4::init();
    _id_0505::init();
    _id_5352();
    _id_0502::_id_2549();

    if ( isdefined( level._id_75EE ) )
        level._id_7F16 = level._id_75EE;

    _id_0503::_id_5282();
    var_3[0] = level.gametype;
    _id_04D1::main( var_3 );
    level._id_46D9 = _id_0506::_id_7977;

    if ( getdvarint( "raid_auto_advance", 0 ) )
        level._id_0A16 = 1;

    level thread onplayerconnect();
    level thread _id_6B79();
    level thread onplayerspawned();
    level thread _id_79DE();
}

_id_5352()
{
    var_0 = getentarray( "raidSpawnProtectionTrigger", "targetname" );
    common_scripts\utility::_id_0FB2( var_0, ::_id_79D1 );
}

_id_79D1()
{
    self endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "player_spawned", var_0 );

        if ( var_0 istouching( self ) )
            var_0 thread _id_73BE( self );
    }
}

_id_73BE( var_0 )
{
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "removed_spawn_protection" );
    level endon( "game_ended" );

    while ( self istouching( var_0 ) )
        waitframe();

    self._id_4B97 = undefined;
    self notify( "removed_spawn_protection" );
}

_id_79DE()
{
    maps\mp\_utility::gameflagwait( "prematch_done" );

    if ( _id_6976() )
        return;

    var_0 = maps\mp\gametypes\_hud_util::_id_282B( "hudbig", 1.0 );
    var_0 maps\mp\gametypes\_hud_util::setpoint( "LEFTBOTTOM", undefined, 125, -30 );
    var_0.color = ( 1, 1, 1 );
    var_0.archived = 0;
    var_0 _meth_80C3( 0.0 );
}

_id_6976()
{
    var_0 = 1;
    return var_0;
}

_id_09DB( var_0 )
{
    if ( !_id_6976() )
        return;

    var_1 = "scr_raid_timelimit";
    var_2 = getdvarfloat( var_1, 0 );
    _id_0502::_id_8671( var_1, var_2 + var_0 );
    maps\mp\_utility::updatewatcheddvar( var_1 );
}

_id_6BA7()
{
    if ( isplayer( self ) )
    {
        thread _id_9093( 3 );
        thread _id_9026( 3 );
        self._id_08D0 = undefined;
    }

    thread _id_6AB8();
}

_id_62AE( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = _func_0AD( var_3 );

    if ( isplayer( var_0 ) )
    {
        if ( var_4 == "MOD_TRIGGER_HURT" )
            return var_3;

        if ( common_scripts\utility::_id_562E( self._id_4B97 ) )
        {
            var_10 = 1;
            var_11 = _id_0502::_id_799F();

            if ( var_11 && var_4 != "MOD_EXPLOSIVE" && isplayer( var_2 ) && isdefined( var_6 ) )
            {
                _func_18C( "Spawn-Protected player hit with bullet damage at (" + var_0.origin[0] + "," + var_0.origin[1] + "," + var_0.origin[2] + ")" );
                _func_18B( "Spawn-Protected player hit with bullet damage at (" + var_0.origin[0] + "," + var_0.origin[1] + "," + var_0.origin[2] + ")" );
                level thread maps\mp\_utility::_id_33D8( var_2.origin + ( 0, 0, 60 ), var_6, 60, ( 1, 0, 0 ) );
            }
        }

        var_12 = isdefined( var_0 _meth_85E3() );

        if ( var_12 )
        {
            if ( isplayer( var_2 ) && maps\mp\_utility::isbulletdamage( var_4 ) && ( _id_581B( var_0 ) || var_10 < 100 ) )
            {
                var_13 = maps\mp\_utility::_id_3B8E( var_0, var_2, 100 );
                var_14 = isdefined( var_2 _meth_85E3() );
                var_15 = maps\mp\_utility::_id_570A( var_5, var_8, var_4, var_2 );
                var_16 = _id_4B93( var_2 );

                if ( var_13 && !var_14 && ( !var_15 || _id_581B( var_0 ) ) && !var_16 )
                    var_10 = var_10 * 0.5;
            }

            if ( isdefined( var_5 ) && var_5 == "bomb_site_mp" && _id_581F( var_0 ) )
                var_10 = 0;
        }

        if ( maps\mp\gametypes\_damage::_id_118E( var_2, var_5 ) )
            var_10 = 0;

        if ( isdefined( var_2 ) && common_scripts\utility::_id_562E( var_2._id_A3EF ) )
        {
            if ( var_0.health == 1 )
                var_10 = 0;
            else
                var_10 = 1;
        }

        if ( isdefined( var_0.raidmaniac ) && var_0.raidmaniac )
            var_10 = var_10 * 0.4;

        if ( isdefined( var_0.raidcombatbuff ) && var_0.raidcombatbuff )
            var_10 = var_10 * 0.5;
    }

    var_3 = int( var_10 );
    return var_3;
}

_id_581F( var_0 )
{
    var_1 = var_0 _meth_85E3();

    if ( isdefined( var_1 ) )
    {
        var_2 = var_1 _meth_83F2();
        return isdefined( var_2 ) && isdefined( var_2._id_003B ) && var_2._id_003B == "script_vehicle";
    }

    return 0;
}

_id_581B( var_0 )
{
    var_1 = var_0 _meth_85E3();

    if ( isdefined( var_1 ) && isdefined( var_1._id_0165 ) && var_1._id_0165 == "armored_mg" )
        return 1;

    return 0;
}

_id_4B93( var_0 )
{
    var_1 = var_0 getcurrentweapon();

    if ( !isdefined( var_1 ) )
        return 0;

    var_2 = weaponclass( var_1 );

    if ( isdefined( var_2 ) && var_2 == "spread" )
        return 1;

    return 0;
}

_id_9093( var_0 )
{
    self endon( "disconnect" );
    self endon( "removed_spawn_protection" );
    self._id_4B97 = 1;
    common_scripts\utility::_id_A70D( var_0, self, "death", self, "disable_spawn_protection" );
    self._id_4B97 = undefined;
    self notify( "removed_spawn_protection" );
}

_id_9026( var_0 )
{
    self endon( "disconnect" );
    self notify( "spawnAllowClassSelection" );
    self endon( "spawnAllowClassSelection" );
    self._id_0C1F = 1;
    common_scripts\utility::waittill_notify_or_timeout( "death", var_0 );
    self._id_0C1F = undefined;
}

onplayerconnect()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "connected", var_0 );
        level thread _id_2820( var_0 );
        var_0._id_7682 = ::_id_743C;
        var_0 thread onplayerspawned();
    }
}

_id_6B79()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "joined_team", var_0 );

        if ( var_0.team == "spectator" )
            continue;

        var_0 _id_0502::_id_7416();
    }
}

onplayerspawned()
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "spawned_player" );
        self._id_5DA9 = undefined;
        self._id_5DAA = undefined;
        self._id_3E24 = 0;
        self._id_3E19 = 0;
        self._id_2011 = 0;
        self._id_2012 = undefined;
    }
}

_id_743C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( isdefined( var_2 ) && var_2 _meth_8347() )
    {
        var_11 = var_2 _meth_85E3();

        if ( isdefined( var_11 ) && common_scripts\utility::_id_562E( var_11._id_5DBC ) )
        {
            var_2._id_5DA9 = var_11;
            var_2._id_5DAA = "tag_yaw";
            return;
        }
    }
    else if ( common_scripts\utility::_id_562E( var_2._id_2011 ) )
        thread _id_2011();
    else
    {
        var_12 = var_2 _meth_8551();

        if ( isdefined( var_12 ) && common_scripts\utility::_id_562E( var_12._id_4881 ) )
            var_2._id_3E24 = 1;
    }
}

_id_2011()
{
    self endon( "disconnect" );
    self._id_3E24 = 1;
    self._id_3E19 = 1;

    if ( isdefined( self._id_2012 ) )
        playfx( common_scripts\utility::_id_44F5( self._id_2012 ), self.origin );

    wait 0.1;
    _func_175( self.origin + ( 0, 0, 5 ), 200, 50, 3.0 );
}

_id_6AB8()
{
    self endon( "death" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    self waittill( "applyLoadout" );

    if ( _func_1EF( self ) )
        self._id_1444 = 0;

    if ( isdefined( self._id_3FC6 ) && self._id_3FC6 )
        _id_051E::_id_2400();

    if ( 0 )
        self._id_0079 = 5;

    level notify( "raidRoleSet", self );
    waittillframeend;
    self._id_3FC6 = 0;
}

_id_2820( var_0 )
{
    var_0._id_3FC6 = 1;
    var_0._id_79A2 = 0;
    var_0._id_259A = 0;
    var_0._id_2E36 = 0;
    var_0._id_38D3 = 1;

    if ( !isdefined( var_0 maps\mp\_utility::getpersstat( "raidKillz" ) ) )
        var_0 maps\mp\_utility::initpersstat( "raidKillz" );

    if ( !isdefined( var_0 maps\mp\_utility::getpersstat( "constructs" ) ) )
        var_0 maps\mp\_utility::initpersstat( "constructs" );

    if ( !isdefined( var_0 maps\mp\_utility::getpersstat( "destructs" ) ) )
        var_0 maps\mp\_utility::initpersstat( "destructs" );

    if ( game["switchedsides"] )
    {
        var_0._id_79A2 = var_0 maps\mp\_utility::getpersstat( "raidKillz" );
        var_0 _meth_82FF( "ui_onevone_class_1", var_0._id_79A2 );
        var_0 _meth_82FF( "ui_onevone_class_2", var_0 maps\mp\_utility::getpersstat( "defends" ) );
        var_0._id_259A = var_0 maps\mp\_utility::getpersstat( "constructs" );
        var_0 _meth_82FF( "ui_onevone_class_3", var_0._id_259A );
        var_0._id_2E36 = var_0 maps\mp\_utility::getpersstat( "destructs" );
        var_0 _meth_82FF( "ui_onevone_class_4", var_0._id_2E36 );
    }
}

_id_36C3( var_0, var_1, var_2, var_3 )
{
    foreach ( var_5 in level.players )
    {
        if ( isdefined( var_5._id_2583 ) || var_5.pers["team"] == "spectator" && !var_5 _meth_8436() )
            continue;

        var_5 _meth_82FF( "ui_round_end", 2 );
    }

    maps\mp\gametypes\_gamelogic::_id_7F19( level._id_7F16, 0 );

    if ( !game["switchedsides"] )
        wait 0.2;
}

_id_36C0()
{
    foreach ( var_1 in level.players )
        _func_3A3( var_1 );

    foreach ( var_1 in level.players )
    {
        var_1._id_1E24 = var_1.pers["team"];
        var_1.cacheloss = var_1.pers["recordedLoss"];
        var_1.cachejip = var_1.pers["jip_game_one"];
    }

    _func_3A4();

    foreach ( var_1 in level.players )
    {
        var_1.pers["team"] = var_1._id_1E24;
        var_1.pers["recordedLoss"] = var_1.cacheloss;
        var_1.pers["jip_game_one"] = var_1.cachejip;
    }

    game["gamestarted"] = undefined;
    game["clientMatchDataDef"] = undefined;

    foreach ( var_1 in level.players )
        var_1.pers["secondHalfInitialConnect"] = 1;
}

_id_21ED()
{
    var_0 = 3;

    if ( !game["switchedsides"] )
        return;

    var_1 = maps\mp\gametypes\_gamelogic::_id_46E5();

    if ( var_1 > 0 )
    {
        var_2 = var_1 <= var_0 * 60 * 1000;
        _func_247( var_2 );
    }
}

_id_79A5( var_0 )
{
    if ( !_id_79A6() )
        return 0;

    if ( common_scripts\utility::_id_0F79( level._id_79E9, var_0 ) )
        return 0;

    return 1;
}

isweaponnearinteractable( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = var_1[2] + var_2;

    if ( var_0[2] > var_5 )
        return 0;

    var_6 = var_1[2] - var_3;

    if ( var_0[2] < var_6 )
        return 0;

    if ( _func_211( var_0, var_1 ) < var_4 )
        return 1;

    return 0;
}

_id_79A6()
{
    foreach ( var_1 in level._id_79BF )
    {
        if ( !isdefined( var_1 ) )
            continue;

        if ( isdefined( var_1.repairactive ) && var_1.repairactive == 0 )
            continue;

        if ( isweaponnearinteractable( self.origin, var_1.origin, 30, 90, 30625 ) )
            return 0;
    }

    foreach ( var_4 in level._id_79C2._id_9F96 )
    {
        if ( !isdefined( var_4 ) )
            continue;

        if ( isweaponnearinteractable( self.origin, var_4.origin, 30, 90, 19600 ) )
            return 0;
    }

    foreach ( var_7 in level._id_79EE )
    {
        if ( !isdefined( var_7 ) )
            continue;

        if ( isweaponnearinteractable( self.origin, var_7.origin, 30, 90, 65536 ) )
            return 0;
    }

    foreach ( var_10 in level._id_79ED )
    {
        if ( !isdefined( var_10 ) )
            continue;

        if ( isweaponnearinteractable( self.origin, var_10.origin, 30, 90, 65536 ) )
            return 0;
    }

    foreach ( var_13 in level._id_7929 )
    {
        if ( !isdefined( var_13 ) )
            continue;

        if ( isweaponnearinteractable( self.origin, var_13.origin, 30, 90, 262144 ) )
            return 0;
    }

    foreach ( var_16 in level._id_79BE )
    {
        if ( !isdefined( var_16 ) )
            continue;

        if ( isweaponnearinteractable( self.origin, var_16.origin, 30, 90, 262144 ) )
            return 0;
    }

    foreach ( var_19 in level.raidhostageobjectivetrigger )
    {
        if ( !isdefined( var_19 ) )
            continue;

        if ( _func_21B( self.origin, var_19 ) )
            return 0;
    }

    return 1;
}

raidmodehandledroppedweapon( var_0 )
{
    var_0 endon( "death" );
    wait 2;

    if ( isdefined( var_0 ) && !var_0 _id_79A6() )
        var_0 delete();
}
