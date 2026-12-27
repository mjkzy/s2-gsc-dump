// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    var_0 = undefined;
    var_0 = _id_0321::_id_41AF();
    var_1 = "exposed_stop_";
    var_2 = var_0.angles;

    if ( isdefined( self._id_0088 ) && _func_211( self._id_0088.origin, var_0.origin ) > 25 )
        var_2 = vectortoangles( self._id_0088.origin - var_0.origin );

    var_2 = ( var_2[0], var_2[1], 0 );
    [var_4, var_5] = animscripts\shg_asm\soldier\common\shared::_id_2201( var_1, var_0.origin, var_2 );
    animscripts\shg_asm\asm_interface::_id_103D( var_4, [ ::_id_6A86 ] );
    animscripts\shg_asm\asm_interface::_id_106A( var_4 );
    animscripts\shg_asm\asm_interface::_id_107D( var_4 );
    var_6 = animscripts\shg_asm\asm_interface::_id_1046( var_4 );
    childthread animscripts\shg_asm\soldier\common\shared::_id_5C7C( var_6, var_0.origin, var_2 );
    animscripts\shg_asm\asm_interface::_id_1080( var_4 );
}

_id_6A92( var_0 )
{
    self _meth_818D( "zonly_physics", 0 );
    self _meth_818E( "face direction", var_0 );
}

_id_6A86()
{
    self _meth_818D( "zonly_physics", 0 );
    self _meth_818E( "face angle", self.angles[1] );
}

_id_0085()
{
    animscripts\shg_asm\asm_interface::_id_103B();
}
