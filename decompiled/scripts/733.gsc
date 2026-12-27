// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    precachestring( &"add_morale_use_elem" );
    precachestring( &"update_morale_use_elem" );
    precachestring( &"remove_morale_use_elem" );
    precachestring( &"enable_timer_morale_use_elem" );
    precachestring( &"disable_timer_morale_use_elem" );
    precachestring( &"remove_timer_morale_use_elem" );
    precachestring( &"play_action_cant_be_performed" );
    precachestring( &"morale_update_index" );
    precachestring( &"QTE_ACTIONSLOT1" );
    setdvarifuninitialized( "ui_morale_use_elem_sucess", 0 );

    for ( var_0 = 0; var_0 < _id_02DC::_id_4579() + 20; var_0++ )
    {
        setdvarifuninitialized( "ui_morale_use_elem_opacity_" + var_0, 0.0 );
        setdvarifuninitialized( "ui_morale_use_elem_show_button_" + var_0, 0 );
        setdvarifuninitialized( "ui_morale_use_elem_time_ratio_" + var_0, 1 );
    }
}

_id_0942( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14, var_15, var_16, var_17 )
{
    var_18 = self;

    if ( self == level || !isdefined( self ) )
        var_18 = spawnstruct();

    if ( isdefined( var_18._id_650E ) )
        var_18 _id_7C9F( 0 );

    var_18._id_650E = var_18 _id_6415( "mu" + level.player._id_650F );
    level.player._id_650F++;

    if ( var_2 != "none" && var_2 != "" )
        var_2 = _id_02A6::_id_77FA( var_2 );

    if ( !isdefined( var_3 ) )
        var_3 = "tag_origin";

    var_18._id_650E._id_1DDA = var_2;
    var_18._id_650E._id_6A42 = -1.0;
    var_18._id_650E._id_6A2F = -1.0;
    var_18._id_650E._id_4CD6 = 0;
    var_18._id_650E._id_0883 = var_0;
    var_18._id_650E._id_8BC3 = 0;

    if ( isdefined( var_9 ) )
        var_18._id_650E._id_1F0E = var_9;
    else
        var_18._id_650E._id_1F0E = 0;

    if ( isdefined( var_13 ) )
        var_18._id_650E._id_7D22 = var_13;
    else
        var_18._id_650E._id_7D22 = 1;

    if ( isdefined( var_12 ) )
        var_18._id_650E._id_8BF5 = var_12;
    else
        var_18._id_650E._id_8BF5 = 1;

    if ( !isdefined( var_6 ) )
        var_6 = 1200.0;

    if ( !isdefined( var_10 ) )
        var_19 = 0.1;
    else
        var_19 = var_10;

    if ( !isdefined( var_16 ) )
        var_20 = 0;
    else
        var_20 = var_16 * 1000.0;

    if ( !isdefined( var_11 ) )
        var_21 = 0.5;
    else
        var_21 = var_11;

    if ( !isdefined( var_5 ) )
        var_5 = 250.0;

    if ( !isdefined( var_4 ) )
        var_4 = 0;

    if ( !isdefined( var_7 ) )
        var_7 = 0.0;
    else
        var_7 = var_7 * 1000.0;

    if ( !isdefined( var_8 ) )
        var_8 = 0.0;
    else
        var_8 = var_8 * 1000.0;

    if ( !isdefined( var_14 ) )
        var_14 = 1;

    if ( !isdefined( var_15 ) )
        var_15 = 0;

    if ( isdefined( var_17 ) )
        var_18._id_650E._id_94D2 = var_17;
    else
        var_18._id_650E._id_94D2 = 0;

    var_18._id_650E._id_1DCB = var_6;
    var_18._id_650E._id_32B4 = var_19;
    var_18._id_650E._id_32B3 = var_21;
    var_18._id_650E._id_2976 = var_5;
    var_18._id_650E._id_A203 = 0;
    var_18._id_650E._id_4DE8 = var_7;
    var_18._id_650E._id_94D3 = 0;
    var_18._id_650E._id_39EA = var_8;
    var_18._id_650E._id_9A0A = var_20;
    var_18._id_650E._id_36ED = var_8 + gettime();
    var_18._id_650E._id_A014 = var_4;
    var_18._id_650E._id_3110 = var_15;
    var_18._id_650E._id_6223 = gettime();
    var_18._id_650E._id_6412 = 1;
    var_18._id_650E._id_6426 = _id_02DC::_id_43FC( var_0 );

    if ( var_18._id_650E._id_6426 == -1 )
    {
        if ( !isdefined( level._id_6726 ) )
            level._id_6726 = 0;
        else
            level._id_6726 = level._id_6726 + 1;

        var_18._id_650E._id_6426 = level._id_6726 + _id_02DC::_id_4579();
    }

    var_22 = [];

    if ( !_func_0C0( var_1 ) )
        var_22 = common_scripts\utility::_id_0F6F( var_22, var_1 );

    var_23 = [];

    if ( !_func_0C0( var_3 ) )
        var_23 = common_scripts\utility::_id_0F6F( var_23, var_3 );
    else
        var_23 = common_scripts\utility::_id_0F73( var_23, var_3 );

    if ( !isdefined( level.player._id_77A7 ) )
        level.player._id_77A7 = 0;

    var_18._id_650E._id_37A6 = spawnstruct();
    var_18._id_650E._id_37A6._id_3790 = [];
    var_18._id_650E._id_37A6._id_502B = [];
    var_24 = 0;

    for ( var_25 = 0; var_25 < var_22.size; var_25++ )
    {
        var_26 = var_22[var_25];
        var_27 = "tag_origin";
        var_28 = level.player._id_77A7;
        var_18._id_650E._id_37A6._id_502B[var_25] = var_28;
        level.player._id_77A7++;

        if ( var_25 < var_23.size )
            var_27 = var_23[var_25];

        var_18._id_650E._id_37A6._id_502B[var_25] = var_28;
        var_29 = common_scripts\utility::_id_8FFC();
        var_18._id_650E._id_37A6._id_3790[var_25] = var_29;

        if ( !_func_296( var_26 ) && isdefined( var_26.classname ) )
        {
            if ( var_26 _meth_8445( var_27 ) != -1 )
                var_29 _meth_8055( var_26, var_27, ( 0, 0, 0 ), ( 0, 0, 0 ) );
            else
            {
                var_29.origin = var_26.origin;
                var_29.angles = var_26.angles;
                var_29 _meth_8055( var_26 );
            }
        }
        else if ( _func_296( var_26 ) )
            var_29.origin = var_26;
        else
            var_29.origin = var_26.origin;

        [var_31, var_32, var_33, var_34] = _id_4263( var_18._id_650E, var_29, "tag_origin" );
        var_18._id_650E thread _id_83CF( var_29, "tag_origin", var_28, var_32, var_31, var_33, var_34 );
    }

    for ( var_25 = 0; var_25 < var_18._id_650E._id_37A6._id_3790.size; var_25++ )
    {
        var_35 = var_18._id_650E._id_37A6._id_3790[var_25];
        var_36 = var_18._id_650E._id_37A6._id_502B[var_25];

        if ( var_14 )
            var_37 = var_35;
        else
            var_37 = var_1;

        if ( var_25 == var_18._id_650E._id_37A6._id_3790.size - 1 )
        {
            var_18 _id_A0B5( var_37, "tag_origin", var_36, var_24, var_18._id_650E._id_59E1 );
            break;
        }
        else
            var_18 thread _id_A0B5( var_37, "tag_origin", var_36, var_24, var_18._id_650E._id_59E1 );
    }
}

_id_4263( var_0, var_1, var_2 )
{
    var_3 = 1.0;
    var_4 = 1.0;
    var_5 = var_1 gettagorigin( var_2 );
    var_6 = _func_0E1( level.player.origin, var_5 );
    var_7 = var_6 * var_6;
    var_8 = 0.0;
    var_9 = 0;
    var_10 = 1;
    var_11 = 65;
    var_12 = getdvarfloat( "cg_fov", var_11 );

    if ( var_12 <= 0 )
        var_12 = var_11;

    if ( var_0._id_7D22 )
        var_10 = isdefined( level.player _meth_8404( var_5, var_12 ) );

    if ( var_0._id_4CD6 )
    {
        var_3 = 0.0;
        var_4 = 0.0;
    }
    else if ( var_0._id_1F0E )
    {
        var_4 = 0.0;
        var_13 = level.player _meth_8214( var_1.origin, var_12, var_0._id_2976 );
        var_14 = level.player geteye();
        var_15 = _func_080( var_14, var_1.origin, var_0._id_37A6._id_3790[0] );
        var_16 = distance( var_15, var_1.origin );

        if ( var_16 < 0.5 )
        {
            var_9 = 1;
            var_3 = 1.0;
        }
        else
        {
            var_9 = 0;
            var_3 = 0.5;
        }
    }
    else
    {
        var_5 = var_1 _meth_8216( 0.0, 0.0, 0.0 );
        var_6 = _func_0E1( level.player.origin, var_5 );
        var_19 = var_0._id_1DCB - var_0._id_2976;
        var_20 = var_19 * var_19;
        var_21 = var_0._id_32B3 - var_0._id_32B4;
        var_3 = ( var_6 - var_0._id_2976 ) * var_21 / var_19;
        var_3 = var_0._id_32B3 - var_3;
        var_3 = clamp( var_3, var_0._id_32B4, var_0._id_32B3 );
    }

    var_3 = clamp( var_3, 0.0, 1.0 );

    if ( !var_0._id_8BC3 )
        var_4 = 0.0;

    return [ var_9, var_3, var_4, var_8 ];
}

_id_A8B2( var_0 )
{
    self endon( "button_removed" );
    self endon( "death" );

    for (;;)
    {
        var_0 waittill( "trigger" );
        self._id_650E._id_A203 = 1;
    }
}

_id_83CF( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    while ( gettime() < 500 )
        waitframe();

    if ( common_scripts\utility::_id_562E( level._id_067E ) )
        return;

    var_7 = _id_02DC::_id_4517( self._id_0883 );

    if ( var_7 == "" )
        var_7 = "INVALID";

    if ( !_func_279( var_0 ) )
        _func_327( &"add_morale_use_elem", 15, var_2, self._id_1DDA, var_0, var_1, var_3, var_4, var_5, var_6, self._id_4DE8, var_7, self._id_39EA, self._id_A014, self._id_8BF5, self._id_6426, self._id_3110 );
}

_id_A0B5( var_0, var_1, var_2, var_3, var_4 )
{
    self endon( "button_removed" );
    var_5 = 0;
    var_6 = 1;
    var_7 = gettime();

    for (;;)
    {
        if ( !isdefined( self ) )
        {
            _func_327( &"remove_morale_use_elem", 2, var_2, 0 );
            _id_6416( var_4 );
            return 0;
        }

        var_8 = self._id_650E._id_39EA > 0 && gettime() > self._id_650E._id_36ED;
        var_9 = isdefined( self ) && isdefined( self.classname ) && _func_0C1( self ) && !isalive( self );

        if ( !isdefined( var_0 ) || _func_279( var_0 ) || !isdefined( self ) || var_8 || var_9 || common_scripts\utility::_id_562E( level._id_067E ) )
        {
            if ( self._id_650E._id_94D2 && var_9 )
                _id_7C9F( 1 );
            else
                _id_7C9F( 0 );

            return 0;
        }

        [var_11, var_12, var_13, var_14] = _id_4263( self._id_650E, var_0, var_1 );

        if ( _func_078() && ( !isdefined( self._id_650E._id_7C28 ) || !self._id_650E._id_7C28 ) )
        {
            self._id_650E._id_7C28 = 1;
            self._id_650E thread _id_83CF( var_0, "tag_origin", var_2, var_12, var_11, var_13, var_14 );
        }
        else if ( !_func_078() )
            self._id_650E._id_7C28 = 0;

        if ( var_5 != var_12 || var_6 != var_11 )
        {
            setdvar( "ui_morale_use_elem_opacity_" + self._id_650E._id_6426, var_12 );
            setdvar( "ui_morale_use_elem_show_button_" + self._id_650E._id_6426, var_11 );
        }

        if ( self._id_650E._id_39EA > 0 && self._id_650E._id_6412 )
            setdvar( "ui_morale_use_elem_time_ratio_" + self._id_650E._id_6426, ( gettime() - var_7 + self._id_650E._id_9A0A ) / self._id_650E._id_39EA );

        var_5 = var_12;
        var_6 = var_11;
        waitframe();
    }
}

_id_364A( var_0 )
{
    if ( !_id_6418() )
        return;

    if ( !isdefined( var_0 ) )
        var_0 = 1;

    self._id_650E._id_6412 = 0;

    for ( var_1 = 0; var_1 < self._id_650E._id_37A6._id_3790.size; var_1++ )
    {
        var_2 = self._id_650E._id_37A6._id_502B[var_1];
        _func_327( &"enable_timer_morale_use_elem", 2, var_2, var_0 );
    }
}

_id_2F62( var_0 )
{
    if ( !_id_6418() )
        return;

    self._id_650E._id_6412 = 1;

    for ( var_1 = 0; var_1 < self._id_650E._id_37A6._id_3790.size; var_1++ )
    {
        var_2 = self._id_650E._id_37A6._id_502B[var_1];

        if ( !isdefined( var_0 ) )
            var_0 = 0;

        _func_327( &"disable_timer_morale_use_elem", 2, var_2, var_0 );
    }
}

_id_7CB7()
{
    if ( !_id_6418() )
        return;

    for ( var_0 = 0; var_0 < self._id_650E._id_37A6._id_3790.size; var_0++ )
    {
        var_1 = self._id_650E._id_37A6._id_3790[var_0];
        var_2 = self._id_650E._id_37A6._id_502B[var_0];
        _func_327( &"remove_timer_morale_use_elem", 1, var_2 );

        if ( isdefined( var_1 ) )
            var_1 delete();
    }

    _id_6416( self._id_650E._id_59E1 );
    self._id_650E = undefined;
    self notify( "button_removed" );
}

_id_7C9F( var_0 )
{
    thread _id_7CA0( var_0 );
}

_id_7CA0( var_0 )
{
    if ( !_id_6418() )
        return;

    self notify( "button_removed" );
    var_1 = self._id_650E;
    self._id_650E = undefined;

    for ( var_2 = 0; var_2 < var_1._id_37A6._id_3790.size; var_2++ )
    {
        var_3 = var_1._id_37A6._id_3790[var_2];
        var_4 = var_1._id_37A6._id_502B[var_2];
        var_5 = isdefined( var_0 ) && var_0 || var_1._id_94D3;
        _func_327( &"remove_morale_use_elem", 2, var_4, var_5 );

        if ( var_5 )
        {
            var_6 = 1;
            setdvar( "ui_morale_use_elem_sucess", 1 );

            while ( var_6 )
            {
                waitframe();
                var_7 = getdvarint( "ui_morale_use_elem_sucess" );
                var_6 = var_7 != 0;
            }
        }

        if ( isdefined( var_3 ) )
            var_3 delete();
    }

    if ( var_1._id_6426 >= _id_02DC::_id_4579() )
    {
        if ( isdefined( level._id_6726 ) )
        {
            level._id_6726 = level._id_6726 - 1;

            if ( level._id_6726 < 0 )
                level._id_6726 = 0;
        }
    }

    _id_6416( var_1._id_59E1 );
}

_id_852C( var_0 )
{
    if ( !_id_6418() )
        return;

    self._id_650E._id_1F0E = var_0;
}

_id_715E()
{
    if ( !_id_6418() )
        return;

    if ( self._id_650E._id_6223 < gettime() )
    {
        for ( var_0 = 0; var_0 < self._id_650E._id_37A6._id_3790.size; var_0++ )
        {
            var_1 = self._id_650E._id_37A6._id_502B[var_0];
            _func_327( &"play_action_cant_be_performed", 1, var_1 );
        }

        self._id_650E._id_6223 = gettime() + 1000;
    }
}

_id_6415( var_0 )
{
    if ( !isdefined( level.player._id_6417 ) )
    {
        level.player._id_6417 = [];
        level.player._id_6414 = 0;
    }

    if ( !isdefined( level.player._id_6417[var_0] ) )
    {
        level.player._id_6417[var_0] = spawnstruct();
        level.player._id_6417[var_0]._id_00D4 = level.player._id_6414 + 1;
        level.player._id_6417[var_0]._id_59E1 = var_0;
        level.player._id_6414++;
    }

    return level.player._id_6417[var_0];
}

_id_6416( var_0 )
{
    if ( isdefined( level.player._id_6417 ) && isdefined( level.player._id_6417[var_0] ) )
        level.player._id_6417[var_0] = undefined;
}

_id_6418()
{
    if ( !isdefined( level.player._id_6417 ) )
        return 0;

    if ( !isdefined( self._id_650E ) )
        return 0;

    if ( !isdefined( level.player._id_6417[self._id_650E._id_59E1] ) )
        return 0;

    return 1;
}
