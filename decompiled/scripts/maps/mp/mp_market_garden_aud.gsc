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
    thread mp_market_garden_radio_static_1();
    thread mp_market_garden_radio_static_2();
    thread mp_market_garden_toilet_1();
    thread mp_market_garden_toilet_2();
    thread mp_market_garden_elevator();
}

_id_35E1()
{
    wait 0.5;
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( -1656, 158, 577 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( -951, -1322, 623 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( 930, -1851, 543 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( -240, -462, 693 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( -663, 700, 610 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( 1304, 522, 654 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( 1955, -1214, 677 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( 1240, -2070, 567 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_brush", undefined, ( -516, -1200, 547 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_brush", undefined, ( 140, -1658, 544 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_brush", undefined, ( 697, -2193, 531 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_brush", undefined, ( 146, -2112, 531 ) );
    _id_0380::_id_6842( "emt_mp_house_debris_fire_lp", undefined, ( 1156, -685, 864 ) );
    _id_0380::_id_6842( "emt_mp_house_debris_fire_lp", undefined, ( 407, -1630, 740 ) );
    _id_0380::_id_6842( "emt_mp_house_debris_fire_lp", undefined, ( 1421, -1436, 650 ) );
    _id_0380::_id_6842( "emt_mp_house_electric_light", undefined, ( 1504, -1347, 703 ) );
    _id_0380::_id_6842( "emt_mp_house_electric_light", undefined, ( 1500, -25, 699 ) );
    _id_0380::_id_6842( "emt_mp_house_clock_grandfather", undefined, ( 1328, -472, 669 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_fountain", undefined, ( 2097, -663, 636 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_lake", undefined, ( -514, -2007, 531 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_lake", undefined, ( 253, -2372, 531 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_lake", undefined, ( 974, -2348, 505 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_lake", undefined, ( 1438, -2004, 488 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_lake", undefined, ( 2012, -1960, 494 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_lake", undefined, ( -631, -1885, 504 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_lake", undefined, ( -1208, -1639, 494 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_lake", undefined, ( -2224, -334, 507 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_rain", undefined, ( -835, 10, 732 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_rain", undefined, ( 157, -644, 769 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_rain", undefined, ( 135, -1000, 771 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_rain", undefined, ( 385, -1752, 808 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_sink", undefined, ( -14, -298, 669 ) );
    _id_0380::_id_6842( "emt_mp_market_garden_sink", undefined, ( 896, -184, 669 ) );
}

mp_market_garden_radio_static_1()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_mp_house_radio_static", undefined, ( 1176, -1201, 666 ) );
        wait( _func_0A4( 7, 10 ) );
    }
}

mp_market_garden_radio_static_2()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_mp_house_radio_static", undefined, ( 1136, -618, 657 ) );
        wait( _func_0A4( 7, 10 ) );
    }
}

mp_market_garden_toilet_1()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_mp_market_garden_toilet", undefined, ( 642, -197, 669 ) );
        wait( _func_0A4( 10, 300 ) );
    }
}

mp_market_garden_toilet_2()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_mp_market_garden_toilet", undefined, ( 653, -347, 669 ) );
        wait( _func_0A4( 250, 700 ) );
    }
}

mp_market_garden_elevator()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_mp_market_garden_elevator", undefined, ( 867, -868, 668 ) );
        wait( _func_0A4( 10, 25 ) );
    }
}
