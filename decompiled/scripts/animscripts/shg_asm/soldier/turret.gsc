// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    var_0 = _id_439A();
    var_1 = 0;
    var_0 notify( "guy_arrived_turret_node" );

    if ( !isdefined( var_0 ) )
    {

    }

    if ( var_0 _meth_869C() )
    {

    }

    if ( isdefined( var_0 ) )
    {
        var_0 _id_031A::_id_9F0C( self );

        if ( isdefined( var_0._id_6DB3 ) )
            var_1 = _id_0323::_id_0B22( var_0 );
        else
            var_1 = _id_031C::_id_0B21( var_0, 1 );
    }

    if ( !var_1 )
        _func_18B( "Warning : AI was unable to use turret." );
}

_id_0085()
{
    animscripts\shg_asm\soldier\common\cover_common::_id_26FB();
}

_id_439A()
{
    var_0 = _func_306( self._id_010D );

    if ( !isdefined( var_0 ) && isdefined( self._id_010D ) )
        var_0 = self._id_010D._id_A3D5;

    if ( isdefined( var_0 ) && var_0 _id_031C::_id_562F() )
        return var_0;

    return undefined;
}
