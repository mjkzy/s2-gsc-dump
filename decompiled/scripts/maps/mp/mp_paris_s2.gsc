// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level.add_bcs_location_mappings_callback = ::add_bcs_location_mappings_callback;
    maps\mp\mp_paris_s2_precache::main();
    maps\createart\mp_paris_s2_art::main();
    maps\mp\mp_paris_s2_fx::main();
    _id_0483::main();
    maps\mp\mp_paris_s2_lighting::main();
    maps\mp\mp_paris_s2_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_paris_s2" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_5A7C = "mp_paris_s2_killstreak";
    level._id_5A6B = "mp_paris_s2_killstreak";
    level._id_47CD = "mp_paris_s2_glide1";
    level._id_47CE = "mp_paris_s2_glide2";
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
    _func_142( "tank_convoy_rumble_low" );
    thread animate_tanks();
}

animate_tanks()
{
    var_0 = getentarray( "tank_scripted_node", "targetname" );

    foreach ( var_2 in var_0 )
    {
        var_3 = spawn( "script_model", var_2.origin );
        var_3 setmodel( "ger_tank_panzer_iv_base_01_mp_paris" );
        var_3 _meth_8495( "mp_paris_tank_convoy_anim_01", var_2.origin, var_2.angles );
        var_3 thread rumbletankloop();
        var_3 _id_0378::_id_8D74( "aud_tank_drive" );
        wait( _func_0A5( 6, 16 ) );
    }
}

rumbletankloop()
{
    level endon( "game_ended" );

    for (;;)
    {
        _func_1BB( "tank_convoy_rumble_low", self.origin );
        _func_17F( 0.1, 1, self.origin, 650 );
        wait 0.5;
    }
}

add_bcs_location_mappings_callback()
{
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_apartments", "mp_par_apartments" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_couch", "mp_par_couch" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_downstairs_window", "mp_par_downstairs_window" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_sedan", "mp_par_sedan" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_mp_par_window", "mp_par_window" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_archway", "mp_par_archway" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_butcher_shop", "mp_par_butcher_shop" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_crates", "mp_par_crates" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_gate", "mp_par_gate" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_street", "mp_par_street" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_tank", "mp_par_tank" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_road", "mp_par_road" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_balcony", "mp_par_balcony" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_courtyard", "mp_par_courtyard" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_stairs", "mp_par_stairs" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_alley", "mp_par_alley" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_truck", "mp_par_truck" );
    common_scripts\_bcs_location_trigs::add_bcs_location_mapping( "trigger_multiple_bcs_dlc_mp_par_vehicles", "mp_par_vehicles" );
}
