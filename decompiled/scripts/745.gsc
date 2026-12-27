// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    precachestring( &"add_player_use_elem" );
    precachestring( &"update_player_use_elem" );
    precachestring( &"remove_player_use_elem" );
    precachestring( &"enable_timer_player_use_elem" );
    precachestring( &"disable_timer_player_use_elem" );
    precachestring( &"remove_timer_player_use_elem" );
    setdvarifuninitialized( "reset_player_use_elems_on_spawn", 0 );
    setdvarifuninitialized( "ui_player_use_elem_sucess", 0 );
    thread _id_A0D7();
    level.player thread _id_A8A6();
}

_id_A0D7()
{
    level.player endon( "death" );
    var_0 = getdvarfloat( "cg_fov" );
    level.player._id_A1DD = var_0;

    for (;;)
    {
        if ( !isdefined( level.player._id_A1DE ) || level.player._id_A1DE <= gettime() )
        {
            var_0 = getdvarfloat( "cg_fov" );
            level.player._id_A1DE = gettime() + 250;
            level.player._id_A1DD = var_0;
        }

        waitframe();
    }
}

_id_0956( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14, var_15, var_16, var_17, var_18, var_19, var_20, var_21 )
{
    var_22 = self;

    if ( self == level || !isdefined( self ) )
        var_22 = spawnstruct();

    var_22._id_77A8 = var_22 _id_7391( "pu" + level.player._id_77A9 );
    level.player._id_77A9++;

    if ( !isdefined( var_2 ) || isdefined( var_2 ) && var_2 == "" )
    {

    }
    else
        var_2 = _id_02A6::_id_77FA( var_2 );

    if ( !isdefined( var_7 ) )
        var_7 = 1;

    if ( !isdefined( var_1 ) )
        var_1 = "tag_origin";

    var_22._id_77A8._id_1DDA = var_2;
    var_22._id_77A8._id_6A42 = -1.0;
    var_22._id_77A8._id_6A2F = -1.0;
    var_22._id_77A8._id_6AF3 = var_7;
    var_22._id_77A8._id_4CD6 = 0;
    var_22._id_77A8._id_3C8E = var_6;
    var_22._id_77A8._id_4DAC = var_16;

    if ( isdefined( var_12 ) )
        var_22._id_77A8._id_6407 = var_12;
    else
        var_22._id_77A8._id_6407 = 0;

    if ( isdefined( var_13 ) )
        var_22._id_77A8._id_8BC3 = var_13;
    else
        var_22._id_77A8._id_8BC3 = 0;

    if ( isdefined( var_5 ) )
        var_22._id_77A8._id_7D22 = var_5;
    else
        var_22._id_77A8._id_7D22 = 1;

    if ( isdefined( var_17 ) )
        var_22._id_77A8._id_A55F = var_17;
    else
        var_22._id_77A8._id_A55F = 1;

    if ( isdefined( var_18 ) )
        var_22._id_77A8._id_5094 = var_18;
    else
        var_22._id_77A8._id_5094 = [];

    if ( !isdefined( var_9 ) )
        var_9 = 720.0;

    if ( !isdefined( var_10 ) )
        var_10 = 0.15;

    if ( !isdefined( var_11 ) )
        var_11 = 1.0;

    if ( !isdefined( var_4 ) )
        var_4 = getdvarint( "2098" );

    if ( !isdefined( var_14 ) )
        var_14 = getdvarint( "5107" );
    else
        var_14 = var_14 * 1000.0;

    if ( !isdefined( var_21 ) )
        var_22._id_77A8._id_323B = 0;
    else
        var_22._id_77A8._id_323B = var_21;

    var_22._id_77A8._id_1DCB = var_9;
    var_22._id_77A8._id_32B4 = var_10;
    var_22._id_77A8._id_32B3 = var_11;
    var_22._id_77A8._id_2976 = var_4;
    var_22._id_77A8._id_A203 = 0;
    var_22._id_77A8._id_4DE8 = var_14;
    var_22._id_77A8._id_94D3 = 0;
    var_22._id_77A8._id_3C8E = var_6;

    if ( isdefined( var_15 ) )
        var_22._id_77A8._id_A217 = var_15;
    else
        var_22._id_77A8._id_A217 = "none";

    var_22._id_77A8._id_3F1B = var_19;
    var_22._id_77A8._id_1DC9 = var_20;
    var_23 = [];

    if ( !_func_0C0( var_0 ) )
        var_23 = common_scripts\utility::_id_0F6F( var_23, var_0 );

    var_24 = [];

    if ( !_func_0C0( var_1 ) )
        var_24 = common_scripts\utility::_id_0F6F( var_24, var_1 );
    else
        var_24 = common_scripts\utility::_id_0F73( var_24, var_1 );

    var_25 = [];

    if ( isdefined( var_3 ) && !_func_0C0( var_3 ) )
        var_25 = common_scripts\utility::_id_0F6F( var_25, var_3 );

    if ( !isdefined( level.player._id_77A7 ) )
        level.player._id_77A7 = 0;

    var_22._id_77A8._id_37A6 = spawnstruct();
    var_22._id_77A8._id_37A6._id_3790 = [];
    var_22._id_77A8._id_37A6._id_502B = [];
    var_22._id_77A8._id_37A6._id_A60F = [];
    var_26 = 0;

    for ( var_27 = 0; var_27 < var_23.size; var_27++ )
    {
        var_28 = var_23[var_27];
        var_29 = "tag_origin";
        var_30 = undefined;
        var_31 = level.player._id_77A7;
        var_22._id_77A8._id_37A6._id_502B[var_27] = var_31;
        level.player._id_77A7++;

        if ( var_27 < var_24.size )
            var_29 = var_24[var_27];

        if ( isdefined( var_25[var_27] ) && var_27 < var_25.size )
            var_30 = var_25[var_27];

        var_22._id_77A8._id_37A6._id_502B[var_27] = var_31;
        var_22._id_77A8._id_37A6._id_A60F[var_27] = var_30;
        var_32 = common_scripts\utility::_id_8FFC();
        var_22._id_77A8._id_37A6._id_3790[var_27] = var_32;

        if ( isdefined( var_30 ) && !( var_30.classname == "info_volume" || var_30.classname == "trigger_use" || isdefined( var_30.model ) && var_30.model == "tag_origin" ) )
        {

        }

        if ( !_func_296( var_28 ) && isdefined( var_28.classname ) )
        {
            if ( var_28 _meth_8445( var_29 ) != -1 )
                var_32 _meth_8055( var_28, var_29, ( 0, 0, 0 ), ( 0, 0, 0 ) );
            else
            {
                var_32.origin = var_28.origin;
                var_32.angles = var_28.angles;
                var_32 _meth_8055( var_28 );
            }
        }
        else if ( _func_296( var_28 ) )
            var_32.origin = var_28;
        else
            var_32.origin = var_28.origin;

        if ( !isdefined( var_30 ) || var_30.classname != "trigger_use" )
        {
            var_32 makeusable();
            var_32 _meth_8644( var_4 );

            if ( isdefined( var_22._id_77A8._id_4DAC ) )
                var_32 _meth_80CE( var_22._id_77A8._id_4DAC );
        }

        [var_34, var_35, var_36, var_37] = _id_4264( var_22._id_77A8, var_32, "tag_origin", var_30 );
        var_22._id_77A8 thread _id_83D1( var_32, "tag_origin", var_31, var_35, var_34, var_36, var_37 );
    }

    if ( isdefined( var_8 ) )
        var_22 thread _id_A89D( var_8 );

    for ( var_27 = 0; var_27 < var_22._id_77A8._id_37A6._id_3790.size; var_27++ )
    {
        var_38 = var_22._id_77A8._id_37A6._id_3790[var_27];
        var_39 = var_22._id_77A8._id_37A6._id_502B[var_27];
        var_3 = var_22._id_77A8._id_37A6._id_A60F[var_27];

        if ( var_27 == var_22._id_77A8._id_37A6._id_3790.size - 1 )
        {
            var_22 _id_A0C5( var_38, "tag_origin", var_3, var_39, var_26, var_22._id_77A8._id_59E1 );

            if ( var_7 )
                var_22 thread _id_7CAD();

            break;
        }
        else
            var_22 thread _id_A0C5( var_38, "tag_origin", var_3, var_39, var_26, var_22._id_77A8._id_59E1 );
    }
}

_id_A8B2( var_0 )
{
    self endon( "button_removed" );
    self endon( "death" );
    var_0 endon( "death" );

    for (;;)
    {
        var_0 waittill( "trigger" );

        if ( isdefined( self._id_77A8 ) )
            self._id_77A8._id_A203 = 1;
    }
}

_id_83D1( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    while ( gettime() < 500 )
        waitframe();

    if ( !_func_279( var_0 ) )
        _func_327( &"add_player_use_elem", 12, var_2, self._id_1DDA, var_0, var_1, var_3, var_4, self._id_6407, var_5, var_6, self._id_4DE8, self._id_A217, self._id_323B );
}

_id_A8A6()
{
    for (;;)
    {
        self waittill( "death" );
        setdvar( "reset_player_use_elems_on_spawn", 1 );
    }
}

_id_A89D( var_0 )
{
    level.player endon( "death" );
    self endon( "death" );
    self endon( "button_removed" );

    for (;;)
    {
        self waittill( var_0, var_1 );
        self._id_77A8._id_4CD6 = var_1;

        if ( isdefined( var_1 ) )
        {
            if ( var_1 )
            {
                foreach ( var_3 in self._id_77A8._id_37A6._id_3790 )
                    var_3 _meth_80CE( &"GAME_EMPTY_STRING" );
            }
            else if ( isdefined( self._id_77A8._id_4DAC ) )
            {
                foreach ( var_3 in self._id_77A8._id_37A6._id_3790 )
                    var_3 _meth_80CE( self._id_77A8._id_4DAC );
            }
        }

        waitframe();
    }
}

_id_4264( var_0, var_1, var_2, var_3 )
{
    var_4 = 1.0;
    var_5 = 1.0;
    var_6 = undefined;

    if ( var_2 == "tag_origin" || var_2 == "TAG_ORIGIN" )
        var_6 = var_1.origin;
    else
        var_6 = var_1 gettagorigin( var_2 );

    var_7 = _func_0E1( level.player.origin, var_6 );
    var_8 = var_7 * var_7;
    var_9 = int( var_7 * 0.0254 );
    var_10 = 1;
    var_11 = 0;
    var_12 = level.player _meth_851D();

    if ( var_0._id_1DCB != -1 )
        var_13 = var_7 > var_0._id_1DCB;
    else
        var_13 = 0;

    var_0._id_5592 = var_0._id_4CD6 || var_13;

    if ( var_0._id_5592 )
        return [ 0, 0, 0, 0 ];

    if ( !var_0._id_5592 && !var_0._id_A55F )
    {
        if ( !isdefined( var_0._id_6758 ) || var_0._id_6758 <= gettime() )
        {
            var_10 = _func_07E( level.player getvieworigin(), var_6, 0, var_0._id_5094[0], var_0._id_5094[1] );
            var_0._id_6758 = gettime() + 250;
            var_0._id_6757 = var_10;
        }
        else
            var_10 = var_0._id_6757;
    }

    if ( isdefined( var_3 ) && var_3.classname == "trigger_use" )
    {
        if ( !var_3 _meth_8562() || var_0._id_5592 || !var_0._id_A55F && !var_10 )
        {
            var_4 = 0.0;
            var_5 = 0.0;
        }
        else if ( isdefined( var_12 ) && var_12 == var_3 )
        {
            var_11 = 1;
            var_4 = 1.0;
            var_5 = 0.0;
        }
        else
        {
            var_6 = var_3 _meth_8216( 0.0, 0.0, 0.0 );
            var_7 = _func_0E1( level.player.origin, var_6 );
            var_8 = var_7 * var_7;
            var_14 = var_0._id_1DCB - var_0._id_2976;
            var_15 = var_14 * var_14;
            var_16 = var_0._id_32B3 - var_0._id_32B4;
            var_4 = ( var_7 - var_0._id_2976 ) * var_16 / var_14;
            var_4 = var_0._id_32B3 - var_4;
            var_5 = ( var_7 - var_0._id_2976 ) * var_16 / var_14;
            var_5 = var_0._id_32B3 - var_5;
        }
    }
    else if ( isdefined( var_3 ) && var_3.classname == "info_volume" )
    {
        var_17 = 0;

        if ( isdefined( var_0._id_3F1B ) )
            var_17 = [[ var_0._id_3F1B ]]( var_0._id_1DC9 );
        else
        {
            var_17 = level.player istouching( var_3 );

            if ( var_0._id_7D22 )
                var_17 = var_17 && isdefined( level.player _meth_8404( var_6, level.player._id_A1DD ) );
        }

        var_17 = var_17 && var_10;

        if ( var_17 && !var_0._id_5592 )
            var_1 _meth_8644( 512.0 );
        else
            var_1 _meth_8644( 0.0 );

        if ( var_0._id_5592 || !var_0._id_A55F && !var_10 )
        {
            var_4 = 0.0;
            var_5 = 0.0;
        }
        else if ( var_1 _meth_8562() && isdefined( var_12 ) && var_12 == var_1 )
        {
            var_11 = 1;
            var_4 = 1.0;
            var_5 = 0.0;
        }
        else
        {
            var_6 = var_1 _meth_8216( 0.0, 0.0, 0.0 );
            var_7 = _func_0E1( level.player.origin, var_6 );
            var_14 = var_0._id_1DCB - var_0._id_2976;
            var_15 = var_14 * var_14;
            var_16 = var_0._id_32B3 - var_0._id_32B4;
            var_4 = ( var_7 - var_0._id_2976 ) * var_16 / var_14;
            var_4 = var_0._id_32B3 - var_4;
            var_5 = ( var_7 - var_0._id_2976 ) * var_16 / var_14;
            var_5 = var_0._id_32B3 - var_5;
        }
    }
    else if ( !var_1 _meth_8562() )
    {
        var_17 = 1;

        if ( var_0._id_7D22 )
            var_17 = isdefined( level.player _meth_8404( var_6, level.player._id_A1DD ) );

        var_17 = var_17 && var_10;

        if ( !var_17 || var_0._id_5592 || !var_0._id_A55F && !var_10 )
        {
            var_4 = 0.0;
            var_5 = 0.0;
        }
        else if ( var_8 <= var_0._id_2976 * var_0._id_2976 )
        {
            var_11 = 1;
            var_4 = 1.0;
            var_5 = 0.0;
        }
        else
        {
            var_14 = var_0._id_1DCB - var_0._id_2976;
            var_15 = var_14 * var_14;
            var_16 = var_0._id_32B3 - var_0._id_32B4;
            var_4 = ( var_7 - var_0._id_2976 ) * var_16 / var_14;
            var_4 = var_0._id_32B3 - var_4;

            if ( var_0._id_1DCB == -1 )
                var_4 = 1.0;

            var_5 = ( var_7 - var_0._id_2976 ) * var_16 / var_14;
            var_5 = var_0._id_32B3 - var_5;
        }
    }
    else
    {
        var_17 = 1;

        if ( isdefined( var_0._id_3F1B ) )
            var_17 = [[ var_0._id_3F1B ]]( var_0._id_1DC9 );
        else
        {
            if ( var_0._id_7D22 )
                var_17 = isdefined( level.player _meth_8404( var_6, level.player._id_A1DD ) );

            var_17 = var_17 && var_10;
        }

        if ( var_17 && !var_0._id_5592 )
            var_1 _meth_8644( var_0._id_2976 );
        else
            var_1 _meth_8644( 0.0 );

        if ( var_0._id_5592 || !var_0._id_A55F && !var_10 )
        {
            var_4 = 0.0;
            var_5 = 0.0;
        }
        else if ( isdefined( var_12 ) && var_12 == var_1 )
        {
            var_11 = 1;
            var_4 = 1.0;
            var_5 = 0.0;
        }
        else
        {
            var_6 = var_1 _meth_8216( 0.0, 0.0, 0.0 );
            var_7 = _func_0E1( level.player.origin, var_6 );
            var_14 = var_0._id_1DCB - var_0._id_2976;
            var_15 = var_14 * var_14;
            var_16 = var_0._id_32B3 - var_0._id_32B4;
            var_4 = ( var_7 - var_0._id_2976 ) * var_16 / var_14;
            var_4 = var_0._id_32B3 - var_4;
            var_5 = ( var_7 - var_0._id_2976 ) * var_16 / var_14;
            var_5 = var_0._id_32B3 - var_5;
        }
    }

    var_4 = clamp( var_4, 0.0, 1.0 );

    if ( !var_0._id_8BC3 )
        var_5 = 0.0;

    return [ var_11, var_4, var_5, var_9 ];
}

_id_A0C5( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    self endon( "button_removed" );
    var_6 = self._id_77A8._id_4DE8 > 0.0;
    var_7 = 0;
    var_8 = -1;
    var_9 = 0;
    var_10 = 0;
    var_11 = 0;
    var_12 = 0;
    var_13 = 0;
    var_14 = 0;
    var_15 = 0;
    var_16 = 0;

    for (;;)
    {
        if ( !isdefined( var_0 ) || _func_279( var_0 ) || !isdefined( self ) )
        {
            _func_327( &"remove_player_use_elem", 1, var_3 );
            _id_7393( var_5 );
            break;
        }

        [var_18, var_19, var_20, var_21] = _id_4264( self._id_77A8, var_0, var_1, var_2 );

        if ( var_9 != var_18 )
        {
            var_9 = var_18;

            if ( var_18 )
                _func_0B3( var_0.origin, 50.0 );
            else
                _func_0B4();
        }

        if ( getdvarint( "reset_player_use_elems_on_spawn" ) == 1 && level.player.health > 0 || _func_078() && ( !isdefined( self._id_77A8._id_7C28 ) || !self._id_77A8._id_7C28 ) )
        {
            if ( getdvarint( "reset_player_use_elems_on_spawn" ) == 1 && level.player.health > 0 )
                setdvar( "reset_player_use_elems_on_spawn", 0 );

            _func_0B4();
            self._id_77A8._id_7C28 = 1;

            if ( !self._id_77A8._id_6407 )
                self._id_77A8 thread _id_83D1( var_0, var_1, var_3, var_19, var_18, var_20, var_21 );
        }
        else if ( !_func_078() )
            self._id_77A8._id_7C28 = 0;

        var_22 = level.player _meth_8214( var_0.origin, level.player._id_A1DD, 250.0 );

        if ( var_10 != self._id_77A8._id_5592 )
        {
            if ( self._id_77A8._id_5592 )
                _func_327( &"remove_player_use_elem", 1, var_3 );
            else
                _func_327( &"add_player_use_elem", 12, var_3, self._id_77A8._id_1DDA, var_0, var_1, var_19, var_18, self._id_77A8._id_6407, var_20, var_21, self._id_77A8._id_4DE8, self._id_77A8._id_A217, self._id_77A8._id_323B );

            var_10 = self._id_77A8._id_5592;
            var_12 = 0;
            var_13 = 0;
            var_14 = 0;
            var_15 = 0;
            var_16 = 0;
        }
        else if ( !self._id_77A8._id_5592 )
        {
            if ( _func_0AE( var_12 - var_19 ) >= 0.1 || var_19 >= 1.0 && var_12 < 1.0 || var_19 <= 0 && var_12 > 0 || var_13 != var_18 || var_14 != var_20 || var_15 != var_21 || var_16 != var_22 )
            {
                _func_327( &"update_player_use_elem", 6, var_3, var_19, var_18, var_20, var_21, var_22 );
                var_12 = var_19;
                var_13 = var_18;
                var_14 = var_20;
                var_15 = var_21;
                var_16 = var_22;
            }
        }

        if ( var_6 )
            var_23 = _id_5596( var_18 );
        else
            var_23 = _id_55A8( var_4, var_18 );

        if ( self._id_77A8._id_4DE8 > 0.0 )
        {
            if ( !var_7 )
            {
                if ( var_23 )
                {
                    _id_364B();
                    var_7 = 1;
                    var_8 = gettime() + self._id_77A8._id_4DE8;
                    self notify( "hold_started" );
                }
            }
            else if ( !var_23 )
            {
                _id_2F63();
                var_7 = 0;
                var_8 = -1;
                self._id_77A8._id_94D3 = 0;
                self notify( "hold_ended" );
            }
            else if ( gettime() >= var_8 )
            {
                self._id_77A8._id_94D3 = 1;
                self notify( "hold_succeeded" );
                _id_9D8B( self._id_77A8 );
                var_11 = 1;

                if ( self._id_77A8._id_6AF3 )
                    break;
            }
        }
        else if ( var_23 )
        {
            self._id_77A8._id_94D3 = 1;
            var_11 = 1;
            break;
        }

        waitframe();
    }

    _func_0B4();
    return var_11;
}

_id_5596( var_0 )
{
    var_1 = 0;

    if ( var_0 )
        var_1 = level.player common_scripts\utility::_id_5818() && level.player _meth_8341();

    return var_1;
}

_id_9D8B( var_0 )
{
    if ( isdefined( var_0._id_3C8E ) )
    {
        if ( common_scripts\utility::_id_3798( var_0._id_3C8E ) && !common_scripts\utility::_id_3794( var_0._id_3C8E ) )
            common_scripts\utility::_id_379A( var_0._id_3C8E );
        else
            self notify( var_0._id_3C8E, level.player );
    }
}

_id_55A8( var_0, var_1 )
{
    if ( isdefined( var_0 ) && var_0 )
    {
        if ( self._id_77A8._id_A203 )
        {
            _id_9D8B( self._id_77A8 );
            self._id_77A8._id_A203 = 0;

            if ( self._id_77A8._id_6AF3 )
                return 1;
        }
    }
    else if ( var_1 && _id_02A6::_id_5540( self._id_77A8._id_1DDA ) )
    {
        _id_9D8B( self._id_77A8 );

        if ( self._id_77A8._id_6AF3 )
            return 1;
    }

    return 0;
}

_id_364B()
{
    if ( !_id_7395() )
        return;

    for ( var_0 = 0; var_0 < self._id_77A8._id_37A6._id_3790.size; var_0++ )
    {
        var_1 = self._id_77A8._id_37A6._id_502B[var_0];
        _func_327( &"enable_timer_player_use_elem", 1, var_1 );
    }
}

_id_2F63()
{
    if ( !_id_7395() )
        return;

    for ( var_0 = 0; var_0 < self._id_77A8._id_37A6._id_3790.size; var_0++ )
    {
        var_1 = self._id_77A8._id_37A6._id_502B[var_0];
        _func_327( &"disable_timer_player_use_elem", 1, var_1 );
    }
}

_id_7CB8()
{
    if ( !_id_7395() )
        return;

    for ( var_0 = 0; var_0 < self._id_77A8._id_37A6._id_3790.size; var_0++ )
    {
        var_1 = self._id_77A8._id_37A6._id_3790[var_0];
        var_2 = self._id_77A8._id_37A6._id_502B[var_0];
        _func_327( &"remove_timer_player_use_elem", 1, var_2 );

        if ( isdefined( var_1 ) )
            var_1 delete();
    }

    _id_7393( self._id_77A8._id_59E1 );
    self._id_77A8 = undefined;
    self notify( "button_removed" );
}

_id_7CAD()
{
    thread _id_7CAE();
}

_id_7CAE()
{
    if ( !_id_7395() )
        return;

    var_0 = self._id_77A8._id_59E1;
    var_1 = self._id_77A8;
    _id_7393( var_1._id_59E1 );

    if ( var_1._id_94D3 )
    {
        _id_9D8B( var_1 );
        waitframe();
    }

    if ( isdefined( self ) )
        self notify( "button_removed" );

    for ( var_2 = 0; var_2 < var_1._id_37A6._id_3790.size; var_2++ )
    {
        var_3 = var_1._id_37A6._id_3790[var_2];
        var_4 = var_1._id_37A6._id_502B[var_2];
        _func_327( &"remove_player_use_elem", 2, var_4, var_1._id_94D3 );

        if ( var_1._id_94D3 )
        {
            var_5 = 1;
            setdvar( "ui_player_use_elem_sucess", 1 );

            while ( var_5 )
            {
                waitframe();
                var_6 = getdvarint( "ui_player_use_elem_sucess" );
                var_5 = var_6 != 0;
            }
        }

        if ( isdefined( var_3 ) )
            var_3 delete();
    }

    _func_0B4();

    if ( isdefined( self ) && self._id_77A8._id_59E1 == var_0 )
        self._id_77A8 = undefined;
}

_id_7391( var_0 )
{
    if ( !isdefined( level.player._id_7394 ) )
    {
        level.player._id_7394 = [];
        level.player._id_7390 = 0;
    }

    if ( !isdefined( level.player._id_7394[var_0] ) )
    {
        level.player._id_7394[var_0] = spawnstruct();
        level.player._id_7394[var_0]._id_00D4 = level.player._id_7390 + 1;
        level.player._id_7394[var_0]._id_59E1 = var_0;
        level.player._id_7390++;
    }

    return level.player._id_7394[var_0];
}

_id_7393( var_0 )
{
    if ( isdefined( level.player._id_7394 ) && isdefined( level.player._id_7394[var_0] ) )
        level.player._id_7394[var_0] = undefined;
}

_id_7395()
{
    if ( !isdefined( level.player._id_7394 ) )
        return 0;

    if ( !isdefined( self._id_77A8 ) )
        return 0;

    if ( !isdefined( level.player._id_7394[self._id_77A8._id_59E1] ) )
        return 0;

    return 1;
}
