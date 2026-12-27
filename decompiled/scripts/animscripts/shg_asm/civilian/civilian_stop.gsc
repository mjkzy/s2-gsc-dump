// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    animscripts\shg_asm\asm_interface::_id_1078();

    if ( self._id_0794._id_64B0 != "stop" )
    {
        var_0 = "exposed_stop_8";
        animscripts\shg_asm\asm_interface::_id_103D( var_0, [ ::_id_6A97 ] );
        animscripts\shg_asm\asm_interface::_id_106A( var_0 );
        animscripts\shg_asm\asm_interface::_id_1080( var_0 );
    }

    self waittill( "killanimscript" );
}

_id_0085()
{
    animscripts\shg_asm\asm_interface::_id_103B();
}

_id_6A97()
{
    self _meth_818D( "zonly_physics" );
    self _meth_818E( "face angle", self.angles[1] );
}
