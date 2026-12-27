// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_1D1D( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( level._id_A2F4 ) )
        level._id_A2F4 = [];

    if ( !isdefined( var_4 ) )
        var_4 = 0;

    if ( !isdefined( var_0 ) )
        var_0 = ( 0, 0, 0 );

    var_6 = spawnstruct();
    var_6._id_6A15 = var_0;
    var_6._id_7A63 = var_1;
    var_6._id_607B = var_2;
    var_6._id_61BD = var_3;
    var_6._id_176E = var_4;
    var_6._id_2CAC = var_5;
    level._id_A2F4[level._id_A635] = var_6;
}

_id_1D20( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( level._id_A3A1 ) )
        level._id_A3A1 = [];

    var_6 = _id_1D1C( var_1, var_2, var_3, var_4, var_5 );
    _func_142( var_0 );
    var_6._id_7F47 = var_0;
    level._id_A3A1[level._id_A635] = var_6;
}

_id_1D02( var_0, var_1, var_2 )
{
    var_3 = level._id_A635;

    if ( !isdefined( level._id_A2F0 ) )
        level._id_A2F0 = [];

    level._id_A2F0[var_3] = _id_1D1C( var_0, var_1, var_2 );
}

_id_1D1C( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = spawnstruct();
    var_5._id_807E = var_0;
    var_5.duration = var_1;
    var_5.radius = var_2;

    if ( isdefined( var_3 ) )
        var_5._id_162F = var_3;

    if ( isdefined( var_4 ) )
        var_5._id_7A47 = var_4;

    return var_5;
}

_id_1D0B( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( !isdefined( var_5 ) )
        var_5 = 0;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    if ( !isdefined( var_4 ) )
        var_4 = 1;

    var_11 = spawnstruct();
    var_11._id_359B = loadfx( var_0 );
    var_11._id_95A6 = var_1;
    var_11.sound = var_2;
    var_11._id_1CD7 = var_5;
    var_11._id_2CAC = var_4;
    var_11._id_A68B = var_6;
    var_11._id_9340 = var_7;
    var_11.notifystring = var_8;
    var_11._id_16FE = var_3;
    var_11._id_83C2 = var_9;
    var_11._id_7C80 = var_10;
    return var_11;
}

_id_1CFE( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    var_11 = level._id_A635;

    if ( _id_55D1( var_11 ) )
        return;

    if ( !isdefined( level._id_A2F1[var_11] ) )
        level._id_A2F1[var_11] = [];

    level._id_A2F1[var_11][level._id_A2F1[var_11].size] = _id_1D0B( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );
}

_id_55D1( var_0 )
{
    if ( !isdefined( level._id_A2F2 ) )
        return 0;

    if ( !isdefined( level._id_A2F2[var_0] ) )
        return 0;

    if ( isdefined( level._id_A638 ) )
        return 1;

    return level._id_A2F2[var_0];
}

_id_1D14( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( level._id_A362 ) )
        level._id_A362 = [];

    if ( !isdefined( level._id_A364 ) )
        level._id_A364 = [];

    if ( isdefined( level._id_A364[var_4] ) && !level._id_A638 )
        return;

    var_6 = spawnstruct();
    var_6.name = var_1;
    var_6._id_95A6 = var_2;
    var_6._id_2CAC = var_5;
    var_6._id_359B = loadfx( var_3 );
    level._id_A362[var_0][var_1] = var_6;
    maps\mp\gametypes\_vehicle_code::_id_4890( var_0, var_1, "all" );

    if ( isdefined( var_4 ) )
        maps\mp\gametypes\_vehicle_code::_id_4890( var_0, var_1, var_4 );
}

_id_1D01( var_0, var_1, var_2, var_3 )
{
    if ( var_0 != level._id_A637 && level._id_A637 != "script_model" )
        return;

    if ( !isdefined( var_1 ) )
        var_1 = var_0;

    precachemodel( var_0 );
    precachemodel( var_1 );

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( !isdefined( var_3 ) )
    {
        level._id_A2F8[var_0] = var_1;
        level._id_A2F9[var_0] = var_2;
    }
    else
    {
        level._id_A2F8[var_3] = var_1;
        level._id_A2F9[var_3] = var_2;
    }
}

_id_1D26( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( level._id_015D ) )
        level._id_015D = _func_117( getdvar( "1673" ) );

    if ( isdefined( var_2 ) )
        var_0 = var_2;

    if ( !isdefined( level._id_A2F1 ) )
        level._id_A2F1 = [];

    if ( !isdefined( level._id_A2EE ) )
        level._id_A2EE = [];

    if ( !isdefined( level._id_A2F1[var_3] ) )
        level._id_A2F1[var_3] = [];

    level._id_A3C9[var_3] = "axis";
    level._id_A35D[var_3] = 999;
    level._id_A339[var_1] = 0;
    level._id_A370[var_1] = [];
    level._id_A637 = var_1;
    level._id_A639 = var_0;
    level._id_A635 = var_3;
}

_id_1CFA( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    for ( var_7 = 0; var_7 < var_0.size; var_7++ )
    {

    }

    if ( !isdefined( var_4 ) )
        var_4 = level._id_A635;

    var_8 = spawnstruct();
    var_8._id_ACB7 = var_2;
    var_8._id_ACB5 = var_3;
    var_8._id_ACB4 = var_1;
    var_8._id_ACB6 = [];
    var_8.zones_effect_lists_debug = [];

    foreach ( var_10 in var_0 )
    {
        var_11 = var_8._id_ACB6.size;
        var_8._id_ACB6[var_11] = [];
        var_8.zones_effect_lists_debug[var_11] = [];

        foreach ( var_13 in var_10 )
        {
            var_14 = var_8._id_ACB6[var_11].size;
            var_8._id_ACB6[var_11][var_14] = loadfx( var_13 );
            var_8.zones_effect_lists_debug[var_11][var_14] = var_13;
        }
    }

    if ( !isdefined( var_5 ) )
        var_5 = 0;

    var_8._id_29AE = var_5;
    var_8._id_29AF = var_6;
    var_8._id_2F3D = 1;
    level._id_A2EC[var_4] = var_8;
}

_id_1D13( var_0, var_1, var_2 )
{
    var_3 = level._id_A635;
    level._id_A35D[var_3] = var_0;
    level._id_A35F[var_3] = var_1;
    level._id_A35E[var_3] = var_2;
}

_id_1D16( var_0 )
{
    level._id_A3F5[level._id_A639][level._id_A635] = var_0;
}

_id_A366( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "all";

    maps\mp\gametypes\_vehicle_code::_id_5D77( var_0, var_1 );
}

_id_A365( var_0, var_1 )
{
    maps\mp\gametypes\_vehicle_code::_id_5D75( var_0, var_1 );
}

_id_A3B5( var_0 )
{
    if ( !isdefined( self ) || !isdefined( self.classname ) || !isdefined( var_0 ) )
        return;

    if ( !isdefined( level._id_A362[self.classname] ) )
        return;

    var_1 = level._id_A362[self.classname][var_0];

    if ( !isdefined( var_1 ) )
        return;

    if ( isdefined( var_1._id_2CAC ) )
        var_2 = var_1._id_2CAC;
    else
        var_2 = 0;

    self endon( "death" );
    childthread common_scripts\utility::_id_6755( ::_func_147, var_2, var_1._id_359B, self, var_1._id_95A6 );
    self._id_5D72[var_0] = 1;
}

_id_A3B4( var_0 )
{
    if ( !isdefined( self._id_5D72 ) )
        return;

    if ( !isdefined( self._id_5D72[var_0] ) )
        return;

    var_1 = level._id_A362[self.classname][var_0];

    if ( !isdefined( var_1 ) )
        return;

    _func_148( var_1._id_359B, self, var_1._id_95A6 );
    self._id_5D72[var_0] = undefined;
}

_id_A320()
{
    if ( isdefined( self._id_4C17 ) )
        return self.health - self._id_4C17;
    else
        return self.health;
}

_id_A321()
{
    if ( isdefined( self._id_4C17 ) )
        return self.maxhealth - self._id_4C17;
    else
        return self.maxhealth;
}
