// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_7BBE();
}

_id_7BBE()
{
    _id_0378::_id_8DC7( "mp_intro_flak_plane_flyover", ::_id_6502 );
    _id_0378::_id_8DC7( "mp_intro_flak_plane_deathspin", ::_id_6500 );
    _id_0378::_id_8DC7( "mp_intro_flak_plane_explode", ::_id_6501 );
}

_id_6502( var_0 )
{
    var_1 = self;
    var_1 endon( "death" );
    waitframe();

    if ( var_0 == 1 )
    {
        _id_0380::_id_6844( "mp_flak_intro_fly_fighters_01_allies", "allies", var_1 );
        _id_0380::_id_6844( "mp_flak_intro_fly_fighters_01_axis", "axis", var_1 );
    }

    if ( var_0 == 2 )
        _id_0380::_id_6844( "mp_flak_intro_fly_fighters_02_allies", "allies", var_1 );

    if ( var_0 == 3 )
    {
        _id_0380::_id_6844( "mp_flak_intro_fly_fighters_03_allies", "allies", var_1 );
        _id_0380::_id_6844( "mp_flak_intro_fly_fighters_02_axis", "axis", var_1 );
    }

    if ( var_0 == 5 )
        _id_0380::_id_6844( "mp_flak_intro_fly_fighters_03_axis", "axis", var_1 );
}

_id_6500()
{
    var_0 = self;
    _id_0380::_id_6844( "intro_deathspin", undefined, var_0 );
}

_id_6501()
{
    var_0 = self;
    _id_0380::_id_6844( "ks_plane_destruct_explode", undefined, var_0 );
}
