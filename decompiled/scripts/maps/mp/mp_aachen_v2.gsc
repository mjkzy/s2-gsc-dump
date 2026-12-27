// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_049A::main();
    _id_0402::main();
    maps\mp\mp_aachen_v2_fx::main();
    _id_0483::main();
    maps\mp\mp_aachen_v2_lighting::main();
    maps\mp\mp_aachen_v2_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_aachen_v2" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._effect["intro_explosion"] = loadfx( "vfx/scorestreaks/mortar_scorestreak_exp_01" );
    level._id_5A7C = "mp_aachen_v2_killstreak";
    level._id_5A6B = "mp_aachen_v2_killstreak";
    level._id_47CD = "mp_aachen_v2_glide1";
    level._id_47CE = "mp_aachen_v2_glide2";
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
    thread _id_542C();
    level thread maps\mp\_utility::_id_5246();
    _id_854F();
    _id_877E();
}

_id_542C()
{
    level endon( "game_ended" );

    if ( isdefined( game["roundsPlayed"] ) && game["roundsPlayed"] )
        return;

    if ( isdefined( game["status"] ) && game["status"] != "normal" )
        return;

    if ( !isdefined( level.teambased ) || !level.teambased || level.gametype == "infect" )
        return;

    level waittill( "matchStartTimer" );
    var_0 = common_scripts\utility::_id_46B5( "intro_bomb_loc", "targetname" );
    level._id_0811 = 1;
    thread _id_0515::_id_0B9A( -1, "airstrike", undefined, "allies", var_0.origin, var_0.angles[1] );
    level waittill( "carpetBombingEnded" );
    level._id_0811 = undefined;
}

_id_854F()
{
    setdvar( "3100", 4 );
}

_id_877E()
{
    level._id_14F4 = [];
    level._id_14F4[0] = ( 2060, 1475, 292 );
    level._id_14F4[1] = ( 1750, 1475, 292 );
    level._id_14F4[2] = ( 2103, 652, 319 );
    level._id_14F4[3] = ( 1835, 652, 319 );
    level._id_14F4[4] = ( 1723, -965, 368 );
    level._id_14F4[5] = ( 1927, -955, 312 );
    level._id_14F4[6] = ( -790, 35, 371 );
    level._id_14F4[7] = ( -329, -402, 785 );
}
