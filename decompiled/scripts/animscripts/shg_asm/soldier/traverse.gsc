// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5535( var_0 )
{
    switch ( var_0 )
    {
        case "crawl":
            return 1;
    }

    return 0;
}

main()
{
    self endon( "killanimscript" );
    thread _id_1E5C();
    var_0 = anim._id_9D05[self._id_0F48][self._id_015D];
    self._id_00DA = 1;

    switch ( self._id_015D )
    {
        case "s2_ladder_up":
            _id_30FC( var_0 );
            return;
        case "ladder_up":
            _id_30FC( var_0 );
            return;
        case "ladder_down":
            _id_30FC( var_0 );
            return;
        case "crawl":
            _id_276F();
            return;
        case "step_up_12":
            _id_939B();
            return;
    }

    if ( isdefined( var_0 ) )
        _id_30F7( var_0 );
    else
    {
        var_1 = self _meth_8199();
        self _meth_81C2( var_1.origin, var_1.angles, 500 );
    }
}

_id_1E5C()
{
    self waittill( "killanimscript" );

    if ( _func_279( self ) )
        return;

    if ( self._id_015D == "death" )
        return;

    _id_0085();
}

_id_939B()
{
    var_0 = self _meth_8198();
    var_1 = self _meth_8199();
    self _meth_818D( "none", 0 );
    self _meth_818E( "face angle", var_0.angles[1] );
    var_2 = 6;

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        var_4 = var_3 / var_2;
        var_5 = _func_10A( var_0.origin, var_1.origin, var_4 );
        self _meth_81C2( var_5, self.angles, 15 );
        waitframe();
    }

    self _meth_818D( "gravity", 0 );
}

_id_276F()
{
    var_0 = 15;
    var_1 = [];
    var_2 = self _meth_8198();
    var_3 = self _meth_8199();
    self _meth_818D( "noclip", 0 );
    self _meth_818E( "face point", var_3.origin );

    if ( self._id_0794._id_64B0 != "stop" )
    {
        var_4 = "exposed_idle";
        animscripts\shg_asm\asm_interface::_id_1043( var_4 );
        animscripts\shg_asm\asm_interface::_id_107D( var_4 );
    }

    var_4 = "prone_forward";
    animscripts\shg_asm\asm_interface::_id_106A( var_4 );
    animscripts\shg_asm\asm_interface::_id_107D( var_4 );
    self _meth_818E( "face point", var_3.origin );

    while ( _func_211( self.origin, var_3.origin ) > var_0 * var_0 )
    {
        if ( _func_279( self ) )
            return;

        waitframe();
    }

    self _meth_81C2( var_3.origin, self.angles, 15 );
    self _meth_818D( "gravity", 0 );
    var_5 = "exposed_crouch";
    animscripts\shg_asm\asm_interface::_id_106A( var_5 );
    animscripts\shg_asm\asm_interface::_id_107D( var_5 );
}

_id_30F6( var_0, var_1 )
{
    wait( var_0 );
    self notify( var_1 );
}

_id_30F5( var_0 )
{
    var_1 = self _meth_83F3();
    var_2 = 100;
    var_3 = self _meth_8199();

    if ( !isdefined( var_3 ) )
        return;

    var_4 = self _meth_857F();
    var_5 = var_3.angles;

    if ( !isdefined( var_4 ) )
        return;

    var_6 = _func_067( var_0, "traverse_jump_end" );

    if ( var_6.size == 0 )
        return;

    var_6 = var_6[0];
    var_7 = self _meth_814A( var_0 );
    var_8 = _func_083( var_0, var_7, var_6 );
    var_9 = _func_212( var_0, var_7, var_6 );
    var_10 = _func_083( var_0, var_6, 1 );
    var_11 = _func_111( var_4, var_5, var_10, var_5, ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_12 = common_scripts\utility::_id_8FFC();
    var_12.origin = var_4;
    var_12.angles = var_5;
    var_10 = var_12 _meth_81AB( -1 * var_10 );
    var_13 = _func_2DC( var_4, var_10, self, 1 );
    var_4 = var_13["position"];
    var_12 delete();
    var_14 = self _meth_8137( var_4, 1 );

    if ( isdefined( var_14 ) )
        var_4 = var_14;

    var_15 = _func_111( self.origin, self.angles, ( 0, 0, 0 ), ( 0, 0, 0 ), var_8, var_9 );
    var_16 = var_15["origin"];
    var_17 = _func_065( var_0 );
    var_18 = ( var_6 - var_7 ) * var_17;
    var_19 = var_4 - self.origin;
    var_20 = var_16 - self.origin;
    var_21 = self.origin;
    var_21 = self.origin;

    if ( isdefined( var_1 ) )
        var_21 = var_1 _id_0321::_id_AA8C( var_21 );

    var_22 = var_18 * _func_0D9( length( var_19 ) / length( var_20 ) );
    var_23 = var_18 / var_22;
    self _meth_83CC( var_0, var_23 );
    self _meth_818D( "none", 0 );
    var_24 = 0.05;

    for ( var_25 = var_24; var_25 <= var_22 + var_24; var_25 = var_25 + var_24 )
    {
        var_26 = _func_0AF( var_25 / var_22, 1 );
        var_27 = var_26 * var_19;
        var_28 = var_26 * var_20;
        var_29 = var_21;

        if ( isdefined( var_1 ) )
            var_29 = var_1 _meth_81AB( var_21 );

        var_30 = var_29 + _func_10A( var_28, var_27, var_26 );
        self _meth_81C2( var_30, var_5, 24 );
        wait( var_24 );
    }

    self _meth_818D( "gravity", 0 );
    self _meth_83CC( var_0, 1 );
}

_id_30F4( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
    {
        self endon( "end_do_traversal_notetracks" );
        childthread _id_30F6( var_1, "end_do_traversal_notetracks" );
    }

    for (;;)
    {
        self waittill( "anim_notetrack", var_2 );

        if ( var_2 == "traverse_jump_start" )
        {
            childthread _id_30F5( var_0 );
            continue;
        }
        else if ( var_2 == "traverse_unblock" )
        {
            self._id_00DA = 0;
            continue;
        }

        if ( !isdefined( var_1 ) )
        {
            if ( var_2 == "end" || var_2 == "finish" )
                break;
        }
    }

    if ( isdefined( var_1 ) )
        self notify( "end_do_traversal_notetracks" );
}

_id_30F7( var_0 )
{
    self._id_0794._id_64B0 = "traverse";
    var_1 = 1;
    var_2 = anim._id_0EDA[self._id_0F48]._id_7EDE;
    var_3 = self._id_0016;
    self._id_0016 = 1;
    var_4 = self _meth_8198();
    var_5 = var_0["traversal_anims"];
    var_6 = var_0["traversal_exit_anims"];

    if ( !isdefined( var_5 ) || var_5.size == 0 )
        return;

    var_7 = var_5[0];

    if ( var_5.size > 1 )
        var_7 = var_5[randomint( var_5.size )];

    self _meth_818D( "noclip", 0 );
    self _meth_818E( "face angle", var_4.angles[1] );
    self _meth_813D( var_2, 0.2 );
    self _meth_810B( "anim_notetrack", var_7, 1, 0.2, var_1 );
    _id_30F4( var_7 );
    self _meth_818D( "gravity", 0 );

    if ( isdefined( var_6 ) && var_6.size > 0 )
        _id_30F3( var_6, var_2, var_1 );

    self._id_0016 = var_3;
}

_id_9C5C( var_0, var_1, var_2 )
{
    var_3 = length( var_0 );
    var_4 = vectortoangles( var_0 );
    var_5 = _func_110( var_2, var_4 );
    var_6 = anglestoforward( var_5 );
    return var_1 + var_6 * var_3;
}

_id_30FC( var_0 )
{
    self endon( "killanimscript" );
    var_1 = var_0["traversal_anims"];
    var_2 = var_0["traversal_exit_anims"];

    if ( !isdefined( var_1 ) || var_1.size != 3 )
        return;

    var_3 = var_1[0];
    var_4 = var_1[1];
    var_5 = var_1[2];

    if ( _func_031( var_3 ) && var_3 == "undefined" )
        var_3 = undefined;

    if ( _func_031( var_5 ) && var_5 == "undefined" )
        var_5 = undefined;

    var_6 = 1;
    var_7 = self _meth_8198();
    var_8 = self.origin;

    if ( isdefined( var_3 ) )
    {
        var_9 = _func_083( var_3, 0, 1 );
        var_8 = _id_9C5C( var_9, var_7.origin, var_7.angles );
    }

    var_10 = self _meth_8199();
    var_11 = var_10.origin;

    if ( isdefined( var_5 ) )
    {
        var_12 = _func_083( var_5, 0, 1 );
        var_11 = _id_9C5C( var_12 * -1, var_10.origin, var_10.angles );
        var_11 = var_11 + ( 0, 0, 1 );
    }

    var_13 = _func_083( var_4, 0, 1 );
    var_14 = length( var_13 ) * var_6 / _func_065( var_4 );
    var_15 = length( var_11 - var_8 ) / var_14;

    if ( var_15 <= 0 )
        return;

    self _meth_818D( "noclip", 0 );
    var_16 = anim._id_0EDA[self._id_0F48]._id_7EDE;
    self _meth_818E( "face angle", var_7.angles[1] );

    if ( isdefined( var_3 ) )
    {
        self _meth_810A( "anim_notetrack", var_3, var_16, 1, 0.2, var_6 );
        _id_30F4( var_3 );
    }

    self _meth_810A( "anim_notetrack", var_4, var_16, 1, 0.2, var_6 );
    _id_30F4( var_4, var_15 );

    if ( isdefined( var_5 ) )
    {
        self _meth_810A( "anim_notetrack", var_5, var_16, 1, 0.2, var_6 );
        _id_30F4( var_5 );
    }

    self _meth_818D( "gravity", 0 );

    if ( isdefined( var_2 ) && var_2.size > 0 )
        _id_30F3( var_2, var_16, var_6 );
}

_id_30F3( var_0, var_1, var_2 )
{
    self._id_0794._id_64B0 = "run";
    self._id_0794._id_7587 = "stand";
    var_3 = 100;
    var_4 = self _meth_8577();

    if ( var_4 < var_3 )
        return 0;

    var_5 = "forward";
    var_6 = self _meth_857D( var_3 );
    var_7 = vectortoangles( var_6 - self.origin );
    var_8 = _func_0DD( var_7[1] - self.angles[1] );

    if ( var_8 > 45 )
        var_5 = "right";
    else if ( var_8 < -45 )
        var_5 = "left";

    self _meth_818D( "zonly_physics", 0 );
    self _meth_818E( "face angle", self.angles[1] );
    var_9 = _id_4390( var_0, var_5 );
    self _meth_813D( var_1, 0.2 );
    self _meth_810B( "anim_notetrack", var_9, 1, 0, var_2 );
    _id_A764();
}

_id_4390( var_0, var_1 )
{
    switch ( var_1 )
    {
        case "left":
            return var_0[0];
        case "right":
            return var_0[1];
        case "forward":
            return var_0[2];
    }
}

_id_0085()
{
    self._id_00DA = 0;
    self notify( "traverse_finish" );
    animscripts\shg_asm\asm_interface::_id_103B();
}

_id_A764()
{
    for (;;)
    {
        self waittill( "anim_notetrack", var_0 );

        if ( var_0 == "end" )
            break;

        if ( var_0 == "finish" )
            break;
    }
}
