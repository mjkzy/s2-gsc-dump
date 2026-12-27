// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    var_0 = "togglescores";
    level.player _meth_82E1( "intel_mode_toggle", var_0 );
    level.player._id_72B8 = 0;
    level.player common_scripts\utility::_id_3799( "intel_mode_allowed" );
    level.player common_scripts\utility::_id_379A( "intel_mode_allowed" );
    _func_0C8( "432", "1" );
    level.player._id_53EE = [];

    for (;;)
    {
        level.player waittill( "intel_mode_toggle" );

        if ( !level.player common_scripts\utility::_id_3794( "intel_mode_allowed" ) )
            continue;

        level.player._id_72B8 = !level.player._id_72B8;

        if ( level.player._id_72B8 )
            level.player _meth_849B( "clut_intel_mode", 1.0 );

        if ( 1 )
        {
            thread _id_53EF();
            continue;
        }

        _id_53EF();
    }

    level.player _meth_84A7( "intel_mode_toggle", var_0 );
}

_id_0936( var_0 )
{
    level.player._id_53EE = common_scripts\utility::_id_0F6F( level.player._id_53EE, var_0 );

    if ( getdvar( "432" ) == "0" )
        level.player thread _id_213F( var_0, 0 );
}

_id_7C97( var_0 )
{
    if ( isdefined( var_0 ) )
        var_0 notify( "stop_highlight" );

    level.player._id_53EE = common_scripts\utility::_id_0F93( level.player._id_53EE, var_0 );
}

_id_53EF()
{
    if ( 1 )
        level.player endon( "intel_mode_toggle" );

    if ( level.player._id_72B8 )
    {
        _func_0C8( "432", "0" );
        level.player thread _id_72B7();
        level.player thread _id_67FF();
    }
    else
    {
        wait 1.5;
        _id_9E8C();
    }
}

_id_9E8C()
{
    _func_0C8( "432", "1" );
    level.player notify( "intel_mode_off" );
    level.player _meth_849C( 1 );
}

_id_9E84()
{
    if ( isdefined( level.player._id_72B8 ) && level.player._id_72B8 )
        _id_9E8C();
}

_id_0C16( var_0 )
{
    if ( var_0 )
    {
        level.player common_scripts\utility::_id_379A( "intel_mode_allowed" );
        return;
    }

    level.player common_scripts\utility::_id_3796( "intel_mode_allowed" );
}

_id_67FA()
{
    level.player endon( "intel_mode_toggle" );
    level.player waittill( "damage" );
    level.player notify( "intel_mode_toggle" );
}

_id_67FF()
{
    if ( 1 )
        thread _id_67FA();

    level.player _meth_82E1( "intel_mode_toggle", "+attack" );
    level.player _meth_82E1( "intel_mode_toggle", "+smoke" );
    level.player _meth_82E1( "intel_mode_toggle", "+frag" );
    level.player _meth_82E1( "intel_mode_toggle", "+melee" );
    level.player _meth_82E1( "intel_mode_toggle", "+melee_zoom" );
    level.player _meth_82E1( "intel_mode_toggle", "+melee_breath" );
    level.player _meth_82E1( "intel_mode_toggle", "+stance" );
    level.player _meth_82E1( "intel_mode_toggle", "+weapnext" );
    level.player _meth_82E1( "intel_mode_toggle", "+usereload" );
    level.player _meth_82E1( "intel_mode_toggle", "+speed_throw" );
    level.player _meth_82E1( "intel_mode_toggle", "+toggleads_throw" );
    level.player _meth_82E1( "intel_mode_toggle", "+actionslot 1" );
    level.player _meth_82E1( "intel_mode_toggle", "+actionslot 2" );
    level.player _meth_82E1( "intel_mode_toggle", "+actionslot 3" );
    level.player _meth_82E1( "intel_mode_toggle", "+actionslot 4" );

    while ( level.player._id_72B8 )
    {
        var_0 = level.player _meth_833D();

        if ( _func_0E4( var_0 ) > 40 )
            level.player notify( "intel_mode_toggle" );

        waitframe();
    }

    level.player _meth_84A7( "intel_mode_toggle", "+attack" );
    level.player _meth_84A7( "intel_mode_toggle", "+smoke" );
    level.player _meth_84A7( "intel_mode_toggle", "+frag" );
    level.player _meth_84A7( "intel_mode_toggle", "+melee" );
    level.player _meth_84A7( "intel_mode_toggle", "+melee_zoom" );
    level.player _meth_84A7( "intel_mode_toggle", "+melee_breath" );
    level.player _meth_84A7( "intel_mode_toggle", "+stance" );
    level.player _meth_84A7( "intel_mode_toggle", "+weapnext" );
    level.player _meth_84A7( "intel_mode_toggle", "+usereload" );
    level.player _meth_84A7( "intel_mode_toggle", "+speed_throw" );
    level.player _meth_84A7( "intel_mode_toggle", "+toggleads_throw" );
    level.player _meth_84A7( "intel_mode_toggle", "+actionslot 1" );
    level.player _meth_84A7( "intel_mode_toggle", "+actionslot 2" );
    level.player _meth_84A7( "intel_mode_toggle", "+actionslot 3" );
    level.player _meth_84A7( "intel_mode_toggle", "+actionslot 4" );
}

_id_4086()
{
    var_0 = [];
    var_1 = getentarray( "misc_turret_m1919", "classname" );
    var_2 = getentarray( "misc_turret_mg42_tripod", "classname" );
    var_3 = getentarray( "misc_turret_mg42", "classname" );
    var_4 = getentarray( "ammo_cache", "targetname" );
    var_5 = getentarray( "grenade_cache", "targetname" );
    var_0 = common_scripts\utility::_id_0F73( var_0, var_1, 0 );
    var_0 = common_scripts\utility::_id_0F73( var_0, var_2, 0 );
    var_0 = common_scripts\utility::_id_0F73( var_0, var_3, 0 );
    var_0 = common_scripts\utility::_id_0F73( var_0, var_4, 0 );
    var_0 = common_scripts\utility::_id_0F73( var_0, var_5, 0 );

    if ( !level.player _id_02E5::_id_60CA() )
    {
        var_6 = getentarray( "_dyn_dropped_medkit", "targetname" );
        var_0 = common_scripts\utility::_id_0F73( var_0, var_6, 0 );
    }

    return var_0;
}

_id_72B7()
{
    var_0 = 0;
    var_1 = _id_4086();
    thread _id_72B6( var_1, var_0 );
}

_id_72B6( var_0, var_1 )
{
    foreach ( var_3 in var_0 )
        _id_213F( var_3, var_1 );
}

_id_213F( var_0, var_1 )
{
    if ( !isdefined( var_0._id_4D4A ) )
    {
        if ( distancesquared( var_0.origin, self.origin ) < 1048576 )
        {
            if ( isdefined( var_0._id_4B35 ) )
                return;

            var_0 thread _id_72B5( var_1 );
        }
    }
}

_id_72B5( var_0 )
{
    if ( !common_scripts\utility::_id_56C3() )
        self endon( "death" );

    self._id_4D4A = 1;
    self _meth_83FE( var_0, 1 );
    common_scripts\utility::_id_A70C( level.player, "intel_mode_toggle", level.player, "intel_mode_off", self, "stop_highlight", self, "exploded" );

    if ( isdefined( self ) )
    {
        self._id_4D4A = undefined;
        self _meth_83FF();
    }
}
