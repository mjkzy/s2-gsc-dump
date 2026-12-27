// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

zmb_do_weapon_inspect( var_0 )
{
    var_1 = self;

    while ( var_1 _meth_833B() )
        waitframe();

    var_1 _id_0586::_id_078C( var_0 );
    var_1 _id_0586::_id_078E( var_0 );
    var_1 common_scripts\utility::_id_0603();
    var_1 common_scripts\utility::_disableoffhandweapons();
    wait 1;

    while ( var_1 _meth_8677() )
        waitframe();

    var_1 _id_0586::_id_078E( var_1 _id_0547::_id_AB2B() );
    var_1 common_scripts\utility::_id_0617();
    var_1 common_scripts\utility::_id_0614();

    if ( var_1 _meth_8319( var_0 ) )
        var_1 _id_0586::_id_0790( var_0 );
}
