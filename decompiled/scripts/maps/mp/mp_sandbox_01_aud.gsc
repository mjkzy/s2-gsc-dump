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
    thread emt_sandbox_duck();
    thread emt_sandbox_tank();
    thread emt_sandbox_sub();
}

_id_35E1()
{
    wait 0.5;
    _id_0380::_id_6842( "emt_sandbox_water_hose_main", undefined, ( 300, 1459, 1101 ) );
    _id_0380::_id_6842( "emt_sandbox_water_hose_main", undefined, ( 242, 1327, 731 ) );
    _id_0380::_id_6842( "mtx_emt_sandbox_01_hose_splatter", undefined, ( 295, 1457, 884 ) );
    _id_0380::_id_6842( "mtx_emt_sandbox_01_hose_splatter", undefined, ( 242, 1315, 701 ) );
    _id_0380::_id_6842( "mtx_emt_sandbox_01_water_movement", undefined, ( -321, -1, 701 ) );
    _id_0380::_id_6842( "mtx_emt_sandbox_01_water_movement", undefined, ( -595, 106, 701 ) );
    _id_0380::_id_6842( "mtx_emt_sandbox_01_water_movement", undefined, ( -616, -177, 701 ) );
    _id_0380::_id_6842( "mtx_emt_sandbox_01_water_movement", undefined, ( -564, -475, 701 ) );
    _id_0380::_id_6842( "mtx_emt_sandbox_01_water_movement", undefined, ( -792, -598, 701 ) );
    _id_0380::_id_6842( "mtx_emt_sandbox_01_water_movement", undefined, ( -925, -909, 701 ) );
    _id_0380::_id_6842( "mtx_emt_sandbox_01_water_movement", undefined, ( -739, -1136, 701 ) );
    _id_0380::_id_6842( "emt_sandbox_hose_spray", undefined, ( -342, 462, 1215 ) );
    _id_0380::_id_6842( "emt_sandbox_hose_spray", undefined, ( -335, 687, 1182 ) );
    _id_0380::_id_6842( "mtx_emt_sandbox_01_hose_rumble", undefined, ( 300, 1459, 1101 ) );
}

emt_sandbox_duck()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_sandbox_duck", undefined, ( -469, -187, 760 ) );
        wait( _func_0A4( 30, 120 ) );
    }
}

emt_sandbox_tank()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_sandbox_tank", undefined, ( 105, -209, 999 ) );
        wait( _func_0A4( 30, 120 ) );
    }
}

emt_sandbox_sub()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_sandbox_sub", undefined, ( -744, -703, 737 ) );
        wait( _func_0A4( 30, 120 ) );
    }
}
