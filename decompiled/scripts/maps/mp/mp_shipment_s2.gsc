// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    maps\mp\mp_shipment_s2_precache::main();
    maps\createart\mp_shipment_s2_art::main();
    maps\mp\mp_shipment_s2_fx::main();
    _id_0483::main();
    maps\mp\mp_shipment_s2_lighting::main();
    maps\mp\mp_shipment_s2_aud::main();
    _id_0472::_id_8A2F( "compass_map_mp_shipment_s2" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_6C5F = "mp_shipment_s2_osp";
    level._id_6C5E = "mp_shipment_s2_osp";
    level._id_3445 = "mp_shipment_s2_drone";
    level._id_343A = "mp_shipment_s2_drone";
    level._id_A853 = "mp_shipment_s2_warbird";
    level._id_A852 = "mp_shipment_s2_warbird";
    level._id_5A7C = "mp_shipment_s2_killstreak";
    level._id_5A6B = "mp_shipment_s2_killstreak";
    level._id_47CD = "mp_shipment_s2_glide1";
    level._id_47CE = "mp_shipment_s2_glide2";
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
    thread animate_tanks();
    thread movetriggerhurt();
}

animate_tanks()
{
    var_0 = getentarray( "truck_scripted_node", "targetname" );

    foreach ( var_2 in var_0 )
    {
        var_3 = spawn( "script_model", var_2.origin );
        var_3 setmodel( "vehicle_usa_trans_cckw_nophysics_opaqueglass" );
        var_3 _meth_8495( "shipment_truck_convoy_anim", var_2.origin, var_2.angles );
        var_3 _id_0378::_id_8D74( "aud_truck_moving" );
        wait( _func_0A5( 20, 30 ) );
    }
}

movetriggerhurt()
{
    var_0 = getentarray( "ball_out_of_bounds_triggers", "targetname" );
    var_1 = _func_18E( "trigger_hurt_moveto", "targetname" );

    if ( !isdefined( var_0 ) || !isdefined( var_1 ) || var_0.size == 0 )
        return;

    foreach ( var_3 in var_0 )
    {
        if ( isdefined( var_3._id_0165 ) && var_3._id_0165 == "do_not_move" )
            continue;

        var_3.origin = var_1.origin;
    }
}
