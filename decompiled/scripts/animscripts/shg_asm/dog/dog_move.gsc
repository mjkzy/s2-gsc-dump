// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    animscripts\shg_asm\asm_interface::_id_1078();
    animscripts\shg_asm\common\move_common::_id_5195();
    waitframe();
    var_0 = 0;

    if ( animscripts\shg_asm\common\move_common::_id_8B6C() )
        var_0 = animscripts\shg_asm\common\move_common::_id_30B0( 1 );

    var_1 = animscripts\shg_asm\soldier\common\shared::_id_4233( 0 );
    var_2 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_2 != var_1 )
    {
        animscripts\shg_asm\common\move_common::_id_77BB( var_1 );
        animscripts\shg_asm\asm_interface::_id_107D( var_1 );
    }
    else
    {
        animscripts\shg_asm\common\move_common::_id_6AAF( var_1 );
        animscripts\shg_asm\asm_interface::_id_103F( var_1, [ animscripts\shg_asm\common\move_common::_id_6A9C, var_1 ] );
    }

    childthread _id_0FCA();
    childthread animscripts\shg_asm\common\move_common::_id_64B2();
    childthread animscripts\shg_asm\common\move_common::_id_9E9A();
    childthread _id_31A9();
}

_id_31A9()
{
    var_0 = 0.2;

    for (;;)
    {
        waitframe();

        if ( !isalive( self ) || _func_279( self ) )
            return;

        var_1 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( _id_319C( var_1 ) && _id_31A0( var_0 ) )
            continue;

        _id_23BF( var_0 );
    }
}

_id_23BF( var_0 )
{
    foreach ( var_2 in anim._id_0EDA[self._id_0F48]._id_0E1D )
        self _meth_813D( var_2, var_0 );

    return 0;
}

_id_319C( var_0 )
{
    if ( self._id_015D != "dog_move" )
        return 0;

    if ( issubstr( var_0, "start" ) )
        return 0;

    if ( animscripts\shg_asm\asm_interface::_id_105C( var_0 ) )
        return 0;

    return 1;
}

_id_84F3( var_0 )
{
    var_1 = [ "run_forward_lean_4", "run_forward_lean_6" ];

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        var_3 = animscripts\shg_asm\asm_interface::_id_1046( var_1[var_2] );
        self _meth_8147( var_3, 1, var_0, 1 );
    }
}

_id_31A0( var_0 )
{
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();
    var_2 = animscripts\shg_asm\asm_interface::_id_104C();
    var_3 = animscripts\shg_asm\asm_interface::_id_104F();
    var_4 = vectortoangles( self._id_00F1 );
    var_5 = _func_0DD( self.angles[1] - var_4[1] );
    _id_84F3( var_0 );
    _id_8572( anim._id_0EDA[self._id_0F48]._id_0E1D, var_0, var_5 );
    return 1;
}

_id_8572( var_0, var_1, var_2 )
{
    var_3 = var_0[0];
    var_4 = var_0[1];
    var_5 = 0;
    var_6 = 0;

    if ( !isdefined( var_1 ) )
        var_1 = 0.1;

    if ( var_2 > 0 )
        var_6 = var_2 / 5.0;
    else if ( var_2 < 0 )
        var_5 = -1.0 * var_2 / 5.0;

    var_5 = clamp( var_5, 0, 1 );
    var_6 = clamp( var_6, 0, 1 );
    var_7 = [ var_5, var_6 ];

    for ( var_8 = 0; var_8 < var_0.size; var_8++ )
        self _meth_8147( var_0[var_8], var_7[var_8], var_1, 1.0 );
}

_id_0FCA()
{
    var_0 = 1;
    var_1 = 200;
    var_2 = 0.1;
    var_3 = undefined;
    var_4 = 1;

    for (;;)
    {
        if ( !var_4 )
            wait( var_2 );
        else
            var_4 = 0;

        var_5 = animscripts\shg_asm\soldier\common\shared::_id_4284();

        if ( var_5 == 0 || var_5 > var_1 )
            continue;

        var_6 = self _meth_8577();

        if ( var_5 - var_6 > 4 )
            continue;

        if ( isdefined( self._id_0088 ) && distancesquared( self._id_0088.origin, _func_2E1( self._id_0088.origin, self ) ) < 64.0 )
            continue;

        var_2 = 0.1;
        var_7 = "exposed_stop_";
        var_8 = _id_0321::_id_41AF();
        var_9 = var_8.angles;

        if ( isdefined( self._id_0088 ) && _func_211( self._id_0088.origin, var_8.origin ) > 25 )
            var_9 = vectortoangles( self._id_0088.origin - var_8.origin );

        [var_11, var_12] = animscripts\shg_asm\soldier\common\shared::_id_2201( var_7, var_8.origin, var_9 );
        var_13 = animscripts\shg_asm\asm_interface::_id_1046( var_11 );
        var_14 = _func_083( var_13 );
        var_15 = _func_0E4( var_14 );

        if ( var_5 > var_15 )
            continue;

        break;
    }

    self _meth_81E4( self.origin, self.angles[1], 0 );
}

_id_0085()
{
    if ( isdefined( self._id_76EA ) )
    {
        self._id_01B8 = self._id_76EA;
        self._id_76EA = undefined;
    }

    animscripts\shg_asm\asm_interface::_id_103B();
}
