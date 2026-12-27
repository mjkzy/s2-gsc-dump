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
    thread mp_house_radio_static();
}

_id_35E1()
{
    wait 0.5;
    _id_0380::_id_6842( "emt_mp_house_torch_main", undefined, ( 131, -1580, 173 ) );
    _id_0380::_id_6842( "emt_mp_house_torch_main", undefined, ( -261, -1649, 212 ) );
    _id_0380::_id_6842( "emt_mp_house_torch_main", undefined, ( -235, -1490, 214 ) );
    _id_0380::_id_6842( "emt_mp_house_torch_main", undefined, ( -342, -1385, 171 ) );
    _id_0380::_id_6842( "emt_mp_house_torch_main", undefined, ( 48, -649, 127 ) );
    _id_0380::_id_6842( "emt_mp_house_torch_main", undefined, ( -152, -641, 127 ) );
    _id_0380::_id_6842( "emt_mp_house_torch_main", undefined, ( -731, -910, 157 ) );
    _id_0380::_id_6842( "emt_mp_house_torch_main", undefined, ( -754, -417, 171 ) );
    _id_0380::_id_6842( "emt_mp_house_torch_main", undefined, ( -723, -44, 147 ) );
    _id_0380::_id_6842( "emt_mp_house_torch_main", undefined, ( -215, 575, 153 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_brush", undefined, ( 551, 942, 113 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( 299, -1091, 161 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( -910, -185, 215 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( 551, 942, 113 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( -181, 1541, 180 ) );
    _id_0380::_id_6842( "emt_mp_house_fire_crackle_lrg_lp", undefined, ( -429, 1440, 197 ) );
    _id_0380::_id_6842( "emt_mp_house_fireplace_lp", undefined, ( -349, -391, 78 ) );
    _id_0380::_id_6842( "emt_mp_house_debris_fire_lp", undefined, ( 749, 93, 108 ) );
    _id_0380::_id_6842( "emt_mp_house_debris_fire_lp", undefined, ( 101, 1550, 151 ) );
    _id_0380::_id_6842( "emt_mp_house_electric_light", undefined, ( 308, 181, 80 ) );
    _id_0380::_id_6842( "emt_mp_house_clock", undefined, ( -509, -352, 93 ) );
    _id_0380::_id_6842( "emt_mp_house_clock", undefined, ( -584, -616, 133 ) );
    _id_0380::_id_6842( "emt_mp_house_clock_grandfather", undefined, ( 201, -372, 104 ) );
    _id_0380::_id_6842( "emt_mp_house_clock_grandfather", undefined, ( -165, -280, 229 ) );
}

mp_house_radio_static()
{
    level endon( "death" );

    for (;;)
    {
        _id_0380::_id_2889( "emt_mp_house_radio_static", undefined, ( -119, -393, 229 ) );
        wait( _func_0A4( 7, 10 ) );
    }
}
