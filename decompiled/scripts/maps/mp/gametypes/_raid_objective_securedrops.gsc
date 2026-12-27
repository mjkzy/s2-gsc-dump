// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

securedropsobjectiveinit( var_0 )
{
    _id_04FF::_id_6934( var_0 );
    level.raidairdropcollision = _func_18E( "raid_securedrop_collision", "targetname" );
    level._effect["airdrop_smoke"] = loadfx( "vfx/smoke/beacon_smoke_green_long" );
    _id_04FF::_id_6983( var_0.targetname );
    var_1 = _id_04FF::_id_27DE( "A", game["attackers"], self.origin );
    var_1 _id_04D1::_id_8A60( "none" );
    var_0._id_2563 = var_1;
    var_0.numsecures = 0;
    var_0.drop_sites = [];

    foreach ( var_3 in var_0._id_982D["drop_site"] )
    {
        var_4 = 0;

        if ( isdefined( var_3._id_81E1 ) )
            var_4 = var_3._id_81E1;

        if ( !isdefined( var_0.drop_sites[var_4] ) )
            var_0.drop_sites[var_4] = [];

        var_0.drop_sites[var_4] = common_scripts\utility::_id_0F6F( var_0.drop_sites[var_4], var_3 );
    }

    foreach ( var_8, var_7 in var_0.drop_sites )
    {
        var_7 = common_scripts\utility::array_randomize( var_7 );
        var_0.drop_sites[var_8] = var_7;
    }

    var_0 thread runsecuredropsobjective();
}

securedropssite( var_0 )
{
    var_0 _meth_805C();
    var_0 _meth_80B1();
}

issiteindexlower( var_0, var_1 )
{
    if ( !isdefined( var_1._id_81E1 ) )
        return 1;

    if ( !isdefined( var_0._id_81E1 ) )
        return 0;

    return var_0._id_81E1 < var_1._id_81E1;
}

runsecuredropsobjective()
{
    level endon( "game_ended" );
    level endon( "objective_A_complete" );
    maps\mp\_utility::gameflagwait( "finished_intro_vignette_allies" );
    level._id_695E[level._id_695E.size] = ::secureobjectiveonplayerkilled;
    var_0 = 3;
    var_1 = var_0 * 1000;
    self._id_2563._id_A23F = var_1;
    self._id_2563 _id_04FF::_id_0990( self.origin, undefined, ( 0, 0, 0 ), var_1, 118, 0, 1, 0, 1, 0, undefined, undefined, undefined, undefined, var_0 );
    self._id_2563 _id_04FF::_id_860F();
    thread securedropsobjectivecleanup();
    var_2 = 0;
    var_3 = 0;

    while ( self.numsecures < var_0 )
    {
        var_4 = self.drop_sites[0];

        if ( isdefined( self.drop_sites[self.numsecures] ) )
            var_4 = self.drop_sites[self.numsecures];

        if ( var_2 >= var_4.size )
            var_2 = 0;

        var_5 = var_4[var_2];
        var_5._id_695A = self._id_695A;
        self.current_drop_site = var_5;
        thread droppackage( var_5 );
        var_6 = level common_scripts\utility::_id_A715( "attackers_secure_drop", "defenders_secure_drop", "securedrop_timeout" );
        var_2++;

        if ( var_6 == "attackers_secure_drop" )
        {
            self.numsecures++;
            var_7 = self.numsecures * 1000;
            self._id_2563 _id_04FF::_id_8615( var_7 );
        }

        if ( self.numsecures < var_0 )
        {
            _id_04FF::_id_79B2( self._id_695A );
            wait 2;
        }
    }

    level._id_695E = common_scripts\utility::_id_0F93( level._id_695E, ::secureobjectiveonplayerkilled );
    _id_04FF::_id_6935( self._id_695A );
}

securedropsobjectivecleanup()
{
    self endon( "death" );
    level endon( "game_ended" );
    _id_04FF::_id_6982( self.targetname );
    self._id_2563 _id_04FF::_id_7CCA();
    self._id_2563 _id_04D1::_id_2D58();
}

droppackage( var_0 )
{
    playfx( level._effect["airdrop_smoke"], var_0.origin );
    var_1 = var_0.origin + ( 0, 0, 6000 );
    var_2 = spawn( "script_model", var_1 );
    var_2.angles = var_0.angles;
    var_2.team = game["attackers"];
    var_2.visualteam = _id_0502::_id_7979( "attackers" );
    var_2._id_28D5 = 0;
    var_2._id_A22B = 0;
    var_2._id_54F5 = 0;
    var_2 setmodel( "tun_airdrop_crates_01" );
    var_3 = spawn( "script_model", var_2 gettagorigin( "tag_origin" ) + ( 0, 0, -10 ) );
    var_3.angles = ( 0, 180, 0 );
    var_3.visualteam = var_2.visualteam;

    if ( var_3.visualteam == "allies" || var_3.visualteam == "zm" )
        var_3 setmodel( "usa_carepackage_parachute_anim" );
    else
        var_3 setmodel( "ger_carepackage_parachute_anim" );

    var_4 = spawn( "script_model", var_3.origin );
    var_4.angles = var_3.angles;
    var_4 setmodel( "ger_carepackage_parachute" );
    var_4 _meth_82C3( 1 );
    var_4 _meth_805C();
    var_4 linktosynchronizedparent( var_3 );
    var_2.angles = var_3 _meth_8181( "TAG_CRATE" );
    var_2.origin = var_3 gettagorigin( "TAG_CRATE" );
    var_2 linktosynchronizedparent( var_3, "TAG_CRATE" );
    var_2._id_6E4A = var_3;
    var_2._id_6E4C = var_4;
    level notify( "airdrop_deployed" );
    var_3 thread _id_64B8();
    var_3 _meth_8276( "carepackage_parachute_deploy" );
    wait 1.75;
    var_3._id_2D6A = 1;

    if ( isdefined( var_2._id_6E4A ) )
        var_3 _meth_8276( "carepackage_parachute_loop" );

    var_5 = _id_04D1::_id_45A9();
    _func_1CE( var_5, "invisible", ( 0, 0, 0 ) );
    _func_1D2( var_5, var_0.origin );
    _func_1D0( var_5, "active" );
    _func_1D1( var_5, "waypoint_supplydrop_neutral_map" );
    _func_183( var_5, var_2.team );
    var_2._id_698E = var_5;
    var_5 = _id_04D1::_id_45A9();
    _func_1CE( var_5, "invisible", ( 0, 0, 0 ) );
    _func_1D2( var_5, var_0.origin );
    _func_1D0( var_5, "active" );
    _func_1D1( var_5, "waypoint_supplydrop_neutral_map" );
    _func_183( var_5, level._id_6C63[var_2.team] );
    var_2._id_698D = var_5;
    var_2.parentobj = self;
    var_2 _id_04FF::_id_0990( var_2, "TAG_ORIGIN", ( 0, 0, 32 ), _id_0501::_id_4647( "airdrop_timeout" ) * 1000, 120, 1, 1, 0, 1, 1 );
    var_3 thread _id_63BB( var_2, var_3 );
    var_4 thread _id_63BA( var_3, var_2 );
    var_2 thread _id_6376( "objective" );
    var_2 thread _id_2745();
    var_2 thread _id_2752();
    var_2 thread _id_74BA();

    if ( !isdefined( level.droppedcratearray ) )
    {
        level.droppedcratearray = [];
        level.droppedcratearray = common_scripts\utility::_id_0972( level.droppedcratearray, var_2 );
    }
    else
        level.droppedcratearray = common_scripts\utility::_id_0972( level.droppedcratearray, var_2 );
}

_id_64B8()
{
    self endon( "death" );
    self endon( "detach" );
    _id_0378::_id_8D74( "ks_carepackage_parachute" );

    for (;;)
    {
        self _meth_82B1( self.origin + ( 0, 0, -20 ), 0.05 );
        waitframe();
    }
}

_id_63BA( var_0, var_1 )
{
    level endon( "game_ended" );
    var_0 endon( "detach" );
    common_scripts\utility::_id_A732( "damage", "death" );
    var_0 thread _id_2E45( var_1, 1 );
}

_id_63BB( var_0, var_1 )
{
    self endon( "detach" );
    var_2 = undefined;

    for (;;)
    {
        var_3 = var_1 gettagorigin( "tag_origin" );
        var_4 = ( var_3[0], var_3[1], var_3[2] - 1000 );
        var_5 = var_3;
        var_6 = bullettrace( var_3, var_4, 1, var_0 );

        if ( var_6["fraction"] <= 0.5 )
        {
            thread _id_2E45( var_0, 0 );
            break;
        }

        if ( isdefined( var_5 ) && isdefined( var_2 ) && var_5 == var_2 )
            break;

        var_2 = var_5;
        waitframe();
    }
}

_id_2E45( var_0, var_1 )
{
    var_2 = 2.6666667;

    if ( !isdefined( var_0 ) || !isdefined( self ) )
        return;

    if ( isdefined( var_0._id_34A3 ) && var_0._id_34A3 )
        return;

    self notify( "detach" );

    if ( isdefined( var_0._id_6E4C ) )
        var_0._id_6E4C delete();

    var_0._id_34A3 = 1;
    self _meth_8278( "carepackage_parachute_detach" );
    wait 0.2;
    var_0 _meth_8057();
    var_0 _meth_8275( level.raidairdropcollision );
    var_3 = 500;

    if ( maps\mp\_utility::_id_579B() )
        var_3 = 100;

    var_0 _meth_8272( ( 0, 0, 0 ), ( 0, 0, 1000 ), 3000, var_3 );
    var_4 = 1.0;
    wait( var_2 - 0.2 - var_4 );
    self _meth_8450( 1, 1, 0 );

    if ( self.visualteam == "allies" )
        self setmodel( "usa_carepackage_parachute_anim_fade" );
    else
        self setmodel( "ger_carepackage_parachute_anim_fade" );

    self _meth_8450( 1, 0, var_4 );
    wait( var_4 );
    self delete();
}

_id_74BA()
{
    self waittill( "physics_impact", var_0, var_1, var_2, var_3 );
    _id_0378::_id_8D74( "ks_carepackage_firstImpact" );
    playfx( common_scripts\utility::_id_44F5( "care_package_landed" ), var_0, var_1 );
    thread _id_720C();
}

_id_720C()
{
    self endon( "physics_finished" );
    self waittill( "physics_impact", var_0, var_1, var_2, var_3 );
    _id_0380::_id_6844( "ks_carepackage_physics", undefined, self );
    playfx( common_scripts\utility::_id_44F5( "care_package_landed" ), var_0, var_1 );
}

_id_2745()
{
    self endon( "physics_finished" );
    self endon( "death" );
    var_0 = 0;
    var_1 = self.origin;

    for (;;)
    {
        waitframe();
        var_2 = distancesquared( var_1, self.origin );

        if ( var_2 < 56.25 )
            var_0++;
        else
            var_0 = 0;

        var_1 = self.origin;
    }
}

_id_2752( var_0 )
{
    self endon( "death" );
    self waittill( "physics_finished" );
    self._id_34A3 = 0;
    thread _id_5A5F();
    level thread _id_34B2( self );
    var_1 = getentarray( "trigger_hurt", "classname" );

    foreach ( var_3 in var_1 )
    {
        if ( self istouching( var_3 ) )
        {
            _id_2D30();
            return;
        }
    }

    if ( isdefined( self._id_0117 ) && _func_0AE( self.origin[2] - self._id_0117.origin[2] ) > 4000 )
    {
        _id_2D30();
        return;
    }

    var_5 = spawnstruct();
    var_5._id_2AA8 = ::_id_64EB;
    var_5._id_9AC2 = ::_id_64EC;
    thread _id_0488::_id_4A27( var_5 );
    thread _id_275D();
}

_id_64EB( var_0 )
{
    _id_2D30( 1, 1 );
}

_id_64EC( var_0 )
{
    return _id_1FFA( var_0 ) && _id_1FFB( var_0 );
}

_id_1FFA( var_0 )
{
    return !isdefined( self.targetname ) || !isdefined( var_0.targetname ) || self.targetname != "care_package" || var_0.targetname != "care_package";
}

_id_1FFB( var_0 )
{
    return !isdefined( self.targetname ) || !isdefined( var_0._id_1FFE ) || self.targetname != "care_package" || !var_0._id_1FFE;
}

_id_275D()
{
    var_0 = _func_0B9( self.origin, 300, 0, 300 );

    foreach ( var_2 in _func_2D1() )
    {
        if ( !isalive( var_2 ) )
            continue;

        if ( var_2 istouching( self ) )
        {
            foreach ( var_4 in var_0 )
            {
                if ( distancesquared( var_4.origin, self.origin ) > 10000 )
                {
                    var_2 setorigin( var_4.origin, 1 );
                    var_0 = common_scripts\utility::_id_0F93( var_0, var_4 );
                    break;
                }
            }
        }
    }
}

_id_5A5F()
{
    self endon( "death" );

    if ( isdefined( self._id_56C5 ) && self._id_56C5 )
        self waittill( "physics_finished" );

    self.parentobj _id_04FF::_id_79B3( self.parentobj._id_695A );
    _id_275A( _id_051E::_id_4533( "carepackage" ) );

    for (;;)
    {
        self waittill( "captured", var_0 );

        if ( var_0.team == self.team )
            level notify( "attackers_secure_drop" );
        else
            level notify( "defenders_secure_drop" );

        _id_0380::_id_6840( "scavenger_pack_pickup", var_0 );
        _id_2D30( 1 );
    }
}

_id_275A( var_0 )
{
    _func_1D1( self._id_698E, "waypoint_supplydrop_neutral_map" );
    _func_1D1( self._id_698D, "waypoint_supplydrop_ally_map" );
    var_1 = 1;

    if ( var_1 )
    {
        var_2 = spawn( "trigger_radius", self.origin + ( 0, 0, -1 ), 0, 160, 128 );
        var_3 = _id_04D1::_id_2837( self.team, var_2, [ self ], ( 0, 0, 100 ) );
        var_3 _id_04D1::_id_0C30( "friendly" );
        var_3 _id_04D1::_id_1F49( _id_0501::_id_4647( "airdrop_contestable" ) );
        var_3 _id_04D1::_id_8A5A( _id_0501::_id_4647( "airdrop_captureTime" ) );
        var_3 _id_04D1::_id_8A59( &"MP_SECURING_CRATE" );
        var_3._id_6ABC = ::onbeginusecrate;
        var_3._id_6AFA = ::onendusecrate;
        var_3._id_6BBE = ::onupdateuseratecrate;
        var_3._id_6BBF = ::onsecureobjectiveuse;
        var_3._id_A23E = 22;
        var_3.requirescontinuouslos = 1;
        var_3._id_1F6A = ::canseecrate;
        self._id_321B = var_3;
        var_3.parentobj = self.parentobj;
        level.activesecureobjective = [];
        level.activesecureobjective[0] = var_3;
        var_4 = maps\mp\bots\_bots_gametype_raid::_id_412E();

        if ( isdefined( var_4 ) )
            var_4._id_A222 = var_3;

        _id_04FF::_id_8617( "none", 121 );
        self._id_321B _id_04FF::_id_0990( self.origin, undefined, ( 0, 0, 32 ), _id_0501::_id_4647( "airdrop_captureTime" ) * 1000, 121, 0, 1, 0, 1, 1 );
        self._id_321B onupdateuseratecrate();
        self._id_321B thread dropobjectiveupdate();
    }
    else
    {
        self makeusable();
        _id_04FF::_id_8613( 121 );
        self _meth_80CD( "HINT_NOICON" );
        self _meth_80CE( &"RAIDS_USE_SECURE_AIRDROP" );
        var_5 = self.team;

        foreach ( var_7 in level.players )
        {
            if ( var_7.team != var_5 || var_7.team == "spectator" )
            {
                self disableplayeruse( var_7 );
                continue;
            }

            if ( var_7.team == var_5 )
                self enableplayeruse( var_7 );
        }

        thread _id_2744();
    }
}

canseecrate( var_0, var_1 )
{
    var_2 = 25;
    var_3 = ( 0, 0, 1 );
    var_4 = 10;
    var_5 = var_0 geteye();
    var_6 = anglestoup( self._id_A582[0].angles );
    var_7 = self._id_A582[0].origin + var_6 * var_2 + var_3 * var_4;
    var_8 = var_1[0];

    for (;;)
    {
        var_9 = bullettrace( var_7, var_5, 0, var_8, 0, 0, 0, 0, 1, 0, 0 );

        if ( var_9["fraction"] == 1 )
            return 1;
        else if ( !isdefined( var_9["entity"] ) || var_9["fraction"] == 0 )
            return 0;
        else
        {
            var_8 = var_9["entity"];
            var_7 = var_9["position"];
        }
    }
}

dropobjectiveupdate()
{
    self endon( "deleted" );
    var_0 = game["attackers"];

    for (;;)
    {
        var_1 = self._id_689F[var_0];

        if ( var_1 > 0 )
            _id_04FF::_id_6981( self.parentobj._id_695A );

        waitframe();
    }
}

onbeginusecrate( var_0, var_1 )
{

}

onendusecrate( var_0, var_1, var_2 )
{
    if ( !var_2 )
    {
        self._id_28D5 = 0;
        return;
    }

    var_3 = self._id_A582[0];
    var_4 = self._id_9AC3[var_3.team];

    foreach ( var_6 in var_4 )
    {

    }

    var_3 notify( "captured", var_1 );
}

onupdateuseratecrate()
{
    var_0 = self._id_A582[0];

    if ( !isdefined( var_0 ) || _func_279( var_0 ) )
        return;

    var_1 = self._id_689F[game["attackers"]];
    var_2 = self._id_1F49 && self._id_689F[game["defenders"]];
    self._id_A22B = 0;
    self._id_915C = var_1 && var_2;

    if ( var_1 && var_2 )
    {
        _func_1D1( var_0._id_698E, "waypoint_supplydrop_contested_map" );
        _func_1D1( var_0._id_698D, "waypoint_supplydrop_contested_map" );
        _id_04FF::_id_8611();
        _id_04FF::_id_8614( 134 );
        var_0 _id_04FF::_id_860F();
    }

    if ( var_1 && !var_2 )
    {
        self._id_A22B = 1;
        _func_1D1( var_0._id_698E, "waypoint_supplydrop_ally_map" );
        _func_1D1( var_0._id_698D, "waypoint_supplydrop_enemy_map" );
        _id_04FF::_id_8611();
        _id_04FF::_id_8617( "taking", 122 );
        var_0 _id_04FF::_id_860F();
    }

    if ( !var_1 )
    {
        _func_1D1( var_0._id_698E, "waypoint_supplydrop_neutral_map" );
        _func_1D1( var_0._id_698D, "waypoint_supplydrop_ally_map" );
        _id_04FF::_id_860F();
        _id_04FF::_id_8615( 0, 121 );
        var_0 _id_04FF::_id_8611();
    }
}

_id_2744()
{
    self endon( "captured" );

    while ( isdefined( self ) )
    {
        self waittill( "trigger", var_0 );
        thread _id_11C3( var_0 );
    }
}

_id_11C3( var_0 )
{
    if ( var_0 _meth_83B8() )
        return;

    if ( !var_0 _meth_8346() && !_id_A7A0( var_0 ) )
        return;

    if ( !_id_A276( var_0 ) )
        return;

    if ( var_0.team == self.team )
    {
        _func_1D1( self._id_698E, "waypoint_supplydrop_ally_map" );
        _func_1D1( self._id_698D, "waypoint_supplydrop_enemy_map" );
        _id_04FF::_id_8613( 122 );
    }
    else
        return;

    var_1 = _id_0501::_id_4647( "airdrop_captureTime" ) * 1000;
    var_0._id_56A1 = 1;
    var_0 thread preventactionslotspam();
    var_2 = _id_2836();
    var_3 = var_2 _id_A213( var_0, var_1, self );

    if ( isdefined( var_2 ) )
        var_2 delete();

    if ( isdefined( var_0 ) )
        var_0._id_56A1 = 0;

    _func_1D1( self._id_698E, "waypoint_supplydrop_neutral_map" );
    _func_1D1( self._id_698D, "waypoint_supplydrop_ally_map" );
    _id_04FF::_id_8616( 121 );

    if ( !var_3 )
    {
        var_0 notify( "attemptCaptureEnd" );
        return;
    }

    self notify( "captured", var_0 );
    wait 0.2;
    var_0 notify( "attemptCaptureEnd" );
}

preventactionslotspam()
{
    self _meth_8309( 0 );
    common_scripts\utility::_id_A716( "death", "game_ended", "disconnect", "attemptCaptureEnd" );
    self _meth_8309( 1 );
}

_id_A7A0( var_0 )
{
    if ( var_0 _meth_8346() )
        return 0;

    var_1 = var_0.origin;
    var_2 = gettime();

    while ( isdefined( var_0 ) && maps\mp\_utility::isreallyalive( var_0 ) && !var_0 _meth_8346() && var_1 == var_0.origin && var_0 _meth_8341() )
    {
        var_3 = gettime() - var_2;

        if ( var_3 >= 200 )
            return 1;

        waitframe();
    }

    return 0;
}

_id_A276( var_0 )
{
    var_1 = var_0 _meth_8317();

    if ( issubstr( var_1, "turrethead" ) || issubstr( var_1, "flamethrower" ) || issubstr( var_1, "carepackage" ) )
        return 1;

    if ( !var_0 _id_051E::_id_1F6E() )
        return 0;

    if ( isdefined( var_0._id_20CC ) && !var_0 _id_051E::_id_1F6E() )
        return 0;

    return 1;
}

_id_A213( var_0, var_1, var_2 )
{
    if ( isplayer( var_0 ) )
        var_0 _meth_8077( self );
    else
        var_0 _meth_8055( self );

    var_0 common_scripts\utility::_id_0602();
    thread _id_A215( var_0 );
    self._id_28D5 = 0;
    self._id_54F5 = 1;
    self._id_A22B = 0;

    if ( isplayer( var_0 ) )
        var_0 thread _id_6F82( self, var_1, var_2 );

    var_3 = _id_A214( var_0, var_1 );

    if ( !isdefined( self ) )
        return 0;

    self notify( "useHoldThinkLoopDone" );
    self._id_54F5 = 0;
    self._id_28D5 = 0;
    return var_3;
}

_id_A215( var_0 )
{
    var_0 endon( "death" );
    common_scripts\utility::_id_A70A( "death", "captured", "useHoldThinkLoopDone" );

    if ( isalive( var_0 ) )
    {
        var_0 common_scripts\utility::_id_0616();

        if ( var_0 _meth_806F() )
            var_0 _meth_8057();
    }
}

_id_6F82( var_0, var_1, var_2 )
{
    self endon( "disconnect" );
    self _meth_82FF( "ui_use_bar_text", 1 );
    self _meth_82FF( "ui_use_bar_start_time", int( gettime() ) );
    var_3 = -1;

    while ( maps\mp\_utility::isreallyalive( self ) && isdefined( var_0 ) && var_0._id_54F5 && !level.gameended )
    {
        if ( var_3 != var_0._id_A22B )
        {
            if ( var_0._id_28D5 > var_1 )
                var_0._id_28D5 = var_1;

            if ( var_0._id_A22B > 0 )
            {
                var_4 = int( var_2.origin[0] );
                var_5 = int( var_2.origin[1] );
                var_6 = int( var_2.origin[2] + 25 );
                self _meth_85EF( &"carepackage_icon_world_position", 3, var_4, var_5, var_6 );
                var_7 = gettime();
                var_8 = var_0._id_28D5 / var_1;
                var_9 = var_7 + ( 1 - var_8 ) * ( var_1 / var_0._id_A22B );
                self _meth_82FF( "ui_use_bar_end_time", int( var_9 ) );
                self _meth_82FF( "ui_mp_carepackage_scorestreak", maps\mp\_utility::_id_453F( "carepackage" ) );
                self _meth_82FF( "ui_mp_carepackage_team", maps\mp\_utility::_id_46D4( var_2.team ) );

                if ( isdefined( var_2._id_0117 ) )
                    self _meth_82FF( "ui_mp_carepackage_owner", var_2._id_0117 getentitynumber() );
            }

            var_3 = var_0._id_A22B;
        }

        waitframe();
    }

    if ( isdefined( var_2 ) )
    {

    }

    self _meth_82FF( "ui_use_bar_end_time", 0 );
}

_id_A214( var_0, var_1 )
{
    while ( !level.gameended && isdefined( self ) && maps\mp\_utility::isreallyalive( var_0 ) && var_0 _meth_8341() && self._id_28D5 < var_1 )
    {
        self._id_28D5 = self._id_28D5 + self._id_A22B * 50;

        if ( !self._id_A22B )
            self._id_A22B = 1;

        if ( self._id_28D5 >= var_1 )
            return maps\mp\_utility::isreallyalive( var_0 );

        waitframe();
    }

    return 0;
}

_id_2836()
{
    var_0 = spawn( "script_origin", self.origin );
    var_0._id_28D5 = 0;
    var_0._id_A22B = 0;
    var_0._id_54F5 = 0;
    var_0 thread _id_2D57( self );
    return var_0;
}

_id_2D57( var_0 )
{
    self endon( "death" );
    var_0 waittill( "death" );
    self delete();
}

_id_2D30( var_0, var_1, var_2 )
{
    if ( isdefined( self._id_321B ) )
        self._id_321B _id_04FF::_id_7CCA();

    _id_04FF::_id_7CCA();

    if ( !isdefined( var_0 ) )
        var_0 = 1;

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    if ( isdefined( self._id_5A2C ) )
        self._id_5A2C delete();

    if ( isdefined( self._id_6DB1 ) )
        self._id_6DB1 delete();

    if ( isdefined( self._id_6C62 ) )
        self._id_6C62 delete();

    if ( isdefined( self._id_3009 ) )
        self._id_3009 delete();

    if ( var_0 && self.visualteam == "axis" )
        playfx( common_scripts\utility::_id_44F5( "care_package_axis_destroy" ), self.origin, anglestoforward( self.angles ) );

    if ( var_0 && self.visualteam == "allies" )
        playfx( common_scripts\utility::_id_44F5( "care_package_allies_destroy" ), self.origin, anglestoforward( self.angles ) );

    if ( var_1 && self.visualteam == "allies" )
        _id_0380::_id_6842( "ks_carepackage_open_allies", undefined, self.origin );

    if ( var_1 && self.visualteam == "axis" )
        _id_0380::_id_6842( "ks_carepackage_open_axis", undefined, self.origin );

    if ( isdefined( self._id_5010 ) )
    {
        foreach ( var_4 in self._id_5010 )
            var_4 delete();
    }

    if ( var_2 && self.visualteam == "axis" )
        thread _id_27DF( self.origin, self.angles );

    if ( !_func_279( self ) && isdefined( self._id_321B ) )
    {
        if ( isdefined( self._id_320E ) )
            self._id_320E delete();

        if ( isdefined( self._id_321B._id_9D65 ) )
            self._id_321B._id_9D65 delete();

        self._id_321B _id_04D1::_id_2D58();
    }

    if ( isdefined( self._id_698E ) )
        maps\mp\_utility::_objective_delete( self._id_698E );

    if ( isdefined( self._id_698D ) )
        maps\mp\_utility::_objective_delete( self._id_698D );

    if ( isdefined( self ) && !_func_279( self ) )
        self delete();
}

_id_34B2( var_0 )
{
    level endon( "game_ended" );
    var_0 endon( "death" );
    maps\mp\gametypes\_hostmigration::_id_A6F5( _id_0501::_id_4647( "airdrop_timeout" ) );

    if ( isdefined( var_0._id_321B ) )
    {
        while ( var_0._id_321B._id_689F[game["attackers"]] > 0 || _id_04FF::raidovertimeisactive() )
            waitframe();
    }
    else
    {

    }

    level notify( "securedrop_timeout" );
    var_0 _id_2D30( 1, 1 );
}

_id_27DF( var_0, var_1 )
{
    var_2 = spawn( "script_model", var_0 );
    var_2 setmodel( "ger_carepackage_crate_chunks" );
    var_2.angles = var_1;
    var_2 _meth_805B();
    waitframe();
    _func_175( var_0, 100, 80, 0.6 );
    wait 2;
    var_2 delete();
}

secureobjectiveonplayerkilled( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = self;

    if ( isdefined( level.activesecureobjective ) && level.activesecureobjective.size > 0 )
    {
        foreach ( var_12 in level.activesecureobjective )
        {
            if ( isdefined( var_12._id_9D65 ) )
            {
                if ( var_1 istouching( var_12._id_9D65 ) )
                {
                    if ( var_1.team == game["attackers"] )
                    {
                        var_1 thread _id_047A::_id_5A82( var_10, var_9, var_4 );
                        var_1._id_62A1["assaultObjective"] = var_12;
                    }

                    if ( var_1.team == game["defenders"] )
                    {
                        var_1 thread _id_047A::_id_2C80( var_10, var_9, var_4 );
                        var_1._id_62A1["defendObjective"] = var_12;
                    }

                    continue;
                }

                if ( var_10 istouching( var_12._id_9D65 ) )
                {
                    var_1 thread maps\mp\gametypes\_missions::_id_80BB( var_4, var_3 );

                    if ( var_10.team == game["attackers"] )
                    {
                        var_1 thread _id_047A::_id_2C80( var_10, var_9, var_4 );
                        var_1._id_62A1["defendObjective"] = var_12;
                    }

                    if ( var_10.team == game["defenders"] )
                    {
                        var_1 thread _id_047A::_id_10BA( var_10, var_9, var_4 );
                        var_1._id_62A1["assaultObjective"] = var_12;
                    }
                }
            }
        }
    }
}

onsecureobjectiveuse( var_0 )
{
    foreach ( var_2 in self._id_9AC3[game["attackers"]] )
    {
        var_2.player thread raidsecureobjectiveevent();
        var_0 notify( "ch_capture", self );
    }

    level.activesecureobjective = [];
}

raidsecureobjectiveevent()
{
    maps\mp\_utility::incplayerstat( "raids_airdrop_secure", 1 );
    level thread maps\mp\gametypes\_rank::_id_1457( "raids_airdrop_secure", self );
}

_id_0F30( var_0, var_1 )
{
    var_2 = 300;
    var_3 = 100;
    var_4 = 1250;
    var_5 = vectornormalize( var_1 - var_0.origin );
    var_6 = var_5[0] * var_2;
    var_7 = var_5[1] * var_2;
    var_8 = -1 * var_5[1] * var_4;
    var_9 = var_5[0] * var_4;
    self _meth_8274( ( var_6, var_7, var_3 ), ( var_8, var_9, 0 ) );
}

_id_6376( var_0 )
{
    level endon( "game_ended" );
    self endon( "death" );
    self endon( "physics_finished" );
    var_1 = self.origin;

    for (;;)
    {
        var_2 = self.origin + anglestoup( self.angles );

        if ( distancesquared( var_1, var_2 ) > 100 )
        {
            foreach ( var_4 in level.players )
            {
                if ( var_4 istouching( self ) )
                {
                    thread _id_0F30( var_4, var_2 );
                    var_4 _meth_8059( 150, var_2, undefined, self, "MOD_PROJECTILE", "carepackage_crate_mp" );
                    self notify( "hit_player" );
                }
            }
        }

        var_1 = var_2;
        waitframe();
    }
}
