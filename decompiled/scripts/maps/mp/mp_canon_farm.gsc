// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_049E::main();
    _id_0406::main();
    maps\mp\mp_canon_farm_fx::main();
    _id_0483::main();
    maps\mp\mp_canon_farm_lighting::main();
    maps\mp\mp_canon_farm_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_canon_farm" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_5A7C = "mp_canon_farm_killstreak";
    level._id_5A6B = "mp_canon_farm_killstreak";
    level._id_47CD = "mp_canon_farm_glide1";
    level._id_47CE = "mp_canon_farm_glide2";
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
}

_id_7EEB()
{
    var_0 = _func_18E( "windmill", "targetname" );
    var_0 _meth_82B9( 7200, 1800 );
}
