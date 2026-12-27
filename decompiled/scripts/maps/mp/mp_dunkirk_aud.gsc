// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_5C22();
}

_id_5C22()
{
    thread _id_35E1();
}

_id_35E1()
{
    wait 0.5;
    _id_0380::_id_6842( "mp_dun_water_ground_drip_lp", undefined, ( -2242, -681, 14 ) );
    _id_0380::_id_6842( "mp_dun_water_ground_drip_lp", undefined, ( -7, -905, 64 ) );
    _id_0380::_id_6842( "mp_dun_water_ground_drip_lp", undefined, ( 1499, -1213, 60 ) );
    _id_0380::_id_6842( "mp_dun_drips_cement_splatty_lp", undefined, ( -2425, -443, 5 ) );
    _id_0380::_id_6842( "mp_dun_drips_cement_splatty_lp", undefined, ( -1079, -473, 12 ) );
    _id_0380::_id_6842( "mp_dun_drips_cement_splatty_lp", undefined, ( 294, -459, 16 ) );
    _id_0380::_id_6842( "mp_dun_drips_cement_splatty_lp", undefined, ( 1756, -474, 44 ) );
    _id_0380::_id_6842( "mp_dun_wtr_dry_concrete_drip_lp", undefined, ( -1744, -507, 143 ) );
    _id_0380::_id_6842( "mp_dun_wtr_dry_concrete_drip_lp", undefined, ( 286, 114, 157 ) );
    _id_0380::_id_6842( "mp_dun_wtr_dry_sml_drip_lp", undefined, ( -284, -261, 179 ) );
    _id_0380::_id_6842( "mp_dun_metal_roof_rain_lp", undefined, ( 1863, -1209, 340 ) );
    _id_0380::_id_6842( "mp_dun_metal_roof_rain_lp", undefined, ( 1596, -1832, 268 ) );
    _id_0380::_id_6842( "mp_dun_metal_roof_rain_lp", undefined, ( -1549, -1010, 339 ) );
    _id_0380::_id_6842( "mp_dun_rain_barrel_lp", undefined, ( -2480, -777, 58 ) );
    _id_0380::_id_6842( "mp_dun_rain_barrel_lp", undefined, ( -1288, -465, 61 ) );
    _id_0380::_id_6842( "mp_dun_rain_barrel_lp", undefined, ( -1906, -617, 58 ) );
    _id_0380::_id_6842( "mp_dun_rain_barrel_lp", undefined, ( -1058, -810, 58 ) );
    _id_0380::_id_6842( "mp_dun_rain_barrel_lp", undefined, ( 598, -686, 58 ) );
    _id_0380::_id_6842( "mp_dun_rain_barrel_lp", undefined, ( 1002, -806, 58 ) );
    _id_0380::_id_6842( "mp_dun_rain_barrel_lp", undefined, ( -302, -2047, -74 ) );
    _id_0380::_id_6842( "mp_dun_rain_wood_bridge_lp", undefined, ( -1777, -1184, 77 ) );
    _id_0380::_id_6842( "mp_dun_rain_wood_bridge_lp", undefined, ( -1767, -1536, 35 ) );
    _id_0380::_id_6842( "mp_dun_rain_wood_bridge_lp", undefined, ( -1772, -1836, 5 ) );
    _id_0380::_id_6842( "mp_dun_rain_wood_bridge_lp", undefined, ( 8, -1557, 96 ) );
    _id_0380::_id_6842( "mp_dun_rain_wood_bridge_lp", undefined, ( 1382, -1817, 13 ) );
    _id_0380::_id_6842( "mp_dun_wtr_dry_concrete_drip_lp", undefined, ( 2459, -387, 24 ) );
    _id_0380::_id_6842( "mp_dun_wtr_dry_concrete_drip_lp", undefined, ( 953, -494, 16 ) );
    _id_0380::_id_6842( "mp_dun_wtr_dry_concrete_drip_lp", undefined, ( -998, -85, 43 ) );
    _id_0380::_id_6842( "mp_dun_wtr_dry_concrete_drip_lp", undefined, ( -2706, -375, 1 ) );
    thread ocean_wave_handlers();
    _id_0380::_id_6842( "wreckage_fire_metal_large", undefined, ( 2666, -500, 58 ) );
    _id_0380::_id_6842( "wreckage_fire_metal_med", undefined, ( 1302, -2171, -88 ) );
    _id_0380::_id_6842( "wreckage_fire_metal_med", undefined, ( 1926, 474, 130 ) );
    _id_0380::_id_6842( "wreckage_fire_metal_large", undefined, ( -1295, 421, 63 ) );
    _id_0380::_id_6842( "wreckage_fire_metal_med", undefined, ( -1456, 407, 63 ) );
    _id_0380::_id_6842( "wreckage_fire_wood_med", undefined, ( -1107, 355, 134 ) );
    _id_0380::_id_6842( "wreckage_fire_metal_med", undefined, ( -2363, -2224, -91 ) );
    _id_0380::_id_6842( "wreckage_fire_metal_large", undefined, ( -2999, -670, 62 ) );
    thread fire_metal_textures();
}

ocean_wave_handlers()
{
    thread pier_side_ocean_waves();
    thread ferry_building_side_ocean_waves();
}

pier_side_ocean_waves()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_dun_dist_ocean_waves", undefined, ( -1854, -4034, -60 ), 2.0 );
        wait( _func_0A4( 10, 18 ) );
    }
}

ferry_building_side_ocean_waves()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_dun_dist_ocean_waves", undefined, ( 874, -4085, -116 ), 2.0 );
        wait( _func_0A4( 10, 18 ) );
    }
}

fire_metal_textures()
{
    thread burning_truck_outside_post_office();
    thread burning_airplane_on_the_beach();
    thread burning_tank_outside_wood_shed();
    thread burning_tank_between_fashion_shop_and_apt();
    thread burning_car_on_beach();
    thread burning_pile_of_truck_outside_fashion_shop();
}

burning_truck_outside_post_office()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_dun_fire_mtl_stress", undefined, ( 2666, -500, 58 ) );
        wait( _func_0A4( 7, 12 ) );
    }
}

burning_airplane_on_the_beach()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_dun_fire_mtl_stress", undefined, ( 1302, -2171, -88 ) );
        wait( _func_0A4( 7, 12 ) );
    }
}

burning_tank_outside_wood_shed()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_dun_fire_mtl_stress", undefined, ( 1885, 472, 128 ) );
        wait( _func_0A4( 17, 22 ) );
    }
}

burning_tank_between_fashion_shop_and_apt()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_dun_fire_mtl_stress", undefined, ( -1362, 396, 104 ) );
        wait( _func_0A4( 7, 12 ) );
    }
}

burning_car_on_beach()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_dun_fire_mtl_stress", undefined, ( -2363, -2224, -91 ) );
        wait( _func_0A4( 7, 12 ) );
    }
}

burning_pile_of_truck_outside_fashion_shop()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_dun_fire_mtl_stress", undefined, ( -2999, -670, 62 ) );
        wait( _func_0A4( 7, 12 ) );
    }
}
