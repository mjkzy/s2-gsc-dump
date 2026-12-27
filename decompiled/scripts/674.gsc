// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    common_scripts\utility::flag_init( "coop_game" );

    if ( !_id_0321::_id_554E() )
        return;

    common_scripts\utility::flag_set( "coop_game" );
    common_scripts\utility::flag_init( "coop_show_constant_icon" );
    setdvarifuninitialized( "coop_show_constant_icon", 1 );

    if ( getdvarint( "coop_show_constant_icon" ) == 1 )
        common_scripts\utility::flag_set( "coop_show_constant_icon" );

    _func_13F( "hint_health" );
    _func_13F( "coop_player_location" );
    _func_13F( "coop_player_location_fire" );
    level._id_2654 = 7;
    level._id_2653 = 0.375;
    level._id_265D = 20;

    foreach ( var_1 in level.players )
    {
        var_1._id_24F7 = var_1 _meth_820E( "colorBlind" );
        var_1 thread _id_52E0( var_1._id_24F7 );
        var_1 thread _id_3EB4();
    }
}

_id_52E0( var_0 )
{
    if ( var_0 )
    {
        var_1 = ( 0.35, 1, 1 );
        var_2 = ( 1, 0.65, 0.2 );
        var_3 = ( 1, 1, 1 );
        self._id_2659 = var_1;
        self._id_2657 = var_2;
        self._id_265A = var_1;
        self._id_2656 = var_3;
        self._id_2658 = var_2;
        self._id_2655 = var_3;
    }
    else
    {
        var_4 = ( 0.635, 0.929, 0.604 );
        var_5 = ( 1, 1, 0.2 );
        var_2 = ( 1, 0.65, 0.2 );
        var_6 = ( 1, 0.2, 0.2 );
        var_3 = ( 1, 1, 1 );
        self._id_2659 = var_4;
        self._id_2657 = var_5;
        self._id_265A = var_4;
        self._id_2656 = var_2;
        self._id_2658 = var_6;
        self._id_2655 = var_3;
    }
}

_id_7AC9( var_0, var_1, var_2 )
{
    if ( isdefined( self._id_671F ) )
        return;

    if ( !isdefined( self._id_3EDE ) || self._id_3EDE._id_603C != var_1 )
        _id_279C( var_1 );

    self._id_3EDE.color = var_0;

    if ( isdefined( var_2 ) && var_2 )
        self._id_3EDE _meth_80CC();
}

_id_279C( var_0 )
{
    if ( isdefined( self._id_3EDE ) )
        self._id_3EDE destroy();

    self._id_3EDE = _func_19B( self );
    self._id_3EDE setshader( var_0, 1, 1 );
    self._id_3EDE _meth_80CB( 1, 1, 0 );
    self._id_3EDE _meth_807D();
    self._id_3EDE _meth_80C0( _id_0321::_id_426B( self ) );
    self._id_3EDE._id_603C = var_0;
    self._id_3EDE.hidewheninmenu = 1;

    if ( common_scripts\utility::_id_3C77( "coop_show_constant_icon" ) )
        self._id_3EDE.alpha = 1.0;
    else
        self._id_3EDE.alpha = 0.0;
}

_id_3EB2()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "weapon_fired" );
        var_0 = _id_0321::_id_426B( self );
        var_0 thread _id_3EB3( var_0._id_265A, "coop_player_location_fire", 1 );
    }
}

_id_3EB1()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "damage" );
        var_0 = _id_0321::_id_426B( self );
        var_0 thread _id_3EB3( var_0._id_2656, "coop_player_location", 1 );
    }
}

_id_3EB3( var_0, var_1, var_2 )
{
    if ( isdefined( self._id_671F ) )
        return;

    self endon( "death" );
    self notify( "flash_color_thread" );
    self endon( "flash_color_thread" );
    var_3 = _id_0321::_id_426B( self );

    if ( _id_0321::_id_55DE( var_3 ) )
        return;

    _id_7AC9( var_0, var_1, var_2 );
    wait 0.5;
    var_1 = _id_3ED5();
    var_4 = _id_3EDB();
    _id_7AC9( self._id_2659, var_1, var_4 );
}

_id_3EB4()
{
    level endon( "special_op_terminated" );
    _id_3EDA();
    thread _id_3EB2();
    thread _id_3EB1();
    thread _id_62F6();
    thread _id_3EB0();

    if ( isdefined( self._id_671F ) )
        return;

    self._id_3EDE.alpha = 0.0;

    for (;;)
    {
        common_scripts\utility::_id_3C9F( "coop_show_constant_icon" );
        self._id_3EDE.alpha = 1.0;
        common_scripts\utility::flag_waitopen( "coop_show_constant_icon" );
        self._id_3EDE.alpha = 0.0;
    }
}

_id_3EB0()
{
    level waittill( "special_op_terminated" );

    foreach ( var_1 in level.players )
        var_1 _id_7281();
}

_id_7281()
{
    if ( isdefined( self._id_3EDE ) )
        self._id_3EDE destroy();
}

_id_3ED9()
{
    common_scripts\utility::_id_3C7B( "coop_show_constant_icon" );
}

_id_3EDC()
{
    common_scripts\utility::flag_set( "coop_show_constant_icon" );
}

_id_3ED6()
{
    self._id_671F = 1;
    _id_7281();
}

_id_3ED8()
{
    self._id_671F = undefined;

    if ( !isdefined( self._id_3EDE ) )
        _id_3EDA();
}

_id_3EDA()
{
    if ( !common_scripts\utility::_id_3C77( "coop_game" ) )
        return;

    self._id_265B = "ICON_STATE_NORMAL";
    var_0 = _id_3ED5();
    var_1 = _id_3EDB();
    _id_7AC9( self._id_2659, var_0, var_1 );
}

_id_3ED7()
{
    if ( !common_scripts\utility::_id_3C77( "coop_game" ) )
        return;

    self._id_265B = "ICON_STATE_DOWNED";
    var_0 = _id_3ED5();
    var_1 = _id_3EDB();
    _id_7AC9( self._id_2657, var_0, var_1 );
}

_id_3EDD( var_0 )
{
    if ( !common_scripts\utility::_id_3C77( "coop_game" ) )
        return;

    var_1 = _id_3ED5();
    var_2 = _id_3EDB();
    _id_7AC9( var_0, var_1, var_2 );
}

_id_3ED5()
{
    var_0 = "coop_player_location";

    switch ( self._id_265B )
    {
        case "ICON_STATE_NORMAL":
            var_0 = "coop_player_location";
            break;
        case "ICON_STATE_DOWNED":
            var_0 = "hint_health";
            break;
        default:
            break;
    }

    return var_0;
}

_id_3EDB()
{
    var_0 = 0;

    switch ( self._id_265B )
    {
        case "ICON_STATE_NORMAL":
            var_0 = 1;
            break;
        case "ICON_STATE_DOWNED":
            var_0 = 0;
            break;
        default:
            break;
    }

    return var_0;
}

_id_62F6()
{
    for (;;)
    {
        if ( self _meth_820E( "colorBlind" ) != self._id_24F7 )
        {
            self._id_24F7 = self _meth_820E( "colorBlind" );
            _id_52E0( self._id_24F7 );

            switch ( self._id_265B )
            {
                case "ICON_STATE_NORMAL":
                    _id_3EDA();
                    break;
                case "ICON_STATE_DOWNED":
                    _id_3ED7();
                    break;
            }
        }

        waitframe();
    }
}
