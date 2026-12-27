// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    maps\mp\mp_v2_rocket_02_precache::main();
    maps\createart\mp_v2_rocket_02_art::main();
    maps\mp\mp_v2_rocket_02_fx::main();
    _id_0483::main();
    maps\mp\mp_v2_rocket_02_lighting::main();
    maps\mp\mp_v2_rocket_02_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_v2_rocket_02" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_6C5F = "mp_v2_rocket_02_osp";
    level._id_6C5E = "mp_v2_rocket_02_osp";
    level._id_3445 = "mp_v2_rocket_02_drone";
    level._id_343A = "mp_v2_rocket_02_drone";
    level._id_A853 = "mp_v2_rocket_02_warbird";
    level._id_A852 = "mp_v2_rocket_02_warbird";
    level._id_6C5F = "mp_v2_rocket_01_osp";
    level._id_6C5E = "mp_v2_rocket_01_osp";
    level._id_3445 = "mp_v2_rocket_01_drone";
    level._id_343A = "mp_v2_rocket_01_drone";
    level._id_A853 = "mp_v2_rocket_01_warbird";
    level._id_A852 = "mp_v2_rocket_01_warbird";
    level._id_5A7C = "mp_v2_rocket_02_killstreak";
    level._id_5A6B = "mp_v2_rocket_02_killstreak";
    level._id_47CD = "mp_v2_rocket_02_glide1";
    level._id_47CE = "mp_v2_rocket_02_glide2";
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
    thread animate_tanks();
    thread animate_trucks();
    thread deletepostshipents();
    level.alarmarray = getentarray( "alarm_red", "targetname" );

    if ( level.gametype != "prop" )
        thread rocketengine();

    if ( isdefined( level.alarmarray ) )
        thread hidealarmmeshes();

    level waittill( "matchStartTimer" );
    _func_213( 4 );
    setdvar( "5800", 3 );
    thread alarm_off();
}

deletepostshipents()
{
    wait 1;
    var_0 = 0;
    var_1 = 3;
    var_2 = getentarray( "script_model", "classname" );
    var_2 = common_scripts\utility::array_randomize( var_2 );

    foreach ( var_4 in var_2 )
    {
        if ( isdefined( var_4.model ) && _func_031( var_4.model ) )
        {
            if ( var_4.model == "mp_lase2_dyn_chain_quater" || var_4.model == "v2_rocket_windsock_01" )
            {
                var_0++;

                if ( var_0 == var_1 )
                {
                    var_0 = 0;
                    continue;
                }

                var_4 delete();
            }
        }
    }

    var_6 = getentarray( "script_brushmodel", "classname" );

    foreach ( var_8 in var_6 )
    {
        if ( isdefined( var_8.targetname ) && _func_031( var_8.targetname ) )
        {
            if ( issubstr( var_8.targetname, "patchclip_player_" ) )
                var_8 delete();
        }
    }
}

animate_tanks()
{
    var_0 = getentarray( "tank_scripted_node", "targetname" );

    foreach ( var_2 in var_0 )
    {
        var_3 = spawn( "script_model", var_2.origin );
        var_3 setmodel( "rkt_tank_oxygen_rig" );
        var_3 _meth_8495( "rkt_convoy_tank_anim", var_2.origin, var_2.angles );
        wait 20;
    }
}

animate_trucks()
{
    var_0 = getentarray( "truck_scripted_node", "targetname" );

    foreach ( var_2 in var_0 )
    {
        var_3 = spawn( "script_model", var_2.origin );
        var_3 setmodel( "vehicle_ger_trans_opel_blitz" );
        var_3 _meth_8495( "rkt_convoy_truck_anim", var_2.origin, var_2.angles );
        var_3 _id_0378::_id_8D74( "aud_mp_rocket_facility_truck_drive" );
        wait 20;
    }
}

setuprocketkillcament()
{
    var_0 = spawn( "script_model", ( 0, 0, 0 ) );
    var_0 setmodel( "tag_origin" );
    var_0.origin = ( -669, 762, 487 );
    var_0.angles = ( 7.76, 0, 0 );
    var_0 _meth_834D( "script_entity" );
    self._id_5A2C = var_0;
}

rocketengine()
{
    level endon( "game_ended" );
    var_0 = 0.5;
    var_1 = 5;
    var_2 = 10;
    var_3 = 120;
    var_4 = _func_18E( "rocket_engine_trigger", "targetname" );
    var_4._id_6C4E = var_4.origin;
    var_4 _meth_808C();
    var_4.origin = var_4.origin + ( 0, 0, -5000 );
    var_4.damage_on = 0;
    var_5 = _func_18E( "rocket_button", "targetname" );
    var_5 makeusable();
    var_5 _meth_80CE( &"MAP_DLC2_V2_START_ENGINE" );
    var_6 = common_scripts\utility::_id_46B5( "button_blink", "targetname" );
    var_5 setuprocketkillcament();
    var_7 = common_scripts\utility::_id_46B7( "rocket_smoke", "targetname" );
    var_8 = common_scripts\utility::_id_46B5( "rocket_engine_fx", "targetname" );
    var_9 = loadfx( "vfx/map/mp_v2_rocket/mp_v2_engineFire_01" );
    var_10 = loadfx( "vfx/map/mp_v2_rocket/mp_v2_engineSmoke_01" );
    var_11 = loadfx( "vfx/lights/aircraft_light_red_blink_large" );
    var_12 = loadfx( "vfx/map/mp_v2_rocket/mp_v2_light_blink_green" );
    wait 1;
    var_13 = _func_14B( var_12, var_6.origin );
    _func_14C( var_13 );

    for (;;)
    {
        var_5 waittill( "trigger", var_14 );
        var_5 _meth_80B3();
        var_13 delete();
        var_15 = _func_14B( var_11, var_6.origin );
        _func_14C( var_15 );

        if ( isdefined( level.alarmarray ) )
            thread alarm_flash( var_1 );

        _id_0378::_id_8D74( "aud_v2_rocket_siren_start", var_8.origin );
        _id_0378::_id_8D74( "aud_v2_rocket_engine_fire_start" );
        wait( var_1 - var_0 );
        var_5._id_5A2C._id_5A32 = gettime();
        wait( var_0 );
        var_4 _meth_808C();
        var_4.origin = var_4._id_6C4E;
        var_4.damage_on = 1;
        thread triggerdamage( var_4, var_14, var_5 );
        var_16 = _func_14B( var_9, var_8.origin, anglestoforward( var_8.angles ) * -1, anglestoup( var_8.angles ) * -1 );
        _func_14C( var_16 );
        var_16 thread smokethink( var_2 );

        foreach ( var_18 in var_7 )
        {
            var_19 = _func_14B( var_10, var_18.origin, anglestoforward( var_18.angles ), anglestoup( var_18.angles ) );
            _func_14C( var_19 );
            var_19 thread smokethink( var_2 );
        }

        wait( var_2 );
        var_4.damage_on = 0;
        var_4.origin = var_4.origin + ( 0, 0, -5000 );
        wait( var_3 - var_2 - var_1 );
        var_15 delete();
        var_13 = _func_14B( var_12, var_6.origin );
        _func_14C( var_13 );
        var_5 makeusable();
    }
}

hidealarmmeshes()
{
    foreach ( var_1 in level.alarmarray )
    {
        var_1.light_mesh = _func_18E( var_1.target, "targetname" );

        if ( isdefined( var_1.light_mesh ) )
        {
            var_1.light_mesh _meth_8055( var_1 );
            var_1.light_mesh _meth_805C();
        }
    }
}

alarm_flash( var_0 )
{
    var_1 = _func_21F( "alarm_flash", "targetname" );

    if ( !isdefined( var_1 ) )
        return;

    foreach ( var_3 in var_1 )
    {
        var_3 _meth_83FA( "lightpart", "on" );

        while ( var_0 > 0 )
        {
            var_3 _meth_83FA( "lightpart", "on" );
            wait 0.45;
            var_3 _meth_83FA( "lightpart", "off" );
            wait 1;
            var_0 = var_0 - 1;
        }

        thread alarm_off();
    }
}

alarm_off()
{
    var_0 = _func_21F( "alarm_flash", "targetname" );

    foreach ( var_2 in var_0 )
        var_2 _meth_83FA( "lightpart", "off" );
}

triggerdamage( var_0, var_1, var_2 )
{
    while ( var_0.damage_on == 1 )
    {
        foreach ( var_4 in level.players )
        {
            if ( isdefined( var_4 ) && isalive( var_4 ) )
            {
                if ( var_4 istouching( var_0 ) )
                {
                    if ( var_4.team == var_1.team && var_4 != var_1 )
                    {
                        var_4 _meth_8059( 17, var_4.origin, undefined, var_2, "MOD_BURNED" );
                        continue;
                    }

                    var_4 _meth_8059( 17, var_4.origin, var_1, var_2, "MOD_BURNED" );
                }
            }
        }

        wait 0.25;
    }
}

smokethink( var_0 )
{
    wait( var_0 );
    self delete();
}

setup_fire_lighting()
{
    thread maps\mp\_utility::_id_5C98( "rocket_fire_light_01", 1, 20000 );
    thread maps\mp\_utility::_id_5C98( "rocket_fire_light_02", 1, 20000 );
    thread maps\mp\_utility::_id_5C98( "rocket_fire_light_03", 1, 150000 );
    wait 16;
    thread maps\mp\_utility::_id_5C98( "rocket_fire_light_01", 1, 0 );
    thread maps\mp\_utility::_id_5C98( "rocket_fire_light_02", 1, 0 );
    thread maps\mp\_utility::_id_5C98( "rocket_fire_light_03", 1, 0 );
}
