// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5322()
{
    var_0 = _id_0502::_id_2548( "neutralizeObjective", ::_id_6671 );
    var_1 = var_0 _id_0502::_id_2548( "vehicle", ::_id_667E );
}

_id_6E8A( var_0 )
{
    var_1 = [];

    if ( isdefined( var_0._id_8260 ) )
    {
        var_2 = strtok( var_0._id_8260, " " );

        foreach ( var_4 in var_2 )
            var_1[var_4] = 1;
    }

    return var_1;
}

_id_6671( var_0 )
{
    level._effect["tank_exhaust"] = loadfx( "vfx/smoke/sherman_tank_exhaust" );
    level._effect["tank_muzzle"] = loadfx( "vfx/muzzleflash/us_tank_sherman_muzzle" );
    _id_04FF::_id_6934( var_0 );
    thread _id_6673();
    var_1 = _id_6E8A( var_0 );

    if ( common_scripts\utility::_id_562E( var_1["capture"] ) )
        thread _id_667D();
    else
        thread _id_667C();
}

_id_667E( var_0 )
{
    var_1 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_1._id_01C8 = var_0._id_01C8;
    var_1.target = var_0.target;
    var_2 = var_0._id_82B2;

    if ( common_scripts\utility::_id_562E( level._id_79C1 ) )
        var_1.team = maps\mp\_utility::getotherteam( var_2 );
    else
        var_1.team = var_2;

    var_1 _meth_8253( var_1.team );
    var_1._id_A045 = _id_0504::_id_A3FE;
    var_1 _meth_867B( 1 );
    var_1._id_4881 = 1;
    var_1 _meth_80B3();
    var_1 _meth_828E();
    var_1.health = _id_04FF::_id_45D0( "health" );
    var_1.maxhealth = var_1.health;
    var_1._id_006A = 0;
    var_1 _meth_82C3( 0 );
    var_1.damagecallback = ::_id_97B7;
    var_1._id_118F = [];
    var_1 common_scripts\utility::_id_3799( "cannon_loaded" );
    var_1 common_scripts\utility::_id_379A( "cannon_loaded" );
    var_1 common_scripts\utility::_id_3799( "weapons_free" );
    var_1 common_scripts\utility::_id_379A( "weapons_free" );
    var_1._id_675B = getentarray( "tank_notarget", "script_noteworthy" );
    var_3 = anglestoforward( var_1 _meth_8181( "tag_flash" ) );
    var_4 = var_1 gettagorigin( "tag_flash" ) + var_3 * 300;
    var_5 = spawn( "script_origin", var_4 );
    var_5 _meth_8055( var_1 );
    var_1._id_6680 = var_5;
    var_6 = spawn( "script_origin", var_4 );
    var_1._id_11B6 = var_6;
    var_1._id_8383 = 1;
    var_1._id_0112 = self;
    self._id_A2C8 = var_1;
    var_7 = common_scripts\utility::_id_44F5( "tank_exhaust" );
    _func_147( var_7, var_1, "tag_exhaust_left" );
    _func_147( var_7, var_1, "tag_exhaust_right" );
    _id_0504::_id_79F3( var_1, _func_1DD(), ::_id_6677 );
    _id_04FF::_id_6983( self._id_695A );
    var_1 thread _id_97B5( self );
    var_1 thread _id_97BB( self );
    var_1 thread _id_97BF( self );
}

_id_6677( var_0, var_1, var_2 )
{
    level endon( _id_04FF::_id_6937( self._id_695A ) );

    for (;;)
    {
        var_1 waittill( "trigger", var_3 );

        if ( var_0 != var_3 )
            continue;

        switch ( var_2 )
        {
            case "arena_enter":
                _id_6675( var_0, var_1 );
                break;
            case "arena_exit":
                _id_6676( var_0, var_1 );
                break;
            default:
                break;
        }
    }
}

_id_6673()
{
    var_0 = getentarray( "gun", "script_noteworthy" );

    foreach ( var_2 in var_0 )
    {
        var_2 _meth_85A9( 0, 0 );
        var_2 _meth_8131();
        var_3 = var_2 common_scripts\utility::_id_41ED();

        foreach ( var_5 in var_3 )
        {
            if ( !isdefined( var_5._id_0165 ) )
                continue;

            switch ( var_5._id_0165 )
            {
                case "tank_notarget":
                    var_2._id_675A = var_5;
                    var_2._id_675A._id_08BE = 1;
                    break;
                case "gun_capture":
                    var_2._id_1FC2 = var_5;
                    break;
            }
        }
    }
}

_id_8A0D( var_0 )
{

}

_id_9F7C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( !isdefined( var_5 ) || var_5 != "ger_tank_panzer_4_turret" )
        return;

    if ( !common_scripts\utility::_id_562E( self._id_29BF ) )
        return;

    _id_2DDE( self );
    var_12 = 128;
    radiusdamage( var_6, var_12, 500, 100, var_1, var_4, var_5, 0 );
}

_id_2DDE( var_0 )
{
    var_0 notify( "destroyed" );
    var_1 = var_0 _meth_80E2();

    if ( isdefined( var_1 ) )
    {
        var_1 _id_73D2();
        var_1 _meth_85E9();
    }

    var_0 _meth_80B3();
    var_0 _meth_85A9( 0, 0 );
    var_0 _meth_82C3( 0 );
    var_0 _meth_849F( 0 );
    var_0.damagecallback = undefined;
    var_0._id_566B = 0;
    var_0 setmodel( "ger_btry_pak38_dstrypv_raid" );

    if ( isdefined( var_0._id_675A ) )
        var_0._id_675A._id_08BE = 0;

    _id_04F3::_id_79CF( "mp_war_bomb_explo", var_0, "tag_origin" );
    _func_147( common_scripts\utility::_id_44F5( "turret_destruction" ), var_0, "tag_origin" );
}

_id_97B5( var_0 )
{
    self endon( "neutralized" );
    self endon( "death" );

    for (;;)
    {
        waitframe();

        if ( !common_scripts\utility::_id_562E( self._id_8383 ) )
            continue;

        if ( isdefined( self._id_0088 ) )
        {
            if ( _id_97DB( self._id_0088 ) )
            {
                _id_97B4();
                continue;
            }
        }
        else
        {
            var_1 = _id_97B8();

            if ( isdefined( var_1 ) )
                _id_97D9( var_1 );
        }
    }
}

_id_97DB( var_0 )
{
    if ( _id_5675( var_0 ) )
        return 0;

    var_1 = gettime();
    var_2 = var_1 - var_0._id_6E31;

    if ( var_2 >= 10000 )
    {
        self._id_50A2 = var_0;
        return 1;
    }

    if ( !_id_97F5( var_0 ) )
    {
        if ( !isdefined( var_0._id_6E32 ) )
            var_0._id_6E32 = var_1;
        else
        {
            var_3 = var_1 - var_0._id_6E32;

            if ( var_3 >= 1000 )
                return 1;
        }
    }
    else
        var_0._id_6E32 = undefined;

    return 0;
}

_id_5675( var_0 )
{
    if ( !_id_0504::_id_5812( var_0 ) )
        return 0;

    return isdefined( var_0._id_01D1 ) && var_0._id_01D1 == "turret_ger_btry_pak38_raid_mp";
}

_id_7487( var_0 )
{
    if ( !var_0 _meth_8347() )
        return 0;

    var_1 = var_0 _meth_85E3();

    if ( !isdefined( var_1 ) )
        return 0;

    return _id_5675( var_1 );
}

_id_9787()
{
    var_0 = [];
    var_1 = maps\mp\_utility::getotherteam( self.team );
    var_2 = _id_0502::_id_4627( var_1 );

    foreach ( var_4 in var_2 )
    {
        if ( isdefined( self._id_50A2 ) && var_4 == self._id_50A2 )
            continue;

        if ( !_id_97BE( var_4 ) )
            continue;

        if ( !_id_97F5( var_4 ) )
            continue;

        if ( _id_7487( var_4 ) )
            continue;

        var_0[var_0.size] = var_4;
    }

    return var_0;
}

_id_97B8()
{
    var_0 = _id_9787();
    var_1 = undefined;
    var_2 = undefined;
    var_3 = self gettagorigin( "tag_barrel" );
    var_4 = anglestoforward( self _meth_8181( "tag_barrel" ) );

    foreach ( var_6 in var_0 )
    {
        var_7 = var_6.origin + _id_46C0( var_6 );
        var_8 = var_7 - var_3;
        var_9 = vectornormalize( var_8 );
        var_10 = vectordot( var_3, var_9 );

        if ( !isdefined( var_2 ) || var_10 > var_1 )
        {
            var_1 = var_10;
            var_2 = var_6;
        }
    }

    self._id_50A2 = undefined;
    return var_2;
}

_id_97BB( var_0 )
{
    self endon( "neutralized" );
    self endon( "death" );

    for (;;)
    {
        if ( isdefined( self._id_0088 ) )
        {
            _id_97DA( self._id_0088 );
            wait 1.0;
        }

        waitframe();
    }
}

_id_97E3( var_0 )
{
    self endon( "neutralized" );
    self endon( "death" );
    self endon( "weapon_fired" );

    for (;;)
    {
        if ( _id_97BE( self._id_0088 ) )
            _id_9783( self._id_0088 );
        else
        {
            thread _id_97B4();
            return;
        }

        wait 0.1;
    }
}

_id_9783( var_0 )
{
    var_1 = _id_46C0( var_0 );

    if ( _func_296( var_0 ) )
    {
        self._id_11B6.origin = var_0;
        var_0 = self._id_11B6;
    }
    else
    {
        self._id_11B6.origin = var_0.origin + var_1;

        if ( !self._id_11B6 _meth_806F() )
            self._id_11B6 _meth_8055( var_0 );
    }

    var_2 = self gettagorigin( "tag_barrel" );
    var_3 = var_0.origin + var_1;
    var_4 = distance( var_2, var_3 );

    if ( var_4 < 500 )
    {
        var_5 = var_3 - var_2;
        var_6 = vectornormalize( var_5 );
        var_7 = var_2 + var_6 * getdvarfloat( "scr_raid_panzerSafeTargetDistance", 1000 );
        self _meth_825B( var_7 );
        self._id_8030 = var_7;
    }
    else
    {
        self._id_8030 = undefined;
        self _meth_825C( var_0, var_1 );
    }
}

_id_97DA( var_0 )
{
    self endon( "abortTarget" );
    thread _id_97E3( var_0 );
    common_scripts\utility::_id_379C( "cannon_loaded" );
    self waittill( "turret_on_target" );
    common_scripts\utility::_id_379C( "weapons_free" );
    wait 0.1;
    _func_147( common_scripts\utility::_id_44F5( "tank_muzzle" ), self, "tag_flash" );
    self _meth_8263();
}

_id_97C4( var_0 )
{
    var_0._id_4D3B = 1;
    _id_97D9( var_0 );

    if ( _id_0504::_id_5812( var_0 ) )
        var_0 thread _id_9F80( 20 );

    var_1 = 0;

    while ( var_1 < 5 )
    {
        if ( !_id_97F5( var_0 ) || !_id_97F4( var_0 ) )
            var_1 = 0;
        else
            var_1++;

        waitframe();
    }

    self _meth_8280( 0, self._id_0112 _id_04FF::_id_45D0( "haltAccel" ) );
    self._id_0112 thread _id_667B( self, var_0 );
}

_id_9F80( var_0 )
{
    self endon( "destroyed" );
    wait( var_0 );
    level thread _id_2DDE( self );
}

_id_97B4()
{
    self notify( "abortTarget" );
    self _meth_825C( self._id_6680 );
    self._id_0088 = undefined;
    self._id_11B6 _meth_8057();
}

_id_97D9( var_0 )
{
    _id_97B4();

    if ( !_id_97BE( var_0 ) )
        return;

    var_0._id_6E31 = gettime();
    var_0._id_6E32 = undefined;
    self._id_0088 = var_0;
}

_id_97BE( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( !_func_296( var_0 ) && common_scripts\utility::_id_562E( var_0._id_4D3B ) && _id_97E2( var_0 ) )
        return 1;

    var_1 = _id_46C1( var_0 );

    if ( !self _meth_825E( var_1, 0 ) )
        return 0;

    if ( _func_296( var_0 ) )
        return 1;

    if ( isplayer( var_0 ) )
    {
        if ( var_0 _meth_8541() )
            return 0;

        foreach ( var_3 in self._id_675B )
        {
            if ( common_scripts\utility::_id_562E( var_3._id_08BE ) && var_0 istouching( var_3 ) )
                return 0;
        }
    }

    if ( !_id_97E2( var_0 ) )
        return 0;

    return _id_04FF::_id_583D( var_0, self );
}

_id_46C1( var_0 )
{
    if ( _func_296( var_0 ) )
        var_1 = var_0;
    else
        var_1 = var_0.origin;

    var_1 = var_1 + _id_46C0( var_0 );
    return var_1;
}

_id_46C0( var_0 )
{
    if ( _func_296( var_0 ) )
        return ( 0, 0, 0 );
    else if ( _id_0504::_id_5812( var_0 ) )
    {
        var_1 = var_0 gettagorigin( "tag_aim" );
        var_2 = var_1 - var_0.origin;
        return var_2;
    }
    else if ( isplayer( var_0 ) )
    {
        var_3 = var_0 _meth_82F8();
        var_4 = ( 0, 0, var_3 / 2 );
        return var_4;
    }

    return ( 0, 0, 0 );
}

_id_97F5( var_0 )
{
    var_1 = _id_46C1( var_0 );
    var_2 = self _meth_825E( var_1, 1 );
    return var_2;
}

_id_97F4( var_0 )
{
    var_1 = self gettagorigin( "tag_turret" );
    var_2 = _id_46C1( var_0 );
    var_3 = _func_07F( var_1, var_2, 0, self, undefined, 0 );
    return var_3;
}

_id_97E2( var_0 )
{
    if ( _func_296( var_0 ) || var_0 == self._id_11B6 )
        return 1;

    if ( isdefined( var_0._id_566B ) )
        return var_0._id_566B;

    return isalive( var_0 );
}

_id_97BF( var_0 )
{
    self endon( "neutralized" );
    self endon( "death" );

    for (;;)
    {
        self waittill( "weapon_fired" );
        common_scripts\utility::_id_3796( "cannon_loaded" );
        var_1 = var_0 _id_04FF::_id_45D0( "reloadTime" );
        wait( var_1 );
        common_scripts\utility::_id_379A( "cannon_loaded" );
    }
}

_id_6670( var_0 )
{
    if ( isplayer( var_0 ) )
        return var_0;

    var_1 = undefined;

    if ( _id_0504::_id_5812( var_0 ) )
        var_1 = var_0 _meth_80E2();
    else if ( isdefined( var_0._id_0117 ) )
        var_1 = var_0._id_0117;

    if ( isdefined( var_1 ) && isplayer( var_1 ) )
        return var_1;

    return undefined;
}

_id_6674( var_0, var_1, var_2, var_3 )
{
    if ( var_2 == "MOD_IMPACT" && _id_0513::_id_5707( var_1 ) )
        return 0;

    if ( var_2 == "MOD_MELEE" )
        return 0;

    var_4 = var_1;

    if ( _func_30D( var_1 ) )
        var_4 = maps\mp\_utility::_id_452B( var_1 );

    if ( maps\mp\_utility::_id_5856( var_4 ) )
        var_4 = maps\mp\gametypes\_class::_id_4432( var_4 );

    switch ( var_4 )
    {
        case "turret_ger_btry_pak38_raid_mp":
            var_5 = self._id_0112 _id_04FF::_id_45D0( "gunDamage" );
            break;
        case "panzerschreck_mp":
        case "bazooka_mp":
        default:
            var_5 = 0;
            break;
    }

    return var_5;
}

_id_97B7( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    var_12 = self;

    if ( common_scripts\utility::_id_562E( var_12._id_480F ) )
        return;

    if ( !isdefined( var_1 ) || var_1.classname == "worldspawn" )
        return;

    var_13 = _id_6670( var_1 );

    if ( !isdefined( var_13 ) && !_id_0504::_id_5812( var_1 ) )
        return;

    if ( maps\mp\_utility::_id_118D( var_12, var_13 ) )
        return;

    if ( common_scripts\utility::_id_562E( var_1._id_29BF ) )
        return;

    var_14 = _id_6674( var_1, var_5, var_4, var_2 );
    var_15 = var_12.maxhealth - var_12._id_006A;
    var_16 = int( _func_0AF( var_14, var_15 ) );

    if ( var_16 < 1 )
        return;

    var_12._id_006A = var_12._id_006A + var_16;

    if ( isdefined( var_13 ) )
    {
        _id_667A( var_12, var_13, var_16 );
        var_13 _id_04C7::_id_A102( "standard" );
    }

    _id_667F( var_12 );

    if ( var_12._id_006A >= var_12.maxhealth )
        level thread _id_666F( var_12 );
    else if ( _id_0504::_id_5812( var_1 ) )
    {
        var_1._id_29BF = 1;
        var_12 thread _id_97C4( var_1 );
    }
}

_id_666F( var_0 )
{
    var_0 endon( "death" );
    var_0 _meth_82C3( 0 );
    var_0 _meth_825D();
    var_0 _id_04FF::_id_7CCA();
    var_0 notify( "neutralized" );
    var_0 _meth_8280( 0, 3 );
    var_1 = common_scripts\utility::_id_44F5( "tank_exhaust" );
    _func_148( var_1, var_0, "tag_exhaust_left" );
    _func_148( var_1, var_0, "tag_exhaust_right" );
}

_id_667A( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0._id_118F[var_1.guid] ) )
    {
        var_3 = spawnstruct();
        var_3.player = var_1;
        var_3.starttime = gettime();
        var_3._id_9AB1 = 0;
        var_0._id_118F[var_1.guid] = var_3;
    }

    var_3 = var_0._id_118F[var_1.guid];
    var_3._id_9AB1 = var_3._id_9AB1 + var_2;
}

_id_667F( var_0 )
{
    var_1 = var_0._id_006A / var_0.health;
    var_2 = clamp( var_1, 0.0, 1.0 );
    var_3 = int( var_2 * 30000 );
    var_0 _id_04FF::_id_8615( var_3 );
}

_id_6679()
{
    _id_04FF::_id_6935( self._id_695A );
    _id_6678();
}

_id_6678()
{
    var_0 = undefined;

    foreach ( var_3, var_2 in self._id_A2C8._id_118F )
    {
        level thread maps\mp\gametypes\_rank::_id_1457( "raids_neutralize", var_2.player );

        if ( !isdefined( var_0 ) )
        {
            var_0 = var_2;
            continue;
        }

        if ( var_2._id_9AB1 > var_0._id_9AB1 )
        {
            var_0 = var_2;
            continue;
        }

        if ( var_2._id_9AB1 == var_0._id_9AB1 && var_2.starttime < var_0.starttime )
            var_0 = var_2;
    }

    if ( isdefined( var_0 ) )
        level thread maps\mp\_utility::teamplayercardsplash( "raids_callout_capture", var_0.player );
}

_id_4376( var_0 )
{
    if ( !isdefined( self.target ) )
        return [];

    var_1 = getentarray( self.target, "targetname" );

    if ( !isdefined( var_0 ) )
        return var_1;

    var_2 = [];

    foreach ( var_4 in var_1 )
    {
        if ( isdefined( var_4._id_0165 ) && issubstr( var_4._id_0165, var_0 ) )
            var_2[var_2.size] = var_4;
    }

    return var_2;
}

_id_667C()
{
    var_0 = [ 1.0, 2.0, 3.0, 4.0, 5.0, 10.0, 20.0 ];
    _id_04FF::_id_6963( "speed", 3.0, var_0 );
    _id_04FF::_id_6963( "accel", 3.0, var_0 );
    _id_04FF::_id_6963( "haltAccel", 20.0, var_0 );
    _id_04FF::_id_6963( "decel", 3.0, var_0 );
    _id_04FF::_id_6963( "reloadTime", 7.0 );
    _id_04FF::_id_6963( "gunDamage", 1000 );
    _id_04FF::_id_6965( "health", 3000 );
    var_1 = _id_4376( "gun" );
    _id_6672( var_1[0] );
    _id_04FF::_id_6983( self._id_695A );
    thread _id_666E();
    var_2 = self._id_A2C8;
    var_3 = _func_1DB( var_2.target, "targetname" );
    var_2 _meth_827C( var_3 );
    var_2 _meth_82C3( 1 );
    var_2 _id_04FF::_id_0990( self._id_A2C8, "tag_body", ( 0, 0, 120 ), 30000, 22, 0, 1, 0.0, 1.0, 0, [] );
    var_2 waittill( "neutralized" );

    foreach ( var_5 in self._id_48F4 )
        var_5._id_2563 _id_04D1::_id_2D58();

    _id_6679();
}

_id_6672( var_0 )
{
    var_1 = [];

    for ( var_2 = var_0; isdefined( var_2 ); var_2 = var_2 common_scripts\utility::_id_4375() )
    {
        var_1[var_1.size] = var_2;

        if ( !isdefined( var_2.target ) )
            break;
    }

    foreach ( var_2 in var_1 )
        _id_8A03( var_2 );

    self._id_48F4 = var_1;
}

_id_8A03( var_0 )
{
    var_0._id_29BF = 0;
    var_0 _meth_82C3( 1 );
    var_0 _meth_849F( 1 );
    var_0.damagecallback = ::_id_9F7C;
    var_0._id_566B = 1;
    var_0 thread _id_9F8D();
    var_1 = _id_04FF::_id_27DE( var_0 getentitynumber(), game["defenders"], var_0.origin, ( 0, 0, 60 ) );
    var_1 _id_04D1::_id_8A60( "none" );
    var_1 _id_04D1::_id_860A( "friendly", "waypoint_defend" );
    var_1 _id_04D1::_id_860E( "friendly", "waypoint_defend" );
    var_1 _id_04D1::_id_860A( "enemy", "waypoint_capture" );
    var_1 _id_04D1::_id_860E( "enemy", "waypoint_capture" );
    var_0._id_2563 = var_1;
}

_id_666E()
{
    level endon( _id_04FF::_id_6937( self._id_695A ) );

    for ( var_0 = 0; var_0 < self._id_48F4.size; var_0++ )
    {
        var_1 = self._id_48F4[var_0];
        var_1._id_2563 _id_04D1::_id_8A60( "any" );
        var_1 waittill( "destroyed" );
        var_1._id_2563 _id_04D1::_id_8A60( "none" );
    }
}

_id_6675( var_0, var_1 )
{
    var_2 = var_1 common_scripts\utility::_id_41F1();
    var_0 _meth_827C( var_2 );
}

_id_6676( var_0, var_1 )
{
    var_2 = var_1 common_scripts\utility::_id_41EC();

    if ( !common_scripts\utility::_id_562E( var_2._id_566B ) )
    {
        var_3 = var_1 common_scripts\utility::_id_41F1();
        var_0 _meth_827C( var_3 );
    }
}

_id_667B( var_0, var_1 )
{
    level endon( "tank_retaliate" );

    for (;;)
    {
        if ( !isdefined( var_1 ) )
            break;

        if ( !var_0 _id_97E2( var_1 ) )
            break;

        waitframe();
    }

    var_0 _meth_8293( _id_04FF::_id_45D0( "accel" ) );
}

_id_9F8D()
{
    self endon( "destroyed" );
    var_0 = undefined;

    for (;;)
    {
        self waittill( "turretownerchange", var_1 );

        if ( !isdefined( var_1 ) && isdefined( var_0 ) )
        {
            var_0 _id_73D2();
            var_0 = undefined;
            continue;
        }

        var_1 thread _id_747A( self );
        var_0 = var_1;
    }
}

_id_747A( var_0 )
{
    self notify( "playerTurretHud" );
    self endon( "playerTurretHud" );
    var_1 = var_0 _meth_856E();
    var_2 = var_0 _meth_8686();
    var_3 = maps\mp\gametypes\_hud_util::_id_27CF( ( 0, 1, 0 ), 120, 9 );
    var_3 maps\mp\gametypes\_hud_util::setpoint( "CENTER", undefined, 0, 61 );
    self._id_9F95 = var_3;

    if ( var_2 > 0 )
    {
        var_4 = 1 - var_2 / var_1;
        _id_747B( var_3, var_4, var_2 );
    }
    else
        var_3._id_1586 setshader( var_3._id_1586._id_8AC7, var_3._id_01D2, var_3._id_00BD );

    for (;;)
    {
        var_0 waittill( "turret_fire" );
        _id_747B( var_3, 0, var_1 );
    }
}

_id_747B( var_0, var_1, var_2 )
{
    var_0._id_1586.color = ( 1, 0, 0 );
    var_3 = int( var_0._id_01D2 * var_1 );
    var_0._id_1586 setshader( var_0._id_1586._id_8AC7, var_3, var_0._id_00BD );
    var_0._id_1586 scaleovertime( var_2, var_0._id_01D2, var_0._id_00BD );
    wait( var_2 );
    var_0._id_1586.color = ( 0, 1, 0 );
}

_id_73D2()
{
    self notify( "playerTurretHud" );

    if ( isdefined( self._id_9F95 ) )
        self._id_9F95 maps\mp\gametypes\_hud_util::destroyelem();
}

_id_667D()
{
    _id_04FF::_id_6965( "health", 3000 );
    _id_04FF::_id_6963( "reloadTime", 7.0 );
    _id_04FF::_id_6983( self._id_695A );
    var_0 = self._id_A2C8;
    var_1 = _func_1DB( var_0.target, "targetname" );
    var_0 _meth_827C( var_1 );
}
