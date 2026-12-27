// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    animscripts\shg_asm\asm_interface::_id_1078();
    var_0 = animscripts\shg_asm\soldier\common\shared::_id_55F1();

    if ( var_0 )
    {
        var_1 = "exposed";

        if ( animscripts\shg_asm\asm_interface::_id_104B() != var_1 )
        {
            animscripts\shg_asm\asm_interface::_id_106A( var_1 );
            animscripts\shg_asm\asm_interface::_id_107D( var_1 );
            _id_6A97();
        }
    }
    else
    {
        _id_6A97();

        for (;;)
        {
            if ( isdefined( self._id_0088 ) )
                var_1 = "bark";
            else
                var_1 = "exposed";

            if ( animscripts\shg_asm\asm_interface::_id_104B() != var_1 )
            {
                animscripts\shg_asm\asm_interface::_id_106A( var_1 );
                animscripts\shg_asm\asm_interface::_id_107A( "end" );
                continue;
            }

            waitframe();
        }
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
