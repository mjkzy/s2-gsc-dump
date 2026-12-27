// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_52C6()
{
    level._id_79C2._id_9FF0 = 30;
    level._id_79C2._id_9FEF = 30;
}

_id_7937( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( !isdefined( var_2 ) )
        var_2 = 120;

    if ( !isdefined( var_3 ) )
        var_3 = 9;

    if ( !isdefined( var_4 ) )
        var_4 = ( 1, 1, 1 );

    if ( self _meth_82D0() && !_func_3BA() )
        var_1 = var_1 + 20;

    var_6 = _func_19B( self );
    var_6._id_35B2 = "raid_cd_bar";
    var_6.x = 0;
    var_6.y = 0;
    var_6._id_3E6E = 0;
    var_6.color = var_4;
    var_6.sort = -2;
    var_6._id_8AC7 = "progress_bar_fill";
    var_6 setshader( "progress_bar_fill", var_2, var_3 );
    var_6._id_606D = var_2;
    var_6._id_6058 = var_3;
    var_6._id_21F6 = [];
    var_6 maps\mp\gametypes\_hud_util::setparent( level._id_A012 );
    var_6._id_4CC7 = 0;
    var_6 maps\mp\gametypes\_hud_util::setpoint( "CENTER", undefined, var_0, var_1 );
    var_6.alignx = "left";
    var_6.x = var_6.x - int( var_2 / 2 );
    var_6.archived = 0;
    var_6.hidewheninmenu = 1;
    var_6._id_0180 = 0;
    var_6.alpha = var_5;
    return var_6;
}

_id_79EA( var_0 )
{
    if ( var_0 > 1 )
        var_0 = 1;
    else if ( var_0 < 0 )
        var_0 = 0;

    var_1 = int( self._id_606D * var_0 + 0.5 );

    if ( !var_1 )
        var_1 = 1;

    self._id_3E6E = var_0;
    self setshader( self._id_8AC7, var_1, self._id_6058 );
    self._id_294E = self._id_8AC7;
    self._id_5C09 = gettime();
}

_id_7936( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !isdefined( var_5 ) )
        var_5 = 1;

    if ( !isdefined( var_6 ) )
        var_6 = -1;

    var_7 = _func_19B( self );
    var_7._id_35B2 = "icon";
    var_7._id_21F6 = [];
    var_7 setshader( var_0, var_3, var_4 );
    var_7 maps\mp\gametypes\_hud_util::setparent( level._id_A012 );
    var_7 maps\mp\gametypes\_hud_util::setpoint( "CENTER", undefined, var_1, var_2 );
    var_7.color = ( 1, 1, 1 );
    var_7.alpha = var_5;
    var_7.sort = var_6;
    var_7.hidewheninmenu = 1;
    var_7._id_0180 = 0;
    var_7.archived = 0;
    return var_7;
}

_id_7938( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_2 ) )
        var_2 = 1;

    if ( !isdefined( var_3 ) )
        var_3 = -1;

    var_4 = _func_19B( self );
    var_4._id_35B2 = "text";
    var_4._id_21F6 = [];
    var_4 maps\mp\gametypes\_hud_util::setparent( level._id_A012 );
    var_4 maps\mp\gametypes\_hud_util::setpoint( "CENTER", undefined, var_0, var_1 );
    var_4.fontscale = 1.0;
    var_4.color = ( 1, 1, 0 );
    var_4.alpha = var_2;
    var_4.sort = var_3;
    var_4.hidewheninmenu = 1;
    var_4._id_0180 = 0;
    var_4.archived = 0;
    var_4 settext( "2" );
    return var_4;
}
