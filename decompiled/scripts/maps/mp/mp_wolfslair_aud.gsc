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
    thread small_pipe_steam();
    thread wood_debris_and_creaks();
    thread concrete_debris();
}

_id_5C18()
{
    _id_0380::_id_6842( "mp_wolfslair_water_heater", undefined, ( -135, -753, 733 ) );
    _id_0380::_id_6842( "mp_wolfslair_broken_vent", undefined, ( -1763, 396, 820 ) );
    _id_0380::_id_6842( "mp_wolfslair_rattle_lp_1", undefined, ( -1566, 115, 749 ) );
    _id_0380::_id_6842( "mp_wolfslair_rattle_lp_2", undefined, ( -1425, 986, 749 ) );
    _id_0380::_id_6842( "mp_wolfslair_rattle_lp_1", undefined, ( -51, 637, 700 ) );
    _id_0380::_id_6842( "mp_wolfslair_water_heater", undefined, ( -25, 254, 733 ) );
    _id_0380::_id_6842( "mp_wolfslair_rattle_lp_1", undefined, ( -195, 356, 755 ) );
}

small_pipe_steam()
{
    for (;;)
    {
        wait( _func_0A5( 0.5, 5 ) );
        _id_0380::_id_6842( "mp_wolfslair_small_pipes", undefined, ( -1417, 389, 739 ) );
        _id_0380::_id_6842( "mp_wolfslair_small_pipes", undefined, ( -128, -749, 732 ) );
    }
}

wood_debris_and_creaks()
{
    for (;;)
    {
        wait( _func_0A5( 1, 10 ) );
        _id_0380::_id_6842( "damb_building_stress_int", undefined, ( 991, 675, 744 ) );
    }
}

concrete_debris()
{
    for (;;)
    {
        wait( _func_0A5( 1, 10 ) );
        _id_0380::_id_6842( "mp_wolfslair_concrete_debris", undefined, ( -10332, 2660, 718 ) );
        _id_0380::_id_6842( "mp_wolfslair_concrete_debris", undefined, ( 261, 1789, 758 ) );
        _id_0380::_id_6842( "mp_wolfslair_concrete_debris", undefined, ( 892, -1089, 698 ) );
    }
}
