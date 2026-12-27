// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_2E6F()
{
    var_0 = 0.1;
    var_1 = 0.05;
    _id_0360::_id_13CA( "detroit_music" );
    _id_0360::_id_13BB( "env_low_intensity", [ [ 0.0, 1.0 ], [ 0.25, 0.5 ], [ 1.0, 0.0 ] ] );
    _id_0360::_id_13BB( "env_high_intensity", [ [ 0.0, 0.0 ], [ 0.25, 0.75 ], [ 1.0, 1.0 ] ] );
    _id_0360::_id_13C5( 5.0, var_0, var_1 );
    _id_0360::_id_13C6( "mus_dtrt_refugee_camp" );
    _id_0360::_id_13C9( "ams_intensity" );
    _id_0360::_id_13C1( "volume", "env_low_intensity" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "mus_dtrt_school" );
    _id_0360::_id_13C9( "ams_intensity" );
    _id_0360::_id_13C1( "volume", "env_low_intensity" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "mus_dtrt_low_tension1" );
    _id_0360::_id_13C9( "ams_intensity" );
    _id_0360::_id_13C1( "volume", "env_low_intensity" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "mus_dtrt_low_tension2" );
    _id_0360::_id_13C9( "ams_intensity" );
    _id_0360::_id_13C1( "volume", "env_low_intensity" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "mus_dtrt_low_tension3" );
    _id_0360::_id_13C9( "ams_intensity" );
    _id_0360::_id_13C1( "volume", "env_low_intensity" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "mus_dtrt_generic_combat" );
    _id_0360::_id_13C9( "ams_intensity" );
    _id_0360::_id_13C1( "volume", "env_high_intensity" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13D5();
    _id_0360::_id_13C7();
    _id_0360::_id_13D7();
    _id_0360::_id_13C3();
    _id_0360::_id_13C4( "to_refugee_camp", ::_id_9A59 );
    _id_0360::_id_13BE( [ "mus_dtrt_refugee_camp", "mus_dtrt_generic_combat" ] );
    _id_0360::_id_13D4();
    _id_0360::_id_13C4( "to_school1", ::_id_9A5F );
    _id_0360::_id_13BE( [ "mus_dtrt_low_tension1", "mus_dtrt_generic_combat" ] );
    _id_0360::_id_13D4();
    _id_0360::_id_13C4( "to_school2", ::_id_9A60 );
    _id_0360::_id_13BE( [ "mus_dtrt_low_tension2", "mus_dtrt_generic_combat" ] );
    _id_0360::_id_13D4();
    _id_0360::_id_13C4( "to_school3", ::_id_9A61 );
    _id_0360::_id_13BE( [ "mus_dtrt_low_tension3", "mus_dtrt_generic_combat" ] );
    _id_0360::_id_13D4();
    _id_0360::_id_13D3();
    _id_0360::_id_13CB( 0.25, 50 );
    _id_0360::_id_13CD( "main_group", "refugee_camp", "to_refugee_camp" );
    _id_0360::_id_13CC( "refugee_camp" );
    _id_0360::_id_13C2( "school1", "to_school1" );
    _id_0360::_id_13C2( "school2", "to_school2" );
    _id_0360::_id_13C2( "school3", "to_school3" );
    _id_0360::_id_13DC();
    _id_0360::_id_13CC( "school1" );
    _id_0360::_id_13C2( "school2", "to_school2" );
    _id_0360::_id_13C2( "school3", "to_school3" );
    _id_0360::_id_13C2( "refugee_camp", "to_refugee_camp" );
    _id_0360::_id_13DC();
    _id_0360::_id_13CC( "school2" );
    _id_0360::_id_13C2( "school1", "to_school1" );
    _id_0360::_id_13C2( "school3", "to_school3" );
    _id_0360::_id_13C2( "refugee_camp", "to_refugee_camp" );
    _id_0360::_id_13DC();
    _id_0360::_id_13CC( "school3" );
    _id_0360::_id_13C2( "school1", "to_school1" );
    _id_0360::_id_13C2( "school2", "to_school2" );
    _id_0360::_id_13C2( "refugee_camp", "to_refugee_camp" );
    _id_0360::_id_13DC();
    _id_0360::_id_13DD();
    _id_0360::_id_13DB();
    _id_0360::_id_13DA();
}

_id_9A59( var_0, var_1 )
{
    return _id_035C::_id_0DBF() == "refugee_camp";
}

_id_9A5F( var_0, var_1 )
{
    return _id_035C::_id_0DBF() == "school1";
}

_id_9A60( var_0, var_1 )
{
    return _id_035C::_id_0DBF() == "school2";
}

_id_9A61( var_0, var_1 )
{
    return _id_035C::_id_0DBF() == "school3";
}

_id_A55A()
{
    var_0 = 0.65;
    var_1 = 0.75;
    var_2 = 0.0;
    var_3 = 1.0;
    var_4 = 0.5;
    var_5 = 0.6;
    var_6 = 0.7;
    var_7 = 0.8;
    var_8 = 0;
    var_9 = 1.0;
    var_10 = 0.3;
    var_11 = 1.0;
    var_12 = 0;
    var_13 = 1.0;
    var_14 = 0.2;
    var_15 = 1.0;
    var_16 = 0;
    var_17 = 1.0;
    var_18 = 0.1;
    var_19 = 1.0;
    var_20 = 0.0;
    var_21 = 1.0;
    var_22 = 0.0;
    var_23 = 1.0;
    var_24 = 0.15;
    var_25 = 1.0;
    _id_0360::_id_13CA( "virus1", ::_id_A634 );
    _id_0360::_id_13C5( 5.0, 0.1, 0.05 );
    _id_0360::_id_13C6( "virus1_mix1" );
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "virus1_mix2" );
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "virus1_tilbell" );
    _id_0360::_id_13C9( "ams_intensity" );
    _id_0360::_id_13C1( "volume", "virus1_tilbell_i2vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "virus1_bigshufl" );
    _id_0360::_id_13C9( "ams_intensity" );
    _id_0360::_id_13C1( "volume", "virus1_bigshufl_i2vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "virus1_tribelgruv" );
    _id_0360::_id_13C9( "ams_intensity" );
    _id_0360::_id_13C1( "volume", "virus1_tribelgruv_i2vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "virus1_bsgprc1" );
    _id_0360::_id_13C9( "ams_intensity" );
    _id_0360::_id_13C1( "volume", "virus1_bsgprc1_i2vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "virus1_bsgprc2" );
    _id_0360::_id_13C9( "ams_intensity" );
    _id_0360::_id_13C1( "volume", "virus1_bsgprc2_i2vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "virus1_badbrain" );
    _id_0360::_id_13C9( "ams_intensity" );
    _id_0360::_id_13C1( "volume", "virus1_badbrain_i2vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13D5();
    _id_0360::_id_13C7();
    _id_0360::_id_13D7();
    _id_0360::_id_13C3();
    _id_0360::_id_13C4( "to_mix1", ::_id_A62F );
    _id_0360::_id_13BE( [ "virus1_mix1" ] );
    _id_0360::_id_13BD( ::_id_A632 );
    _id_0360::_id_13D4();
    _id_0360::_id_13C4( "to_mix2", ::_id_A630 );
    _id_0360::_id_13BE( [ "virus1_mix2" ] );
    _id_0360::_id_13BD( ::_id_A633 );
    _id_0360::_id_13D4();
    _id_0360::_id_13C4( "to_adaptive", ::_id_A62E );
    _id_0360::_id_13BE( [ "virus1_tilbell", "virus1_bigshufl", "virus1_badbrain", "virus1_tribelgruv", "virus1_bsgprc1", "virus1_bsgprc2" ] );
    _id_0360::_id_13BD( ::_id_A631 );
    _id_0360::_id_13D4();
    _id_0360::_id_13D3();
    _id_0360::_id_13CB( 0.25, 50 );
    _id_0360::_id_13CD( "main_group", "mix1", "to_mix1" );
    _id_0360::_id_13CC( "mix1" );
    _id_0360::_id_13C2( "mix2", "to_mix2" );
    _id_0360::_id_13C2( "adaptive", "to_adaptive" );
    _id_0360::_id_13DC();
    _id_0360::_id_13CC( "mix2" );
    _id_0360::_id_13C2( "mix1", "to_mix1" );
    _id_0360::_id_13C2( "adaptive", "to_adaptive" );
    _id_0360::_id_13DC();
    _id_0360::_id_13CC( "adaptive" );
    _id_0360::_id_13C2( "mix1", "to_mix1" );
    _id_0360::_id_13C2( "mix2", "to_mix2" );
    _id_0360::_id_13DC();
    _id_0360::_id_13DD();
    _id_0360::_id_13DB();
    _id_0360::_id_13BB( "virus1_bsgprc2_i2vol", [ [ var_0, var_2 ], [ var_1, var_3 ] ] );
    _id_0360::_id_13BB( "virus1_bsgprc1_i2vol", [ [ var_4, var_8 ], [ var_5, var_9 ], [ var_6, var_9 ], [ var_7, var_8 ] ] );
    _id_0360::_id_13BB( "virus1_bigshufl_i2vol", [ [ var_10, var_12 ], [ var_11, var_13 ] ] );
    _id_0360::_id_13BB( "virus1_tribelgruv_i2vol", [ [ var_14, var_16 ], [ var_15, var_17 ] ] );
    _id_0360::_id_13BB( "virus1_tilbell_i2vol", [ [ 0, 0 ], [ var_18, var_20 ], [ var_19, var_21 ] ] );
    _id_0360::_id_13BB( "virus1_badbrain_i2vol", [ [ var_22, var_24 ], [ var_23, var_25 ] ] );
    _id_0360::_id_13DA();
}

_id_A634( var_0 )
{

}

_id_A62F( var_0, var_1 )
{
    return _id_035C::_id_0DBF() == "mix1";
}

_id_A630( var_0, var_1 )
{
    return _id_035C::_id_0DBF() == "mix2";
}

_id_A62E( var_0, var_1 )
{
    return _id_035C::_id_0DBF() == "adaptive";
}

_id_A632( var_0 )
{
    _id_0360::_id_13E2( 1.0, 3.0 );
}

_id_A633( var_0 )
{
    _id_0360::_id_13E2( 1.0, 3.0 );
}

_id_A631( var_0 )
{
    _id_0360::_id_13E2( 1.0, 3.0 );
}

_id_1CD5()
{
    _id_0360::_id_13CA( "bsgods_preset", ::_id_1CD6 );
    _id_0360::_id_13C5( 3.0, 0.08, 0.08 );
    _id_0360::_id_13C6( "mus_sfa_street_breakdown", 3.1 );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "intro_loop_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "bsgods_prc_lyr1" );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "bsgods_prc_lyr1_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "bsgods_prc_lyr2" );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "bsgods_prc_lyr2_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "bsgods_prc_lyr3" );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "bsgods_prc_lyr3_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "bsgods_lps_lyr1" );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "bsgods_lps_lyr1_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "bsgods_lps_lyr2" );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "bsgods_lps_lyr2_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "bsgods_lps_lyr3" );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "bsgods_lps_lyr3_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "bsgods_lps_lyr4" );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "bsgods_lps_lyr4_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "bsgods_lps_lyr5" );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "bsgods_lps_lyr5_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "bsgods_atm_lyr2" );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "bsgods_atm_lyr1_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13C6( "bsgods_ris_lyr1" );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "bsgods_ris_lyr1_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D6();
    _id_0360::_id_13D5();
    _id_0360::_id_13C7();
    _id_0360::_id_13C8( "bsgods_prc_hit1", "bsgods_prc_hit_duck_envelope", undefined, 0.25, 0 );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "bsgods_prc_hit_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D8();
    _id_0360::_id_13C8( "bsgods_prc_hit2", "bsgods_prc_hit_duck_envelope", undefined, 0.25, 0 );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed" );
    _id_0360::_id_13C1( "volume", "bsgods_prc_hit_speed_to_vol" );
    _id_0360::_id_13D9();
    _id_0360::_id_13D8();
    _id_0360::_id_13D7();
    _id_0360::_id_13C3();
    _id_0360::_id_13C4( "to_state_intro", ::_id_1CD2, [ "ams_proxy_vehicle_speed" ] );
    _id_0360::_id_13BE( [ "mus_sfa_street_breakdown" ] );
    _id_0360::_id_13C0( "bsgods_prc_hit1" );
    _id_0360::_id_13D4();
    _id_0360::_id_13C4( "to_state_driving", ::_id_1CD1 );
    _id_0360::_id_13BE( [ "bsgods_prc_lyr1", "bsgods_prc_lyr2", "bsgods_prc_lyr3", "bsgods_lps_lyr1", "bsgods_lps_lyr2", "bsgods_lps_lyr3", "bsgods_lps_lyr4", "bsgods_lps_lyr5", "bsgods_atm_lyr2", "bsgods_ris_lyr1" ] );
    _id_0360::_id_13C0( "bsgods_prc_hit1" );
    _id_0360::_id_13BD( ::_id_1CD3 );
    _id_0360::_id_13BC( ::_id_1CD4 );
    _id_0360::_id_13C9( "ams_proxy_vehicle_speed", 0.025, 0.025 );
    _id_0360::_id_13D9();
    _id_0360::_id_13D4();
    _id_0360::_id_13D3();
    _id_0360::_id_13CB( 0.25, 50 );
    _id_0360::_id_13CD( "main_group", "state_driving", "to_state_driving" );
    _id_0360::_id_13CC( "state_intro" );
    _id_0360::_id_13C2( "state_driving", "to_state_driving" );
    _id_0360::_id_13DC();
    _id_0360::_id_13CC( "state_driving" );
    _id_0360::_id_13C2( "state_intro", "to_state_intro" );
    _id_0360::_id_13DC();
    _id_0360::_id_13DD();
    _id_0360::_id_13DB();
    _id_0360::_id_13BB( "intro_loop_speed_to_vol", [ [ 0.0, 1.0 ], [ 60.0, 1.0 ] ] );
    var_0 = [ 0.0, 0.166, 0.333, 0.5, 0.666, 0.833, 1.0 ];
    _id_0360::_id_13BB( "bsgods_prc_lyr1_speed_to_vol", [ [ 0 + 60 * var_0[0], 1.0 ], [ 0 + 60 * var_0[2], 1.0 ], [ 0 + 60 * var_0[3], 0.0 ] ] );
    _id_0360::_id_13BB( "bsgods_prc_lyr2_speed_to_vol", [ [ 0 + 60 * var_0[1], 0.0 ], [ 0 + 60 * var_0[2], 1.0 ], [ 0 + 60 * var_0[4], 1.0 ], [ 0 + 60 * var_0[5], 0.0 ] ] );
    _id_0360::_id_13BB( "bsgods_prc_lyr3_speed_to_vol", [ [ 0 + 60 * var_0[3], 0.0 ], [ 0 + 60 * var_0[4], 1.0 ], [ 0 + 60 * var_0[6], 1.0 ] ] );
    _id_0360::_id_13BB( "bsgods_prc_hit_speed_to_vol", [ [ 0.0, 0.5 ], [ 60.0, 0.5 ] ] );
    var_0 = [ 0.0, 0.166, 0.333, 0.5, 0.666, 0.833, 1.0 ];
    _id_0360::_id_13BB( "bsgods_lps_lyr1_speed_to_vol", [ [ 0 + 60 * var_0[0], 1.0 ], [ 0 + 60 * var_0[1], 1.0 ], [ 0 + 60 * var_0[2], 1.0 ], [ 0 + 60 * var_0[2] + 0.1, 0.0 ] ] );
    _id_0360::_id_13BB( "bsgods_lps_lyr2_speed_to_vol", [ [ 0 + 60 * var_0[2] - 0.1, 0.0 ], [ 0 + 60 * var_0[2], 1.0 ], [ 0 + 60 * var_0[3], 1.0 ], [ 0 + 60 * var_0[3] + 0.1, 0.0 ] ] );
    _id_0360::_id_13BB( "bsgods_lps_lyr3_speed_to_vol", [ [ 0 + 60 * var_0[3] - 0.1, 0.0 ], [ 0 + 60 * var_0[3], 1.0 ], [ 0 + 60 * var_0[4], 1.0 ], [ 0 + 60 * var_0[4] + 0.1, 0.0 ] ] );
    _id_0360::_id_13BB( "bsgods_lps_lyr4_speed_to_vol", [ [ 0 + 60 * var_0[4] - 0.1, 0.0 ], [ 0 + 60 * var_0[4], 1.0 ], [ 0 + 60 * var_0[5], 1.0 ], [ 0 + 60 * var_0[5] + 0.1, 0.0 ] ] );
    _id_0360::_id_13BB( "bsgods_lps_lyr5_speed_to_vol", [ [ 0 + 60 * var_0[5] - 0.1, 0.0 ], [ 0 + 60 * var_0[5], 1.0 ], [ 0 + 60 * var_0[6], 1.0 ] ] );
    var_0 = [ 0.0, 0.166, 0.333, 0.5, 0.666, 0.833, 1.0 ];
    _id_0360::_id_13BB( "bsgods_atm_lyr1_speed_to_vol", [ [ 0 + 60 * var_0[3], 0.0 ], [ 0 + 60 * var_0[4], 0.4 ], [ 0 + 60 * var_0[5], 0.7 ], [ 0 + 60 * var_0[6], 0.7 ] ] );
    var_0 = [ 0.8, 0.9, 1.0 ];
    _id_0360::_id_13BB( "bsgods_ris_lyr1_speed_to_vol", [ [ 0 + 60 * var_0[0], 0.0 ], [ 0 + 60 * var_0[1], 1.0 ], [ 0 + 60 * var_0[2], 1.0 ] ] );
    _id_0360::_id_13BB( "bsgods_prc_hit_duck_envelope", [ [ 0.0, 1.0 ], [ 0.05, 0.5 ], [ 0.3, 0.75 ], [ 1.12, 1.0 ] ] );
    _id_0360::_id_13DA();
}

_id_1CD6( var_0 )
{

}

_id_1CD2( var_0, var_1 )
{
    return _id_035C::_id_0DBF() == "intro";
}

_id_1CD1( var_0, var_1 )
{
    return _id_035C::_id_0DBF() == "driving";
}

_id_1CD3( var_0 )
{
    if ( !isdefined( var_0._id_9143 ) )
        var_0._id_9143 = spawnstruct();

    var_0._id_9143._id_7EA5 = 1;
    var_0._id_9143._id_7EA8 = 0;
    var_0._id_9143._id_7EA9 = 0;
    var_0._id_9143._id_7EA6 = 36;
    var_0._id_9143._id_7EA7 = 18;
    var_0._id_9143._id_10FA = 1;
    var_0._id_9143._id_10FD = 0;
    var_0._id_9143._id_10FE = 0;
    var_0._id_9143._id_10FB = 18;
    var_0._id_9143._id_10FC = 9;
    _id_0360::_id_13E3( "bsgods_ris_lyr1", var_0._id_9143._id_7EA5, 0.05 );
    var_0._id_9143._id_7EA8 = _id_0363::_id_8D4A();
    _id_0360::_id_13E3( "bsgods_atm_lyr2", var_0._id_9143._id_10FA, 0.05 );
    var_0._id_9143._id_10FD = _id_0363::_id_8D4A();
}

_id_1CD4( var_0, var_1 )
{
    var_2 = var_0["ams_proxy_vehicle_speed"];

    if ( var_2 > 45.0 )
    {
        var_3 = 4.0;
        var_4 = _id_0363::_id_8D4A() - var_1._id_9143._id_7EA8;

        if ( var_1._id_9143._id_7EA5 && var_4 > var_1._id_9143._id_7EA6 )
        {
            _id_0360::_id_13E3( "bsgods_ris_lyr1", 0, var_3 );
            var_1._id_9143._id_7EA5 = 0;
            var_1._id_9143._id_7EA8 = _id_0363::_id_8D4A();
        }
        else if ( !var_1._id_9143._id_7EA5 && var_4 > var_1._id_9143._id_7EA7 )
        {
            _id_0360::_id_13E3( "bsgods_ris_lyr1", 1, var_3 );
            var_1._id_9143._id_7EA5 = 1;
            var_1._id_9143._id_7EA8 = _id_0363::_id_8D4A();
        }
    }
    else if ( !var_1._id_9143._id_7EA5 )
    {
        var_1._id_9143._id_7EA5 = 1;
        _id_0360::_id_13E3( "bsgods_ris_lyr1", var_1._id_9143._id_7EA5, 1.0 );
        var_1._id_9143._id_7EA8 = _id_0363::_id_8D4A();
    }

    if ( var_2 > 30.0 )
    {
        var_3 = 2.0;
        var_4 = _id_0363::_id_8D4A() - var_1._id_9143._id_10FD;

        if ( var_1._id_9143._id_10FA && var_4 > var_1._id_9143._id_10FB )
        {
            _id_0360::_id_13E3( "bsgods_atm_lyr2", 0, var_3 );
            var_1._id_9143._id_10FA = 0;
            var_1._id_9143._id_10FD = _id_0363::_id_8D4A();
            return;
        }

        if ( !var_1._id_9143._id_10FA && var_4 > var_1._id_9143._id_10FC )
        {
            _id_0360::_id_13E3( "bsgods_atm_lyr2", 1, var_3 );
            var_1._id_9143._id_10FA = 1;
            var_1._id_9143._id_10FD = _id_0363::_id_8D4A();
            return;
        }

        return;
    }
    else if ( !var_1._id_9143._id_10FA )
    {
        var_1._id_9143._id_10FA = 1;
        _id_0360::_id_13E3( "bsgods_atm_lyr2", var_1._id_9143._id_10FA, 1.0 );
        var_1._id_9143._id_10FD = _id_0363::_id_8D4A();
    }
}

_id_1361( var_0, var_1 )
{
    _id_0359::_id_12A8( "CALLING MUSIC_MOODS PRESET USING OLD METHOD!" );
}

_id_135F( var_0, var_1 )
{
    _id_0359::_id_12A8( "CALLING MUSIC_CUE_GROUPS PRESET USING OLD METHOD!" );
}

_id_1360( var_0, var_1 )
{
    _id_0359::_id_12A8( "CALLING MUSIC_CUES PRESET USING OLD METHOD!" );
}
