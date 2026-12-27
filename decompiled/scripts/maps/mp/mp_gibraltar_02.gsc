// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_04AA::main();
    _id_0412::main();
    maps\mp\mp_gibraltar_02_fx::main();
    _id_0483::main();
    maps\mp\mp_gibraltar_02_lighting::main();
    maps\mp\mp_gibraltar_02_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_gibraltar_02" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_5A7C = "mp_gibraltar_02_killstreak";
    level._id_5A6B = "mp_gibraltar_02_killstreak";
    level._id_47CD = "mp_gibraltar_02_glide1";
    level._id_47CE = "mp_gibraltar_02_glide2";
    level._id_47CF = "glidebomb_hatchdoors_light_bright";
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_A4BE["intensity"] = 0.5;
    level._id_A4BE["falloff"] = 1.2;
    level._id_A4BE["scaleX"] = 1;
    level._id_A4BE["scaleY"] = 1;
    level._id_A4BE["squareAspectRatio"] = 0;
    level._id_6465["velocityscaler"] = 0.35;
    level._id_6465["cameraRotationInfluence"] = 0;
    level._id_6465["cameraTranslationInfluence"] = 0;
    setdvar( "4712", "2" );
    level._id_7C62 = 6500;
    _id_877E();
    setup_demolition_site_origins();
    var_0 = _func_32F();

    for ( var_1 = 0; var_1 < var_0; var_1++ )
        _func_1CD( var_1 );

    removevistaplanecollision();
}

_id_877E()
{
    level._id_14F4 = [];
    level._id_14F4[0] = ( 1006, 1436, 392 );
    level._id_14F4[1] = ( 625, 1734, 489 );
    level._id_14F4[2] = ( 1093, -1466, 191 );
}

setup_demolition_site_origins()
{
    level.demolition_site_origins = [];
    level.demolition_site_origins[0] = ( -1062, -600.5, 157.367 );
    level.demolition_site_angles = [];
    level.demolition_site_angles[0] = ( 1.8, 24, 0 );
    level.demolition_site_mod = [];
    level.demolition_site_mod[0] = "bombzone_b";
}

removevistaplanecollision()
{
    var_0 = _func_21F();

    foreach ( var_2 in var_0 )
    {
        if ( var_2.origin[0] == 0 && var_2.origin[1] == 0 && var_2.origin[2] == 0 )
            var_2 _meth_80B1();
    }
}
