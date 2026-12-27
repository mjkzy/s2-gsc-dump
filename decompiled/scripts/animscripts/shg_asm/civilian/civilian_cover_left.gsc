// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    animscripts\shg_asm\asm_interface::_id_1078();
    var_0 = "exposed";

    if ( animscripts\shg_asm\asm_interface::_id_104B() != var_0 )
    {
        animscripts\shg_asm\asm_interface::_id_106A( var_0 );
        animscripts\shg_asm\asm_interface::_id_107D( var_0 );
    }

    self waittill( "killanimscript" );
}
