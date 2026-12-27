// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_1675()
{
    if ( isdefined( anim._id_2128 ) )
        return anim._id_2128;
    else
        return 0;
}

_id_56E7( var_0 )
{
    if ( distancesquared( self.origin, level.player.origin ) > 2250000 )
        return 0;

    var_1 = _id_166C();

    if ( !isdefined( var_1 ) )
        return 1;

    if ( !_id_575C() )
        return 0;

    return 1;
}

_id_575C()
{
    var_0 = self._id_010D;

    if ( !isdefined( var_0 ) )
        return 0;

    if ( issubstr( var_0.type, "Cover" ) || issubstr( var_0.type, "Conceal" ) )
        return 1;

    return 0;
}

_id_166C()
{
    if ( isplayer( self ) )
        return self._id_010D;
    else
        return animscripts\shg_asm\soldier\common\shared::_id_40F2();
}

_id_4087()
{
    var_0 = 128;
    var_1 = [];

    if ( !isdefined( self ) )
        return var_1;

    var_2 = undefined;
    var_3 = undefined;

    if ( anim.bcs_locations.size > var_0 )
    {
        var_2 = common_scripts\utility::_id_0F88( anim.bcs_locations, var_0 );
        var_3 = common_scripts\utility::_id_0FA3( anim.bcs_locations, var_0, anim.bcs_locations.size );
    }
    else
    {
        var_2 = anim.bcs_locations;
        var_3 = [];
    }

    var_4 = common_scripts\utility::_id_0F73( self _meth_809E( var_2 ), self _meth_809E( var_3 ) );

    if ( !isdefined( var_4 ) )
        return var_1;

    foreach ( var_6 in var_4 )
    {
        if ( isdefined( var_6._id_5E5C ) )
            var_1[var_1.size] = var_6;
    }

    return var_1;
}

_id_4662( var_0 )
{
    var_1 = var_0.angles;

    if ( !isplayer( var_0 ) )
    {
        var_2 = var_0 _id_166C();

        if ( isdefined( var_2 ) )
            var_1 = var_2.angles;
    }

    return var_1;
}

_id_6745( var_0 )
{
    var_1 = undefined;

    switch ( var_0 )
    {
        case "north":
            var_1 = "n";
            break;
        case "northwest":
            var_1 = "nw";
            break;
        case "west":
            var_1 = "w";
            break;
        case "southwest":
            var_1 = "sw";
            break;
        case "south":
            var_1 = "s";
            break;
        case "southeast":
            var_1 = "se";
            break;
        case "east":
            var_1 = "e";
            break;
        case "northeast":
            var_1 = "ne";
            break;
        case "impossible":
            var_1 = "impossible";
            break;
        default:
            return;
    }

    return var_1;
}

_id_4490( var_0, var_1 )
{
    var_2 = vectortoangles( var_1 - var_0 );
    var_3 = var_2[1];
    var_4 = _func_085();
    var_3 = var_3 - var_4;

    if ( var_3 < 0 )
        var_3 = var_3 + 360;
    else if ( var_3 > 360 )
        var_3 = var_3 - 360;

    if ( var_3 < 22.5 || var_3 > 337.5 )
        var_5 = "north";
    else if ( var_3 < 67.5 )
        var_5 = "northwest";
    else if ( var_3 < 112.5 )
        var_5 = "west";
    else if ( var_3 < 157.5 )
        var_5 = "southwest";
    else if ( var_3 < 202.5 )
        var_5 = "south";
    else if ( var_3 < 247.5 )
        var_5 = "southeast";
    else if ( var_3 < 292.5 )
        var_5 = "east";
    else if ( var_3 < 337.5 )
        var_5 = "northeast";
    else
        var_5 = "impossible";

    return var_5;
}

_id_4496( var_0, var_1 )
{
    var_2 = _func_0E1( var_0, var_1 );
    var_3 = 0.0254 * var_2;
    return var_3;
}

_id_4497( var_0, var_1 )
{
    var_2 = _id_4496( var_0, var_1 );

    if ( var_2 < 15.0 )
        return "10";
    else if ( var_2 < 25.0 )
        return "20";
    else if ( var_2 < 35.0 )
        return "30";
    else
        return "40";
}

_id_44F1( var_0 )
{
    var_1 = "undefined";

    if ( var_0 == "10" || var_0 == "11" )
        var_1 = "10";
    else if ( var_0 == "12" )
        var_1 = var_0;
    else if ( var_0 == "1" || var_0 == "2" )
        var_1 = "2";

    return var_1;
}

_id_4492( var_0, var_1, var_2 )
{
    var_3 = _id_4491( var_0, var_1, var_2 );
    return _id_4493( var_3 );
}

_id_4491( var_0, var_1, var_2 )
{
    var_3 = anglestoforward( var_0 );
    var_4 = vectornormalize( var_3 );
    var_5 = vectortoangles( var_4 );
    var_6 = vectortoangles( var_2 - var_1 );
    var_7 = var_5[1] - var_6[1];
    var_7 = var_7 + 360;
    var_7 = int( var_7 ) % 360;
    return var_7;
}

_id_4493( var_0 )
{
    var_1 = undefined;

    if ( var_0 > 345 || var_0 < 15 )
        var_1 = "12";
    else if ( var_0 < 45 )
        var_1 = "1";
    else if ( var_0 < 75 )
        var_1 = "2";
    else if ( var_0 < 105 )
        var_1 = "3";
    else if ( var_0 < 135 )
        var_1 = "4";
    else if ( var_0 < 165 )
        var_1 = "5";
    else if ( var_0 < 195 )
        var_1 = "6";
    else if ( var_0 < 225 )
        var_1 = "7";
    else if ( var_0 < 255 )
        var_1 = "8";
    else if ( var_0 < 285 )
        var_1 = "9";
    else if ( var_0 < 315 )
        var_1 = "10";
    else
        var_1 = "11";

    return var_1;
}

_id_448D( var_0, var_1 )
{
    var_2 = var_1[2] - var_0[2];
    var_3 = _func_0E1( var_0, var_1 );
    var_4 = _func_0AB( var_2 / var_3 );

    if ( var_4 < 15 || var_4 > 55 )
        return var_4;
    else if ( var_4 < 25 )
        return 20;
    else if ( var_4 < 35 )
        return 30;
    else if ( var_4 < 45 )
        return 40;
    else if ( var_4 < 55 )
        return 50;
}

_id_4710( var_0 )
{
    return ( var_0[1], 0 - var_0[0], var_0[2] );
}

_id_470F( var_0 )
{
    var_1 = ( 0, 0, 0 );

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
        var_1 = var_1 + var_0[var_2];

    return ( var_1[0] / var_0.size, var_1[1] / var_0.size, var_1[2] / var_0.size );
}
