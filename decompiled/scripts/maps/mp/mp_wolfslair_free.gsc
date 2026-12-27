// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    maps\mp\mp_wolfslair_free_precache::main();
    maps\createart\mp_wolfslair_free_art::main();
    maps\mp\mp_wolfslair_free_fx::main();
    _id_0483::main();
    maps\mp\mp_wolfslair_lighting::main();
    maps\mp\mp_wolfslair_aud::main();
    _id_0496::init();
    _id_0472::_id_8A2F( "compass_map_mp_wolfslair" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_5A7C = "mp_wolfslair_free_killstreak";
    level._id_5A6B = "mp_wolfslair_free_killstreak";
    level._id_47CF = "glidebomb_hatchdoors_light_low";
    level._id_47CD = "mp_wolfslair_free_glide1";
    level._id_47CE = "mp_wolfslair_free_glide2";
    level._id_A4B5["intensity"] = 0.2;
    level._id_A4B5["falloff"] = 1.2;
    level._id_A4B5["scaleX"] = 1;
    level._id_A4B5["scaleY"] = 1;
    level._id_A4B5["squareAspectRatio"] = 0;
    level._id_A4B5["lerpDuration"] = 0.1;
    level._id_A4BE["intensity"] = 0.5;
    level._id_A4BE["falloff"] = 1.2;
    level._id_A4BE["scaleX"] = 1;
    level._id_A4BE["scaleY"] = 1;
    level._id_A4BE["squareAspectRatio"] = 0;
    level._id_A4BE["lerpDuration"] = 0.4;
    level._id_6465["velocityscaler"] = 0.35;
    level._id_6465["cameraRotationInfluence"] = 0;
    level._id_6465["cameraTranslationInfluence"] = 0;
    level._id_7C62 = 6500;
    _id_877E();
    _id_854F();
    setdvar( "5800", 3 );
    fixturretangles();
}

_id_854F()
{
    setdvar( "3100", 3 );
    setdvar( "3220", 0.5 );
}

_id_877E()
{
    level._id_14F4 = [];
    level._id_14F4[0] = ( 280, 280, 743 );
    level._id_14F4[1] = ( 27, 1201, 712 );
}

fixturretangles()
{
    var_0 = getentarray( "misc_turret", "classname" );

    foreach ( var_2 in var_0 )
    {
        if ( var_2 _meth_85A4() < 66 )
        {
            var_2 _meth_8150( 40 );
            var_2 _meth_8151( 53 );
        }
    }
}
