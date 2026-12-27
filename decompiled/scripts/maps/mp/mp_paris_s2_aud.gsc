// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_7BBE();
    thread _id_5C18();
}

_id_7BBE()
{
    _id_0378::_id_8DC7( "aud_tank_drive", ::tanks_driveby );
}

_id_5C18()
{
    _id_0380::_id_6842( "good_fire_metal_large", undefined, ( -2706, 1560, 356 ) );
    _id_0380::_id_6842( "good_fire_metal_med", undefined, ( 1141, 2006, 102 ) );
    _id_0380::_id_6842( "good_fire_wood_large", undefined, ( 1972, 215, 202 ) );
    _id_0380::_id_6842( "good_fire_wood_med", undefined, ( 1308, -631, 114 ) );
    _id_0380::_id_6842( "good_fire_wood_med", undefined, ( 1213, -776, 90 ) );
    _id_0380::_id_6842( "good_fire_wood_med", undefined, ( -252, -1027, 280 ) );
    _id_0380::_id_6842( "good_fire_wood_large", undefined, ( -1872, -970, 230 ) );
    _id_0380::_id_6842( "good_fire_wood_large", undefined, ( 986, 839, 273 ) );
    _id_0380::_id_6842( "good_fire_wood_small", undefined, ( 92, 357, 41 ) );
    _id_0380::_id_6842( "good_fire_wood_large", undefined, ( -25, 472, 254 ) );
    _id_0380::_id_6842( "good_fire_wood_small", undefined, ( 66, 361, 125 ) );
    _id_0380::_id_6842( "good_fire_wood_med", undefined, ( -137, 349, 151 ) );
    _id_0380::_id_6842( "good_fire_wood_small", undefined, ( -226, 555, 140 ) );
    _id_0380::_id_6842( "good_fire_wood_small", undefined, ( -231, 610, 140 ) );
    _id_0380::_id_6842( "good_fire_wood_small", undefined, ( -167, 1118, 140 ) );
    _id_0380::_id_6842( "good_fire_wood_large", undefined, ( -138, 1047, 234 ) );
}

tanks_driveby()
{
    var_0 = self;
    _id_0380::_id_6846( "tank_engine_lp", undefined, var_0 );
}
