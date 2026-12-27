// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    maps\mp\mp_market_garden_precache::main();
    maps\createart\mp_market_garden_art::main();
    maps\mp\mp_market_garden_fx::main();
    _id_0483::main();
    maps\mp\mp_market_garden_lighting::main();
    maps\mp\mp_market_garden_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_market_garden" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_6C5F = "mp_market_garden_osp";
    level._id_6C5E = "mp_market_garden_osp";
    level._id_3445 = "mp_market_garden_drone";
    level._id_343A = "mp_market_garden_drone";
    level._id_A853 = "mp_market_garden_warbird";
    level._id_A852 = "mp_market_garden_warbird";
    level._id_5A7C = "mp_market_garden_killstreak";
    level._id_5A6B = "mp_market_garden_killstreak";
    level._id_47CD = "mp_market_garden_glide1";
    level._id_47CE = "mp_market_garden_glide2";
    level._id_47CF = "glidebomb_hatchdoors_light_low";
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

    if ( isdefined( level._id_0122 ) )
        setdvar( "r_ssrMaxQuality", 1 );

    thread performance_stuff();
}

performance_stuff()
{
    setdvar( "634", 0 );
}
