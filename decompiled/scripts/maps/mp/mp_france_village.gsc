// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_04A8::main();
    _id_0410::main();
    maps\mp\mp_france_village_fx::main();
    _id_0483::main();
    maps\mp\mp_france_village_lighting::main();
    maps\mp\mp_france_village_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_france_village" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_5A7C = "mp_france_village_killstreak";
    level._id_5A6B = "mp_france_village_killstreak";
    level._id_47CD = "mp_france_village_glide1";
    level._id_47CE = "mp_france_village_glide2";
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
    setdvar( "5800", 3 );
    _id_877E();
    level thread francevillagedisconnectnodes();
}

_id_877E()
{
    level._id_14F4 = [];
    level._id_14F4[0] = ( 4654, 1707, 228 );
}

francevillagedisconnectnodes()
{
    var_0 = _func_0B9( ( 5921.5, 1233.1, 165.656 ), 256, 0 )[0];
    var_1 = _func_0B9( ( 5805.3, 1224, 194.2 ), 256, 0 )[0];
    var_2 = _func_0B9( ( 5724.3, 1225, 194.2 ), 256, 0 )[0];
    var_3 = _func_0B9( ( 5724, 1148, 193 ), 256, 0 )[0];
    _func_205( var_0, var_1, 1 );
    _func_205( var_0, var_2, 1 );
    _func_205( var_0, var_3, 1 );
}
