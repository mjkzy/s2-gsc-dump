// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_04B3::main();
    _id_041A::main();
    maps\mp\mp_london_fx::main();
    _id_0483::main();
    maps\mp\mp_london_lighting::main();
    maps\mp\mp_london_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_london" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_5A7C = "mp_london_killstreak";
    level._id_5A6B = "mp_london_killstreak";
    level._id_47CD = "mp_london_glide1";
    level._id_47CE = "mp_london_glide2";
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
    _id_0496::init();
    level thread onplayerconnect();
    thread _id_0E99();
    _id_877E();
    setup_tri_filtering_settings();
    setup_ctf_flag_offsets();
    var_0 = getentarray( "mp_artillery", "classname" );

    foreach ( var_2 in var_0 )
    {
        if ( var_2.origin[0] == -7104 && var_2.origin[1] == -752 && var_2.origin[2] == 60 )
        {
            var_2.origin = ( -6384, -1312, 924 );
            continue;
        }

        if ( var_2.origin[0] == 7088 && var_2.origin[1] == -768 && var_2.origin[2] == 80 )
            var_2.origin = ( 6560, -1664, 992 );
    }
}

setup_ctf_flag_offsets()
{
    level.allies_ctf_flag_offset = ( 64, 0, 0 );
    level.axis_ctf_flag_offset = ( -64, 0, 0 );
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
    var_0 = _func_18E( "grenade_death_trigger", "targetname" );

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
    waitframe();
    var_0 = _func_18E( "yacht", "targetname" );
    var_1 = _func_18E( "steamer", "targetname" );
    _func_147( common_scripts\utility::_id_44F5( "lon_boat_wake_01" ), var_1, "boat" );
    _func_147( common_scripts\utility::_id_44F5( "lon_boat_smk_02" ), var_1, "tag_fx_smoke" );

    if ( isdefined( var_0 ) )
        var_0 _meth_8278( "lon_boat_yacht_anim_01" );

    if ( isdefined( var_1 ) )
        var_1 _meth_8278( "lon_boat_steamer_anim_01" );
}

_id_877E()
{
    level._id_14F4 = [];
    level._id_14F4[0] = ( -1659, -1059, 316 );
    level._id_14F4[1] = ( -1527, -332, 316 );
}

setup_tri_filtering_settings()
{
    setdvar( "r_gpuTriangleDepthFiltering", 0 );
}
