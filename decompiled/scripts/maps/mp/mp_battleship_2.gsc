// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_049C::main();
    _id_0404::main();
    maps\mp\mp_battleship_2_fx::main();
    _id_0483::main();
    maps\mp\mp_battleship_2_lighting::main();
    maps\mp\mp_battleship_2_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_battleship_2" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_5A7C = "mp_battleship_2_killstreak";
    level._id_5A6B = "mp_battleship_2_killstreak";
    level._id_47CD = "mp_battleship_2_glide1";
    level._id_47CE = "mp_battleship_2_glide2";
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
    level._id_7C62 = 8000;
    thread _id_89F9();
    thread _id_6483();
    thread _id_6477();
    thread _id_648D();
    thread _id_9201();
    thread _id_71B0();
    thread _id_0E99();
    setdvar( "5260", 1 );
    setdvar( "5800", 3 );
    setdvar( "1512", "1" );
    setdvar( "3220", "20" );
    level thread onplayerconnect();
}

onplayerconnect()
{
    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread onplayerspawned();
    }
}

onplayerspawned()
{
    level endon( "game_ended" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "grenade_fire", var_0 );

        if ( isdefined( var_0 ) )
            var_0 thread _id_9B93();
    }
}

_id_9B93()
{
    self endon( "death" );
    var_0 = _func_18E( "death_trigger", "targetname" );

    if ( !isdefined( var_0 ) )
        return;

    while ( isdefined( self ) )
    {
        if ( self istouching( var_0 ) )
            self delete();

        waitframe();
    }
}

_id_0E99()
{
    var_0 = _func_18E( "scavanger_yacht", "targetname" );
    var_1 = _func_18E( "scavanger_ketch", "targetname" );
    var_2 = _func_18E( "sunken_front", "targetname" );
    var_3 = _func_18E( "sunken_back", "targetname" );
    var_0 thread _id_AA88();
    var_1 thread _id_AA88();
    var_2 thread _id_AA88();
    var_3 thread _id_AA88();
    thread _id_29B8( var_2, var_3, var_0, var_1 );
    var_0 _meth_8278( "bsh_yacht_scavanger_anim" );
    var_1 _meth_8278( "bsh_ketch_scavanger_anim" );
    var_2 _meth_8278( "bsh_destroyer_front_sunken_anim" );
    var_3 _meth_8278( "bsh_destroyer_back_sunken_anim" );
}

_id_8B09( var_0 )
{
    var_0.angles = ( -1, 0, -12 );
    var_0 thread _id_AA88();
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "damaged_ship_parent" ), var_0, "TAG_ORIGIN" );
}

_id_084E( var_0 )
{
    var_1 = 360;
    var_2 = 30000;
    var_0 _id_AA88();
    waitframe();

    while ( isdefined( var_0 ) )
    {
        var_0._id_99D9 _meth_82B2( var_2, var_1, 4, 4 );
        wait( var_1 );
        var_0._id_99D9 _meth_82B2( var_2 * -1, var_1, 4, 4 );
        wait( var_1 );
    }
}

_id_2B69( var_0 )
{
    var_1 = 360;
    var_2 = 30000;
    var_0 thread _id_AA88();
    waitframe();

    while ( isdefined( var_0 ) )
    {
        var_0._id_99D9 _meth_82B2( var_2 * -1, var_1, 4, 4 );
        wait( var_1 );
        var_0._id_99D9 _meth_82B2( var_2, var_1, 4, 4 );
        wait( var_1 );
    }
}

_id_6DDC( var_0 )
{
    var_1 = 30;
    var_2 = 1000;
    var_0 thread _id_AA88();
    wait( _func_0A3( 5 ) );
    var_3 = randomint( 2 ) * 2 - 1;

    while ( isdefined( var_0 ) )
    {
        var_0._id_99D9 _meth_82B2( var_2 * var_3, var_1, 3, 3 );
        wait( var_1 );
        var_0._id_99D9 _meth_82B2( var_2 * var_3 * -1, var_1, 3, 3 );
        wait( var_1 );
    }
}

_id_6477()
{
    var_0 = _func_18E( "cliffs_01", "targetname" );
    var_0 thread _id_AA88();
    var_0 _meth_8278( "bsh_vista_cliff_01_anim" );
}

_id_648D()
{
    var_0 = _func_18E( "skydome", "targetname" );
    var_0 _id_AA88();
}

_id_9201()
{
    var_0 = 0.5;
    var_1 = 2.0;
    var_2 = _func_18E( "explosion_loc", "targetname" );
    var_2 _id_AA88();
    wait 3;
    var_3 = 0;

    for (;;)
    {
        var_4 = _func_0A4( 1, 4 );

        for ( var_5 = _func_0A4( 0, 24 ); var_5 == var_3; var_5 = _func_0A4( 0, 24 ) )
        {

        }

        var_3 = var_5;
        var_6 = "mp_bat_vista_moving_water_explosion_" + var_4;
        var_7 = "explosion_loc_" + var_5;
        _func_147( common_scripts\utility::_id_44F5( var_6 ), var_2, var_7 );
        wait( _func_0A5( var_0, var_1 ) );
    }
}

_id_71B0()
{
    waitframe();
    var_0 = _func_18E( "explosion_loc", "targetname" );
    _func_147( common_scripts\utility::_id_44F5( "fx_sunflare_mp_battleship_01" ), var_0, "sunflare_loc" );
}

_id_6483()
{
    var_0 = _func_18E( "ocean", "targetname" );
    var_0 thread _id_AA88();
}

_id_89F9()
{
    level._id_A983 = 8;
    level._id_99D8 = 2.5;
    level._id_99D9 = common_scripts\utility::_id_8FFC();
    level._id_99D9.angles = ( 0, 0, 0 );
    level._id_99D9.origin = ( 0, 0, 2032 );
    wait 0.2;
    level._id_99D9.angles = ( 0, 0, -0.5 * level._id_99D8 );
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_vista_fog" ), level._id_99D9, "tag_origin" );
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_vista_lct_transport" ), level._id_99D9, "tag_origin" );
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_vista_arkansas" ), level._id_99D9, "tag_origin" );
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_vista_attack_transport" ), level._id_99D9, "tag_origin" );

    while ( isdefined( self ) )
    {
        var_0 = _func_21F( "bship_gravity_tilt_scrp", "targetname" );
        level._id_99D9 _meth_82B8( ( 0, 0, level._id_99D8 ), level._id_A983, level._id_A983 / 2, level._id_A983 / 2 );
        _id_0378::_id_8D74( "if_the_boat_is_a_rockin_dont_come_a_knockin", "interior" );
        _func_213( 20 );

        foreach ( var_2 in var_0 )
            var_2 _meth_83FA( "tiltstates", "tilt1" );

        wait( level._id_A983 );
        level._id_99D9 _meth_82B8( ( 0, 0, -1 * level._id_99D8 ), level._id_A983, level._id_A983 / 2, level._id_A983 / 2 );
        _id_0378::_id_8D74( "if_the_boat_is_a_rockin_dont_come_a_knockin", "interior" );
        _func_213( 10 );

        foreach ( var_2 in var_0 )
            var_2 _meth_83FA( "tiltstates", "tilt2" );

        wait( level._id_A983 );
    }
}

_id_AA88()
{
    self _meth_8055( level._id_99D9, "tag_origin" );
}

_id_29B8( var_0, var_1, var_2, var_3 )
{
    wait 2;
    maps\mp\_utility::_id_74A3( common_scripts\utility::_id_44F5( "mp_bat_vista_burning_ship_large" ), var_0, "TAG_FX_sunken1_smoke_01", -90 );
    waitframe();
    maps\mp\_utility::_id_74A3( common_scripts\utility::_id_44F5( "mp_bat_boat_smk_med_vista" ), var_0, "TAG_FX_sunken1_smoke_04", -10 );
    waitframe();
    maps\mp\_utility::_id_74A3( common_scripts\utility::_id_44F5( "mp_bat_boat_smk_med_vista" ), var_1, "TAG_FX_sunken1_smoke_07", -10 );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_0, "TAG_FX_sunken1_splashes_1" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_0, "TAG_FX_sunken1_splashes_2" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_0, "TAG_FX_sunken1_splashes_3" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_0, "TAG_FX_sunken1_splashes_4" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_0, "TAG_FX_sunken1_splashes_5" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_0, "TAG_FX_sunken1_splashes_6" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_1, "TAG_FX_sunken1_splashes_7" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_1, "TAG_FX_sunken1_splashes_8" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_1, "TAG_FX_sunken1_splashes_9" );
    maps\mp\_utility::_id_74A3( common_scripts\utility::_id_44F5( "mp_bat_boat_smk_lrg_vista" ), var_1, "TAG_FX_sunken2_smoke_01", -30 );
    maps\mp\_utility::_id_74A3( common_scripts\utility::_id_44F5( "mp_bat_boat_smk_med_vista" ), var_1, "TAG_FX_sunken2_smoke_02", -10 );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_1, "TAG_FX_sunken2_splashes_1" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_1, "TAG_FX_sunken2_splashes_2" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_1, "TAG_FX_sunken2_splashes_3" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_1, "TAG_FX_sunken2_splashes_4" );
    waitframe();
    maps\mp\_utility::_id_74A3( common_scripts\utility::_id_44F5( "mp_bat_boat_smk_lrg_vista" ), var_0, "TAG_FX_sunken3_smoke_03", -30 );
    maps\mp\_utility::_id_74A3( common_scripts\utility::_id_44F5( "mp_bat_boat_smk_med_vista" ), var_0, "TAG_FX_sunken3_smoke_01", -10 );
    maps\mp\_utility::_id_74A3( common_scripts\utility::_id_44F5( "mp_bat_boat_smk_med_vista" ), var_0, "TAG_FX_sunken3_smoke_05", -10 );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_0, "TAG_FX_sunken3_splashes_1" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_0, "TAG_FX_sunken3_splashes_2" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_0, "TAG_FX_sunken3_splashes_3" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_0, "TAG_FX_sunken3_splashes_4" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_0, "TAG_FX_sunken3_splashes_5" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_0, "TAG_FX_sunken3_splashes_6" );
    waitframe();
    maps\mp\_utility::_id_74A3( common_scripts\utility::_id_44F5( "mp_bat_boat_smk_lrg_vista" ), var_1, "TAG_FX_sunken4_smoke_03", -30 );
    maps\mp\_utility::_id_74A3( common_scripts\utility::_id_44F5( "mp_bat_boat_smk_med_vista" ), var_1, "TAG_FX_sunken4_smoke_04", -10 );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_1, "TAG_FX_sunken4_splashes_1" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_1, "TAG_FX_sunken4_splashes_2" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_1, "TAG_FX_sunken4_splashes_3" );
    waitframe();
    _func_147( common_scripts\utility::_id_44F5( "mp_bat_sunken_ship_splashes" ), var_1, "TAG_FX_sunken4_splashes_4" );
}
