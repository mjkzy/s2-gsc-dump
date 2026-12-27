// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_7BD2();
    _id_5C22();
}

_id_7BD2()
{
    _id_0378::_id_8DC7( "aud_truck_moving", ::beach_trucks );
}

_id_5C22()
{
    thread launch_emitters();
}

launch_emitters()
{
    _id_0380::_id_6842( "emt_mp_hub_allies_fire_lrg_lp", undefined, ( 359, 6823, -318 ) );
    _id_0380::_id_6842( "emt_mp_hub_allies_fire_roar_lp", undefined, ( -1127, 6456, -318 ) );
    _id_0380::_id_6842( "emt_mp_hub_allies_fire_lrg_lp_c", undefined, ( -1468, 8631, -425 ) );
    _id_0380::_id_6842( "emt_engine_tick_lp", undefined, ( -651, 8369, -409 ) );
    _id_0380::_id_6842( "emt_engine_tick_lp", undefined, ( -1374, 8275, -369 ) );
    _id_0380::_id_6842( "mp_ship_crane_engine_lp", undefined, ( -2027, 6958, -342 ) );
    _id_0380::_id_6842( "mp_ship_crane_engine_lp", undefined, ( -2612, 8352, -319 ) );
    _id_0380::_id_6842( "emt_mp_ship_flag_lp", undefined, ( -1703, 7374, -255 ) );
    _id_0380::_id_6842( "emt_mp_ship_flag_lp", undefined, ( -205, 7239, -255 ) );
    _id_0380::_id_6842( "emt_mp_ship_cloth_flag_lp", undefined, ( -1716, 6809, -409 ) );
    _id_0380::_id_6842( "emt_mp_ship_cloth_flag_lp", undefined, ( -1720, 7047, -409 ) );
    _id_0380::_id_6842( "emt_mp_ship_cloth_flag_lp", undefined, ( -1738, 7446, -409 ) );
    _id_0380::_id_6842( "emt_mp_ship_cloth_flag_lp", undefined, ( -1732, 7807, -409 ) );
    _id_0380::_id_6842( "emt_mp_ship_cloth_flag_lp", undefined, ( -1631, 8028, -409 ) );
    _id_0380::_id_6842( "emt_mp_ship_cloth_flag_lp", undefined, ( -1197, 8018, -409 ) );
    _id_0380::_id_6842( "emt_mp_ship_cloth_flag_lp", undefined, ( -397, 8029, -409 ) );
}

beach_trucks()
{
    var_0 = self;
    var_1 = _id_0380::_id_6846( "mp_hub_allies_truck_engine_lp", undefined, var_0, 1, undefined, 1 );
}
