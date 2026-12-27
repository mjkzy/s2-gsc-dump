// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    var_0 = "exposed_pain";

    if ( self._id_0794._id_64B0 != "stop" )
        var_0 = "run_forward_pain";

    var_1 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_1 != var_0 )
    {
        _id_6A91();
        animscripts\shg_asm\asm_interface::_id_1043( var_0 );
        animscripts\shg_asm\asm_interface::_id_1080( var_0 );
    }
}

_id_6A91()
{
    self _meth_818D( "gravity" );
    self _meth_818E( "face current" );
}

_id_0085()
{
    animscripts\shg_asm\asm_interface::_id_103B();
}
