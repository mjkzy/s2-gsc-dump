// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    precachestring( &"add_image_timer" );
    precachestring( &"update_image_timer" );
    precachestring( &"set_image_timer_icon" );
    precachestring( &"set_image_timer_icon_alpha" );
    precachestring( &"set_image_timer_color" );
    precachestring( &"set_image_timer_world_offset" );
    precachestring( &"set_image_timer_tag_offset" );
    precachestring( &"remove_image_timer" );
}

_id_0934( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = self;

    if ( self == level || !isdefined( self ) || isdefined( self ) && _id_50AC() )
        var_10 = spawnstruct();

    var_10._id_50A9 = var_10 _id_50A9( "it" + level._id_4029 );
    level._id_4029++;
    var_10._id_50A9._id_99F7 = -1;

    if ( !isdefined( var_3 ) )
        return;
    else
        var_10._id_50A9._id_99F7 = int( var_3 );

    if ( !isdefined( var_4 ) )
        return;
    else
        var_10._id_50A9._id_5013 = var_4;

    var_5 = _id_9548( var_5 );
    var_10._id_50A9._id_5027 = var_5;

    if ( !isdefined( var_6 ) )
        var_6 = 0;

    var_10._id_50A9._id_00DB = var_6;

    if ( !isdefined( var_2 ) )
        var_2 = ( 0, 0, 0 );

    if ( !_func_296( var_2 ) )
        return;

    var_10._id_50A9._id_0C9D = getdvarfloat( "5209" );
    var_10._id_50A9._id_0C9C = getdvarfloat( "5649" );

    if ( isdefined( var_8 ) )
        var_10._id_50A9._id_0C9D = var_8;

    if ( isdefined( var_7 ) )
        var_10._id_50A9._id_0C9C = var_7;

    var_10._id_50A9._id_295C = 0;
    var_10._id_50A9._id_99EE = 360000.0 / ( 20 * var_10._id_50A9._id_99F7 );

    if ( var_10._id_50A9._id_00DB )
    {
        var_10._id_50A9._id_99EE = var_10._id_50A9._id_99EE * -1;
        var_10._id_50A9._id_295C = 360;
    }

    var_10._id_50A9._id_36ED = gettime() + var_10._id_50A9._id_99F7;
    var_11 = common_scripts\utility::_id_8FFC();
    var_10._id_50A9._id_34D3 = var_11;

    if ( !_func_296( var_0 ) )
    {
        if ( !isdefined( var_1 ) )
            var_1 = "tag_origin";

        if ( var_0 _meth_8445( var_1 ) != -1 )
            var_11 _meth_8055( var_0, var_1, var_2, ( 0, 0, 0 ) );
        else
        {
            var_11.origin = var_0.origin + var_2;
            var_11.angles = var_0.angles;
            var_11 _meth_8055( var_0 );
        }
    }
    else
        var_11.origin = var_0 + var_2;

    if ( isdefined( var_9 ) )
        var_10 thread _id_A899( var_9 );

    thread _id_83D0( var_10._id_50A9._id_00D4, var_11, "tag_origin", var_10._id_50A9._id_5013, var_10._id_50A9._id_5027, var_10._id_50A9._id_99F7, var_10._id_50A9._id_00DB, var_10._id_50A9._id_0C9C, var_10._id_50A9._id_0C9D );

    if ( var_10._id_50A9._id_99F7 > -1 )
        var_10 thread _id_A0AB();

    return var_10;
}

_id_83D0( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    while ( gettime() < 500 )
        waitframe();

    if ( !_func_279( var_1 ) )
        _func_327( &"add_image_timer", 9, var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
}

_id_A899( var_0 )
{
    self endon( "image_timer_removed" );
    self waittill( var_0 );
    thread _id_7C95();
}

_id_A0AB()
{
    self endon( "image_timer_removed" );
    var_0 = gettime();

    for (;;)
    {
        if ( common_scripts\utility::_id_562E( self._id_50A9._id_6F20 ) )
        {
            waitframe();
            self._id_50A9._id_36ED = self._id_50A9._id_36ED + 50;
            continue;
        }

        if ( gettime() > self._id_50A9._id_36ED )
            break;

        if ( self._id_50A9._id_00DB && self._id_50A9._id_295C < 0 )
            break;
        else if ( !self._id_50A9._id_00DB && self._id_50A9._id_295C > 360 )
            break;

        self._id_50A9._id_295C = self._id_50A9._id_295C + self._id_50A9._id_99EE;
        self._id_50A9._id_295C = clamp( self._id_50A9._id_295C, 0, 360 );
        _func_327( &"update_image_timer", 3, self._id_50A9._id_00D4, self._id_50A9._id_295C, 100 );
        waitframe();
    }

    thread _id_7C95( 1 );
}

_id_6F1A()
{
    if ( isdefined( self._id_50A9 ) )
        self._id_50A9._id_6F20 = 1;
}

_id_A03F()
{
    if ( isdefined( self._id_50A9 ) )
        self._id_50A9._id_6F20 = 0;
}

_id_0970( var_0 )
{
    if ( !_id_50AC() )
        return;

    if ( self._id_50A9._id_99F7 != -1 )
    {
        self._id_50A9._id_36ED = self._id_50A9._id_36ED + var_0 * 1000;
        self._id_50A9._id_295C = self._id_50A9._id_295C - self._id_50A9._id_99EE / 0.05 * var_0;
        self._id_50A9._id_295C = clamp( self._id_50A9._id_295C, 0, 360 );
    }
}

_id_7C95( var_0 )
{
    if ( !_id_50AC() )
        return;

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    self notify( "image_timer_removed", var_0 );
    _func_327( &"remove_image_timer", 1, self._id_50A9._id_00D4 );
    _id_50AA( self._id_50A9._id_59E1 );

    if ( isdefined( self ) && isdefined( self._id_50A9._id_34D3 ) )
        self._id_50A9._id_34D3 delete();
}

_id_50A9( var_0 )
{
    if ( !isdefined( level._id_50AB ) )
    {
        level._id_50AB = [];
        level._id_50A8 = 0;
    }

    if ( !isdefined( level._id_50AB[var_0] ) )
    {
        level._id_50AB[var_0] = spawnstruct();
        level._id_50AB[var_0]._id_00D4 = level._id_50A8 + 1;
        level._id_50AB[var_0]._id_59E1 = var_0;
        level._id_50A8++;
    }

    return level._id_50AB[var_0];
}

_id_50AA( var_0 )
{
    if ( isdefined( level.player._id_50AB ) && isdefined( level.player._id_50AB[var_0] ) )
        level.player._id_50AB[var_0] = undefined;
}

_id_50AC()
{
    if ( !isdefined( level._id_50AB ) )
        return 0;

    if ( !isdefined( self._id_50A9 ) )
        return 0;

    if ( !isdefined( level._id_50AB[self._id_50A9._id_59E1] ) )
        return 0;

    return 1;
}

_id_9548( var_0 )
{
    if ( !isdefined( var_0 ) )
        return "DefaultColoring";

    var_0 = _func_117( var_0 );

    switch ( var_0 )
    {
        case "morale":
            return "MoraleColoring";
        case "xp":
            return "CollectableColoring";
        default:
            return "DefaultColoring";
    }
}
