// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level.add_bcs_location_mappings_callback = ::add_bcs_location_mappings_callback;
    maps\mp\mp_prague_precache::main();
    maps\createart\mp_prague_art::main();
    maps\mp\mp_prague_fx::main();
    _id_0483::main();
    maps\mp\mp_prague_lighting::main();
    maps\mp\mp_prague_aud::main();
    _id_0496::init();
    _id_0472::_id_8A2F( "compass_map_mp_prague" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_6C5F = "mp_prague_osp";
    level._id_6C5E = "mp_prague_osp";
    level._id_3445 = "mp_prague_drone";
    level._id_343A = "mp_prague_drone";
    level._id_A853 = "mp_prague_warbird";
    level._id_A852 = "mp_prague_warbird";
    level._id_5A7C = "mp_prague_killstreak";
    level._id_5A6B = "mp_prague_killstreak";
    level._id_47CD = "mp_prague_glide1";
    level._id_47CE = "mp_prague_glide2";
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
    setperformancedvars();
    level thread rotatewaterwheel();
}

rotatewaterwheel()
{
    level endon( "game_ended" );
    var_0 = 1800;
    var_1 = _func_18E( "water_wheel", "targetname" );

    for (;;)
    {
        var_1 _meth_82C0( ( -2, 0, 0 ), var_0 );
        wait( var_0 );
    }
}

setperformancedvars()
{
    setdvar( "293", "800" );
    setdvar( "5298", "300" );
}

add_bcs_location_mappings_callback()
{
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_columns", "mp_prag_columns" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_sandbags", "mp_prag_sandbags" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_stairwell", "mp_prag_stairwell" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_upstairs_window", "mp_prag_upstairs_window" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_window", "mp_prag_window" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_archway", "mp_prag_archway" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_street", "mp_prag_street" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_tree", "mp_prag_tree" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_road", "mp_prag_road" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_balcony", "mp_prag_balcony" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_stairs", "mp_prag_stairs" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_ambulance", "mp_prag_ambulance" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_statue", "mp_prag_statue" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_headquarters", "mp_prag_headquarters" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_loading_dock", "mp_prag_loading_dock" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_truck", "mp_prag_truck" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_prag_vehicles", "mp_prag_vehicles" );
}
