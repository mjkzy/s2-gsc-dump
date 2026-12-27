// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    self endon( "killanimscript" );

    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    _id_30BA();
}

_id_6AAE()
{
    self _meth_818D( "gravity" );

    if ( isdefined( self.grenade ) )
    {
        var_0 = _func_1B4( self.grenade );
        self _meth_818E( "face point", var_0 );
    }
    else if ( isdefined( self._id_0183 ) )
        self _meth_818E( "face angle", self.angles[1] );
}

_id_6A8D()
{
    self _meth_818D( "zonly_physics" );
    self _meth_818E( "face angle", self.angles[1] );
}

_id_0085()
{
    self._id_0159 = 1;
    animscripts\shg_asm\asm_interface::_id_106E();
    animscripts\shg_asm\asm_interface::_id_103B();
}

_id_30BA()
{
    self endon( "killanimscript" );
    animscripts\shg_asm\asm_interface::_id_106F( 1.2 );
    animscripts\shg_asm\asm_interface::_id_1078();
    animscripts\shg_asm\soldier\common\shared::_id_7B42( 1 );
    _id_02A8::_id_2A56( "react_grenade", self.team == "allies" );
    var_0 = animscripts\shg_asm\soldier\common\shared::_id_40F2();
    var_1 = 0;

    if ( isdefined( self._id_3DEF ) )
        var_1 = self._id_3DEF == "prone";
    else if ( isdefined( var_0 ) )
        var_1 = 0;
    else
        var_1 = randomint( 100 ) < 75;

    var_2 = "exposed_grenade_cower_crouch";
    var_3 = 0;

    if ( isdefined( self._id_0183 ) )
    {
        var_3 = 1;
        var_2 = "exposed_smoke_cower";
        var_4 = level.player _meth_820E( "ach_chainSmoker" );

        if ( var_4 < 50 )
        {
            level.player _meth_820F( "ach_chainSmoker", var_4 + 1 );

            if ( var_4 + 1 >= 50 )
                _id_0321::_id_476F( "CHAIN_SMOKE" );
        }
    }
    else if ( var_1 )
        var_2 = "exposed_grenade_cower_prone";
    else if ( self._id_0794._id_7587 == "crouch" )
        var_2 = "exposed_crouch_grenade_cower";

    var_5 = self._id_0794._id_7587;
    self._id_0159 = 0;
    animscripts\shg_asm\asm_interface::_id_1041( var_2, [ ::_id_6AAE ] );
    animscripts\shg_asm\asm_interface::_id_103D( var_2, [ ::_id_6A8D ] );
    var_6 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_6 != var_2 )
    {
        animscripts\shg_asm\asm_interface::_id_106A( var_2 );
        animscripts\shg_asm\asm_interface::_id_107D( var_2 );
    }

    while ( isdefined( self.grenade ) || isdefined( self._id_3DEF ) )
        waitframe();

    var_2 = "exposed_idle";

    if ( !var_3 && var_5 == "crouch" )
        var_2 = "exposed_crouch_idle";

    animscripts\shg_asm\asm_interface::_id_106A( var_2 );
    animscripts\shg_asm\asm_interface::_id_107D( var_2 );
    self._id_0159 = 1;
}
