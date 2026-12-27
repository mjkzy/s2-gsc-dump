// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_7978()
{
    var_0 = maps\mp\_utility::gettimepassed();

    if ( var_0 < 0 )
        var_0 = 0;

    return var_0;
}

_id_797A()
{
    var_0 = game["switchedsides"] == 0;
    var_1 = level._id_3B5C;

    if ( game["switchedsides"] )
        var_1 = maps\mp\_utility::getotherteam( var_1 );

    return var_1;
}

_id_7F9A()
{
    level._id_79AE._id_6CCF = [];
    level._id_6BB6 = common_scripts\utility::_id_A60A;
    maps\mp\_utility::levelflagset( "raid_victory" );
    _id_79D2();
    wait 0.5;
    var_0 = game["attackers"];

    if ( _func_033( "ui_war_attacker_flipped" ) == 1 )
        var_0 = game["defenders"];

    level._id_3B5C = var_0;
    level thread maps\mp\gametypes\_gamelogic::_id_36B9( level._id_3B5C, game["end_reason"]["objective_completed"] );
}

_id_86DE( var_0, var_1 )
{
    level._id_2945 = var_1;
    level._id_2946 = gettime();
    level.currentobjectiveaddedtime = 0;
    level.currentobjectiveoriginaltimelimit = var_0;
    level.currentobjectiveovertimetime = 0;
    _func_032( "ui_war_objective_starttime", level._id_2946 );
    _func_032( "ui_war_active_sector", var_1 - 1 );

    if ( !maps\mp\gametypes\raid::_id_6976() )
        return;

    var_2 = "scr_raid_timelimit";
    var_3 = _id_0501::_id_4648( "raid_stopWatch" );

    if ( var_3 && isdefined( var_1 ) && var_1 > 0 && var_1 < 5 && game["switchedsides"] )
    {
        var_4 = "time_split_" + level._id_9A6B[var_1];
        var_5 = game[game["defenders"] + "_raids"][var_4];

        if ( var_5 == 0 )
            _id_7F9A();

        var_5 = var_5 + level._id_201B;
        var_6 = maps\mp\_utility::getminutespassed();
        var_7 = var_5 / 60000;
        var_8 = var_6 + var_7;
        _id_8671( var_2, var_8 + 0.016949153 );
    }
    else
    {
        var_6 = maps\mp\_utility::getminutespassed();
        var_8 = var_6 + var_0;
        _id_8671( var_2, var_8 + 0.016949153 );
        var_9 = "raids_time_limit_objective_" + level._id_9A6B[var_1];
        var_10 = var_0 * 60 * 1000;
        game[var_9] = int( var_10 );
    }

    maps\mp\_utility::updatewatcheddvar( var_2 );
}

addtoobjectivetimelimit( var_0, var_1 )
{
    if ( !maps\mp\gametypes\raid::_id_6976() )
        return;

    var_2 = "scr_raid_timelimit";
    level.currentobjectiveaddedtime = level.currentobjectiveaddedtime + var_0;
    level.currentobjectiveovertimetime = level.currentobjectiveovertimetime + _id_04FF::_id_79B8();
    var_3 = level.currentobjectiveovertimetime / 60000;
    var_4 = ( gettime() - level._id_2946 ) / 60000;
    var_5 = level.currentobjectiveaddedtime / 60;
    var_6 = ( gettime() - level.starttime - level.discardtime ) / 60000;
    var_7 = var_6 + var_5 + level.currentobjectiveoriginaltimelimit + var_3 - var_4;
    _id_8671( var_2, var_7 + 0.016949153 );
    var_8 = "raids_time_limit_objective_" + level._id_9A6B[var_1];
    var_9 = level.currentobjectiveoriginaltimelimit * 60 * 1000 + level.currentobjectiveaddedtime * 1000;
    game[var_8] = game[var_8] + int( var_9 );
    maps\mp\_utility::updatewatcheddvar( var_2 );
    level thread _id_04F3::raidmusiccountdownrestart();
}

_id_8671( var_0, var_1 )
{
    setdvar( var_0, var_1 );
    level._id_4E06[var_0] = var_1;
}

_id_A781()
{
    level endon( "host_migration_begin" );

    if ( isdefined( level.hostmigrationtimer ) )
        return;

    level waittill( "forever" );
}

_id_7B35( var_0 )
{
    if ( !isdefined( game["clientMatchDataDef"] ) )
    {
        game["clientMatchDataDef"] = "mp/ddl/clientmatchdata.ddl";
        _func_12D( game["clientMatchDataDef"] );
    }

    if ( !isdefined( var_0 ) )
        var_0 = 1;

    if ( level._id_2945 < 0 || level._id_2945 > 4 )
        return;

    var_1 = _id_7978();
    var_2 = gettime() - level._id_2946;
    var_3 = "time_split_" + level._id_9A6B[level._id_2945];
    var_4 = game["attackers"] + "GameModeData";
    var_5 = "ui_war_attacker_sector" + level._id_9A6B[level._id_2945] + "_completion_time";
    var_6 = "raids_time_limit_objective_" + level._id_9A6B[level._id_2945];
    var_7 = _id_0501::_id_4648( "raid_stopWatch" );
    setmatchdata( var_4, level._id_2945 - 1, var_1 );
    _func_12B( var_4, level._id_2945 - 1, var_1 );

    if ( var_0 )
    {
        setmatchdata( game["attackers"] + "OBJ", level._id_2945 );
        _func_12B( game["attackers"] + "OBJ", level._id_2945 );
        game[game["attackers"] + "OBJ"] = level._id_2945;
    }

    if ( var_7 && game["switchedsides"] )
    {
        var_8 = game[game["defenders"] + "_raids"][var_3];
        var_8 = var_8 + level._id_201B;
        level._id_201B = var_8 - var_2;

        if ( var_2 > var_8 )
        {
            var_2 = var_8;
            level._id_201B = 0;
        }
    }
    else if ( var_2 > game[var_6] )
        var_2 = game[var_6];

    game[game["attackers"] + "_raids"][var_3] = var_2;
    _func_032( var_5, var_2 );
    _id_6936();
}

raidobjectivefailure( var_0 )
{
    _id_79D2();
    _id_7B35( 0 );
    var_1 = game["defenders"];

    if ( _func_033( "ui_war_attacker_flipped" ) == 1 )
        var_1 = game["attackers"];

    var_2 = "time_limit_reached";

    if ( common_scripts\utility::_id_562E( var_0 ) )
        var_2 = "objective_completed";

    level._id_3B5C = var_1;
    level thread maps\mp\gametypes\_gamelogic::_id_36B9( level._id_3B5C, game["end_reason"][var_2] );
}

raidawardflagraiserkillevent( var_0 )
{
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_flag_raiser_kill", var_0 );
}

_id_7922( var_0 )
{
    if ( !isplayer( var_0 ) )
        return;

    if ( level._id_79AE._id_08DB.size > 0 )
    {
        var_1 = level._id_79AE._id_08DB[0]._id_695A;
        var_2 = level._id_79C2._id_693B[var_1]._id_6984;

        if ( isdefined( var_2 ) && !var_2 _meth_858B( var_0.origin ) )
            return;
    }

    var_0._id_259A++;
    var_0 maps\mp\_utility::setpersstat( "constructs", var_0._id_259A );
    var_0 maps\mp\_utility::incplayerstat( "raids_construct", 1 );
    var_0 _meth_82FF( "ui_onevone_class_3", var_0._id_259A );
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_construct", var_0 );
}

_id_7923( var_0 )
{
    if ( level._id_79AE._id_08DB.size > 0 )
    {
        var_1 = level._id_79AE._id_08DB[0]._id_695A;
        var_2 = level._id_79C2._id_693B[var_1]._id_6984;

        if ( isdefined( var_2 ) && !var_2 _meth_858B( var_0.origin ) )
            return;
    }

    var_0._id_2E36++;
    var_0 maps\mp\_utility::setpersstat( "destructs", var_0._id_2E36 );
    var_0 maps\mp\_utility::incplayerstat( "raids_destruct", 1 );
    var_0 _meth_82FF( "ui_onevone_class_4", var_0._id_2E36 );
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_destruct", var_0 );
}

raidawarddestructionpropevent( var_0 )
{
    var_0._id_2E36++;
    var_0 maps\mp\_utility::setpersstat( "destructs", var_0._id_2E36 );
    var_0 maps\mp\_utility::incplayerstat( "raids_destruct", 1 );
    var_0 _meth_82FF( "ui_onevone_class_4", var_0._id_2E36 );
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_destruct_equipment", var_0 );
    level thread maps\mp\_utility::teamplayercardsplash( "raids_subobjective_destroyed", var_0 );
}

_id_7921( var_0 )
{
    var_0 maps\mp\_utility::incplayerstat( "raids_build_objective", 1 );
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_build_objective", var_0 );
}

_id_7925( var_0 )
{
    var_0 maps\mp\_utility::incplayerstat( "raids_progress", 1 );
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_progress", var_0 );
    var_0 thread maps\mp\gametypes\_hud_message::_id_9102( _id_45CC( var_0.team ) );
}

raidawardsecuringobjectiveevent( var_0 )
{
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_secure", var_0 );
}

raidawardtankescortevent( var_0 )
{
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_tank_escort", var_0 );
}

raidawardtankescortcheckpointevent( var_0 )
{
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_tank_escort_checkpoint", var_0 );
}

_id_7924( var_0 )
{
    var_0 maps\mp\_utility::incplayerstat( "raids_escort", 1 );
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_escort", var_0 );
}

_id_7926( var_0 )
{
    var_0 maps\mp\_utility::incplayerstat( "raids_retreat", 1 );
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_retreat", var_0 );
}

raidawardhostagedoorbreachevent( var_0 )
{
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_hostage_door_breach", var_0 );
}

raidawardhostagereleasedevent( var_0 )
{
    var_0 maps\mp\_utility::incplayerstat( "raids_hostage_release", 1 );
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_hostage_release", var_0 );
}

raidawardbuildxpevent()
{
    self notify( "buildXPEvent" );
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "buildXPEvent" );
    var_0 = 0;

    while ( common_scripts\utility::_id_562E( self._id_581C ) )
    {
        wait 0.1;
        var_0++;

        if ( var_0 >= 10 )
        {
            var_0 = 0;
            level thread maps\mp\gametypes\_rank::_id_1457( "raids_building", self );
        }
    }
}

_id_56D3()
{
    return isdefined( self.spawnflags ) && self.spawnflags & 1 && self.classname == "script_brushmodel";
}

_id_06A9()
{
    if ( common_scripts\utility::_id_562E( self._id_799B ) )
        return;

    self._id_799B = 1;
    self._id_7999 = self _meth_85A0();
    self._id_799A = _id_56D3();
    self._id_799C = self._id_003B == "misc_turret";

    if ( isdefined( self._id_8247 ) && self._id_8247 == "onlyManualDisconnect" )
        self._id_799A = 0;

    self._id_7998 = self._id_003B == "script_brushmodel";
    self._id_799D = self._id_003B == "script_model";
    self._id_799E = self._id_003B == "trigger_use_touch" || self._id_799C;
}

_id_7997()
{
    _id_06A9();
    _id_793D( "drop" );
    self _meth_805C();

    if ( self._id_7998 )
    {
        if ( self._id_799A )
        {
            if ( isdefined( self._id_8260 ) && self._id_8260 == "start_disconnected" )
                self _meth_805F();
            else
                self _meth_8060();
        }

        self _meth_82C2();
    }

    if ( self._id_799D )
        self _meth_80B1();

    if ( self._id_799C )
        thread _id_06AA();
    else if ( self._id_799E )
        common_scripts\utility::_id_9D9F();
}

_id_06AA()
{
    self endon( "death" );
    var_0 = self _meth_80E2();

    if ( isdefined( var_0 ) )
    {
        var_0 _meth_85E9();
        waitframe();
    }

    if ( self._id_799E )
        common_scripts\utility::_id_9D9F();
}

_id_79C6()
{
    _id_06A9();
    self _meth_805B();

    if ( self._id_7998 )
    {
        self _meth_82C1();

        if ( self._id_799A )
        {
            if ( isdefined( self._id_8260 ) && self._id_8260 == "start_disconnected" )
                self _meth_8060();
            else
                self _meth_805F();
        }
    }

    if ( self._id_799D )
        self _meth_80B0( self._id_7999 );

    if ( self._id_799E )
        common_scripts\utility::_id_9DA3();

    _id_793D();
}

_id_7D5C( var_0 )
{
    var_0._id_93FD = 0;
    var_0._id_A86E = 1;
    var_0._id_006A = 0;
}

_id_6936()
{
    level thread _id_04F3::raidmusicobjectivecomplete();

    foreach ( var_1 in level.players )
    {
        if ( var_1.team == game["attackers"] )
        {
            _id_7925( var_1 );
            continue;
        }

        if ( var_1.team == game["defenders"] )
            var_1 thread maps\mp\gametypes\_hud_message::_id_9102( _id_45CF( var_1.team ) );
    }

    level thread _id_940C( 5 );
}

_id_45CF( var_0 )
{
    if ( _id_7979( var_0 ) == "allies" )
        return "raids_objective_lost_allies";
    else
        return "raids_objective_lost_axis";
}

_id_45CC( var_0 )
{
    if ( _id_7979( var_0 ) == "allies" )
        return "raids_progress_allies";
    else
        return "raids_progress_axis";
}

_id_940C( var_0 )
{
    level._id_2FA1 = 1;
    wait( var_0 );
    level._id_2FA1 = 0;
}

_id_A754()
{
    for (;;)
    {
        if ( isdefined( level.players ) )
        {
            foreach ( var_1 in level.players )
            {
                if ( isdefined( var_1.team ) && ( var_1.team == "allies" || var_1.team == "axis" ) )
                    return;
            }
        }

        waitframe();
    }
}

_id_2D1D()
{
    self endon( "death" );
    level waittill( "game_ended" );
    self delete();
}

_id_8C23( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 1;

    self _meth_805C();

    foreach ( var_3 in level.players )
    {
        var_4 = var_3.sessionstate == "spectator";

        if ( var_3.team == var_0 && !var_4 )
            self _meth_8005( var_3 );

        if ( var_1 && ( var_3.team == "spectator" || var_4 ) && var_0 == "allies" )
            self _meth_8005( var_3 );
    }
}

_id_8C21( var_0, var_1 )
{
    thread animscripts\notetracks_common::_id_8C21( var_0, var_1 );
    thread _id_8C22( var_0 );
}

_id_8C20()
{
    self notify( "clear" );
    self _meth_805B();
    _id_8C1F();
}

_id_2FA6()
{
    self endon( "death" );
    self endon( "enableUseForAllPlayers" );
    self notify( "disableUseForAllPlayers" );
    self endon( "disableUseForAllPlayers" );

    for (;;)
    {
        if ( !isdefined( self ) )
            return;

        foreach ( var_1 in level.players )
            self disableplayeruse( var_1 );

        level waittill( "connected" );
    }
}

_id_3669()
{
    self endon( "death" );
    self endon( "disableUseForAllPlayers" );
    self notify( "enableUseForAllPlayers" );
    self endon( "enableUseForAllPlayers" );

    for (;;)
    {
        if ( !isdefined( self ) )
            return;

        foreach ( var_1 in level.players )
            self enableplayeruse( var_1 );

        level waittill( "connected" );
    }
}

_id_7979( var_0 )
{
    if ( var_0 == "attackers" || var_0 == "defenders" )
        var_1 = game[var_0];
    else
        var_1 = var_0;

    if ( game["switchedsides"] )
        return maps\mp\_utility::getotherteam( var_1 );

    return var_1;
}

_id_4679( var_0 )
{
    var_1 = [];

    if ( !isdefined( var_0._id_8260 ) )
        return var_1;

    var_2 = [];
    var_2 = strtok( var_0._id_8260, " " );
    var_3 = 0;

    foreach ( var_5 in var_2 )
    {
        var_6 = [];
        var_6 = strtok( var_5, ":" );

        if ( var_6.size == 2 )
        {
            var_1[var_6[0]] = var_6[1];
            continue;
        }

        var_1[var_3] = var_6[0];
        var_3++;
    }

    return var_1;
}

_id_A273( var_0, var_1, var_2 )
{
    if ( !( _func_0C0( var_0 ) && _func_0C0( var_1 ) && _func_0C0( var_2 ) ) )
        return 0;

    foreach ( var_4 in var_1 )
    {
        if ( !isdefined( var_0[var_4] ) )
            return 0;
    }

    var_6 = common_scripts\utility::_id_0F8C( var_1, var_2 );

    foreach ( var_4, var_8 in var_0 )
    {
        if ( !isdefined( var_8 ) )
            return 0;

        if ( !common_scripts\utility::_id_0F79( var_6, var_4 ) )
            return 0;
    }

    return 1;
}

_id_2D2D()
{
    self endon( "death" );
    waitframe();
    waitframe();
    self delete();
}

_id_2548( var_0, var_1 )
{
    if ( !isdefined( self._id_2548 ) )
        self._id_2548 = [];

    var_2 = spawnstruct();
    var_2.name = var_0;
    var_2._id_3F02 = var_1;
    self._id_2548[var_0] = var_2;
    return var_2;
}

_id_2549( var_0, var_1 )
{
    foreach ( var_10, var_0 in level._id_2548 )
    {
        var_3 = common_scripts\utility::_id_46B7( var_10, "script_noteworthy" );
        var_4 = getentarray( var_10, "script_noteworthy" );
        var_5 = _func_0B6( var_10, "script_noteworthy" );
        var_6 = common_scripts\utility::_id_0F73( common_scripts\utility::_id_0F73( var_3, var_4 ), var_5 );

        foreach ( var_8 in var_6 )
        {
            var_8 _id_254B();
            var_8 _id_254A( var_8, var_0 );
        }
    }
}

_id_254A( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        return;

    if ( isdefined( var_1._id_2548 ) )
    {
        foreach ( var_4, var_3 in var_1._id_2548 )
        {
            if ( !isdefined( var_0._id_982D[var_4] ) )
                var_0._id_982D[var_4] = [];
        }
    }

    if ( isdefined( var_1._id_3F02 ) )
        self thread [[ var_1._id_3F02 ]]( var_0 );

    if ( !isdefined( var_1._id_2548 ) )
        return;

    foreach ( var_4, var_6 in var_0._id_982D )
    {
        foreach ( var_8 in var_6 )
            _id_254A( var_8, var_1._id_2548[var_4] );
    }
}

_id_254B( var_0 )
{
    if ( !isdefined( self._id_982D ) )
        self._id_982D = [];

    if ( common_scripts\utility::_id_562E( self._id_982F ) )
        return;

    self._id_982F = 1;
    self._id_982E = var_0;

    if ( !isdefined( self.target ) )
        return;

    var_1 = common_scripts\utility::_id_46B7( self.target, "targetname" );
    var_2 = getentarray( self.target, "targetname" );
    var_3 = _func_0B6( self.target, "targetname" );

    for ( var_4 = 0; var_4 < var_3.size; var_4++ )
    {
        if ( !isdefined( var_3[var_4]._id_0165 ) )
        {
            var_3[var_4] = var_3[var_3.size - 1];
            var_3[var_3.size - 1] = undefined;
            var_4--;
        }
    }

    var_5 = common_scripts\utility::_id_0F73( common_scripts\utility::_id_0F73( var_1, var_2 ), var_3 );

    foreach ( var_7 in var_5 )
    {
        var_8 = var_7._id_0165;

        if ( !isdefined( var_8 ) )
            var_8 = var_7.classname;

        if ( !isdefined( var_8 ) )
            var_8 = "script_struct";

        if ( !isdefined( self._id_982D[var_8] ) )
            self._id_982D[var_8] = [];

        var_9 = self._id_982D[var_8].size;
        self._id_982D[var_8][var_9] = var_7;
        var_7 _id_254B( self );
    }
}

_id_2084( var_0 )
{
    var_0 _meth_8055( var_0._id_982E );
}

ces_setownedbyparent( var_0 )
{
    var_0 _meth_8387( var_0._id_982E );
}

_id_2082( var_0 )
{
    if ( !isdefined( var_0.angles ) )
        var_0.angles = ( 0, 0, 0 );
}

_id_6AB1( var_0 )
{
    if ( isdefined( var_0._id_8260 ) )
        self waittillmatch( "trigger", var_0._id_8260 );
    else
        self waittill( "trigger" );

    var_0 common_scripts\utility::script_delay();
}

_id_207A( var_0 )
{
    var_0 endon( "death" );
    _id_6AB1( var_0 );
    var_0 delete();
}

_id_2087( var_0 )
{
    var_0 endon( "death" );
    _id_6AB1( var_0 );
    var_1 = vectornormalize( var_0.origin - var_0._id_982E.origin );
    var_1 = var_1 * 10000;
    var_0 _meth_82C5( var_0.origin, var_1 );
}

_id_2088( var_0 )
{
    var_0 endon( "death" );
    var_0 _id_7997();
    _id_6AB1( var_0 );
    var_0 _id_79C6();
}

_id_207B( var_0 )
{
    _id_6AB1( var_0 );
    playfx( common_scripts\utility::_id_44F5( var_0._id_81BB ), var_0.origin, anglestoforward( var_0.angles ) );
}

_id_2089( var_0 )
{
    _id_6AB1( var_0 );
    _id_04F3::_id_79CB( var_0.script_sound, var_0.origin );
}

_id_2085( var_0 )
{
    var_0 endon( "death" );
    _id_6AB1( var_0 );
    var_1 = common_scripts\utility::_id_46B5( var_0.target, "targetname" );
    var_2 = var_0._id_817A;

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    var_3 = _func_214( var_0.origin, var_1.origin, ( 0, 0, -800 ), var_2 );
    var_0 _meth_82B5( var_3, var_2 );
    var_0 _meth_82B8( var_1.angles, var_2, 0, var_2 );
}

_id_2086( var_0 )
{
    var_0 endon( "death" );
    _id_6AB1( var_0 );
    var_1 = common_scripts\utility::_id_46B5( var_0.target, "targetname" );
    var_2 = var_0._id_817A;

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    var_0 _meth_82B1( var_1.origin, var_2 );
    var_0 _meth_82B8( var_1.angles, var_2, 0, var_2 );
}

_id_2083( var_0 )
{
    var_0 endon( "death" );
    _id_6AB1( var_0 );
    var_1 = _func_18E( var_0.target, "targetname" );
    var_0 _meth_8055( var_1 );
}

_id_2081( var_0 )
{
    _id_2080( var_0 );
    var_1 = var_0._id_982E;
    var_1._id_64D7 = var_0._id_0165;
    var_1._id_64D9 = undefined;

    if ( var_1.origin != var_0.origin || _func_10F( var_0.angles, var_1.angles ) != 0 )
    {
        var_1._id_64DA = spawn( "script_origin", var_0.origin );
        var_1._id_64DA.angles = var_0.angles;
        var_1._id_64DA _meth_8055( var_1 );
    }
    else
        var_1._id_64DA = var_1;
}

_id_2080( var_0 )
{
    if ( !isdefined( var_0.angles ) )
        var_0.angles = ( 0, 0, 0 );

    var_1 = var_0._id_982E;

    if ( !isdefined( var_1._id_64AE ) )
        var_1._id_64BD = [];

    var_1._id_64DB[var_0._id_0165] = var_0;
}

_id_207D( var_0 )
{
    if ( isdefined( self._id_982D ) && isdefined( self._id_982D[var_0] ) )
        return self._id_982D[var_0];

    return [];
}

_id_207E( var_0 )
{
    if ( isdefined( self._id_982D ) && isdefined( self._id_982D[var_0] ) )
        return self._id_982D[var_0][0];

    return undefined;
}

_id_207C( var_0 )
{
    var_1 = [];

    if ( isdefined( self._id_982D ) )
    {
        if ( isdefined( self._id_982D[var_0] ) )
            var_1 = self._id_982D[var_0];

        foreach ( var_3 in self._id_982D )
        {
            foreach ( var_5 in var_3 )
                var_1 = common_scripts\utility::_id_0F73( var_1, var_5 _id_207C( var_0 ) );
        }
    }

    return var_1;
}

_id_207F()
{
    for ( var_0 = self; isdefined( var_0._id_982E ); var_0 = var_0._id_982E )
    {

    }

    return var_0;
}

_id_8628( var_0 )
{
    var_1 = level._id_79C2._id_693B[var_0]._id_6984;

    if ( !isdefined( var_1 ) )
        return;

    level notify( "kill_minimap_objectives" );
    level._id_1D35 = common_scripts\utility::_id_0FA0( level._id_1D35 );

    foreach ( var_3 in level._id_1D35 )
        var_3._id_0C0F = 0;

    foreach ( var_3 in level._id_1D35 )
    {
        if ( !common_scripts\utility::_id_562E( var_3._id_2F16 ) && var_1 _meth_858B( var_3.origin ) )
            var_3._id_0C0F = 1;
    }

    foreach ( var_3 in level._id_1D35 )
    {
        if ( var_3._id_6989 > -1 && var_3._id_0C0F == 0 )
        {
            maps\mp\_utility::_objective_delete( var_3._id_6989 );
            var_3._id_6989 = -1;
        }
    }

    foreach ( var_3 in level._id_1D35 )
    {
        if ( var_3._id_6989 == -1 && var_3._id_0C0F == 1 )
        {
            var_10 = _id_04D1::_id_45A9();
            var_3._id_6989 = var_10;
            _func_1CE( var_10, "noclamp", var_3._id_1D34, var_3._id_1D33 );
        }
    }
}

_id_1D39( var_0 )
{
    if ( !isdefined( level._id_1D35 ) )
        level._id_1D35 = [];

    level._id_1D35[level._id_1D35.size] = var_0;
    var_0._id_1D34 = ( 0, 0, 0 );
    var_0._id_6989 = -1;
    var_0._id_0C0F = 0;
}

_id_1D3A( var_0, var_1 )
{
    if ( self._id_1D34 == ( 0, 0, 0 ) )
    {
        if ( _func_296( var_0 ) )
            self._id_1D34 = var_0;
        else
            self._id_1D34 = var_0.origin;
    }

    if ( common_scripts\utility::_id_562E( var_1 ) )
        self._id_1D33 = "waypoint_buildable_active_map";
    else
        self._id_1D33 = "waypoint_buildable_inactive_map";
}

_id_2DBE( var_0 )
{
    if ( !isdefined( level._id_1D35 ) )
        level._id_1D35 = [];

    level._id_1D35[level._id_1D35.size] = var_0;
    var_0._id_1D34 = var_0.origin;
    var_0._id_6989 = -1;
    var_0._id_0C0F = 0;
    var_0._id_1D33 = "waypoint_buildable_active_map";
}

_id_2DBF( var_0 )
{
    if ( var_0._id_6989 > 0 )
        objective_delete( var_0._id_6989 );

    level._id_1D35 = common_scripts\utility::_id_0F98( var_0, level._id_1D35 );
}

_id_1D3B( var_0 )
{
    if ( common_scripts\utility::_id_562E( var_0 ) )
        self._id_1D33 = "waypoint_buildable_active_map";
    else
        self._id_1D33 = "waypoint_buildable_inactive_map";

    if ( self._id_6989 > -1 )
        _func_1D1( self._id_6989, self._id_1D33 );
}

_id_1D38( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_1D36( var_0, var_1, var_2 );
    return var_4;
}

_id_1D36( var_0, var_1, var_2 )
{
    var_3 = -1;

    if ( _func_17B( var_2 ) && isdefined( var_1 ) )
    {
        var_4 = var_1;

        if ( _func_30D( var_1 ) )
            var_4 = maps\mp\_utility::_id_452B( var_1 );

        if ( maps\mp\_utility::_id_5856( var_4 ) )
            var_4 = maps\mp\gametypes\_class::_id_4432( var_4 );

        switch ( var_4 )
        {
            case "bouncingbetty_mp":
            case "frag_grenade_german_mp":
            case "semtex_mp":
            case "frag_grenade_mp":
                if ( isdefined( var_0 ) && var_0 maps\mp\_utility::_hasperk( "specialty_explosivewareffectiveness" ) )
                    var_3 = 2;
                else
                    var_3 = 1;

                break;
            case "panzerschreck_mp":
            case "bazooka_mp":
            case "c4_mp":
                if ( isdefined( var_0 ) && var_0 maps\mp\_utility::_hasperk( "specialty_explosivewareffectiveness" ) )
                    var_3 = 4;
                else
                    var_3 = 2;

                break;
            default:
                break;
        }
    }

    return var_3;
}

_id_1D37( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_207F();

    if ( isdefined( var_4._id_2599 ) )
    {
        if ( var_4._id_2599 == 0 )
            return 0;
    }

    if ( isplayer( var_0 ) && isdefined( self._id_706B ) && var_0.team != self._id_706B )
        return 0;

    if ( maps\mp\_utility::isbulletdamage( var_2 ) || _func_17B( var_2 ) )
        return var_3;

    return 0;
}

_id_64D5( var_0, var_1, var_2, var_3 )
{
    var_0 notify( "moveToPos" );
    var_0._id_64D8 = var_1;
    var_4 = var_0._id_64DB[var_1];
    var_5 = _func_111( var_4.origin, var_4.angles, var_0._id_64DA.origin, var_0._id_64DA.angles, var_0.origin, var_0.angles );
    var_0 _meth_82B1( var_5["origin"], var_2 );
    var_0 _meth_82B8( var_5["angles"], var_2 );
    thread _id_64EE( var_0, var_2, var_3 );
}

_id_64EE( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    var_0 endon( "moveToPos" );

    if ( var_0 _id_56D3() && !common_scripts\utility::_id_562E( var_2 ) )
        var_0 _meth_8060();

    wait( var_1 );

    if ( var_0 _id_56D3() && !common_scripts\utility::_id_562E( var_2 ) )
        var_0 _meth_805F();

    var_0._id_64D6 = var_0._id_00AD;
    var_0._id_64D8 = undefined;
    self notify( "moveToPosDone" );
}

_id_6514()
{
    return spawnstruct();
}

_id_6516()
{
    self waittill( "objective_complete", var_0 );
    return var_0;
}

_id_6517( var_0, var_1, var_2, var_3 )
{
    self endon( "objective_complete" );

    if ( isdefined( var_3 ) )
        [[ var_1 ]]( var_2, var_3 );
    else if ( isdefined( var_2 ) )
        [[ var_1 ]]( var_2 );
    else
        [[ var_1 ]]();

    self notify( "objective_complete", var_0 );
}

_id_90A7( var_0, var_1, var_2, var_3, var_4 )
{
    level notify( "spawnStaggerToLabel" );
    level endon( "spawnStaggerToLabel" );
    _id_90A4( var_0, var_1 );
    maps\mp\gametypes\_hostmigration::_id_A6F5( var_2 );
    _id_90A4( var_3, var_4 );
}

_id_90A4( var_0, var_1 )
{
    var_2 = _func_2EA( "allies" );
    var_3 = _func_2EA( "axis" );
    var_4 = _func_2EA( "free" );

    if ( game["defenders"] == "axis" )
    {
        if ( isdefined( var_0 ) )
            var_3 = var_0;

        if ( isdefined( var_1 ) )
            var_2 = var_1;
    }
    else
    {
        if ( isdefined( var_0 ) )
            var_2 = var_0;

        if ( isdefined( var_1 ) )
            var_3 = var_1;
    }

    _id_8691( var_2, var_3, var_4 );
}

_id_8691( var_0, var_1, var_2 )
{
    thread _id_8690( var_0, var_1, var_2 );
}

_id_8690( var_0, var_1, var_2 )
{
    level notify( "SetGameSpawnPointActiveLabel" );
    level endon( "SetGameSpawnPointActiveLabel" );
    level endon( "game_ended" );
    _func_2E9( var_0, var_1, var_2 );
    level notify( "raid_spawns_changed" );

    for (;;)
    {
        _id_A781();
        maps\mp\gametypes\_hostmigration::_id_A782();
        _func_2E9( var_0, var_1, var_2 );
        level notify( "raid_spawns_changed" );
    }
}

_id_447F( var_0 )
{
    var_1 = _id_050D::_id_44F9( var_0 );
    var_2 = [];
    var_3 = _func_2EA( var_0 );

    foreach ( var_5 in var_1 )
    {
        if ( var_5._id_9849 == var_0 && var_5.targetname == var_3 )
            var_2[var_2.size] = var_5;
    }

    return var_2;
}

_id_79E1( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_0 notify( "_raidTrigger" );
    var_0 endon( "_raidTrigger" );

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( !isdefined( var_4 ) )
        var_4 = 0;

    if ( !isdefined( var_5 ) )
        var_5 = ( 0, 0, 0 );

    if ( isdefined( var_0._id_A240 ) )
        var_0._id_A240 _id_04D1::_id_2D58();

    var_0 _meth_80CE( var_1 );
    var_0 _meth_80CD( "HINT_NOICON" );

    if ( var_2 > 0 )
        childthread _id_79E7( var_0, var_2, var_1, var_3, var_4, var_5 );
    else
        childthread _id_79E2( var_0 );
}

_id_79E7( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _id_04D1::_id_2837( "neutral", var_0, [], var_5, !var_4, 1 );
    var_6 _id_04D1::_id_0C30( "any" );
    var_6 _id_04D1::_id_8A57( var_2 );
    var_6 _id_04D1::_id_8A5A( var_1 );
    var_6._id_6BBF = ::_id_79E5;
    var_6._id_6ABC = ::_id_79E3;
    var_6._id_6AFA = ::_id_79E4;
    var_6._id_A23E = var_3;
    var_6._id_113F = 0;
    var_0._id_A240 = var_6;
}

_id_79E2( var_0 )
{
    var_0 endon( "death" );

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );
        _id_79E6( var_0, var_1 );
    }
}

_id_79E5( var_0 )
{
    _id_79E6( self._id_9D65, var_0 );
}

_id_79E6( var_0, var_1 )
{
    var_0 notify( "used", var_1 );
}

_id_79E3( var_0 )
{
    var_0 _meth_812A( 0 );
    self._id_9D65 notify( "beginUse", var_0 );
}

_id_79E4( var_0, var_1, var_2 )
{
    if ( isdefined( var_1 ) )
        var_1 _meth_812A( 1 );

    self._id_9D65 notify( "endUse", var_1, var_2 );
}

_id_8AD7( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    if ( !isdefined( var_0._id_6607 ) )
        var_0._id_6607 = [];

    if ( !isdefined( var_0._id_6607[var_1] ) )
        var_0._id_6607[var_1] = -1;

    if ( var_0._id_6607[var_1] > 0 )
    {
        if ( isdefined( var_5 ) )
            var_0._id_6607[var_1] = var_0._id_6607[var_1] + var_5 * 1000;

        return;
    }

    var_0._id_6607[var_1] = gettime() + var_2 * 1000;

    if ( isdefined( var_6 ) )
        var_7 = gettime() + var_6;
    else
        var_7 = var_0._id_6607[var_1];

    var_8 = gettime();

    while ( var_8 < var_0._id_6607[var_1] && var_8 < var_7 )
    {
        common_scripts\utility::waittill_notify_or_timeout( "death", 0.5 );

        if ( !maps\mp\_utility::isreallyalive( var_0 ) )
            var_0._id_6607[var_1] = -1;
    }

    var_0._id_6607[var_1] = -1;

    if ( isdefined( var_3 ) )
        var_0 notify( var_3 );

    if ( isdefined( var_4 ) )
        var_0 [[ var_4 ]]();
}

_id_2D53( var_0, var_1, var_2 )
{
    var_3 = var_2 * var_2;
    var_4 = getentarray( var_0, "targetname" );
    var_5 = var_0 == "care_package";

    foreach ( var_7 in var_4 )
    {
        var_8 = distancesquared( var_1, var_7.origin );

        if ( var_8 < var_3 )
        {
            if ( var_5 && isdefined( var_7.team ) )
            {
                if ( var_7.team == game["attackers"] )
                    thread _id_0506::_id_A618( "attacker_cpkg_destroyed" );
                else
                    thread _id_0506::_id_A618( "defender_cpkg_destroyed" );
            }

            if ( isdefined( var_7._id_65E1 ) )
            {
                var_7 [[ var_7._id_65E1 ]]();
                continue;
            }

            var_7 delete();
        }
    }
}

_id_9541( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = [];

    foreach ( var_3 in level._id_61ED )
    {
        if ( !isdefined( var_3 ) )
            continue;

        if ( var_0 _meth_858B( var_3.origin + ( 0, 0, 60 ) ) )
        {
            var_4 = 1;

            if ( var_1.size > 0 )
                var_4 = common_scripts\utility::_id_0F79( var_1, var_3._id_A9E0 );

            if ( var_4 )
                var_3 _id_0513::_id_61E4( undefined, 0.1, 0.3 );
        }
    }

    level._id_61ED = common_scripts\utility::_id_0FA0( level._id_61ED );
}

_id_9540( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = [];

    var_3 = var_1 * var_1;

    foreach ( var_5 in level._id_61ED )
    {
        if ( !isdefined( var_5 ) )
            continue;

        var_6 = 1;

        if ( var_2.size > 0 )
            var_6 = common_scripts\utility::_id_0F79( var_2, var_5._id_A9E0 );

        if ( var_6 == 0 )
            continue;

        var_7 = distancesquared( var_0, var_5.origin );

        if ( var_7 < var_3 )
            var_5 _id_0513::_id_61E4( undefined, 0.1, 0.3 );
    }

    level._id_61ED = common_scripts\utility::_id_0FA0( level._id_61ED );
}

_id_573E( var_0, var_1 )
{
    if ( !isdefined( var_1.pers["killstreaks"][var_0] ) || !isdefined( var_1.pers["killstreaks"][var_0]._id_13AF ) )
        return 1;

    if ( var_1.pers["killstreaks"][var_0]._id_13AF == 0 )
        return 1;

    return 0;
}

_id_21AC( var_0, var_1 )
{
    if ( !isdefined( var_0._id_5C06 ) )
        var_0._id_5C06 = "";

    if ( var_0._id_5C06 != var_1.team || var_0._id_66BB <= gettime() )
    {
        var_0._id_5C06 = var_1.team;
        var_0._id_66BB = gettime() + 30000;
        return 1;
    }

    return 0;
}

_id_4627( var_0, var_1 )
{
    return animscripts\notetracks_common::_id_4627( var_0, var_1 );
}

isshotgun( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    var_1 = weaponclass( var_0 );

    if ( isdefined( var_1 ) && var_1 == "spread" )
        return 1;

    return 0;
}

_id_9861( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        var_3 = [];

        if ( !isdefined( var_1 ) )
            var_3 = level.players;
        else
        {
            foreach ( var_5 in level.players )
            {
                if ( var_5.team == var_1 )
                    var_3[var_3.size] = var_5;
            }
        }

        if ( var_3.size > 0 )
            var_0 _meth_8429( var_3, var_2, 1 );

        level waittill( "joined_team" );
    }
}

_id_9862( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    level endon( "game_ended" );
    var_0 notify( "enable_Outline" );
    var_0 endon( "enable_Outline" );

    for (;;)
    {
        var_3 = [];
        var_4 = [];

        if ( !isdefined( var_1 ) )
            var_3 = level.players;
        else
        {
            foreach ( var_6 in level.players )
            {
                if ( var_6.team == var_1 )
                {
                    var_3[var_3.size] = var_6;
                    continue;
                }

                var_4[var_4.size] = var_6;
            }
        }

        if ( var_3.size > 0 )
            var_0 _meth_8429( var_3, var_2, 1 );

        if ( var_4.size > 0 )
            var_0 _meth_842A( var_4 );

        level waittill( "joined_team" );
    }
}

_id_985E( var_0, var_1 )
{
    var_0 notify( "enable_Outline" );
    var_2 = [];

    if ( !isdefined( var_1 ) )
        var_2 = level.players;
    else
    {
        foreach ( var_4 in level.players )
        {
            if ( !isdefined( var_1 ) || var_4.team == var_1 )
                var_2[var_2.size] = var_4;
        }
    }

    if ( var_2.size > 0 )
        var_0 _meth_842A( var_2 );
}

_id_985F( var_0, var_1 )
{
    var_0 endon( "death" );
    level endon( "game_ended" );
    var_0 notify( "disable_outline" );
    var_0 endon( "disable_outline" );

    for (;;)
    {
        var_2 = [];

        if ( !isdefined( var_1 ) )
            var_2 = level.players;
        else
        {
            foreach ( var_4 in level.players )
            {
                if ( !isdefined( var_1 ) || var_4.team == var_1 )
                    var_2[var_2.size] = var_4;
            }
        }

        if ( var_2.size > 0 )
            var_0 _meth_842A( var_2 );

        level waittill( "joined_team" );
    }
}

_id_9860( var_0, var_1, var_2, var_3 )
{
    var_4 = [];

    foreach ( var_6 in level.players )
    {
        if ( var_6.team != var_0.team )
            var_4[var_4.size] = var_6;
    }

    if ( var_4.size > 0 )
    {
        var_0 _meth_8429( var_4, var_1, var_3 );
        var_0 thread _id_985D( var_0, var_2 );
    }
}

_id_985D( var_0, var_1 )
{
    self notify( "outlined_again" );
    self endon( "outlined_again" );
    self endon( "disconnect" );
    level endon( "game_ended" );
    common_scripts\utility::waittill_notify_or_timeout( "death", var_1 );
    var_0 _meth_842A( level.players );
}

_id_697B()
{
    if ( isdefined( level._id_79C2._id_693B ) )
        return;

    level._id_79C2._id_693B = [];
    level._id_79C2._id_6953 = undefined;
    level._id_79C2._id_694C = undefined;
}

_id_697C( var_0, var_1 )
{
    if ( !isdefined( level._id_79C2._id_693B ) )
        _id_697B();

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    if ( isdefined( level._id_79C2._id_693B[var_0] ) )
    {
        level._id_79C2._id_693B[var_0].starttime = _id_7978();
        level._id_79C2._id_693B[var_0]._id_60A3 = level._id_79C2._id_693B[var_0].starttime + max( var_1, 1 );
    }
    else
    {
        var_2 = spawnstruct();
        var_2.starttime = _id_7978();
        var_2._id_60A3 = var_2.starttime + max( var_1, 1 );
        var_2._id_256B = -1;
        var_2._id_6F4B = 0;
        var_2._id_2566 = 0;
        var_2._id_0B7F = [];
        var_2._id_6984 = undefined;
        level._id_79C2._id_693B[var_0] = var_2;
    }
}

_id_697F( var_0, var_1 )
{
    if ( !isdefined( level._id_79C2._id_693B[var_0] ) )
        _id_697C( var_0 );

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    level._id_79C2._id_693B[var_0].starttime = _id_7978();
    level._id_79C2._id_693B[var_0]._id_60A3 = level._id_79C2._id_693B[var_0].starttime + max( var_1, 1 );
    level._id_79C2._id_6953 = var_0;
    _id_8628( var_0 );
}

_id_697D( var_0, var_1 )
{
    if ( !isdefined( level._id_79C2._id_693B[var_0] ) )
        return;

    level._id_79C2._id_693B[var_0]._id_0B7F[level._id_79C2._id_693B[var_0]._id_0B7F.size] = var_1;
}

_id_697E( var_0, var_1 )
{
    if ( !isdefined( level._id_79C2._id_693B[var_0] ) )
        return;

    level._id_79C2._id_693B[var_0]._id_6984 = var_1;
}

_id_6979( var_0 )
{
    if ( !isdefined( level._id_79C2._id_693B[var_0] ) )
        return undefined;

    return level._id_79C2._id_693B[var_0];
}

_id_697A( var_0 )
{
    if ( !isdefined( level._id_79C2._id_693B[var_0] ) )
        return;

    if ( level._id_79C2._id_693B[var_0]._id_2566 == 1 )
        return;

    level notify( "objTrackingObjCompleted" );
    var_1 = _id_7978();
    var_2 = level._id_79C2._id_693B[var_0];
    var_2._id_256B = var_1;
    var_2._id_6F4B = var_1 / var_2._id_60A3;
    var_2._id_2566 = 1;
    level._id_79C2._id_693B[var_0] = var_2;
    level._id_79C2._id_694C = var_0;
}

_id_6978()
{
    if ( !isdefined( level._id_79C2._id_6953 ) )
        return "no objective defined";

    return level._id_79C2._id_6953;
}

_id_6977()
{
    if ( !isdefined( level._id_79C2._id_694C ) )
        return "no objective defined";

    return level._id_79C2._id_694C;
}

_id_79C9( var_0 )
{
    self._id_8CA9 = var_0;

    if ( !self._id_8CA9 )
        self notify( "stop_being_slow" );
}

_id_79CA( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    if ( !isdefined( self._id_8CA9 ) )
        self._id_8CA9 = 1;

    for (;;)
    {
        self waittill( "trigger", var_4 );

        if ( !common_scripts\utility::_id_562E( self._id_8CA9 ) )
            continue;

        if ( !common_scripts\utility::_id_562E( var_4._id_53C5 ) )
            var_4 thread _id_7408( self, var_0, var_1, var_2, var_3 );
    }
}

_id_7408( var_0, var_1, var_2, var_3, var_4 )
{
    self endon( "disconnect" );
    self._id_53C5 = 1;
    _id_0513::_id_A13B();

    if ( !var_3 )
        self _meth_8113( 0 );

    if ( !var_2 )
        self _meth_8114( 0 );

    self _meth_8308( 0 );

    if ( var_1 )
        self _meth_8305( 0 );

    if ( var_4 )
        self _meth_8322();

    var_0 notify( "player_in_slowtrigger", self );
    _id_7409( var_0, var_1 );
    self._id_53C5 = 0;
    _id_0513::_id_A13B();
    self _meth_8113( 1 );
    self _meth_8114( 1 );
    self _meth_8308( 1 );

    if ( var_1 )
    {
        self _meth_8305( 1 );
        self _meth_8546( 1 );
    }

    if ( var_4 )
        self _meth_8323();

    var_0 notify( "player_out_of_slowtrigger", self );
}

_id_7409( var_0, var_1 )
{
    var_0 endon( "stop_being_slow" );
    self endon( "death" );
    var_2 = 1;

    while ( self istouching( var_0 ) )
    {
        if ( var_1 )
        {
            if ( !self _meth_8346() && var_2 )
            {
                self _meth_8546( 0 );
                var_3 = self _meth_833D();
                self _meth_82F7( ( 0, 0, 0 ) );
            }

            if ( self._id_A9F6 == "war_dynamite_mp" )
                self _meth_8546( 0 );
            else
                self _meth_8546( 1 );
        }

        var_2 = 0;
        waitframe();
    }
}

_id_79EC( var_0 )
{
    if ( common_scripts\utility::_id_562E( var_0._id_681A ) )
        return;

    self _meth_82FF( "ui_use_bar_text", var_0._id_A23E );
    self _meth_82FF( "ui_use_bar_start_time", int( gettime() ) );
    var_1 = -1;

    while ( maps\mp\_utility::isreallyalive( self ) && isdefined( var_0 ) && _id_04D1::_id_A224( var_0 ) && !level.gameended && isdefined( self ) )
    {
        var_2 = _id_04D1::_id_45D4( var_0 );

        if ( var_1 != var_2 )
        {
            if ( var_0._id_28D5 > var_0._id_A23F )
                var_0._id_28D5 = var_0._id_A23F;

            if ( var_2 > 0 )
            {
                var_3 = gettime();
                var_4 = var_0._id_28D5 / var_0._id_A23F;
                var_5 = var_3 + ( 1 - var_4 ) * ( var_0._id_A23F / var_2 );
                var_6 = var_5 - var_0._id_A23F / var_2;
                self _meth_82FF( "ui_use_bar_start_time", int( var_6 ) );
                self _meth_82FF( "ui_use_bar_end_time", int( var_5 ) );
            }

            var_1 = var_2;
        }

        waitframe();
    }

    if ( isdefined( self ) )
        self _meth_82FF( "ui_use_bar_end_time", 0 );
}

_id_79EB( var_0, var_1 )
{
    var_2 = self.pers["team"];

    if ( var_1 || !var_0 _id_04D1::_id_1F53( var_2 ) || var_2 != var_0._id_230F || var_0._id_681A || var_0._id_5107 && ( !isdefined( var_0._id_230E ) || var_0._id_230E != self ) )
    {
        if ( isdefined( self._id_79BC ) && ( !isdefined( self._id_79BC._id_9DBD ) || self._id_79BC._id_9DBD == var_0._id_9D65 ) )
        {
            self _meth_82FF( "ui_use_bar_end_time", 0 );
            self._id_79BC._id_5C0C = undefined;
            self._id_79BC._id_5BAA = 0;
            self._id_79BC._id_9DBD = undefined;
        }

        return;
    }

    if ( !isdefined( self._id_79BC ) )
    {
        self._id_79BC = spawnstruct();
        self._id_79BC._id_5C0C = undefined;
        self._id_79BC._id_5BAA = 0;
    }

    self _meth_82FF( "ui_use_bar_text", var_0._id_A23E );
    self _meth_82FF( "ui_use_bar_start_time", int( gettime() ) );

    if ( !isdefined( self._id_79BC._id_5C0C ) || self._id_79BC._id_5C0C != var_0._id_A22B || self._id_79BC._id_5BAA != isdefined( level.hostmigrationtimer ) )
    {
        if ( var_0._id_28D5 > var_0._id_A23F )
            var_0._id_28D5 = var_0._id_A23F;

        var_3 = gettime();
        var_4 = var_0._id_28D5 / var_0._id_A23F;
        var_5 = var_0._id_A22B;

        if ( isdefined( level.hostmigrationtimer ) )
            var_5 = 0;

        if ( var_0._id_59DD && !var_4 && var_5 < 0 )
            var_5 = 0;

        if ( var_5 > 0 )
        {
            var_6 = var_3 + ( 1 - var_4 ) * ( var_0._id_A23F / var_5 );
            self _meth_82FF( "ui_use_bar_start_time", int( var_6 - var_0._id_A23F ) );
            self _meth_82FF( "ui_use_bar_end_time", int( var_6 ) );
        }
        else
            self _meth_82FF( "ui_use_bar_end_time", 0 );

        self._id_79BC._id_9DBD = var_0._id_9D65;
        self._id_79BC._id_5C0C = var_0._id_A22B;
        self._id_79BC._id_5BAA = isdefined( level.hostmigrationtimer );
    }
}

_id_793D( var_0 )
{
    _id_797B( var_0 );
    _id_797C( var_0 );
}

_id_797B( var_0 )
{
    var_1 = self _meth_843A();

    foreach ( var_3 in var_1 )
        var_3 thread _id_791D( var_0 );
}

_id_797C( var_0 )
{
    if ( isdefined( level._id_61ED ) )
    {
        foreach ( var_2 in level._id_61ED )
        {
            if ( isdefined( var_2 ) && self istouching( var_2 ) )
                var_2 thread _id_791D( var_0 );
        }
    }
}

_id_791D( var_0 )
{
    if ( isdefined( self.classname ) && self.classname == "grenade" )
    {
        if ( _id_0513::_id_57C3( self ) )
        {
            waittillframeend;
            self _meth_8057();
            self _meth_81D6();
        }
        else if ( isdefined( self._id_A9E0 ) && self._id_A9E0 == "bouncingbetty_mp" )
        {
            if ( isdefined( var_0 ) && var_0 == "drop" )
                self _meth_8057();
            else
                self delete();
        }
        else if ( isdefined( self._id_A9E0 ) && self._id_A9E0 == "c4_mp" )
        {
            if ( isdefined( self._id_9D65 ) )
                self._id_9D65 delete();

            self delete();
        }
    }
    else if ( _func_388( self ) )
        self _meth_8057();
}

_id_2FC4()
{
    self endon( "death" );
    level endon( "game_ended" );
    self endon( "stopDisconnectingPaths" );
    var_0 = ( 0, 0, -20000 );
    var_1 = 0;
    var_2 = 0;
    var_3 = 0.05;
    var_4 = 60;
    var_5 = ( 0, 0, -20000 );
    var_6 = 0;
    var_7 = gettime() + _func_0A4( 5000, 10000 );

    for (;;)
    {
        var_8 = distancesquared( var_5, self.origin );
        var_9 = _func_0DC( var_6 ) - _func_0DC( self.angles[1] );

        if ( gettime() > var_7 && ( var_8 > 0.01 || _func_0AE( var_9 ) > 0.01 ) )
        {
            var_0 = self.origin;
            var_5 = self.origin;
            var_1 = self.angles[1];
            var_6 = self.angles[1];
            var_2 = 0;

            if ( common_scripts\utility::_id_64F3() )
                self _meth_805F( 1 );

            var_7 = gettime() + _func_0A4( 5000, 10000 );
        }

        var_10 = distancesquared( var_0, self.origin );
        var_11 = _func_0DC( var_1 ) - _func_0DC( self.angles[1] );

        if ( var_10 > var_4 * var_4 || ( var_10 > 0.01 || _func_0AE( var_11 ) > 0.01 ) && var_2 >= 2.0 )
        {
            var_0 = self.origin;
            var_1 = self.angles[1];
            var_2 = 0;

            if ( common_scripts\utility::_id_64F3() )
                self _meth_805F( 0 );
        }

        wait( var_3 );
        var_2 = var_2 + var_3;
    }
}

_id_93FE()
{
    self notify( "stopDisconnectingPaths" );

    if ( common_scripts\utility::_id_64F3() )
        self _meth_8060( 0 );
}

_id_2FC2()
{
    self endon( "death" );
    level endon( "game_ended" );
    var_0 = ( 0, 0, -20000 );
    var_1 = 0;
    var_2 = 0;
    var_3 = 0.05;

    for (;;)
    {
        var_4 = distancesquared( var_0, self.origin );
        var_5 = _func_0DC( var_1 ) - _func_0DC( self.angles[1] );

        if ( ( var_4 > 0.01 || _func_0AE( var_5 ) > 0.01 ) && var_2 >= 2.0 )
        {
            var_0 = self.origin;
            var_1 = self.angles[1];
            var_2 = 0;

            if ( common_scripts\utility::_id_64F3() )
                self _meth_805F( 0 );
        }

        wait( var_3 );
        var_2 = var_2 + var_3;

        if ( var_2 >= 10 )
            return;
    }
}

_id_4713( var_0 )
{
    var_1 = _func_1DD();
    return common_scripts\utility::_id_0F7E( var_1, var_0 );
}

_id_4518( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    switch ( var_0 )
    {
        case "grab_defend":
            if ( var_1 == 1 )
                return 25;

            if ( var_1 == 2 )
                return 30;
            else
                return 112;
        case "escort_kill":
            if ( var_1 == 1 )
                return 26;

            if ( var_1 == 2 )
                return 31;
            else
                return 113;
        case "grab_return":
            if ( var_1 == 1 )
                return 27;

            if ( var_1 == 2 )
                return 32;
            else
                return 114;
        case "taking_defend":
            if ( var_1 == 1 )
                return 45;

            if ( var_1 == 2 )
                return 46;
            else
                return 115;
        case "grab_taking":
            if ( var_1 == 1 )
                return 47;

            if ( var_1 == 2 )
                return 48;
            else
                return 116;
        case "taking_return":
            if ( var_1 == 1 )
                return 49;

            if ( var_1 == 2 )
                return 50;
            else
                return 117;
        case "escort_halt":
            if ( var_1 == 1 )
                return 33;
            else if ( var_1 == 2 )
                return 37;
            else if ( var_1 == 3 )
                return 41;
            else
                return 5;
        case "escorting_halt":
            if ( var_1 == 1 )
                return 34;
            else if ( var_1 == 2 )
                return 38;
            else if ( var_1 == 3 )
                return 42;
            else
                return 13;
        case "contested_contested":
            if ( var_1 == 1 )
                return 35;
            else if ( var_1 == 2 )
                return 39;
            else if ( var_1 == 3 )
                return 43;
            else
                return 14;
        case "escort_defenders_touch":
            if ( var_1 == 1 )
                return 36;
            else if ( var_1 == 2 )
                return 40;
            else if ( var_1 == 3 )
                return 44;
            else
                return 17;
        case "escort_blocked":
            if ( var_1 == 1 )
                return 51;
            else if ( var_1 == 2 )
                return 52;
            else if ( var_1 == 3 )
                return 53;
            else
                return 54;
        case "capture_defend":
            if ( var_1 == 1 )
                return 55;
            else if ( var_1 == 2 )
                return 56;
            else
                return 1;
        case "taking_losing":
            if ( var_1 == 1 )
                return 57;
            else if ( var_1 == 2 )
                return 58;
            else
                return 2;
        case "contested_contested_hp":
            if ( var_1 == 1 )
                return 59;
            else if ( var_1 == 2 )
                return 60;
            else
                return 3;
        case "capture_defend_enemy":
            if ( var_1 == 1 )
                return 61;
            else if ( var_1 == 2 )
                return 62;
            else
                return 29;
        case "target_defend":
            if ( var_1 == 1 )
                return 63;
            else if ( var_1 == 2 )
                return 64;
            else if ( var_1 == 3 )
                return 126;
            else if ( var_1 == 4 )
                return 130;
            else
                return 8;
        case "defend_defuse":
            if ( var_1 == 1 )
                return 65;
            else if ( var_1 == 2 )
                return 66;
            else if ( var_1 == 3 )
                return 127;
            else if ( var_1 == 4 )
                return 131;
            else
                return 9;
        case "planting_defend":
            if ( var_1 == 1 )
                return 67;
            else if ( var_1 == 2 )
                return 68;
            else if ( var_1 == 3 )
                return 128;
            else if ( var_1 == 4 )
                return 132;
            else
                return 15;
        case "defend_defusing":
            if ( var_1 == 1 )
                return 69;
            else if ( var_1 == 2 )
                return 70;
            else if ( var_1 == 3 )
                return 129;
            else if ( var_1 == 4 )
                return 133;
            else
                return 16;
        case "destroy_objects":
            if ( var_1 == 1 )
                return 111;
            else
                return 110;
        case "rescue_hostage":
            if ( var_1 == 1 )
                return 71;
            else
                return 72;
        case "rescue_contest":
            if ( var_1 == 1 )
                return 73;
            else
                return 74;
        case "rescuing_contest":
            if ( var_1 == 1 )
                return 75;
            else
                return 76;
        case "deathmatch":
            if ( var_1 == 1 )
                return 124;
            else
                return 125;
        case "search_defend":
            if ( var_1 == 1 )
                return 137;
            else
                return 138;
        default:
            break;
    }
}

_id_09FF( var_0, var_1 )
{
    if ( _id_57F9( var_0 ) || _id_56E8( var_0 ) )
    {
        if ( !isdefined( level._id_97C5 ) )
            level._id_97C5 = [];

        level._id_97C5[level._id_97C5.size] = var_0;

        if ( _id_57F9( var_0 ) )
            var_0 thread _id_A3EC();

        var_0._id_7451 = [];

        foreach ( var_3 in level.players )
        {
            if ( !isdefined( var_1 ) || var_3.team == var_1 )
                var_3 _id_7468( var_0 );
        }

        if ( isdefined( var_1 ) )
            var_0._id_9402 = maps\mp\_utility::getotherteam( var_1 );
    }
}

_id_7D03( var_0, var_1, var_2 )
{
    if ( _id_57F9( var_0 ) || _id_56E8( var_0 ) )
    {
        var_3 = 0;

        for ( var_4 = 0; var_4 < level._id_97C5.size; var_4++ )
        {
            if ( var_0 == level._id_97C5[var_4] )
            {
                level._id_97C5[var_4] = level._id_97C5[level._id_97C5.size - 1];
                level._id_97C5[level._id_97C5.size - 1] = undefined;
                var_3 = 1;
                break;
            }
        }

        if ( var_3 )
        {
            foreach ( var_6 in level.players )
            {
                if ( !isdefined( var_0._id_9402 ) || var_6.team != var_0._id_9402 )
                    var_6 _id_7469( var_0, var_1 );
            }

            var_0._id_7451 = undefined;

            if ( _id_57F9( var_0 ) && !common_scripts\utility::_id_562E( var_2 ) )
                var_0 thread _id_A3F9();
        }
    }
}

_id_5845( var_0 )
{
    return isdefined( var_0._id_01C8 );
}

_id_57F9( var_0 )
{
    return _id_5845( var_0 ) && var_0 _meth_8564() == "tank";
}

_id_56E8( var_0 )
{
    return isdefined( var_0._id_56E8 );
}

_id_8C22( var_0 )
{
    if ( _id_57F9( self ) || _id_56E8( self ) )
        _id_986B( maps\mp\_utility::getotherteam( var_0 ), self );
}

_id_8C1F()
{
    if ( _id_57F9( self ) || _id_56E8( self ) )
        _id_986A( self );
}

_id_986B( var_0, var_1 )
{
    if ( !isdefined( var_1._id_9402 ) )
    {
        var_1._id_9402 = var_0;

        foreach ( var_3 in level.players )
        {
            if ( var_3.team == var_0 )
                var_3 _id_7469( var_1 );
        }
    }
    else
    {

    }
}

_id_986A( var_0 )
{
    var_1 = var_0._id_9402;
    var_0._id_9402 = undefined;

    foreach ( var_3 in level.players )
    {
        if ( var_3.team == var_1 )
            var_3 _id_7468( var_0 );
    }
}

_id_7416()
{
    if ( isdefined( level._id_97C5 ) )
    {
        foreach ( var_1 in level._id_97C5 )
        {
            if ( isdefined( var_1._id_9402 ) && self.team == var_1._id_9402 )
            {
                _id_7469( var_1 );
                continue;
            }

            if ( !isdefined( var_1._id_9402 ) || self.team != var_1._id_9402 )
                _id_7468( var_1 );
        }
    }
}

_id_7468( var_0 )
{
    if ( isdefined( var_0 ) )
    {
        if ( isdefined( var_0._id_9402 ) && self.team == var_0._id_9402 )
            return;

        if ( isdefined( common_scripts\utility::_id_0F7E( var_0._id_7451, self ) ) )
            return;

        _id_04F3::_id_79F6( var_0 );
        var_0._id_7451[var_0._id_7451.size] = self;
    }
    else if ( isdefined( level._id_97C5 ) )
    {
        foreach ( var_0 in level._id_97C5 )
        {
            if ( isdefined( var_0._id_9402 ) && self.team == var_0._id_9402 )
                continue;

            if ( isdefined( common_scripts\utility::_id_0F7E( var_0._id_7451, self ) ) )
                continue;

            _id_04F3::_id_79F6( var_0 );
            var_0._id_7451[var_0._id_7451.size] = self;
        }
    }
}

_id_7469( var_0, var_1 )
{
    _id_04F3::_id_79F7( var_0, var_1 );
    var_2 = common_scripts\utility::_id_0F7E( var_0._id_7451, self );

    if ( isdefined( var_2 ) )
        var_0._id_7451[var_2] = undefined;
}

_id_A3EC()
{
    self endon( "death" );

    while ( !isdefined( level._id_19E8 ) )
        waitframe();

    self._id_1B49 = [];
    var_0 = 0;
    var_1 = 0;
    var_2 = 0;
    var_3 = 0;
    var_4 = 0;
    var_5 = 0;
    var_6 = 0;
    var_7 = 0;
    var_8 = 0;
    var_9 = 0;
    var_10 = 0;
    var_11 = 0;
    var_12 = 0;
    var_13 = 0;
    var_14 = 0;

    if ( self.model == "vehicle_usa_tank_sherman_75mm_no_turret" )
    {
        var_0 = 140;
        var_1 = -130;
        var_2 = 34;
        var_3 = 0;
        var_4 = -34;
        var_5 = 65;
        var_6 = 0;
        var_7 = -65;
        var_8 = 70;
        var_9 = 70;
        var_10 = 70;
        var_11 = -70;
        var_12 = -70;
        var_13 = -70;
        var_14 = 15;
    }
    else if ( self.model == "vehicle_usa_tank_sherman_75mm_no_turret_dozer" )
    {
        var_0 = 158;
        var_1 = -135;
        var_2 = 34;
        var_3 = 0;
        var_4 = -34;
        var_5 = 65;
        var_6 = 0;
        var_7 = -65;
        var_8 = 77;
        var_9 = 73;
        var_10 = 70;
        var_11 = -77;
        var_12 = -73;
        var_13 = -70;
        var_14 = 25;
    }
    else if ( common_scripts\utility::_id_9467( self.model, "vehicle_ger_tank_king_tiger_mp" ) )
    {
        var_0 = 160;
        var_1 = -165;
        var_2 = 34;
        var_3 = 0;
        var_4 = -34;
        var_5 = 65;
        var_6 = 0;
        var_7 = -65;
        var_8 = 90;
        var_9 = 90;
        var_10 = 90;
        var_11 = -90;
        var_12 = -90;
        var_13 = -90;
        var_14 = 15;
    }
    else
    {

    }

    var_15 = [];
    var_15[var_15.size] = [ var_0, var_2, "front" ];
    var_15[var_15.size] = [ var_0, var_3, "front" ];
    var_15[var_15.size] = [ var_0, var_4, "front" ];
    var_15[var_15.size] = [ var_1, var_2, "back" ];
    var_15[var_15.size] = [ var_1, var_3, "back" ];
    var_15[var_15.size] = [ var_1, var_4, "back" ];
    var_15[var_15.size] = [ var_5, var_8, "right" ];
    var_15[var_15.size] = [ var_6, var_9, "right" ];
    var_15[var_15.size] = [ var_7, var_10, "right" ];
    var_15[var_15.size] = [ var_5, var_11, "left" ];
    var_15[var_15.size] = [ var_6, var_12, "left" ];
    var_15[var_15.size] = [ var_7, var_13, "left" ];
    var_16 = anglestoforward( self.angles );
    var_17 = anglestoright( self.angles );
    var_18 = anglestoup( self.angles );

    foreach ( var_20 in var_15 )
    {
        var_21 = var_20[0];
        var_22 = var_20[1];
        var_23 = self.origin + var_16 * var_21 + var_17 * var_22 + var_18 * var_14;
        var_24 = spawn( "script_origin", var_23 );
        var_24.angles = self.angles;
        var_24 _meth_805C();
        var_24 _meth_8055( self );
        var_24 thread _id_2D1D();
        thread common_scripts\utility::_id_2D18( var_24 );
        var_24._id_8C3A = var_20[2];
        self._id_1B49[self._id_1B49.size] = var_24;
    }
}

_id_A3F9()
{
    if ( isdefined( self._id_1B49 ) )
    {
        foreach ( var_1 in self._id_1B49 )
        {
            if ( isdefined( var_1 ) )
                var_1 delete();
        }

        self._id_1B49 = undefined;
    }
}

_id_3B80( var_0 )
{
    var_1 = ( 0, 0, 0 );

    foreach ( var_3 in var_0 )
        var_1 = var_1 + var_3.origin;

    var_1 = var_1 / var_0.size;
    var_5 = common_scripts\utility::_id_40B0( var_1, var_0 );
    return var_5[0];
}

_id_0F52( var_0, var_1, var_2 )
{
    return var_0[0] * var_1[1] - var_0[1] * var_1[0] + ( var_1[0] * var_2[1] - var_2[0] * var_1[1] ) + ( var_2[0] * var_0[1] - var_0[0] * var_2[1] );
}

_id_0F53( var_0, var_1, var_2 )
{
    return _id_0F52( var_0, var_1, var_2 ) * 0.5;
}

_id_5F36( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_3 ) )
        var_3 = 0.0;

    var_4 = _id_0F52( var_1, var_2, var_0 );

    if ( var_4 > var_3 )
        return 1;

    if ( var_4 < var_3 * -1 )
        return 2;

    return 3;
}

_id_776A( var_0, var_1 )
{
    var_2 = vectordot( var_0, var_1 ) / _func_0E5( var_1 );
    return [ var_1 * var_2, var_2 ];
}

_id_7770( var_0, var_1, var_2 )
{
    var_0 = var_0 - var_1;
    [var_0, var_4] = _id_776A( var_0, var_2 - var_1 );
    var_0 = var_0 + var_1;
    return [ var_0, var_4 ];
}

_id_7771( var_0, var_1, var_2 )
{
    [var_0, var_4] = _id_7770( var_0, var_1, var_2 );

    if ( var_4 < 0.0 )
        var_0 = var_1;
    else if ( var_4 > 1.0 )
        var_0 = var_2;

    return [ var_0, var_4 ];
}

_id_3048( var_0, var_1, var_2 )
{
    [var_4, var_5] = _id_7770( var_0, var_1, var_2 );
    return distance( var_4, var_0 );
}

_id_791A( var_0 )
{
    if ( !common_scripts\utility::_id_0F79( level._id_79E9, var_0 ) )
        level._id_79E9[level._id_79E9.size] = var_0;
}

_id_79BD( var_0 )
{
    level._id_79E9 = common_scripts\utility::_id_0F93( level._id_79E9, var_0 );
}

_id_799F()
{
    switch ( maps\mp\_utility::_id_4571() )
    {
        case "mp_raid_d_day":
        case "mp_raid_dlc4":
        case "mp_raid_dlc3":
        case "mp_raid_dlc2":
        case "mp_raid_aachen":
        case "mp_raid_cobra":
        case "mp_raid_bulge":
            return 0;
        default:
            return 1;
    }
}

_id_8A18( var_0 )
{
    var_1 = var_0.origin + ( 0, 0, 5 );
    var_2 = var_0.origin + anglestoright( var_0.angles ) * 100 + ( 0, 0, 96 );
    var_3 = bullettrace( var_1, var_2, 0, var_0 );
    var_4 = spawn( "script_model", var_3["position"] );
    var_4 setmodel( "tag_origin" );
    var_5 = var_0.origin - var_3["position"];
    var_4.angles = vectortoangles( var_5 );
    var_4 _meth_834D( "script_entity" );
    self._id_5A2C = var_4;
}

_id_9FA2( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    var_2 _meth_80B3();
    var_0 _meth_80B3();

    if ( isdefined( var_2._id_A2C8 ) && common_scripts\utility::_id_562E( var_2._id_A2C8.isdrivable ) )
        var_0 _meth_80CE( &"RAIDS_USE_TANK_MG_FROM_GROUND" );
    else
        var_0 _meth_80CE( &"RAIDS_USE_TANK_TURRET" );

    var_0 _meth_80CD( "HINT_NOICON" );
    var_2._id_4B70 = 1;
    var_0._id_6DB2 = var_1;
    var_0._id_9EDD = var_2;
    var_0 thread _id_0504::_id_9F9B( var_1 );

    if ( !isdefined( level._id_79C2._id_9F96 ) )
        level._id_79C2._id_9F96 = [];

    level._id_79C2._id_9F96[level._id_79C2._id_9F96.size] = var_0;

    for (;;)
    {
        var_0 makeusable();
        var_3 = common_scripts\utility::_id_A70F( -1, var_0, "trigger", var_0._id_9EDD, "turret_mount_from_driver", var_0._id_9EDD, "death" );
        var_4 = var_3[0];
        var_5 = var_3[1];
        var_6 = var_3[2];
        var_6 thread _id_02F2::_id_8A9D( "mp_war_vehicle_turret", 0.1 );
        waittillframeend;

        if ( !isdefined( var_6 ) )
            continue;

        if ( !isdefined( var_2 ) )
            return;

        if ( var_6 _id_028D::_id_5855() )
            continue;

        if ( var_5 == "trigger" )
        {
            var_2 _meth_8093( var_6 );

            if ( isdefined( var_2.mountcallback ) )
                var_2 [[ var_2.mountcallback ]]( var_6 );

            if ( isdefined( var_2._id_A2C8 ) )
                var_2._id_A2C8 notify( "turret_mount_from_ground", var_6 );
        }

        var_6 _meth_86AA( 1 );
        var_0 _meth_80B3();
        var_3 = var_2 common_scripts\utility::_id_A717( "turretownerchange", "death" );

        if ( isdefined( var_6 ) )
        {
            var_6 thread _id_02F2::_id_8A9F( "mp_war_vehicle_turret", 0.1 );
            var_6 _meth_86AA( 0 );

            if ( isdefined( var_2 ) && isdefined( var_2.dismountcallback ) )
                var_2 [[ var_2.dismountcallback ]]( var_6 );
        }

        if ( !isdefined( var_2 ) )
            return;
    }
}

_id_79D2()
{
    foreach ( var_1 in level.players )
    {
        if ( !isdefined( var_1 ) || !isdefined( var_1.sessionstate ) || var_1.sessionstate == "spectator" )
            continue;

        var_1 thread maps\mp\gametypes\_gamelogic::_id_9412();
    }
}

replacehintstringclient( var_0, var_1 )
{
    var_2 = self _meth_844A( "ui_hintstring_client_text_replacement" );
    var_3 = 0;
    var_4 = get_all_override_table_rows_given_matching_original( var_0 );

    foreach ( var_6 in var_4 )
        var_3 = var_3 | 1 << var_6;

    if ( isdefined( var_1 ) )
    {
        var_8 = get_override_table_row_given_matching_original_and_override( var_0, var_1 );
        var_9 = 1 << var_8;
        var_2 = var_2 & ~var_3;
        var_2 = var_2 | var_9;
    }
    else
        var_2 = var_2 & ~var_3;

    self _meth_82FF( "ui_hintstring_client_text_replacement", var_2 );
}

get_override_table_row_given_matching_original_and_override( var_0, var_1 )
{
    return get_override_table_matching_rows_internal( var_0, var_1 );
}

get_all_override_table_rows_given_matching_original( var_0 )
{
    return get_override_table_matching_rows_internal( var_0, undefined );
}

get_override_table_matching_rows_internal( var_0, var_1 )
{
    var_2 = [];

    if ( !isdefined( var_0 ) )
        return [];

    if ( !isdefined( level._id_79C4 ) )
        return [];

    if ( !isdefined( level._id_79C4.interact_client_text_overrides_table ) )
    {
        var_3 = [];
        var_4 = _func_27A( "mp/raid_interact_client_text_overrides.csv" );

        for ( var_5 = 0; var_5 < var_4; var_5++ )
        {
            var_3[var_5] = spawnstruct();
            var_3[var_5].original = _func_1B0( "mp/raid_interact_client_text_overrides.csv", var_5, 0 );
            var_3[var_5].override = _func_1B0( "mp/raid_interact_client_text_overrides.csv", var_5, 1 );
        }

        level._id_79C4.interact_client_text_overrides_table = var_3;
    }

    foreach ( var_8, var_7 in level._id_79C4.interact_client_text_overrides_table )
    {
        if ( var_7.original == var_0 )
        {
            if ( isdefined( var_1 ) )
            {
                if ( var_7.override == var_1 )
                    return var_8;
            }
            else
                var_2[var_2.size] = var_8;
        }
    }

    if ( var_2.size == 0 )
    {
        var_9 = _func_36E( var_0 );
        var_10 = "undefined";

        if ( isdefined( var_1 ) )
            var_10 = _func_36E( var_1 );
    }

    return var_2;
}

raid_spawn_tag_origin()
{
    if ( isdefined( level._id_5FEB ) )
        var_0 = spawn( "script_model", level._id_5FEB );
    else
        var_0 = spawn( "script_model", ( 0, 0, 0 ) );

    var_0 setmodel( "tag_origin" );

    if ( isdefined( self.origin ) )
        var_0.origin = self.origin;

    if ( isdefined( self.angles ) )
        var_0.angles = self.angles;

    return var_0;
}
