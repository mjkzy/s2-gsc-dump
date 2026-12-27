// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_5C22();
    _id_5C18();
}

_id_5C22()
{
    thread _id_483B();
}

_id_5C18()
{
    _id_0380::_id_6842( "emt_river_close", undefined, ( 843, -2760, 200 ) );
    _id_0380::_id_6842( "emt_river_close", undefined, ( 973, -1927, 200 ) );
    _id_0380::_id_6842( "emt_river_close", undefined, ( 951, -1318, 200 ) );
    _id_0380::_id_6842( "emt_river_close", undefined, ( 878, -675, 200 ) );
    _id_0380::_id_6842( "emt_river_close", undefined, ( 927, -72, 200 ) );
    _id_0380::_id_6842( "emt_river_close", undefined, ( 943, 417, 200 ) );
    _id_0380::_id_6842( "emt_river_close", undefined, ( 1613, 1019, 200 ) );
    _id_0380::_id_6842( "emt_river_close", undefined, ( 2042, 1431, 200 ) );
    _id_0380::_id_6842( "emt_boats_rocking_01", undefined, ( 745, -616, 253 ) );
    _id_0380::_id_6842( "emt_boats_rocking_02", undefined, ( 791, -1131, 253 ) );
    _id_0380::_id_6842( "emt_boats_rocking_03", undefined, ( 847, -931, 253 ) );
    _id_0380::_id_6842( "emt_metal_water_pipe", undefined, ( -467, 683, 365 ) );
    _id_0380::_id_6842( "emt_foliage_lp", undefined, ( 2707, -970, 622 ) );
    _id_0380::_id_6842( "emt_branch_clatters_lp", undefined, ( 2707, -970, 622 ) );
    _id_0380::_id_6842( "emt_branch_clatters_lp", undefined, ( 2659, -1422, 530 ) );
    _id_0380::_id_6842( "emt_foliage_debris_base_lp", undefined, ( 2613, -984, 397 ) );
    _id_0380::_id_6842( "emt_foliage_lp", undefined, ( -782, -68, 613 ) );
    _id_0380::_id_6842( "emt_branch_clatters_lp", undefined, ( -782, -68, 613 ) );
    _id_0380::_id_6842( "emt_foliage_debris_base_lp", undefined, ( -752, -106, 397 ) );
    _id_0380::_id_6842( "emt_foliage_lp", undefined, ( -2182, -1463, 740 ) );
    _id_0380::_id_6842( "emt_branch_clatters_lp", undefined, ( -2182, -1463, 740 ) );
    _id_0380::_id_6842( "emt_foliage_lp", undefined, ( -296, -2274, 598 ) );
    _id_0380::_id_6842( "emt_branch_clatters_lp", undefined, ( -296, -2274, 598 ) );
    _id_0380::_id_6842( "emt_foliage_lp", undefined, ( 1640, -1909, 598 ) );
    _id_0380::_id_6842( "emt_branch_clatters_lp", undefined, ( 1640, -1909, 598 ) );
    _id_0380::_id_6842( "emt_foliage_lp", undefined, ( 1285, -1883, 598 ) );
    _id_0380::_id_6842( "emt_branch_clatters_lp", undefined, ( 1285, -1883, 598 ) );
    _id_0380::_id_6842( "emt_foliage_debris_base_lp", undefined, ( 1453, -1910, 397 ) );
    _id_0380::_id_6842( "emt_foliage_lp", undefined, ( 196, -826, 690 ) );
    _id_0380::_id_6842( "emt_branch_clatters_lp", undefined, ( 196, -826, 690 ) );
    _id_0380::_id_6842( "good_fire_wood_med", undefined, ( -739, -17, 389 ) );
    _id_0380::_id_6842( "good_fire_wood_med", undefined, ( -309, -2228, 376 ) );
    _id_0380::_id_6842( "good_fire_wood_med", undefined, ( 2703, -197, 465 ) );
    _id_0380::_id_6842( "good_fire_metal_med", undefined, ( -2705, 483, 596 ) );
    _id_0380::_id_6842( "good_fire_metal_large", undefined, ( 2727, -679, 409 ) );
    _id_0380::_id_6842( "good_fire_wood_small", undefined, ( 2672, -644, 409 ) );
    _id_0380::_id_6842( "car_fire_mtl_stress", undefined, ( 2403, -700, 392 ) );
    _id_0380::_id_6842( "emt_generator_lp", undefined, ( -2048, -1849, 450 ) );
    _id_0380::_id_6842( "emt_generator_lp", undefined, ( 28, -2733, 400 ) );
    _id_0380::_id_6842( "emt_water_wheel_low_lp", undefined, ( 839, -1835, 317 ) );
    _id_0380::_id_6842( "emt_water_wheel_high_lp", undefined, ( 839, -1835, 317 ) );
    _id_0380::_id_6842( "emt_water_wheel_pops_lp", undefined, ( 839, -1835, 317 ) );
}

_id_483B()
{
    wait 10.0;
    var_0 = _func_35D( "mp_hub_mus_1" );
    var_1 = _func_35D( "mp_hub_mus_2" );
    var_2 = _func_35D( "mp_hub_mus_3" );
    var_3 = _func_35D( "mp_hub_mus_4" );
    var_4 = 0;
    var_5 = 0;

    for (;;)
    {
        for ( var_4 = _func_0A4( 1, 5 ); var_4 == var_5; var_4 = _func_0A4( 1, 4 ) )
        {

        }

        var_5 = var_4;
        var_6 = common_scripts\utility::_id_9AAD( var_4 );
        var_7 = "mp_hub_mus_" + var_6;
        var_8 = _id_0380::_id_6842( var_7, undefined, ( 1852, -936, 273 ) );
        wait 1.5;

        if ( var_4 == 1 )
            wait( var_0 );
        else if ( var_4 == 2 )
            wait( var_1 );
        else if ( var_4 == 3 )
            wait( var_2 );
        else if ( var_4 == 4 )
            wait( var_3 );

        wait 1.0;
    }
}
