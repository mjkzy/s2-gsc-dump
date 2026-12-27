// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level._id_A1FE = getdvarint( "4476", 0 ) != 0;
    level._id_A220 = level._id_A1FE;
    level._id_A259 = 1;
    _id_04D9::_id_4F3E();
    _id_04AE::main();
    _id_0416::main();
    maps\mp\mp_hub_allies_slim_fx::main();
    _id_0483::main();
    maps\mp\mp_hub_allies_lighting::main();
    maps\mp\mp_hub_allies_aud::main();
    _id_0472::_id_8A2F( "" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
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
    level._id_6465["velocityscaler"] = 0;
    level._id_6465["cameraRotationInfluence"] = 0;
    level._id_6465["cameraTranslationInfluence"] = 0;
    setdvar( "4135", "allies" );
    level._id_ACBC = undefined;
    level._id_ACBA = undefined;
    level._id_ACC0 = undefined;
    level._id_ACBD = undefined;
    level._id_ACBB = undefined;
    level._id_ACBF = undefined;
    thread spawnspecialqmlighting();
    thread spawnspecialeventents();
    maps\mp\mp_hub_allies::_id_897E();
}

spawnspecialqmlighting()
{
    level endon( "game_ended" );
    level waittill( "connected", var_0 );
    var_0 endon( "disconnect" );
    wait 3;

    if ( getdvarint( "spv_hub_special_qm", 0 ) == 1 )
    {
        var_1 = spawn( "script_model", ( -13312, -2992, 216 ) );
        var_1.angles = ( 348.993, 246.801, 110.334 );
        var_1 setmodel( "tag_origin" );
        _func_147( level._effect["quartermaster_rim"], var_1, "tag_origin" );
        var_2 = spawn( "script_model", ( -13029.8, -2966.69, 200 ) );
        var_2.angles = ( 1.5344, 15.2113, 82.9237 );
        var_2 setmodel( "tag_origin" );
        _func_147( level._effect["quartermaster_kick"], var_2, "tag_origin" );
    }
}

spawnspecialeventents()
{
    if ( getdvarint( "spv_hub_st_patricks_event_enabled", 0 ) == 1 )
    {
        var_0 = spawn( "script_model", ( -23398.9, -3078.1, -267.2 ) );
        var_0 setmodel( "hub_theme_st_patricks_15" );
        var_1 = spawn( "script_model", ( -23398.9, -3078.1, -267.2 ) );
        var_1 setmodel( "hub_theme_st_patricks_16" );
        var_2 = spawn( "script_model", ( 496.5, 988.1, -14 ) );
        var_2 setmodel( "hub_theme_st_patricks_03" );
        var_2.angles = ( 0.564662, 359.989, -1.12971 );
        var_3 = spawn( "script_model", ( -23397.5, -3983.5, -31.5 ) );
        var_3 setmodel( "shamrock_flag_phys" );
        var_3.angles = ( 0, 90, 0 );
        var_4 = spawn( "script_model", ( -23270, -4112.5, 48 ) );
        var_4 setmodel( "ireland_flag_phys" );
        var_4.angles = ( 0, 90, 0 );
    }
}
