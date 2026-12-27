// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_7BBA();
    _id_5C22();
}

_id_7BBA()
{
    _id_0378::_id_8DC7( "aud_mp_rocket_facility_truck_drive", ::mp_rocket_facility_truck_drive );
    _id_0378::_id_8DC7( "aud_v2_rocket_engine_fire_start", ::v2_rocket_engine_fire_start );
    _id_0378::_id_8DC7( "aud_v2_rocket_siren_start", ::v2_rocket_siren_start );
}

_id_5C22()
{
    thread _id_35E1();
}

_id_35E1()
{
    wait 0.5;
    _id_0380::_id_6842( "wreckage_fire_metal_large", undefined, ( 1540, 1114, 357 ) );
    _id_0380::_id_6842( "wreckage_fire_metal_large", undefined, ( 1230, 2603, 327 ) );
    _id_0380::_id_6842( "wreckage_fire_metal_med", undefined, ( -150, 2654, 321 ) );
    _id_0380::_id_6842( "wreckage_fire_wood_med", undefined, ( 1607, 1409, 332 ) );
    _id_0380::_id_6842( "wreckage_fire_wood_med", undefined, ( 1233, 1788, 303 ) );
    thread fire_metal_textures();
    thread foliage_one_shots();
    _id_0380::_id_6842( "mp_rf_engine_lp", undefined, ( -1712, 67, 426 ) );
    _id_0380::_id_6842( "mp_rf_engine_lp", undefined, ( -1409, 737, 328 ) );
    _id_0380::_id_6842( "mp_rf_wind_net_lp", undefined, ( -481, 2110, 400 ) );
    _id_0380::_id_6842( "mp_rf_wind_net_lp", undefined, ( 208, 1658, 465 ) );
    _id_0380::_id_6842( "mp_rf_wind_net_lp", undefined, ( -210, 1562, 465 ) );
    _id_0380::_id_6842( "mp_rf_wind_net_lp", undefined, ( 342, -487, 449 ) );
}

fire_metal_textures()
{
    thread burning_rubble_behind_warehouse_glass();
    thread burning_rocket_on_hill_slope();
    thread burning_rubble_on_hill_edge();
}

burning_rubble_behind_warehouse_glass()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_rf_fire_mtl_stress", undefined, ( 1540, 1114, 357 ) );
        wait( _func_0A4( 7, 12 ) );
    }
}

burning_rocket_on_hill_slope()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_rf_fire_mtl_stress", undefined, ( 1230, 2603, 327 ) );
        wait( _func_0A4( 7, 12 ) );
    }
}

burning_rubble_on_hill_edge()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_rf_fire_mtl_stress", undefined, ( -150, 2654, 321 ) );
        wait( _func_0A4( 7, 12 ) );
    }
}

foliage_one_shots()
{
    thread tree_next_to_rocket_warehouse();
    thread tree_behind_fence_and_shed();
    thread bush_behind_fence();
}

tree_next_to_rocket_warehouse()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_rf_long_foliage_gust", undefined, ( -2266, 104, 564 ), 3.0 );
        wait( _func_0A4( 10, 18 ) );
    }
}

tree_behind_fence_and_shed()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_rf_long_foliage_gust", undefined, ( -1065, -938, 552 ), 3.0 );
        wait( _func_0A4( 10, 18 ) );
    }
}

bush_behind_fence()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_rf_leafy_bushes", undefined, ( -1625, -722, 412 ), 2.0 );
        wait( _func_0A4( 8, 15 ) );
    }
}

mp_rocket_facility_truck_drive()
{
    if ( isdefined( self ) )
    {
        var_0 = self;
        _id_0380::_id_6846( "mp_rf_allies_truck_engine_lp_dist", undefined, var_0, 1.5, 1.0, 3.0 );
    }
}

v2_rocket_engine_fire_start()
{
    var_0 = ( -406, 756, 421 );
    _id_0380::_id_2889( "mp_v2_test_fire_steam", undefined, var_0 );
    _id_0380::_id_2889( "mp_v2_test_fire", undefined, var_0 );
    _id_0380::_id_2889( "mp_v2_test_fire_trans", undefined, var_0 );
    _id_0380::_id_2889( "mp_v2_test_fire_blast", undefined, var_0 );
    _id_0380::_id_2889( "mp_v2_test_fire_low", undefined, var_0 );
}

v2_rocket_siren_start( var_0 )
{
    _id_0380::_id_2889( "mp_ks_air_raid_siren", undefined, var_0 );
}
