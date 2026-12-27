// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    var_0 = undefined;
    var_1 = "exposed";

    if ( animscripts\shg_asm\soldier\common\shared::_id_55F1() )
    {
        if ( isdefined( self._id_5B48 ) )
            var_0 = self._id_5B48;
        else if ( isdefined( self._id_5B49 ) )
            var_0 = self._id_010D;
    }

    var_2 = var_0.origin - self.origin;
    var_3 = animscripts\shg_asm\soldier\common\shared::_id_40B4( var_0 );
    [var_5, var_6] = animscripts\shg_asm\soldier\common\shared::_id_2201( var_3, var_0.origin, var_0.angles );
    animscripts\shg_asm\asm_interface::_id_103D( var_5, [ ::_id_6A86, var_2 ] );
    animscripts\shg_asm\asm_interface::_id_106A( var_5 );
    animscripts\shg_asm\asm_interface::_id_107D( var_5 );
    childthread animscripts\shg_asm\soldier\common\shared::_id_5C7F( var_5, var_1, var_0 );
    animscripts\shg_asm\asm_interface::_id_1080( var_5 );
}

_id_6A86( var_0 )
{
    self _meth_818D( "zonly_physics", 0 );
    self _meth_818E( "face direction", var_0 );
}

_id_0085()
{
    animscripts\shg_asm\asm_interface::_id_103B();
}
