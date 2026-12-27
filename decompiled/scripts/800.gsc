// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    setdvarifuninitialized( "upgrade_system_off", 1 );
    _id_031E::init();
    _id_031F::init();
}

_id_A1B0( var_0 )
{
    var_1 = self _meth_820E( "sp_upgradePurchased", var_0 ) == "1";
    return var_1;
}
