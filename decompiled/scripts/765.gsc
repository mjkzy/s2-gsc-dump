// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level._id_9128 = "radius";
    level._id_9123 = [];
    level._id_293F = [];
    level._id_9129 = 1500.0;
}

_id_7F74()
{
    level.player endon( "death" );

    for (;;)
    {
        level.player waittill( "debug_activate_spotting" );
        var_0 = _id_02DC::_id_443D( _id_02DC::_id_4224() )[0];

        if ( isdefined( var_0 ) )
        {
            var_1 = var_0 _meth_81EF();
            thread _id_927E( var_0.origin );
        }
    }
}

_id_912B( var_0 )
{
    _id_23CD();
    level._id_9123 = var_0;
    level._id_9128 = "array";
}

_id_912C()
{
    level._id_9128 = "radius";
}

_id_927E( var_0 )
{
    level._id_6FDC _id_0321::_id_2F51();

    if ( !isdefined( level._id_7AFF ) )
        level._id_7AFF = 0;

    if ( !isdefined( level._id_7AFE ) )
        level._id_7AFE = gettime();

    level._id_7AFF++;
    var_1 = level.player _meth_820E( "ach_iSeeMovement" );

    if ( var_1 < 25 )
    {
        level.player _meth_820F( "ach_iSeeMovement", var_1 + 1 );

        if ( var_1 + 1 >= 25 )
            _id_0321::_id_476F( "MOVEMENT" );
    }

    _func_0F6( self.origin, "script_morale_spotting_used: spotting_used %d, spotting_time_available %d", level._id_7AFF, int( ( gettime() - level._id_7AFE ) / 1000 ) );

    if ( !isdefined( level._id_6FDC _meth_85E3() ) )
        _id_70CF( level._id_6FDC );

    if ( level._id_9128 == "radius" )
        _id_9281( var_0 );
    else if ( level._id_9128 == "array" )
        _id_9280();
    else
    {

    }

    level._id_6FDC _id_0321::_id_3636();
}

_id_0F4D( var_0 )
{
    if ( level._id_9128 == "array" && level._id_9123.size != 0 )
        return 1;

    var_1 = _func_0CB( "axis" );
    var_2 = common_scripts\utility::_id_40B0( var_0, var_1, undefined, 8, level._id_9129 );

    if ( var_2.size != 0 )
        return 1;

    return 0;
}

_id_9281( var_0 )
{
    thread _id_A0CC();
    level.player _meth_8692();

    if ( self _meth_82AA( "specialty_moraleveteran", 1 ) )
        wait 80.0;
    else
        wait 40.0;

    level.player notify( "spotting_complete" );
    level.player _meth_8693();
    var_1 = _id_0321::_id_0F9E( level._id_293F );

    foreach ( var_3 in var_1 )
        var_3 _meth_83FF();
}

_id_9280()
{
    level._id_9123 = _id_0321::_id_0F9E( level._id_9123 );

    foreach ( var_1 in level._id_9123 )
        var_1 _meth_83FE( 0, 1 );

    level.player _meth_8692();
    level._id_293F = common_scripts\utility::_id_0F73( level._id_293F, level._id_9123 );
    thread _id_9124();
}

_id_9124()
{
    for (;;)
    {
        if ( level._id_9123.size == 0 )
        {
            level.player _meth_8693();
            level.player notify( "spotting_complete" );
            _id_912C();
            break;
        }

        level._id_9123 = _id_0321::_id_0F9E( level._id_9123 );
        waitframe();
    }
}

_id_23CD()
{
    if ( level._id_293F.size > 0 )
    {
        level._id_293F = _id_0321::_id_0F9E( level._id_293F );

        foreach ( var_1 in level._id_293F )
            var_1 _meth_83FF();
    }

    level._id_293F = [];
}

_id_A0CC()
{
    level.player endon( "spotting_complete" );

    for (;;)
    {
        var_0 = _func_0CB( "axis" );
        var_1 = [];
        var_1 = var_0;

        foreach ( var_3 in var_1 )
            var_3 _meth_83FE( 0, 1 );

        level._id_293F = common_scripts\utility::_id_0F73( level._id_293F, var_1 );
        wait 0.5;
    }
}

_id_70CF( var_0 )
{
    if ( !var_0 _meth_8196() )
    {
        var_0 _meth_8195( ::_id_927F, ::_id_36A7, "spotting" );
        var_0 waittill( "spotting_start" );
        return 1;
    }
    else
        return 0;
}

_id_927F()
{
    var_0 = self._id_00CE;
    self._id_00CE = 1;
    animscripts\shg_asm\asm_interface::_id_106F( 1.2 );
    animscripts\shg_asm\asm_interface::_id_1078();
    animscripts\shg_asm\soldier\common\shared::_id_7B42( 0 );
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();
    var_1 = animscripts\shg_asm\asm_interface::_id_1077( var_1 );

    if ( animscripts\shg_asm\soldier\common\shared::_id_5555( var_1 ) )
    {
        if ( issubstr( var_1, "corner" ) )
            var_2 = var_1 + "_lean_spotting";
        else
            var_2 = var_1 + "_aim_spotting";
    }
    else if ( self._id_0794._id_7587 == "stand" )
        var_2 = "exposed_spotting";
    else
        var_2 = "exposed_crouch_spotting";

    self _meth_818D( "gravity", 0 );
    self _meth_818E( "face angle", self.angles[1] );
    self._id_00E0 = 1;
    animscripts\shg_asm\asm_interface::_id_106A( var_2 );
    animscripts\shg_asm\asm_interface::_id_107D( var_2 );
    animscripts\shg_asm\asm_interface::_id_106E();
    self notify( "spotting_start" );
    thread _id_02DC::_id_71AF();
    animscripts\shg_asm\asm_interface::_id_1080( var_2 );
    self notify( "spotting_complete" );
    self._id_50A5 = var_0;
    wait( _func_0A5( 1, 3 ) );
    var_3 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_3 != var_1 )
    {
        animscripts\shg_asm\asm_interface::_id_106A( var_1 );
        animscripts\shg_asm\asm_interface::_id_107D( var_1 );
    }
}

_id_36A7()
{
    animscripts\shg_asm\asm_interface::_id_103B();
    animscripts\shg_asm\asm_interface::_id_106E();
    self._id_00E0 = 0;
}
