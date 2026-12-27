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
    thread mp_airship_snow_01();
    thread mp_airship_snow_02();
    thread mp_airship_snow_03();
    thread mp_airship_cable_01();
    thread mp_airship_cable_02();
    thread mp_airship_cable_03();
    thread mp_airship_phone_01();
    thread mp_airship_phone_02();
    thread mp_airship_phone_03();
}

_id_35E1()
{
    wait 0.5;
    _id_0380::_id_6842( "emt_airship_prop_lp", undefined, ( 3239, 681, 1171 ) );
    _id_0380::_id_6842( "emt_airship_flag", undefined, ( 2198, 318, 770 ) );
    _id_0380::_id_6842( "emt_airship_flag", undefined, ( -311, -177, 875 ) );
    _id_0380::_id_6842( "emt_airship_flag", undefined, ( 956, -805, 791 ) );
    _id_0380::_id_6842( "emt_airship_flag", undefined, ( 152, -1351, 556 ) );
    _id_0380::_id_6842( "emt_airship_flag", undefined, ( -1022, 843, 983 ) );
    _id_0380::_id_6842( "emt_airship_flag", undefined, ( 265, 1971, 879 ) );
    _id_0380::_id_6842( "emt_airship_fire_mtl_lrg", undefined, ( 437, 934, 850 ) );
}

mp_airship_snow_01()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_airship_foliage_snow", undefined, ( 1570, -162, 933 ) );
        wait( _func_0A4( 5, 8 ) );
    }
}

mp_airship_snow_02()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_airship_foliage_snow", undefined, ( 1327, -109, 933 ) );
        wait( _func_0A4( 3, 8 ) );
    }
}

mp_airship_snow_03()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_airship_foliage_snow", undefined, ( 1417, -208, 933 ) );
        wait( _func_0A4( 3, 7 ) );
    }
}

mp_airship_cable_01()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_airship_cable", undefined, ( 1462, -365, 863 ) );
        wait( _func_0A4( 3, 8 ) );
    }
}

mp_airship_cable_02()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_airship_cable", undefined, ( 1486, -101, 940 ) );
        wait( _func_0A4( 5, 8 ) );
    }
}

mp_airship_cable_03()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_airship_cable", undefined, ( 1490, -1323, 604 ) );
        wait( _func_0A4( 5, 8 ) );
    }
}

mp_airship_phone_01()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_airship_phone", undefined, ( 1310, 593, 636 ) );
        wait( _func_0A4( 12, 20 ) );
    }
}

mp_airship_phone_02()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_airship_phone", undefined, ( 1654, -609, 636 ) );
        wait( _func_0A4( 12, 20 ) );
    }
}

mp_airship_phone_03()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_airship_phone", undefined, ( 1654, -609, 636 ) );
        wait( _func_0A4( 12, 20 ) );
    }
}
