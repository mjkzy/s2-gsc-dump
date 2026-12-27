// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    if ( self._id_0794._id_6718 == 1 )
        return;

    self endon( "killanimscript" );
    var_0 = "common_death";
    animscripts\shg_asm\asm_interface::_id_1043( var_0 );
    animscripts\shg_asm\asm_interface::_id_107D( var_0 );
    childthread _id_30A5();
    self _meth_818D( "gravity" );
    self _meth_818E( "face angle", self.angles[1] );
    self _meth_81D3();
    animscripts\shg_asm\asm_interface::_id_1080( var_0 );
    self _meth_8028();
}

_id_30A5()
{
    for (;;)
    {
        self waittill( "anim_notetrack", var_0 );
        _id_49D3( var_0 );
    }
}

_id_49D3( var_0 )
{
    if ( issubstr( var_0, "ps_" ) )
    {
        var_1 = getsubstr( var_0, 3 );

        if ( isdefined( var_1 ) && !self._id_0076 )
            _id_0363::_id_8D74( "aud_s2_dog_death" );
    }
}

_id_0085()
{
    animscripts\shg_asm\asm_interface::_id_103B();
}
