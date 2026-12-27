// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    if ( !isdefined( level._id_54D0 ) )
    {
        maps\mp\_utility::gameflaginit( "finished_intro_vignette_allies", 1 );
        maps\mp\_utility::gameflaginit( "finished_intro_vignette_axis", 1 );
        return;
    }

    maps\mp\_utility::gameflaginit( "started_vignettes", 0 );
    maps\mp\_utility::gameflaginit( "finished_intro_vignette_allies", 0 );
    maps\mp\_utility::gameflaginit( "finished_intro_vignette_axis", 0 );
    level.disableprespawnspectator = 1;
    level._id_A6BC = ::_id_A6BA;
    level._id_6BA7 = ::_id_6BA7;
    level.onspawnspectatorgamemode = ::onspawnspectatorgamemode;
    level._id_495C = ::_id_75E9;
    level._id_75E7 = ::_id_75E6;
    level._id_4526 = ::_id_4526;
    level._id_36C1 = ::_id_36C1;
    animscripts\notetracks_common::_id_7BF0();
    level thread onintrovignettescomplete();
}

_id_5310()
{
    if ( !isdefined( level._id_54D0 ) )
    {
        level._id_54D0 = [];
        level._id_54D0["allies"] = spawnstruct();
        level._id_54D0["axis"] = spawnstruct();
    }
}

_id_5325()
{
    if ( !isdefined( level._id_6C86 ) )
    {
        level._id_6C86 = [];
        level._id_6C86["allies"] = spawnstruct();
        level._id_6C86["axis"] = spawnstruct();
    }
}

_id_A6BA()
{
    maps\mp\_utility::gameflagset( "started_vignettes" );
    level thread _id_54D0( "allies" );
    level thread _id_54D0( "axis" );
}

_id_6BA7()
{
    thread maps\mp\gametypes\raid::_id_6BA7();
    thread _id_6BA8();
}

onintrovignettescomplete()
{
    maps\mp\_utility::gameflagwait( "finished_intro_vignette_allies" );
    maps\mp\_utility::gameflagwait( "finished_intro_vignette_axis" );
    level.disableprespawnspectator = 0;
}

_id_6BA8()
{
    waittillframeend;

    if ( getdvarint( "scr_raid_introvignette", 1 ) == 0 )
        return;

    if ( !_func_1EF( self ) )
    {
        thread _id_54ED( "allies" );
        thread _id_54ED( "axis" );
    }
}

onspawnspectatorgamemode()
{
    thread introvignettespectatorthink();
}

_id_54E8()
{
    if ( !isplayer( self ) )
        return;

    var_0 = _func_19B( self );
    var_0 setshader( "black", 640, 480 );
    var_0.sort = 1;
    var_0._id_00C6 = "fullscreen";
    var_0._id_01CA = "fullscreen";
    var_0.alpha = 1;
    var_0.foreground = 1;
    self._id_54EC = var_0;
    _id_02F2::_id_8A9D( "mp_war_black", 0.1, 1.0 );
}

_id_54EF()
{
    if ( isdefined( self._id_54EC ) )
    {
        self._id_54EC destroy();
        _id_02F2::_id_8A9F( "mp_war_black", 0.0 );
    }
}

_id_54EB( var_0, var_1 )
{
    if ( isdefined( self._id_54EC ) )
    {
        if ( var_0 > 0.0 )
            wait( var_0 );

        self._id_54EC fadeovertime( var_1 );
        self._id_54EC.alpha = 0;
        _id_02F2::_id_8A9E( "mp_war_black", 0.0, var_1 );
        wait( var_1 );

        if ( isdefined( self._id_54EC ) )
            self._id_54EC destroy();

        _id_02F2::_id_8A9F( "mp_war_black", 0.0 );
    }
}

_id_54D0( var_0 )
{
    if ( !isdefined( level._id_54D0 ) || !isdefined( level._id_54D0[var_0] ) )
        return;

    if ( getdvarint( "scr_raid_introvignette", 1 ) == 0 )
    {
        maps\mp\_utility::gameflagset( "finished_intro_vignette_" + var_0 );
        return;
    }

    var_1 = level._id_54D0[var_0]._id_8097;
    var_2 = level._id_54D0[var_0]._id_8F53;

    if ( !isdefined( var_2 ) )
        return;

    var_3 = var_2.origin;

    if ( !isdefined( var_3 ) )
        var_3 = ( 0, 0, 0 );

    var_4 = var_2.angles;

    if ( !isdefined( var_4 ) )
        var_4 = ( 0, 0, 0 );

    var_5 = _id_050D::_id_46A0( game[level._id_54D0[var_0]._id_08F2] );
    var_5 = common_scripts\utility::array_randomize( var_5 );
    var_6 = level._id_54D0[var_0]._id_73B4;
    var_7 = [];

    for ( var_8 = 0; var_8 < 18; var_8++ )
    {
        var_9 = spawnstruct();

        if ( var_8 < 6 )
        {
            var_9._id_13B3 = spawn( "script_model", var_3 );
            var_9._id_13B3 setmodel( "usa_hubd_org1" );

            if ( isdefined( level._id_54D0[var_0].bot_costume ) )
                var_9._id_13B3 _meth_84C7( level._id_54D0[var_0].bot_costume, var_0 );
            else
            {
                var_10 = _func_283();
                var_9._id_13B3 _meth_84C7( var_10, var_0 );
            }

            var_9._id_13B3 animscripts\notetracks_common::_id_831D( var_6[var_8], var_3, var_4, "avatar" );

            if ( isdefined( level._id_54D0[var_0]._id_13B7 ) )
                var_9._id_13B3 thread [[ level._id_54D0[var_0]._id_13B7 ]]( var_8, "avatar" );

            if ( isdefined( level._id_54D0[var_0].basecostume ) && isdefined( level._id_54D0[var_0].forceavatars ) && common_scripts\utility::_id_562E( level._id_54D0[var_0].forceavatars[var_8] ) )
            {
                var_9._id_13B3 _meth_84C7( level._id_54D0["axis"].basecostume, var_0 );

                if ( !common_scripts\utility::_id_562E( level._id_54D0[var_0].forceavatarsweaponless ) )
                {
                    var_11 = "m1garand_mp";

                    if ( var_0 == "axis" )
                        var_11 = "mp40_mp";

                    var_12 = var_0;

                    if ( common_scripts\utility::_id_562E( level._id_9565 ) && game["switchedsides"] )
                        var_12 = maps\mp\_utility::getotherteam( var_0 );

                    var_13 = spawn( "weapon_" + var_11, ( 0, 0, 0 ), 1 );
                    var_13 thread _id_0502::_id_8C21( var_12, 0 );
                    var_13 _meth_8055( var_9._id_13B3, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
                    var_13 thread _id_0502::_id_2FA6();
                    var_9._id_7490 = var_13;
                }
            }
            else if ( common_scripts\utility::_id_562E( level._id_54D0[var_0].showfullteam ) )
            {

            }
            else
                var_9._id_13B3 _meth_805C();
        }

        var_14 = var_8 % var_5.size;
        var_9._id_907B = var_5[var_14].origin;
        var_9._id_9029 = var_5[var_14].angles;
        var_9.player = undefined;
        var_9._id_13AF = 1;
        var_7[var_8] = var_9;
    }

    level._id_54D0[var_0].origin = var_3;
    level._id_54D0[var_0].angles = var_4;
    level._id_54D0[var_0]._id_0EC2 = var_1;
    level._id_54D0[var_0].starttime = gettime();
    level._id_54D0[var_0]._id_36ED = gettime() + var_1 * 1000;
    level._id_54D0[var_0]._id_8CA7 = var_7;
    level._id_54D0[var_0]._id_08BE = 1;
    level thread _id_54E6( var_0 );
    level thread _id_54F3( var_0 );
    _id_09AE( "m1garand_mp", 1 );

    foreach ( var_16 in level.players )
    {
        if ( maps\mp\_utility::isreallyalive( var_16 ) )
            var_16 thread _id_54ED( var_0 );
    }

    var_18 = "ui_war_vignette_active_" + var_0;
    _func_032( var_18, 1 );

    if ( isdefined( level._id_54D0[var_0]._id_92D5 ) )
        level thread [[ level._id_54D0[var_0]._id_92D5 ]]();

    if ( common_scripts\utility::_id_562E( level._id_54D0[var_0]._id_6F27 ) )
    {
        _func_032( "ui_war_pause_timer", 1 );
        maps\mp\gametypes\_gamelogic::_id_6F27();
    }

    wait( var_1 );

    foreach ( var_16 in level.players )
    {
        if ( maps\mp\_utility::isreallyalive( var_16 ) )
            var_16 thread _id_54EE( var_0 );
    }

    if ( isdefined( level._id_54D0[var_0].basecostume ) )
    {
        foreach ( var_22 in var_7 )
        {
            if ( isdefined( var_22.player ) )
                continue;

            if ( isdefined( var_22._id_7490 ) )
                var_22._id_7490 _meth_8511();

            if ( isdefined( var_22._id_13B3 ) )
                var_22._id_13B3 _meth_8511();
        }
    }

    var_24 = level._id_54D0[var_0]._id_1F02;
    var_25 = level._id_54D0[var_0]._id_6F27;
    var_26 = level._id_54D0[var_0]._id_765B;
    var_27 = level._id_54D0[var_0]._id_2381;
    level._id_54D0[var_0]._id_08BE = 0;
    maps\mp\_utility::gameflagset( "finished_intro_vignette_" + var_0 );
    _id_7CDC( "m1garand_mp" );

    if ( common_scripts\utility::_id_562E( var_25 ) )
    {
        _func_032( "ui_war_pause_timer", 0 );
        maps\mp\gametypes\_gamelogic::_id_7DFC();
    }

    if ( isdefined( var_26 ) )
        level thread [[ var_26 ]]();

    introvignette_fov_precleanup( var_0 );

    foreach ( var_22 in var_7 )
    {
        if ( isdefined( var_22._id_7490 ) )
        {
            var_22._id_7490 thread _id_0502::_id_3669();
            var_22._id_7490 delete();
        }

        if ( isdefined( var_22._id_13B3 ) )
            var_22._id_13B3 thread introvignette_delayeddeleteavatar();
    }

    if ( isdefined( var_24 ) )
        var_24 delete();

    if ( isdefined( var_27 ) )
        level thread [[ var_27 ]]();

    _func_032( var_18, 0 );

    foreach ( var_31 in level._id_79AE._id_08DB )
        var_31._id_A4BF[var_0] = gettime();
}

introvignette_delayeddeleteavatar()
{
    self setmodel( "tag_origin" );
    waitframe();
    self delete();
}

introvignette_fov_precleanup( var_0 )
{
    if ( game["switchedsides"] )
        var_0 = maps\mp\_utility::getotherteam( var_0 );

    var_1 = _id_0502::_id_4627( var_0 );

    foreach ( var_3 in var_1 )
        var_3 _meth_8036( 1, 0.5 );
}

introvignetteactiveforplayer( var_0 )
{
    foreach ( var_2 in level._id_54D0 )
    {
        if ( game[var_2._id_08F2] == var_0.team )
            return common_scripts\utility::_id_562E( var_2._id_08BE );
    }
}

_id_54ED( var_0 )
{
    self endon( "disconnect" );

    if ( !isdefined( level._id_54D0 ) || !isdefined( level._id_54D0[var_0] ) )
        return;

    if ( self.team != game[level._id_54D0[var_0]._id_08F2] )
        return;

    if ( isdefined( self._id_54EC ) )
        return;

    if ( maps\mp\_utility::gameflag( "finished_intro_vignette_" + var_0 ) )
        return;

    if ( level._id_7691 > 0 )
        _id_54E8();

    var_1 = self.team;

    if ( !maps\mp\_utility::gameflag( "prematch_waitforplayers_done" ) )
        maps\mp\_utility::gameflagwait( "prematch_waitforplayers_done" );

    if ( var_1 != self.team )
        var_0 = maps\mp\_utility::getotherteam( var_0 );

    while ( !isdefined( level._id_54D0 ) || !isdefined( level._id_54D0[var_0] ) || !common_scripts\utility::_id_562E( level._id_54D0[var_0]._id_08BE ) )
        waitframe();

    if ( maps\mp\_utility::gameflag( "finished_intro_vignette_" + var_0 ) )
        return;

    if ( isdefined( self._id_54F0 ) )
        return;

    _id_54E3( var_0 );
}

_id_54E3( var_0 )
{
    for ( var_1 = 0; var_1 < 18; var_1++ )
    {
        if ( level._id_54D0[var_0]._id_8CA7[var_1]._id_13AF )
            break;
    }

    if ( isdefined( level._id_54D0[var_0]._id_8CA7[var_1] ) )
    {
        level._id_54D0[var_0]._id_8CA7[var_1]._id_13AF = 0;
        level._id_54D0[var_0]._id_8CA7[var_1].player = self;
        self._id_54F0 = var_1;
    }

    if ( var_1 < 0 || var_1 >= 6 )
    {
        if ( isplayer( self ) )
            thread _id_54E2( var_0, var_1 );

        return;
    }

    var_3 = self.team;

    if ( common_scripts\utility::_id_562E( level._id_9565 ) && game["switchedsides"] )
        var_3 = maps\mp\_utility::getotherteam( self.team );

    var_4 = game[level._id_54D0[var_0]._id_08F2];
    level._id_54D0[var_0]._id_8CA7[var_1]._id_13B3 _meth_84C7( self._id_267E, var_3 );
    level._id_54D0[var_0]._id_8CA7[var_1]._id_13B3 thread _id_0502::_id_8C21( var_4, 0 );
    level._id_54D0[var_0]._id_8CA7[var_1]._id_13B3 _meth_8384( self );

    if ( isdefined( level._id_54D0[var_0].setthreatdetectedfunc ) )
        level._id_54D0[var_0]._id_8CA7[var_1]._id_13B3 [[ level._id_54D0[var_0].setthreatdetectedfunc ]]();

    if ( !common_scripts\utility::_id_562E( level._id_54D0[var_0].forceavatarsweaponless ) && !common_scripts\utility::_id_562E( level._id_54D0[var_0]._id_8CA7[var_1].forceweaponless ) )
    {
        var_5 = _id_470D( "m1garand_mp" );

        if ( var_5 != "none" )
        {
            var_6 = spawn( "weapon_" + var_5, ( 0, 0, 0 ), 1 );
            var_6 thread _id_0502::_id_8C21( var_4, 0 );
            var_6 _meth_8055( level._id_54D0[var_0]._id_8CA7[var_1]._id_13B3, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
            var_6 thread _id_0502::_id_2FA6();

            if ( isdefined( level._id_54D0[var_0]._id_8CA7[var_1]._id_7490 ) )
                level._id_54D0[var_0]._id_8CA7[var_1]._id_7490 delete();

            level._id_54D0[var_0]._id_8CA7[var_1]._id_7490 = var_6;
        }
    }

    thread _id_54F1( var_0 );
    thread _id_54F2( var_0 );
    var_7 = level._id_54D0[var_0]._id_1F02;
    var_8 = "tag_player";
    var_9 = var_7 gettagorigin( var_8 );
    var_10 = var_7 _meth_8181( var_8 );
    self _meth_833E( var_10 );
    self _meth_81E2( var_7, var_8 );

    if ( isdefined( level._id_54D0[var_0]._id_1F04 ) )
        self thread [[ level._id_54D0[var_0]._id_1F04 ]]( var_0 );

    if ( isdefined( level._id_54D0[var_0]._id_73E6 ) )
        self thread [[ level._id_54D0[var_0]._id_73E6 ]]( var_1 );

    self _meth_8003();
    thread _id_54EB( 0.0, 3.0 );
    thread _id_54E9( var_0 );
    var_11 = ( level._id_54D0[var_0]._id_36ED - gettime() ) / 1000;
    thread maps\mp\gametypes\raid::_id_9026( var_11 + 3.0 );
}

_id_54E2( var_0, var_1 )
{
    thread _id_54F2( var_0 );
    var_2 = level._id_54D0[var_0]._id_1F02;
    var_3 = "tag_player";
    var_4 = var_2 gettagorigin( var_3 );
    var_5 = var_2 _meth_8181( var_3 );
    self _meth_833E( var_5 );
    self _meth_81E2( var_2, var_3 );

    if ( isdefined( level._id_54D0[var_0]._id_1F04 ) )
        self thread [[ level._id_54D0[var_0]._id_1F04 ]]( var_0 );

    if ( isdefined( level._id_54D0[var_0]._id_73E6 ) )
        self thread [[ level._id_54D0[var_0]._id_73E6 ]]( var_1 );

    self _meth_8003();
    thread _id_54EB( 0.0, 3.0 );
    thread _id_54E9( var_0 );
    var_6 = ( level._id_54D0[var_0]._id_36ED - gettime() ) / 1000;
    thread maps\mp\gametypes\raid::_id_9026( var_6 + 3.0 );
}

_id_54E9( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "joined_spectators" );
    self _meth_8322();
    self _meth_8546( 0 );
    self _meth_812C( 0 );

    for (;;)
    {
        var_1 = level common_scripts\utility::_id_A715( "prematch_done", "finished_intro_vignette_" + var_0 );

        if ( isdefined( var_1 ) && var_1 == "finished_intro_vignette_" + var_0 )
            break;

        self _meth_8322();
        self _meth_8546( 0 );
        self _meth_812C( 0 );
    }

    self _meth_8323();
    self _meth_8546( 1 );
    self _meth_812C( 1 );
}

_id_9539( var_0, var_1, var_2, var_3 )
{
    self notify( "wait_raidvig_costume_swap" );
    self endon( "wait_raidvig_costume_swap" );
    self endon( "death" );

    if ( isdefined( self._id_98D0 ) )
        self._id_98D0 delete();

    self._id_98D0 = spawn( "script_model", ( 0, 0, 0 ) );
    self._id_98D0 _meth_805C();
    self._id_98D0 _meth_84C7( var_0, var_1 );

    while ( !self._id_98D0 _meth_86A6() )
        waitframe();

    self._id_98D0 delete();
    self._id_98D0 = undefined;
    self _meth_84C7( var_0, var_1 );

    if ( isdefined( var_2 ) )
        var_2 _meth_848E( var_3 );
}

_id_54F3( var_0 )
{
    level endon( "finished_intro_vignette_" + var_0 );
    level waittill( "game_ended" );

    foreach ( var_2 in level.players )
        var_2 notify( "game_ended" );
}

_id_54F1( var_0 )
{
    level endon( "finished_intro_vignette_" + var_0 );
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "joined_spectators" );
    var_1 = self._id_54F0;
    var_2 = var_0;

    for (;;)
    {
        self waittill( "changed_class" );
        var_3 = _id_470D( "m1garand_mp" );
        var_4 = level._id_54D0[var_0]._id_8CA7[var_1]._id_7490;
        level._id_54D0[var_0]._id_8CA7[var_1]._id_13B3 thread _id_9539( self._id_267E, var_2, var_4, var_3 );
    }
}

introvignettespectatorthink()
{
    self endon( "joined_team" );
    self endon( "game_ended" );
    self endon( "disconnect" );

    if ( isdefined( level.spectatorspawnedforintrovignettesfunc ) )
        self [[ level.spectatorspawnedforintrovignettesfunc ]]();

    waitframe();

    if ( level._id_7691 == 0 )
        return;

    maps\mp\_utility::gameflagwait( "started_vignettes" );
    var_0 = undefined;

    for (;;)
    {
        var_1 = self _meth_829F();

        if ( isdefined( var_0 ) && !isdefined( var_1 ) )
        {
            self _meth_84B7( 22.0, 29.301 );
            self _meth_84B5();
        }

        if ( maps\mp\_utility::gameflag( "finished_intro_vignette_allies" ) && maps\mp\_utility::gameflag( "finished_intro_vignette_axis" ) )
            return;

        var_0 = var_1;
        waitframe();
    }
}

_id_54F2( var_0 )
{
    level endon( "finished_intro_vignette_" + var_0 );
    var_1 = self._id_54F0;
    var_2 = common_scripts\utility::_id_A716( "disconnect", "joined_team", "joined_spectators", "game_ended" );

    if ( isdefined( var_1 ) )
    {
        if ( var_1 < 6 )
        {
            if ( isdefined( level._id_54D0[var_0]._id_8CA7[var_1]._id_7490 ) )
            {
                level._id_54D0[var_0]._id_8CA7[var_1]._id_7490 thread _id_0502::_id_3669();
                level._id_54D0[var_0]._id_8CA7[var_1]._id_7490 delete();
            }

            level._id_54D0[var_0]._id_8CA7[var_1]._id_13B3 _id_0502::_id_8C20();
            level._id_54D0[var_0]._id_8CA7[var_1]._id_13B3 _meth_805C();
        }

        level._id_54D0[var_0]._id_8CA7[var_1]._id_13AF = 1;
        level._id_54D0[var_0]._id_8CA7[var_1].player = undefined;
    }

    if ( isdefined( self ) )
    {
        self._id_54F0 = undefined;
        self _meth_8057();
        self _meth_81E3();
        self _meth_84B7( 22.0, 29.301 );
        self _meth_84B5();
        self _meth_8004();
        self _meth_8323();
        self _meth_8546( 1 );
        self _meth_812C( 1 );
        _id_54EF();
        var_3 = maps\mp\gametypes\_playerlogic::_id_4651();
        self _meth_82CB( var_3.origin, var_3.angles );
        self _meth_826B( var_3.origin, var_3.angles );
        maps\mp\_utility::_id_A165( "spectator" );

        if ( var_2 != "joined_spectators" )
            self._id_3A61 = 1;

        self _meth_8036( 1, 0 );
    }
}

cam_shot_wait_func()
{
    self endon( "end_shot" );
    self waittillmatch( "camRig", "end" );
}

_id_54E6( var_0 )
{
    level endon( "game_ended" );
    level endon( "finished_intro_vignette_" + var_0 );
    var_1 = level._id_54D0[var_0]._id_1F03;
    var_2 = level._id_54D0[var_0]._id_1F05;
    var_3 = level._id_54D0[var_0].origin;
    var_4 = level._id_54D0[var_0].angles;

    for ( var_5 = 0; var_5 < var_1.size; var_5++ )
    {
        var_6 = var_1[var_5];
        var_7 = var_2[var_5];
        var_8 = spawn( "script_model", var_3 );
        var_8 setmodel( "tag_player" );
        var_9 = game[level._id_54D0[var_0]._id_08F2];
        var_8.camriganim = var_6;
        var_8 animscripts\notetracks_common::_id_831D( var_6, var_3, var_4, "camRig", var_9 );
        var_8 thread _id_54E7( var_0, "camRig" );
        level._id_54D0[var_0]._id_1F02 = var_8;
        level._id_54D0[var_0]._id_1F04 = var_7;
        level._id_54D0[var_0]._id_1F07 = gettime();
        var_10 = level._id_54D0[var_0]._id_1F02;
        var_11 = "tag_player";
        var_12 = var_10 gettagorigin( var_11 );
        var_13 = var_10 _meth_8181( var_11 );

        foreach ( var_15 in level.players )
        {
            if ( isdefined( var_15 ) && isdefined( var_15.team ) && var_15.team == game[level._id_54D0[var_0]._id_08F2] && isdefined( var_15._id_54F0 ) )
            {
                var_15 _meth_808C();
                var_15 _meth_833E( var_13 );
                var_15 _meth_81E2( var_10, var_11 );

                if ( isdefined( var_7 ) )
                    var_15 thread [[ var_7 ]]( var_0 );
            }
        }

        var_8 cam_shot_wait_func();
        level notify( "next_shot_anim_" + var_0 );
        var_8 common_scripts\utility::_id_2CBE( 0.05, ::delete );
    }
}

_id_54E7( var_0, var_1 )
{
    self endon( "death" );
    var_2 = game[level._id_54D0[var_0]._id_08F2];

    for (;;)
    {
        self waittill( var_1, var_3 );

        switch ( var_3 )
        {
            case "cam_fade_start":
                var_4 = _id_0502::_id_4627( var_2 );

                foreach ( var_6 in var_4 )
                    var_6 thread _id_54EA( var_0 );

                break;
            case "end_shot":
                self notify( "end_shot" );
                break;
        }
    }
}

_id_54EA( var_0 )
{
    var_1 = ( level._id_54D0[var_0]._id_36ED - gettime() ) / 1000.0;

    if ( var_1 <= 0 )
        return;

    var_2 = _func_19B( self );
    var_2 setshader( "black", 640, 480 );
    var_2.sort = 1;
    var_2._id_00C6 = "fullscreen";
    var_2._id_01CA = "fullscreen";
    var_2.alpha = 0;
    var_2.foreground = 1;
    var_2 fadeovertime( var_1 );
    var_2.alpha = 1;
    var_2 endon( "death" );
    maps\mp\_utility::gameflagwait( "finished_intro_vignette_" + var_0 );
    var_3 = 1.0;

    if ( !isdefined( var_2 ) )
        return;

    var_2 fadeovertime( var_3 );
    var_2.alpha = 0;
    wait( var_3 );

    if ( !isdefined( var_2 ) )
        return;

    var_2 destroy();
}

_id_54EE( var_0 )
{
    if ( self.team != game[level._id_54D0[var_0]._id_08F2] )
        return;

    var_1 = self._id_54F0;

    if ( isdefined( var_1 ) )
    {
        if ( var_1 < 6 )
        {
            var_2 = level._id_54D0[var_0]._id_8CA7[var_1]._id_13B3;
            var_3 = level._id_54D0[var_0]._id_8CA7[var_1]._id_7490;
            var_2 _id_0502::_id_8C20();
            var_2 _meth_8511();

            if ( isdefined( var_3 ) )
            {
                var_3 _id_0502::_id_8C20();
                var_3 _meth_8511();
            }
        }

        self.spawnpos_postraidvignette = level._id_54D0[var_0]._id_8CA7[var_1]._id_907B;
        self setorigin( level._id_54D0[var_0]._id_8CA7[var_1]._id_907B, 1 );
        self _meth_833E( level._id_54D0[var_0]._id_8CA7[var_1]._id_9029 );
    }

    self _meth_8057();
    self _meth_81E3();
    self _meth_84B7( 22.0, 29.301 );
    self _meth_84B5();
    self _meth_8004();
    self _meth_8323();
    self _meth_8546( 1 );
    self _meth_812C( 1 );
    self._id_54F0 = undefined;
}

_id_3187( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( var_0.size == 0 )
    {

    }
    else
    {

    }

    var_6 = spawnstruct();
    var_6._id_3EF7 = var_1;
    var_6._id_3DA3 = var_2;
    var_6._id_3DA5 = var_3;
    var_6._id_0F19 = var_4;
    var_6._id_99FA = var_5;
    var_0[var_0.size] = var_6;
    return var_0;
}

_id_318A( var_0, var_1 )
{
    for ( var_2 = var_0.size - 1; var_2 >= 0; var_2-- )
    {
        if ( var_1 >= var_0[var_2]._id_99FA )
            return var_2;
    }

    return 0;
}

_id_3188( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = undefined;

    if ( isdefined( level._id_1F02 ) && isdefined( level._id_1F07 ) )
    {
        var_2 = level._id_1F02;
        var_3 = level._id_1F07;
    }
    else
    {
        var_2 = level._id_54D0[var_0]._id_1F02;
        var_3 = level._id_54D0[var_0]._id_1F07;
    }

    var_2 endon( "death" );
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "joined_spectators" );
    var_4 = ( gettime() - var_3 ) / 1000.0;
    var_5 = _id_318A( var_1, var_4 );

    for ( var_6 = var_5; var_6 < var_1.size; var_6++ )
    {
        var_7 = var_1[var_6]._id_3EF7;
        var_8 = var_1[var_6]._id_3DA3;
        var_9 = var_1[var_6]._id_3DA5;
        var_10 = var_1[var_6]._id_0F19;
        self _meth_84B4();
        self _meth_84B7( var_7, var_8, var_9, var_10 );

        if ( var_6 < var_1.size - 1 )
        {
            var_11 = var_1[var_6 + 1]._id_99FA;
            var_12 = var_11 - var_4;
            wait( var_12 );
            var_4 = ( gettime() - var_3 ) / 1000.0;
        }
    }
}

#using_animtree("raids");

fovnotetracksaddtolistall( var_0, var_1 )
{
    if ( _func_1EF( self ) )
        return;

    var_2 = [];

    if ( _func_031( var_0 ) )
    {
        var_4 = _func_2CB( #animtree, var_0 );

        if ( !isdefined( var_4 ) )
            return;
    }
    else
        var_4 = var_0;

    var_5 = _func_065( var_4 );
    var_3 = _func_2C7( var_4, "fov", 1 );

    foreach ( var_7 in var_3 )
    {
        var_8 = var_7["name"];
        var_9 = var_7["time"] * var_5;
        var_2 = fovnotetracksaddtolist( var_2, var_8, var_9 );
    }

    thread fovnotetrackscamfunccommon( var_1, var_2 );
}

fovnotetracksaddtolist( var_0, var_1, var_2 )
{
    if ( var_0.size == 0 )
    {

    }
    else
    {

    }

    var_3 = spawnstruct();
    var_3.fovnotetrack = var_1;
    var_3._id_99FA = var_2;
    var_0[var_0.size] = var_3;
    return var_0;
}

fovgetcurindexfortimeoffset( var_0, var_1 )
{
    for ( var_2 = var_0.size - 1; var_2 >= 0; var_2-- )
    {
        if ( var_1 >= var_0[var_2]._id_99FA )
            return var_2;
    }

    return 0;
}

fovnotetrackscamfunccommon( var_0, var_1 )
{
    if ( _func_1EF( self ) )
        return;

    var_2 = undefined;
    var_3 = undefined;

    if ( isdefined( level._id_1F02 ) && isdefined( level._id_1F07 ) )
    {
        var_2 = level._id_1F02;
        var_3 = level._id_1F07;
    }
    else
    {
        var_2 = level._id_54D0[var_0]._id_1F02;
        var_3 = level._id_54D0[var_0]._id_1F07;
    }

    var_2 endon( "death" );
    self endon( "disconnect" );
    self endon( "joined_team" );
    self endon( "joined_spectators" );
    var_4 = ( gettime() - var_3 ) / 1000.0;
    var_5 = fovgetcurindexfortimeoffset( var_1, var_4 );

    for ( var_6 = var_5; var_6 < var_1.size; var_6++ )
    {
        var_7 = var_1[var_6].fovnotetrack;
        thread animscripts\notetracks_common::_id_67B2( var_7, "dummy", [ self ] );

        if ( var_6 < var_1.size - 1 )
        {
            var_8 = var_1[var_6 + 1]._id_99FA;
            var_9 = var_8 - var_4;
            wait( var_9 );
            var_4 = ( gettime() - var_3 ) / 1000.0;
        }
    }
}

_id_75E9()
{
    _id_75E8();
}

_id_75E6()
{
    _id_75E8();
}

_id_4526()
{
    if ( isdefined( level._id_541F ) )
        return level._id_541F;
    else
    {
        var_0 = getentarray( "mp_global_intermission", "classname" );
        return var_0[0];
    }
}

_id_36C1()
{
    var_0 = [ "mp40_mp", "m1garand_mp" ];

    foreach ( var_2 in level.players )
    {
        var_2 _meth_8533( 1 );
        var_3 = var_0;
        var_4 = [ "custom1", "custom2", "custom3", "custom4", "custom5", "class0", "class1", "class2", "class3", "class4" ];

        foreach ( var_6 in var_4 )
        {
            var_7 = var_2 maps\mp\gametypes\_class::_id_455F( var_2.team, var_6, undefined, undefined, 1 );
            var_3[var_3.size] = var_7._id_76F8;
        }

        var_2 _meth_8512( var_3 );
    }
}

_id_75E8()
{
    var_0 = _id_0502::_id_797A();

    if ( !isdefined( var_0 ) || var_0 == "none" || var_0 == "" || var_0 == "tie" )
        return;

    level thread _id_7FE2( var_0 );
    maps\mp\gametypes\_hostmigration::_id_A6F5( 7 );
    _id_1E25();
}

_id_1E25()
{
    if ( isdefined( level._id_1F02 ) )
    {
        var_0 = level._id_1F08;
        var_1 = spawnstruct();
        var_1.origin = level._id_1F02 gettagorigin( var_0 );
        var_1.angles = level._id_1F02 _meth_8181( var_0 );
        level._id_541F = var_1;
    }
}

_id_7FE2( var_0, var_1 )
{
    level endon( "game_ended" );
    level notify( "game_end_vignette" );

    if ( !isdefined( level._id_6C86 ) || !isdefined( level._id_6C86[var_0] ) )
        return;

    var_2 = level._id_6C86[var_0]._id_8097;
    var_3 = level._id_6C86[var_0]._id_8F53;

    if ( !isdefined( var_3 ) )
        return;

    var_4 = var_3.origin;

    if ( !isdefined( var_4 ) )
        var_4 = ( 0, 0, 0 );

    var_5 = var_3.angles;

    if ( !isdefined( var_5 ) )
        var_5 = ( 0, 0, 0 );

    level._id_6C86[var_0].origin = var_4;
    level._id_6C86[var_0].angles = var_5;
    level._id_6C86[var_0]._id_0EC2 = var_2;
    level._id_6C86[var_0].starttime = gettime();
    level._id_6C86[var_0]._id_36ED = gettime() + var_2 * 1000;
    level._id_6C86[var_0]._id_08BE = 1;
    level thread _id_6C96( var_0 );
    common_scripts\utility::_id_0F71( level.players, ::_meth_8003 );

    if ( isdefined( level._id_6C86[var_0]._id_92D5 ) )
        level thread [[ level._id_6C86[var_0]._id_92D5 ]]();

    _id_2382( var_0, var_1 );
    wait( var_2 );

    if ( isdefined( level._id_6C86[var_0].prewaitcleanupfunc ) )
        level thread [[ level._id_6C86[var_0].prewaitcleanupfunc ]]();

    if ( !isdefined( var_1 ) || !var_1 )
        wait 30;

    level notify( "game_end_vignette_done" );
    var_6 = level._id_6C86[var_0]._id_2381;
    level._id_6C86[var_0]._id_08BE = 0;

    if ( isdefined( var_6 ) )
        level thread [[ var_6 ]]();

    foreach ( var_8 in level.players )
    {
        var_8 _meth_8004();
        var_8 _meth_81E3();
        var_8 _meth_84B7( 22.0, 29.301 );
        var_8 _meth_84B5();
    }

    level notify( "game_end_vignette_done" );
}

spectatorspawnedforintrovignettes()
{
    self _meth_8036( 1, 0 );
}

_id_6C96( var_0 )
{
    level endon( "game_end_vignette_done" );
    var_1 = level._id_6C86[var_0]._id_1F03;
    var_2 = level._id_6C86[var_0]._id_1F05;
    var_3 = level._id_6C86[var_0].origin;
    var_4 = level._id_6C86[var_0].angles;
    var_5 = level._id_6C86[var_0]._id_1F06;
    var_6 = level._id_6C86[var_0]._id_1F08;

    if ( !isdefined( var_5 ) )
        var_5 = "tag_player";

    if ( !isdefined( var_6 ) )
        var_6 = "tag_player";

    for ( var_7 = 0; var_7 < var_1.size; var_7++ )
    {
        var_8 = var_1[var_7];
        var_9 = var_2[var_7];
        var_10 = spawn( "script_model", var_3 );
        var_10 setmodel( var_5 );
        var_11 = "all";
        var_10 animscripts\notetracks_common::_id_831D( var_8, var_3, var_4, "camRig", var_11 );
        level notify( "camRigCut", common_scripts\utility::_id_9AAD( var_7 + 1 ) );
        level._id_1F02 = var_10;
        level._id_1F08 = var_6;
        level._id_1F07 = gettime();
        var_12 = var_10;
        var_13 = var_6;
        var_14 = var_12 gettagorigin( var_13 );
        var_15 = var_12 _meth_8181( var_13 );

        foreach ( var_17 in level.players )
        {
            var_17 _meth_81E2( var_12, var_13 );

            if ( isdefined( var_9 ) )
                var_17 thread [[ var_9 ]]( var_0 );
        }

        var_10 waittillmatch( "camRig", "end" );
        var_10 common_scripts\utility::_id_2CBE( 0.05, ::delete );
    }
}

_id_2382( var_0, var_1 )
{
    level thread _id_5A55( var_0 );
    _func_021();
    var_2 = getentarray( "dropped_weapon", "targetname" );
    common_scripts\utility::_id_0F71( var_2, ::delete );

    if ( !common_scripts\utility::_id_562E( var_1 ) )
    {
        _id_04F8::_id_7CCF();
        var_3 = getentarray( "care_package", "targetname" );
        common_scripts\utility::_id_0F71( var_3, ::delete );
    }
}

_id_5A55( var_0 )
{
    level endon( "game_ended" );
    var_1 = level._id_6C86[var_0].origin;

    for (;;)
    {
        _func_380( var_1, 2000 );
        wait 0.5;
    }
}

_id_5841( var_0 )
{
    if ( var_0 == "none" )
        return 0;

    if ( !_id_0513::_id_5795( var_0 ) )
        return 0;

    if ( _id_0513::_id_5756( var_0 ) )
        return 0;

    switch ( weaponclass( var_0 ) )
    {
        case "mg":
        case "smg":
        case "rifle":
        case "sniper":
        case "spread":
            return 1;
        default:
            return 0;
    }
}

_id_470D( var_0 )
{
    var_1 = self getcurrentweapon();

    if ( _id_5841( var_1 ) )
        return var_1;

    var_2 = self getweaponlistprimaries();

    foreach ( var_4 in var_2 )
    {
        if ( _id_5841( var_4 ) )
            return var_4;
    }

    return var_0;
}

_id_7D5E()
{
    level._id_3E20 = [];
}

_id_09AE( var_0, var_1 )
{
    if ( !isdefined( level._id_3E20 ) )
        level._id_3E20 = [];

    if ( !common_scripts\utility::_id_0F79( level._id_3E20, var_0 ) )
        level._id_3E20 = common_scripts\utility::_id_0F6F( level._id_3E20, var_0 );

    if ( common_scripts\utility::_id_562E( var_1 ) )
    {
        foreach ( var_3 in level.players )
            var_3 maps\mp\gametypes\_playerlogic::_id_9457();
    }
}

_id_7CDC( var_0 )
{
    level._id_3E20 = common_scripts\utility::_id_0F93( level._id_3E20, var_0 );
}

createfakenameplate( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_3 ) )
        var_3 = 0;

    var_4 = _func_03C( "1497" );
    var_5 = _func_03C( "5390" );
    var_6 = _func_03C( "257" );
    var_7 = _func_19C( var_2 );
    var_7.x = 0.0;
    var_7.y = 0.0;

    if ( var_0 _meth_8445( "j_head" ) == -1 )
    {
        var_7 _meth_80C0( var_0 );
        var_7._id_01D9 = 0.0;
    }
    else
    {
        var_7 _meth_80C0( var_0, "j_head" );
        var_7._id_01D9 = 10.5 + var_3;
    }

    var_7._id_0134 = 1;
    var_7.color = var_4;
    var_7._id_00C6 = "center";
    var_7._id_01CA = "top";
    var_7.fontscale = 0.5;
    var_7 settext( var_1 );
    var_7.alpha = 1;
    var_7._id_009A = "default";
    var_7.glowcolor = var_6;
    var_7.glowalpha = 0;
    var_7._id_017A = 1;

    if ( !isdefined( level.fakenameplates ) )
        level.fakenameplates = [];

    level.fakenameplates[level.fakenameplates.size] = var_7;
}

deletefakenameplates()
{
    if ( isdefined( level.fakenameplates ) )
    {
        var_0 = level.fakenameplates.size;

        for ( var_1 = 0; var_1 < var_0; var_1++ )
        {
            level.fakenameplates[var_1] destroy();
            level.fakenameplates[var_1] = undefined;
        }

        level.fakenameplates = undefined;
    }
}

getmaxintroavatars()
{
    return 6;
}
