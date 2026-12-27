// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    animscripts\shg_asm\asm_interface::_id_1078();

    if ( !isdefined( self._id_0088 ) )
        return;

    if ( self._id_0794._id_7587 == "prone" )
        return;

    if ( !animscripts\shg_asm\blackboard::_id_1772( "reactions_enabled" ) )
        return;

    var_0 = animscripts\shg_asm\asm_interface::_id_104B();
    var_1 = var_0 + "_reaction";
    var_2 = vectortoangles( self._id_0088.origin - self.origin );

    if ( !animscripts\shg_asm\asm_interface::_id_1057( var_1, self.origin, var_2 ) )
    {
        var_0 = _id_417A( var_0 );
        var_1 = var_0 + "_reaction";

        if ( !animscripts\shg_asm\asm_interface::_id_1057( var_1 ) )
            return;
    }

    var_3 = gettime() + _func_0A5( 1500, 3000 );
    animscripts\shg_asm\blackboard::_id_177C( "next_reaction_time", var_3 );

    if ( animscripts\shg_asm\asm_interface::_id_104B() != var_1 )
    {
        animscripts\shg_asm\asm_interface::_id_103D( var_1, [ ::_id_6A93 ] );
        animscripts\shg_asm\asm_interface::_id_106A( var_1 );
        animscripts\shg_asm\asm_interface::_id_1080( var_1 );
    }
}

_id_417A( var_0 )
{
    switch ( var_0 )
    {
        case "corner_stand_right":
        case "corner_stand_left":
            return "cover_stand";
        case "corner_crouch_right":
        case "corner_crouch_left":
            return "cover_crouch";
    }

    var_1 = animscripts\shg_asm\soldier\common\shared::_id_4142();
    return var_1;
}

_id_6A93()
{
    self _meth_818D( "gravity" );
    self _meth_818E( "face enemy" );
}

_id_0085()
{
    animscripts\shg_asm\asm_interface::_id_103B();
}
