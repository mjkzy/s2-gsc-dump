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
    _id_0380::_id_6842( "emt_mp_hub_combat_wind_net_lp", undefined, ( -857, 3269, -243 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_wind_net_lp", undefined, ( -925, 3759, -202 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_wind_net_lp", undefined, ( 154, 2213, 4 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_wind_net_lp", undefined, ( -657, 1367, 89 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_wind_net_lp", undefined, ( 96, 401, 148 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_wind_net_lp", undefined, ( -112, 77, 185 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_wind_net_lp", undefined, ( -828, 1839, 66 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_wind_net_lp", undefined, ( -1174, 1952, 51 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_wind_net_lp", undefined, ( -1554, 1710, 84 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_wind_net_lp", undefined, ( -1596, 3470, -42 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_tarp_lp", undefined, ( -623, 980, 97 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_tarp_lp", undefined, ( 57, 1156, 83 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_tarp_lp", undefined, ( -1623, 1985, 71 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_tarp_lp", undefined, ( -274, 3490, -238 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_tarp_lp", undefined, ( 289, 1917, 106 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_gas_generator_lp", undefined, ( 438, 1664, 43 ) );
    _id_0380::_id_6842( "emt_mp_hub_combat_gas_generator_lp", undefined, ( -429, 3846, -298 ) );
    _id_0380::_id_6842( "mp_hub_combat_electric_panel_lp", undefined, ( -324, 1885, 67 ) );
    _id_0380::_id_6842( "mp_hub_combat_electric_panel_lp", undefined, ( -593, 1922, 67 ) );
    _id_0380::_id_6842( "emt_mp_hub_allies_projector_lp", undefined, ( -1579, 1589, 20 ) );
    thread ocean_wave_handlers();
    thread pigeon_handler();
    thread boat_horn_handler();
}

ocean_wave_handlers()
{
    thread left_side_ocean_waves();
    thread right_side_ocean_waves();
}

left_side_ocean_waves()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_hub_combat_dist_ocean_waves", undefined, ( -2215, 6026, -246 ), 2.0 );
        wait( _func_0A4( 10, 18 ) );
    }
}

right_side_ocean_waves()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_hub_combat_dist_ocean_waves", undefined, ( 355, 6278, -275 ), 2.0 );
        wait( _func_0A4( 10, 18 ) );
    }
}

pigeon_handler()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_pigeon_coo", undefined, ( 378, 1069, 73 ) );
        wait( _func_0A4( 5, 9 ) );
    }
}

boat_horn_handler()
{
    thread left_side_boat_horns();
    thread right_side_boat_horns();
}

left_side_boat_horns()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_hub_combat_boat_horn", undefined, ( -2559, 7103, -92 ) );
        wait( _func_0A4( 20, 35 ) );
    }
}

right_side_boat_horns()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "mp_hub_combat_boat_horn", undefined, ( 2281, 6150, -92 ) );
        wait( _func_0A4( 20, 35 ) );
    }
}
