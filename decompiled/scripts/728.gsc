// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main( var_0, var_1 )
{
    thread _id_85C0( self, var_0, var_1 );
}

_id_93F0( var_0, var_1, var_2 )
{
    var_1 waittill( "death" );

    if ( !isdefined( var_0 ) )
        return;

    if ( _func_279( var_0 ) )
        return;

    var_0 _meth_806C( "manual" );
    var_0 _meth_80FE();
    var_0 _meth_80D6();
}

_id_59D5( var_0, var_1 )
{
    var_1 endon( "death" );

    for (;;)
    {
        var_2 = var_0 _meth_8181( "tag_aim_pivot" );
        var_1 _meth_818E( "face angle", var_2[1] );
        waitframe();
    }
}

_id_85C0( var_0, var_1, var_2 )
{
    var_1 endon( "death" );
    var_0 endon( "death" );
    var_0 _meth_806C( "auto_nonai" );
    var_1 _meth_8055( var_0, var_2._id_8C6E, ( 0, 0, 0 ), ( 0, 0, 0 ) );
    thread _id_93F0( var_0, var_1, var_2 );
    thread _id_59D5( var_0, var_1 );
    var_3 = var_0 gettagorigin( var_2._id_8C6E );
    var_4 = var_0 _meth_8181( var_2._id_8C6E );

    for (;;)
        var_0 _id_0324::_id_0ECC( var_1, var_2._id_8C6E, var_2._id_5042 );
}
