// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_04B9::main();
    _id_0420::main();
    _id_04B8::main();
    _id_02F2::_id_524C();
    _id_0483::main();
    maps\mp\mp_raid_d_day_lighting::main();
    maps\mp\mp_raid_d_day_aud::main();
    _id_0496::init();
    _id_0472::_id_8A2F( "compass_map_mp_raid_d_day" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_6C5F = "mp_raid_d_day_osp";
    level._id_6C5E = "mp_raid_d_day_osp";
    level._id_3445 = "mp_raid_d_day_drone";
    level._id_343A = "mp_raid_d_day_drone";
    level._id_A853 = "mp_raid_d_day_warbird";
    level._id_A852 = "mp_raid_d_day_warbird";
    level._id_75EE = 7.0;
    level.botsdestructionobjectivedefenseradius = 800;
    level._id_0A16 = 0;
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
    _id_0490::init();
    level._id_0BC2 = [];
    level._id_6071 = 20;
    _id_04FA::_id_52FD( 3 );
    level._id_7919 = maps\mp\mp_raid_d_day_vo::_id_A617;
    level._id_696E = [ "capture_bunkers", "bunker_hp_a", "bunker_hp_b", "comm_equipment", "destroy_guns", "gun_01", "gun_02", "end" ];
    level._id_696F = [ "capture_bunkers", "comm_equipment", "destroy_guns", "end" ];
    var_0 = _id_0501::_id_4647( "capture2x_time" );
    var_1 = _id_0501::_id_4647( "bomb_timer" );
    var_2 = _id_0501::_id_4647( "bomb_defuseTime" );
    _id_04FF::_id_86DA( "bunker_hp_a", "captureTimeSec", var_0 );
    _id_04FF::_id_86DA( "bunker_hp_b", "captureTimeSec", var_0 );
    _id_04FF::_id_86DA( "gun_01", "fuseTime", var_1 );
    _id_04FF::_id_86DA( "gun_02", "fuseTime", var_1 );
    _id_04FF::_id_86DA( "gun_01", "defuseTime", var_2 );
    _id_04FF::_id_86DA( "gun_02", "defuseTime", var_2 );
    _id_04FF::_id_86DA( "gun_01", "onMultiBombExplodeFunc", ::ongunexplode );
    _id_04FF::_id_86DA( "gun_02", "onMultiBombExplodeFunc", ::ongunexplode );
    _id_04FF::_id_86DA( "comm_equipment", "grenadeDamageMult", 0.4 );
    maps\mp\_utility::gameflaginit( "started_vignettes", 1 );
    maps\mp\_utility::gameflaginit( "finished_intro_vignette_allies", 0 );
    maps\mp\_utility::gameflaginit( "finished_intro_vignette_axis", 0 );
    thread initvignettemgs();
    thread maps\mp\mp_raid_d_day_vo::_id_5366();
    thread _id_7F89();
    thread _id_7FC0();
    thread _id_7FCF();
    thread _id_7F86();
    thread setupartilleryguns();
    thread _id_7F94();
    thread _id_A90A();
    thread maps\mp\mp_raid_d_day_vo::_id_7FDF();
    thread _id_7FCC();
    thread patchupdatebarbedwireexplosivemodel();
    level._effect["mortar_explosion_lrg"] = loadfx( "vfx/explosion/mortar_explosion_lrg_sand_01" );
    level._effect["blood_impact"] = loadfx( "vfx/blood/blood_impact_burst_non_attached" );
    level._effect["cannon_flash"] = loadfx( "vfx/map/mp_raid_d_day/r_dday_cannon_muzzleflash" );
    level thread runbeachladdersetup();
    level.botgetmaxturretdistscalar = ::botgetmaxturretdistscalar;
    level.botgetincreasedturretchance = ::botgetincreasedturretchance;
    _id_54D6();
    _id_54DE();
    _id_6C8C();
    _id_6C93();
    thread watchplayerconnect();
}

watchplayerconnect()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "connected", var_0 );
        var_0 thread toggleocean();
    }
}

toggleocean()
{
    var_0 = getentarray( "ocean", "targetname" );
    var_1 = _func_18E( "ocean_disable", "targetname" );
    var_2 = _func_18E( "ocean_enable", "targetname" );
    level endon( "game_ended" );
    self endon( "disconnect" );
    common_scripts\utility::_id_0F71( var_0, ::_meth_8005, self );
    self.hideddayocean = 0;
    var_3 = _func_0A5( 1.0, 3.0 );
    wait( var_3 );

    for (;;)
    {
        wait 3;

        if ( self istouching( var_1 ) )
        {
            if ( !self.hideddayocean )
            {
                common_scripts\utility::_id_0F71( var_0, ::_meth_8006, self );
                self.hideddayocean = 1;
            }

            continue;
        }

        if ( self.hideddayocean )
        {
            common_scripts\utility::_id_0F71( var_0, ::_meth_8005, self );
            self.hideddayocean = 0;
        }
    }
}

enableocean()
{
    var_0 = getentarray( "ocean", "targetname" );
    common_scripts\utility::_id_0F71( var_0, ::_meth_805B );
}

_id_54D6()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_normandy_allies_start_player01", "mp_raids_normandy_allies_start_player02", "mp_raids_normandy_allies_start_player03", "mp_raids_normandy_allies_start_player04", "mp_raids_normandy_allies_start_player05", "mp_raids_normandy_allies_start_player06" ];
    var_1 = [ "mp_raids_normandy_allies_start_cam01", "mp_raids_normandy_allies_start_cam02", "mp_raids_normandy_allies_start_cam03", "mp_raids_normandy_allies_start_cam05", "mp_raids_normandy_allies_start_cam06", "mp_raids_normandy_allies_start_cam07" ];
    var_2 = [ ::_id_0BF8, ::_id_0BF9, ::_id_0BFA, ::_id_0BFC, ::_id_0BFD, ::_id_0BFE ];
    level._id_54D0["allies"]._id_08F2 = "attackers";
    level._id_54D0["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_allies_start", "targetname" );
    level._id_54D0["allies"]._id_73B4 = var_0;
    level._id_54D0["allies"]._id_8097 = 25.0;
    level._id_54D0["allies"]._id_1F03 = var_1;
    level._id_54D0["allies"]._id_1F05 = var_2;
    level._id_54D0["allies"]._id_92D5 = ::_id_54D7;
    level._id_54D0["allies"]._id_765B = ::introvignette_allies_precleanup;
    level._id_54D0["allies"]._id_2381 = ::_id_54D3;
    level._id_54D0["allies"]._id_73E6 = ::_id_54D4;
    level._id_54D0["allies"]._id_13B7 = ::_id_54D2;
    level._id_54D0["allies"]._id_6F27 = 1;
    level._id_54D0["allies"].setthreatdetectedfunc = ::introvignette_allies_setthreatdetectedfunc;
}

_id_54D7()
{
    level endon( "kill_allies_intro" );
    _id_0378::_id_8D74( "aud_intro_start_sfx" );
    thread animate_background_boats();

    if ( isdefined( level._id_543B ) )
        common_scripts\utility::_id_0F71( level._id_543B, ::delete );

    if ( isdefined( level.bucket01 ) )
        level.bucket01 delete();

    if ( isdefined( level.bucket02 ) )
        level.bucket02 delete();

    var_0 = level._id_54D0["allies"].origin;
    var_1 = level._id_54D0["allies"].angles;
    var_2 = level._id_54D0["allies"]._id_8097;
    var_3 = _id_0502::_id_4627( game["attackers"] );
    var_4 = _func_18E( "allies_intro_blocker", "targetname" );

    if ( isdefined( var_4 ) )
        var_4 _meth_805C();

    var_5 = [];
    var_6 = [ "mp_raids_normandy_allies_start_boat01", "mp_raids_normandy_allies_start_boat02", "mp_raids_normandy_allies_start_boat03", "mp_raids_normandy_allies_start_boat04" ];
    var_7 = [ 0, 0.05, 0.1, 0.15, 0.2, 0.25, 0.3 ];
    var_8 = undefined;

    foreach ( var_12, var_10 in var_6 )
    {
        var_11 = spawn( "script_model", var_0 );
        var_11 setmodel( "vehicle_usa_boat_higgins_mp" );
        var_11 _meth_8495( var_10, var_0, var_1, "boat0" + var_12 );

        if ( var_12 == 0 )
            var_11 thread _id_04B8::_id_4D35( "boat0" + var_12 );
        else
            var_11 thread _id_04B8::higgins_intro_splashes_cheap( var_7[var_12], "boat0" + var_12 );

        if ( var_12 == 1 )
            var_8 = var_11;

        var_5[var_5.size] = var_11;
    }

    var_13 = spawn( "script_model", var_0 );
    var_13 setmodel( "usa_fighter_thunderbolt" );
    var_13 _meth_8495( "mp_raids_normandy_allies_start_plane01", var_0, var_1 );
    var_14 = spawn( "script_model", var_0 );
    var_14 setmodel( "usa_fighter_thunderbolt" );
    var_14 _meth_8495( "mp_raids_normandy_allies_start_plane02", var_0, var_1 );
    var_15 = [ 1, 51, 1, 1, 1, 0 ];
    var_16 = [ 3, 52, 3, 3, 3, 0 ];
    var_17 = [ 9, 53, 9, 9, 9, 9 ];
    var_18 = [ 13, 54, 13, 13, 13, 0 ];
    var_19 = [ 16, 57, 16, 16, 16, 16 ];
    var_20 = [ 1, 51, 1, 1, 1, 0 ];
    var_21 = [ 3, 52, 3, 3, 3, 0 ];
    var_22 = [ 9, 53, 9, 9, 9, 9 ];
    var_23 = [ 13, 54, 13, 13, 13, 0 ];
    var_24 = [ 16, 57, 16, 16, 16, 16 ];
    var_25 = [ 1, 51, 1, 1, 1, 0 ];
    var_26 = spawn( "script_model", var_0 );
    var_26._id_267E = var_15;
    var_26 _meth_84C7( var_26._id_267E, "allies" );
    var_26 _meth_8495( "mp_raids_normandy_allies_start_driver", var_0, var_1, "driver" );
    var_26 thread _id_04B8::boat_driver_fx( "driver" );
    var_26 _meth_805C();

    foreach ( var_28 in var_3 )
        var_26 _meth_8005( var_28 );

    var_30 = [];
    var_31 = 0;

    foreach ( var_12, var_11 in var_5 )
    {
        if ( var_12 == 0 )
            continue;

        if ( var_11 == var_8 )
            var_31 = var_30.size;

        var_30[var_30.size] = spawn_npc_on_boat_tag_and_play_anim( var_5[var_12], "tag_driver", "mp_raids_higgins_boat_idle_underfire_driver", var_26._id_267E );
        var_30[var_30.size] = spawn_npc_on_boat_tag_and_play_anim( var_5[var_12], "tag_guy35", "mp_raids_higgins_boat_idle_underfire_npc01", var_16 );
        var_30[var_30.size] = spawn_npc_on_boat_tag_and_play_anim( var_5[var_12], "tag_guy21", "mp_raids_higgins_boat_idle_underfire_npc02", var_17 );
        var_30[var_30.size] = spawn_npc_on_boat_tag_and_play_anim( var_5[var_12], "tag_guy20", "mp_raids_higgins_boat_idle_underfire_npc03", var_18 );
        var_30[var_30.size] = spawn_npc_on_boat_tag_and_play_anim( var_5[var_12], "tag_guy15", "mp_raids_higgins_boat_idle_underfire_npc04", var_19 );
        var_30[var_30.size] = spawn_npc_on_boat_tag_and_play_anim( var_5[var_12], "tag_guy14", "mp_raids_higgins_boat_idle_underfire_npc05", var_20 );
        var_30[var_30.size] = spawn_npc_on_boat_tag_and_play_anim( var_5[var_12], "tag_guy6", "mp_raids_higgins_boat_idle_underfire_npc06", var_21 );
        var_30[var_30.size] = spawn_npc_on_boat_tag_and_play_anim( var_5[var_12], "tag_guy5", "mp_raids_higgins_boat_idle_underfire_npc07", var_22 );
        var_30[var_30.size] = spawn_npc_on_boat_tag_and_play_anim( var_5[var_12], "tag_guy33", "mp_raids_higgins_boat_idle_underfire_npc08", var_23 );
        var_30[var_30.size] = spawn_npc_on_boat_tag_and_play_anim( var_5[var_12], "tag_guy10", "mp_raids_higgins_boat_idle_underfire_npc09", var_24 );
        var_30[var_30.size] = spawn_npc_on_boat_tag_and_play_anim( var_5[var_12], "tag_guy16", "mp_raids_higgins_boat_idle_underfire_npc10", var_25 );

        if ( var_11 == var_8 )
        {

        }
    }

    foreach ( var_34 in var_30 )
    {
        var_34 _meth_805C();

        foreach ( var_28 in var_3 )
            var_34 _meth_8005( var_28 );
    }

    level._id_0C6F = spawnstruct();
    level._id_0C6F._id_543A = var_4;
    level._id_0C6F.boats = var_5;
    level._id_0C6F.boat_npc = var_30;
    level._id_0C6F._id_33F3 = var_26;
    level._id_0C6F._id_702B = var_13;
    level._id_0C6F._id_702C = var_14;
}

animate_background_boats()
{
    var_0 = getentarray( "higgins_boats_background", "targetname" );
    var_1 = [ "sea_usa_higgins_casual01_idle_boat", "sea_usa_higgins_casual01_idle_boat1", "sea_usa_higgins_casual01_idle_boat2", "sea_usa_higgins_casual01_idle_boat3" ];

    foreach ( var_3 in var_0 )
    {
        var_4 = randomint( var_1.size );
        var_3 _meth_8495( var_1[var_4], var_3.origin, var_3.angles );
        wait( _func_0A5( 0.25, 0.75 ) );
    }
}

npc_allies_intro_fx( var_0 )
{
    _func_147( common_scripts\utility::_id_44F5( "r_dday_intro_water_grit" ), self, "tag_origin" );
    self waittill( var_0, var_1 );

    if ( common_scripts\utility::_id_9467( var_1, "start_wake" ) )
        _func_147( common_scripts\utility::_id_44F5( "r_dday_body_wake_cinematic" ), self, "tag_origin" );
}

spawn_npc_on_boat_tag_and_play_anim( var_0, var_1, var_2, var_3 )
{
    var_4 = spawn( "script_model", var_0.origin );
    var_4._id_267E = var_3;
    var_4 _meth_84C7( var_3, "allies" );
    var_4 _meth_8495( var_2, var_0.origin, var_0.angles, var_1 );
    var_4 linktosynchronizedparent( var_0, var_1, ( 0, 0, 0 ), ( 0, 0, 0 ) );

    if ( var_1 != "tag_driver" )
        _func_147( common_scripts\utility::_id_44F5( "r_dday_intro_water_grit" ), var_4, "tag_origin" );

    return var_4;
}

_id_0C03( var_0 )
{
    level endon( "truck_finished" );
    self endon( "death" );

    for (;;)
    {
        var_1 = self gettagorigin( var_0 );
        playfx( common_scripts\utility::_id_44F5( "tank_tread_dust" ), var_1 );
        wait 0.4;
    }
}

_id_0C01( var_0 )
{
    level endon( "game_ended" );
    self endon( "death" );

    for (;;)
    {
        var_1 = self gettagorigin( var_0 );
        playfx( common_scripts\utility::_id_44F5( "tank_tread_dust" ), var_1 );
        wait 0.2;
    }
}

_id_54D4( var_0 )
{
    _id_0378::_id_8D74( "aud_intro_allies_mixing" );
    _func_147( common_scripts\utility::_id_44F5( "r_dday_intro_water_grit" ), self, "tag_origin" );
}

_id_54D2( var_0, var_1 )
{
    self endon( "death" );
    var_2 = 1;
    var_3 = 1;
    var_4 = 1;
    setdvarifuninitialized( "scr_introquake_dist", 100.0 );
    setdvarifuninitialized( "scr_introquake_scale", 0.25 );
    setdvarifuninitialized( "scr_introquake_duration", 0.4 );
    _func_147( common_scripts\utility::_id_44F5( "r_dday_intro_water_grit" ), self, "tag_origin" );
    self waittill( var_1, var_5 );

    if ( common_scripts\utility::_id_9467( var_5, "start_wake" ) )
        _func_147( common_scripts\utility::_id_44F5( "r_dday_body_wake_cinematic" ), self, "tag_origin" );
}

introvignette_allies_setthreatdetectedfunc()
{
    self _meth_86B8( 1 );
}

#using_animtree("raids");

_id_0BF8( var_0 )
{
    var_1 = _id_0502::_id_4627( game["attackers"] );

    foreach ( var_3 in var_1 )
        var_3 _meth_808C();

    var_5 = [];
    var_5 = _id_0505::_id_3187( var_5, 1, 200, 2.0, 4.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_5 );
    var_6 = %mp_raids_normandy_allies_start_cam01;
    thread _id_0505::fovnotetracksaddtolistall( var_6, var_0 );
}

_id_0BF9( var_0 )
{
    var_1 = _id_0502::_id_4627( game["attackers"] );

    foreach ( var_3 in var_1 )
        var_3 _meth_808C();

    var_5 = [];
    var_5 = _id_0505::_id_3187( var_5, 1.5, 300, 2.0, 4.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_5 );
    var_6 = %mp_raids_normandy_allies_start_cam02;
    thread _id_0505::fovnotetracksaddtolistall( var_6, var_0 );
}

_id_0BFA( var_0 )
{
    var_1 = _id_0502::_id_4627( game["attackers"] );

    foreach ( var_3 in var_1 )
        var_3 _meth_808C();

    var_5 = [];
    var_5 = _id_0505::_id_3187( var_5, 2, 1000, 2.0, 4.0, 0.0 );
    var_5 = _id_0505::_id_3187( var_5, 2, 700, 2.0, 4.0, 2 );
    thread _id_0505::_id_3188( var_0, var_5 );
    var_6 = %mp_raids_normandy_allies_start_cam03;
    thread _id_0505::fovnotetracksaddtolistall( var_6, var_0 );
}

_id_0BFB( var_0 )
{
    var_1 = _id_0502::_id_4627( game["attackers"] );

    foreach ( var_3 in var_1 )
        var_3 _meth_808C();

    var_5 = [];
    var_5 = _id_0505::_id_3187( var_5, 1.5, 200, 2.0, 4.0, 0.0 );
    var_5 = _id_0505::_id_3187( var_5, 1.5, 105, 2.0, 4.0, 1.5 );
    thread _id_0505::_id_3188( var_0, var_5 );
    var_6 = %mp_raids_normandy_allies_start_cam04;
    thread _id_0505::fovnotetracksaddtolistall( var_6, var_0 );
}

_id_0BFC( var_0 )
{
    var_1 = _id_0502::_id_4627( game["attackers"] );

    foreach ( var_3 in var_1 )
        var_3 _meth_808C();

    var_5 = [];
    var_5 = _id_0505::_id_3187( var_5, 1.75, 120, 10.0, 4.0, 0.0 );
    var_5 = _id_0505::_id_3187( var_5, 1.75, 70, 10.0, 4.0, 3 );
    thread _id_0505::_id_3188( var_0, var_5 );
    var_6 = %mp_raids_normandy_allies_start_cam05;
    thread _id_0505::fovnotetracksaddtolistall( var_6, var_0 );
}

_id_0BFD( var_0 )
{
    var_1 = _id_0502::_id_4627( game["attackers"] );

    foreach ( var_3 in var_1 )
        var_3 _meth_808C();

    var_5 = [];
    var_5 = _id_0505::_id_3187( var_5, 1.5, 100, 10.0, 4.0, 0.0 );
    var_5 = _id_0505::_id_3187( var_5, 1.5, 300, 10.0, 4.0, 1.5 );
    thread _id_0505::_id_3188( var_0, var_5 );
    var_6 = %mp_raids_normandy_allies_start_cam06;
    thread _id_0505::fovnotetracksaddtolistall( var_6, var_0 );
}

_id_0BFE( var_0 )
{
    var_1 = _id_0502::_id_4627( game["attackers"] );

    foreach ( var_3 in var_1 )
        var_3 _meth_808C();

    var_5 = %mp_raids_normandy_allies_start_cam07;
    thread _id_0505::fovnotetracksaddtolistall( var_5, var_0 );
    var_6 = _id_0505::getmaxintroavatars();

    for ( var_7 = 0; var_7 < var_6; var_7++ )
    {
        var_8 = level._id_54D0[var_0]._id_8CA7[var_7]._id_13AF;

        if ( isdefined( var_8 ) && !var_8 )
        {
            var_9 = level._id_54D0[var_0]._id_8CA7[var_7]._id_13B3;

            if ( isdefined( var_9 ) )
                var_9 _meth_86B8( 0 );
        }
    }
}

introvignette_allies_precleanup()
{

}

_id_54D3()
{
    if ( isdefined( level._id_0C6F ) )
    {
        if ( isdefined( level._id_0C6F._id_543A ) )
            level._id_0C6F._id_543A delete();

        level._id_0C6F._id_702B delete();
        level._id_0C6F._id_702C delete();
        level._id_0C6F._id_33F3 delete();
        common_scripts\utility::_id_0F71( level._id_0C6F.boat_npc, ::delete );
        level._id_543B = level._id_0C6F.boats;

        foreach ( var_2, var_1 in level._id_543B )
        {
            var_1 setmodel( "vehicle_usa_boat_higgins_mp_outro" );

            if ( var_2 == 0 )
            {
                var_1 _meth_8495( "ndy_intro_higgins_exit01_idle_boat_v2", var_1.origin, var_1.angles );
                level.bucket01 = spawn( "script_model", var_1.origin );
                level.bucket02 = spawn( "script_model", var_1.origin );
                level.bucket01 setmodel( "npc_usa_m1919_higgins_bucket_turret" );
                level.bucket02 setmodel( "npc_usa_m1919_higgins_bucket_turret" );
                level.bucket01 _meth_8055( var_1, "TAG_TURRET_R", ( 0, 2, -8 ), ( 0, 0, 0 ) );
                level.bucket02 _meth_8055( var_1, "TAG_TURRET_L", ( 0, -2, -8 ), ( 0, 0, 0 ) );
                continue;
            }

            var_1 _meth_8495( "sea_usa_higgins_underfire01_idle_boat", var_1.origin, var_1.angles );
        }

        level._id_0C6F = undefined;
    }

    _id_0505::deletefakenameplates();
    level notify( "kill_allies_intro" );
}

_id_54DE()
{
    _id_0505::_id_5310();
    var_0 = [ "mp_raids_normandy_axis_start_player_01", "mp_raids_normandy_axis_start_player_02", "mp_raids_normandy_axis_start_player_03", "mp_raids_normandy_axis_start_player_04", "mp_raids_normandy_axis_start_player_05", "mp_raids_normandy_axis_start_player_06" ];
    var_1 = [ "mp_raids_normandy_axis_start_camera_01", "mp_raids_normandy_axis_start_camera_02", "mp_raids_normandy_axis_start_camera_03", "mp_raids_normandy_axis_start_camera_04", "mp_raids_normandy_axis_start_camera_05", "mp_raids_normandy_axis_start_camera_06" ];
    var_2 = [ ::_id_147F, ::_id_1480, ::_id_1481, ::_id_1482, ::_id_1483 ];
    level._id_54D0["axis"]._id_08F2 = "defenders";
    level._id_54D0["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_axis_start", "targetname" );
    level._id_54D0["axis"]._id_73B4 = var_0;
    level._id_54D0["axis"]._id_8097 = 14.0;
    level._id_54D0["axis"]._id_1F03 = var_1;
    level._id_54D0["axis"]._id_1F05 = var_2;
    level._id_54D0["axis"]._id_92D5 = ::_id_54E1;
    level._id_54D0["axis"]._id_765B = ::introvignette_axis_precleanup;
    level._id_54D0["axis"]._id_2381 = ::_id_54D9;
    level._id_54D0["axis"]._id_73E6 = ::_id_54DC;
    level._id_54D0["axis"]._id_13B7 = ::_id_54D8;
}

_id_54E1()
{
    level endon( "kill_axis_intro" );
    var_0 = level._id_54D0["axis"]._id_8F53.origin;
    var_1 = ( 0, 0, 0 );

    if ( isdefined( level._id_54D0["axis"]._id_8F53.angles ) )
        var_1 = level._id_54D0["axis"]._id_8F53.angles;

    var_2 = _id_0502::_id_4627( game["defenders"] );
    var_3 = [];
    var_4 = spawn( "script_model", var_0 );
    var_4 _meth_84C7( [ 2, 1, 2, 2, 2, 0 ], "axis" );
    var_4 _meth_8495( "mp_raids_normandy_axis_start_npc_shot_01", var_0, var_1 );
    var_5 = spawn( "weapon_mp40_mp", ( 0, 0, 0 ), 1 );
    var_5 _meth_8055( var_4, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_3[var_3.size] = var_5;
    level.shot_soldier = [];
    level.shot_soldier["soldier"] = var_4;
    level.shot_soldier["weapon"] = var_5;
    var_6 = [];
    var_7 = [ "mp_raids_normandy_axis_start_player_01", "mp_raids_normandy_axis_start_player_02", "mp_raids_normandy_axis_start_player_03", "mp_raids_normandy_axis_start_player_04", "mp_raids_normandy_axis_start_player_05", "mp_raids_normandy_axis_start_player_06" ];
    level waittill( "next_anim1" );

    for ( var_8 = 0; var_8 < 6; var_8++ )
    {
        var_9 = level._id_54D0["axis"]._id_8CA7[var_8]._id_13B3;

        if ( isdefined( var_9 ) )
            var_9 _meth_8495( var_7[var_8] + "_shot02", var_0, var_1 );
    }

    level waittill( "next_anim2" );

    for ( var_8 = 0; var_8 < 6; var_8++ )
    {
        var_9 = level._id_54D0["axis"]._id_8CA7[var_8]._id_13B3;

        if ( isdefined( var_9 ) )
            var_9 _meth_8495( var_7[var_8] + "_shot03", var_0, var_1 );
    }

    level waittill( "next_anim3" );

    for ( var_8 = 0; var_8 < 6; var_8++ )
    {
        var_9 = level._id_54D0["axis"]._id_8CA7[var_8]._id_13B3;

        if ( isdefined( var_9 ) )
            var_9 _meth_8495( var_7[var_8] + "_shot04", var_0, var_1 );
    }

    level waittill( "next_anim4" );

    for ( var_8 = 0; var_8 < 6; var_8++ )
    {
        var_9 = level._id_54D0["axis"]._id_8CA7[var_8]._id_13B3;

        if ( isdefined( var_9 ) )
            var_9 _meth_8495( var_7[var_8] + "_shot05", var_0, var_1 );
    }

    level.axisintrovignette = spawnstruct();
    level.axisintrovignette.shot_soldier = var_4;
    level.axisintrovignette.axis_soldiers = var_6;
    level.axisintrovignette._id_A9E7 = var_3;
}

introvignette_axis_precleanup()
{

}

_id_54D9()
{
    if ( isdefined( level.axisintrovignette ) )
    {
        var_0 = level.axisintrovignette.boats;
        var_1 = level.axisintrovignette.axis_soldiers;
        var_2 = level.axisintrovignette._id_A9E7;
        common_scripts\utility::_id_0F71( var_1, ::delete );
        common_scripts\utility::_id_0F71( var_2, ::delete );
    }

    if ( isdefined( level.shot_soldier ) && _func_0C0( level.shot_soldier ) )
    {
        foreach ( var_4 in level.shot_soldier )
        {
            if ( isdefined( var_4 ) )
                var_4 delete();
        }
    }

    level notify( "kill_axis_intro" );
}

_id_54DC( var_0 )
{
    _id_0378::_id_8D74( "aud_intro_axis_mixing" );
}

_id_54D8( var_0, var_1 )
{
    self endon( "death" );

    for (;;)
    {
        self waittill( var_1, var_2 );

        if ( !isdefined( level._id_54D0 ) || !isdefined( level._id_54D0["axis"] ) )
            continue;

        var_3 = level._id_54D0["axis"]._id_8CA7[var_0].player;

        if ( !isdefined( var_3 ) )
            continue;

        var_4 = self.origin;
        var_5 = "step";

        if ( common_scripts\utility::_id_9467( var_2, "footstep_left" ) )
        {
            var_5 = _func_36D( var_2, "footstep_left_" );
            var_4 = self gettagorigin( "J_Ankle_LE" );
        }
        else if ( common_scripts\utility::_id_9467( var_2, "footstep_right" ) )
        {
            var_5 = _func_36D( var_2, "footstep_right_" );
            var_4 = self gettagorigin( "J_Ankle_RI" );
        }
        else if ( var_2 == "end" )
            var_5 = "none";

        switch ( var_5 )
        {
            case "none":
                break;
            case "step":
                _id_04F3::_id_79CB( "step_run_dirt", var_4 );
                break;
            case "truck":
                _id_04F3::_id_79CB( "step_land_lt_metal_vehicle", var_4 );
                common_scripts\utility::_id_2CB4( 0.15, _id_04F3::_id_79CF, "gear_rattle_sprint", self );
                break;
            case "land":
                _id_04F3::_id_79CB( "step_land_hv_dirt", var_4 );
                common_scripts\utility::_id_2CB4( 0.1, _id_04F3::_id_79CF, "gear_rattle_crouch_drop", self );
                break;
            case "scuff":
            case "scrape":
                _id_04F3::_id_79CB( "step_scrape_dirt", var_4 );
                break;
        }

        if ( var_5 != "none" )
            common_scripts\utility::_id_2CB4( 0.2, _id_04F3::_id_79CF, "gear_rattle_sprint", self );
    }
}

_id_147F( var_0 )
{
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.75, 100, 2.0, 4.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_raids_normandy_axis_start_camera_01;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
}

_id_1480( var_0 )
{
    level notify( "next_anim1" );
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 3, 130, 2.0, 4.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_raids_normandy_axis_start_camera_02;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
}

_id_1481( var_0 )
{
    level notify( "next_anim2" );
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.75, 130, 2.0, 4.0, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 1.75, 170, 2.0, 4.0, 1.5 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_raids_normandy_axis_start_camera_03;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
}

_id_1482( var_0 )
{
    level notify( "next_anim3" );
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 3, 130, 2.0, 4.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_raids_normandy_axis_start_camera_04;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
}

_id_1483( var_0 )
{
    level notify( "next_anim4" );
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2, 50, 2.0, 4.0, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 3, 500, 2.0, 4.0, 2 );
    thread _id_0505::_id_3188( var_0, var_1 );
    var_2 = %mp_raids_normandy_axis_start_camera_05;
    thread _id_0505::fovnotetracksaddtolistall( var_2, var_0 );
}

_id_6C8C()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_normandy_ally_end_npc_00", "mp_raids_normandy_ally_end_npc_01", "mp_raids_normandy_ally_end_npc_02", "mp_raids_normandy_ally_end_npc_03", "mp_raids_normandy_ally_end_npc_04", "mp_raids_normandy_ally_end_npc_05", "mp_raids_normandy_ally_end_npc_06" ];
    var_1 = [ "mp_raids_normandy_ally_end_camera_01", "mp_raids_normandy_ally_end_camera_02", "mp_raids_normandy_ally_end_camera_03" ];
    var_2 = [ ::_id_6C87, ::_id_6C88, ::_id_6C89, undefined ];
    level._id_6C86["allies"]._id_08F2 = "attackers";
    level._id_6C86["allies"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_allies_win", "targetname" );
    level._id_6C86["allies"]._id_73B4 = var_0;
    level._id_6C86["allies"]._id_8097 = 12.0;
    level._id_6C86["allies"]._id_1F03 = var_1;
    level._id_6C86["allies"]._id_1F05 = var_2;
    level._id_6C86["allies"]._id_92D5 = ::_id_6C8D;
    level._id_6C86["allies"]._id_2381 = ::_id_6C8B;
    level._id_6C86["allies"]._id_1F06 = "genericprop_x3";
    level._id_6C86["allies"]._id_1F08 = "j_prop_1";
}

_id_6C87( var_0 )
{
    level notify( "next_anim" );
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.5, 500, 2.0, 4.0, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 2.5, 45, 2.0, 4.0, 2.5 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C88( var_0 )
{
    level notify( "next_anim" );
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2, 150, 2.0, 4.0, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 2, 27, 2.0, 4.0, 2.5 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C89( var_0 )
{
    level notify( "next_anim" );
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 2, 70, 2.0, 4.0, 0.0 );
    var_1 = _id_0505::_id_3187( var_1, 2, 30, 2.0, 4.0, 1 );
    var_1 = _id_0505::_id_3187( var_1, 2, 300, 2.0, 4.0, 2.5 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C8D()
{
    thread _id_04B8::allies_win_out();
    var_0 = "vignette_notify";
    _id_0378::_id_8D74( "aud_allies_victory_sfx" );
    level.ddaytank _meth_805C();
    level.ddaytank._id_9EDD _meth_805C();
    var_1 = level._id_6C86["allies"].origin;
    var_2 = level._id_6C86["allies"].angles;
    var_3 = [ "mp_raids_normandy_ally_end_plane_00", "mp_raids_normandy_ally_end_plane_01", "mp_raids_normandy_ally_end_plane_02" ];
    var_4 = common_scripts\utility::_id_46B5( "plane_spawn", "targetname" );
    var_5 = [];
    var_6 = [];
    var_7 = [ "mp_raids_normandy_ally_end_ally_npc_06", "mp_raids_normandy_ally_end_ally_npc_10", "mp_raids_normandy_ally_end_ally_npc_11", "mp_raids_normandy_ally_end_ally_npc_12", "mp_raids_normandy_ally_end_ally_npc_14", "mp_raids_normandy_ally_end_ally_npc_15" ];
    var_8 = _id_0502::_id_4627( game["attackers"] );
    var_8 = common_scripts\utility::array_randomize( var_8 );

    for ( var_9 = 0; var_9 < var_7.size; var_9++ )
    {
        var_10 = spawn( "script_model", var_1 );
        var_11 = "m1garand_mp";

        if ( var_9 < var_8.size && isdefined( var_8[var_9]._id_267E ) )
        {
            var_10 _meth_84C7( var_8[var_9]._id_267E, "allies" );
            var_11 = var_8[var_9] _id_0505::_id_470D( "m1garand_mp" );
        }
        else
            var_10 _meth_84C7( [ 1, 1, 1, 1, 1, 0 ], "allies" );

        var_12 = spawn( "weapon_" + var_11, ( 0, 0, 0 ), 1 );
        var_12 _meth_8055( var_10, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_6[var_6.size] = var_12;
        var_10 _meth_8495( var_7[var_9], var_1, var_2 );
        var_5[var_5.size] = var_10;
    }

    var_13 = [];
    var_14 = [ "mp_raids_normandy_ally_end_axis_npc_00", "mp_raids_normandy_ally_end_axis_npc_01", "mp_raids_normandy_ally_end_axis_npc_02", "mp_raids_normandy_ally_end_axis_npc_03", "mp_raids_normandy_ally_end_axis_npc_04", "mp_raids_normandy_ally_end_axis_npc_05", "mp_raids_normandy_ally_end_axis_npc_09", "mp_raids_normandy_ally_end_axis_npc_13", "mp_raids_normandy_ally_end_axis_npc_16", "mp_raids_normandy_ally_end_axis_npc_17" ];
    var_15 = _id_0502::_id_4627( game["defenders"] );
    var_15 = common_scripts\utility::array_randomize( var_15 );

    for ( var_9 = 0; var_9 < var_14.size; var_9++ )
    {
        var_16 = spawn( "script_model", var_1 );
        var_11 = "mp40_mp";

        if ( var_9 < var_15.size && isdefined( var_15[var_9]._id_267E ) )
        {
            var_16 _meth_84C7( var_15[var_9]._id_267E, "axis" );
            var_11 = var_15[var_9] _id_0505::_id_470D( "mp40_mp" );
        }
        else
            var_16 _meth_84C7( [ 2, 1, 2, 2, 2, 0 ], "axis" );

        if ( var_9 != 8 )
        {
            var_12 = spawn( "weapon_" + var_11, ( 0, 0, 0 ), 1 );
            var_12 _meth_8055( var_16, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
            var_6[var_6.size] = var_12;
        }

        var_16 _meth_8495( var_14[var_9], var_1, var_2 );
        var_13[var_13.size] = var_16;
    }

    level thread outrovignette_allies_handle_jump_shots( var_13, var_5, var_14, var_7, var_1, var_2 );
    level._id_0C70 = spawnstruct();
    level._id_0C70._id_0C71 = var_5;
    level._id_0C70._id_148D = var_13;
    level._id_0C70._id_A9E7 = var_6;
    level waittillmatch( "camRigCut", "4" );
}

outrovignette_allies_handle_jump_shots( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    level waittill( "next_anim" );
    var_0[0] _meth_8495( var_2[0] + "_shot_02", var_4, var_5 );
    var_0[3] _meth_8495( var_2[3] + "_shot_02", var_4, var_5 );
    var_0[4] _meth_8495( var_2[4] + "_shot_02", var_4, var_5 );
    var_0[5] _meth_8495( var_2[5] + "_shot_02", var_4, var_5 );
    var_1[0] _meth_8495( var_3[0] + "_shot_02", var_4, var_5 );
    var_1[5] _meth_8495( var_3[5] + "_shot_02", var_4, var_5 );
    level waittill( "next_anim" );
    var_0[0] _meth_8495( var_2[0] + "_shot_03", var_4, var_5 );
    var_0[3] _meth_8495( var_2[3] + "_shot_03", var_4, var_5 );
    var_0[4] _meth_8495( var_2[4] + "_shot_03", var_4, var_5 );
    var_0[5] _meth_8495( var_2[5] + "_shot_03", var_4, var_5 );
    var_1[0] _meth_8495( var_3[0] + "_shot_03", var_4, var_5 );
    var_1[1] _meth_8495( var_3[1] + "_shot_03", var_4, var_5 );
    var_1[5] _meth_8495( var_3[5] + "_shot_03", var_4, var_5 );
}

_id_6C8B()
{
    if ( isdefined( level._id_0C70 ) )
    {
        var_0 = level._id_0C70._id_0C71;
        var_1 = level._id_0C70._id_148D;
        var_2 = level._id_0C70._id_A9E7;
        level._id_0C70 = undefined;
        common_scripts\utility::_id_0F71( var_2, ::delete );
        common_scripts\utility::_id_0F71( var_0, ::delete );
        common_scripts\utility::_id_0F71( var_1, ::delete );
    }
}

_id_0C07( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        self waittill( var_0, var_1 );

        switch ( var_1 )
        {
            case "hit_fx":
                _id_04F3::_id_79CF( "flak88_explo", self, "tag_brass" );
                break;
            case "fire_artillery":
                _id_04F3::_id_79CF( "tank_sherman_turret_fire", self, "tag_flash" );
                break;
            case "switch_to_destroyed_model":
                self setmodel( self.model + "_destroyed" );
                break;
        }
    }
}

_id_6C93()
{
    _id_0505::_id_5325();
    var_0 = [ "mp_raids_normandy_axiswin_camera_01" ];
    var_1 = [ ::_id_6C8E, undefined ];
    level._id_6C86["axis"]._id_08F2 = "defenders";
    level._id_6C86["axis"]._id_8F53 = common_scripts\utility::_id_46B5( "anim_allies_start", "targetname" );
    level._id_6C86["axis"]._id_8097 = 12.0;
    level._id_6C86["axis"]._id_1F03 = var_0;
    level._id_6C86["axis"]._id_1F05 = var_1;
    level._id_6C86["axis"]._id_92D5 = ::_id_6C94;
    level._id_6C86["axis"]._id_2381 = ::_id_6C92;
    level._id_6C86["axis"]._id_1F06 = "genericprop_x3";
    level._id_6C86["axis"]._id_1F08 = "j_prop_1";
}

_id_6C8E( var_0 )
{
    level notify( "next_anim" );
    var_1 = [];
    var_1 = _id_0505::_id_3187( var_1, 1.5, 1500, 2.0, 4.0, 0.0 );
    thread _id_0505::_id_3188( var_0, var_1 );
}

_id_6C94()
{
    thread _id_04B8::axis_win_out();
    _id_0378::_id_8D74( "aud_axis_victory_sfx" );
    var_0 = "vignette_notify";
    level._id_148C = spawnstruct();
    enableocean();
    var_1 = level._id_6C86["axis"].origin;
    var_2 = level._id_6C86["axis"].angles;
    var_3 = common_scripts\utility::_id_46B5( "anim_allies_start", "targetname" );

    if ( !isdefined( var_3 ) )
        return;

    var_4 = var_3.origin;

    if ( !isdefined( var_4 ) )
        var_4 = ( 0, 0, 0 );

    var_5 = var_3.angles;

    if ( !isdefined( var_5 ) )
        var_5 = ( 0, 0, 0 );

    var_6 = [];
    var_7 = [ "mp_raids_normandy_axiswin_hero_higgins_01", "mp_raids_normandy_axiswin_ambient_ending_higgins_01", "mp_raids_normandy_axiswin_ambient_ending_higgins_02", "mp_raids_normandy_axiswin_ambient_ending_higgins_03", "mp_raids_normandy_axiswin_ambient_ending_higgins_04", "mp_raids_normandy_axiswin_ambient_ending_higgins_05", "mp_raids_normandy_axiswin_ambient_ending_higgins_06", "mp_raids_normandy_axiswin_ambient_ending_higgins_07", "mp_raids_normandy_axiswin_ambient_ending_higgins_08" ];

    foreach ( var_11, var_9 in var_7 )
    {
        var_10 = spawn( "script_model", var_4 );
        var_10 setmodel( "vehicle_usa_boat_higgins_mp" );
        var_10 _meth_8495( var_9, var_4, var_5 );
        var_6[var_6.size] = var_10;
    }

    var_12 = [ 1, 51, 1, 1, 1, 0 ];
    var_13 = [ 3, 52, 3, 3, 3, 0 ];
    var_14 = [ 9, 53, 9, 9, 9, 9 ];
    var_15 = [ 13, 54, 13, 13, 13, 0 ];
    var_16 = [ 16, 57, 16, 16, 16, 16 ];
    var_17 = [ 1, 51, 1, 1, 1, 0 ];
    var_18 = [ 3, 52, 3, 3, 3, 0 ];
    var_19 = [ 9, 53, 9, 9, 9, 9 ];
    var_20 = [ 13, 54, 13, 13, 13, 0 ];
    var_21 = [ 16, 57, 16, 16, 16, 16 ];
    var_22 = [ 1, 51, 1, 1, 1, 0 ];
    var_23 = [];

    foreach ( var_11, var_10 in var_6 )
    {
        if ( var_11 == 0 )
            continue;
        else
        {
            var_23[var_23.size] = spawn_npc_on_boat_tag_and_play_anim( var_6[var_11], "tag_driver", "mp_raids_higgins_boat_idle_underfire_driver", var_12 );
            var_23[var_23.size] = spawn_npc_on_boat_tag_and_play_anim( var_6[var_11], "tag_guy35", "mp_raids_higgins_boat_idle_underfire_npc01", var_13 );
            var_23[var_23.size] = spawn_npc_on_boat_tag_and_play_anim( var_6[var_11], "tag_guy21", "mp_raids_higgins_boat_idle_underfire_npc02", var_14 );
            var_23[var_23.size] = spawn_npc_on_boat_tag_and_play_anim( var_6[var_11], "tag_guy20", "mp_raids_higgins_boat_idle_underfire_npc03", var_15 );
            var_23[var_23.size] = spawn_npc_on_boat_tag_and_play_anim( var_6[var_11], "tag_guy15", "mp_raids_higgins_boat_idle_underfire_npc04", var_16 );
            var_23[var_23.size] = spawn_npc_on_boat_tag_and_play_anim( var_6[var_11], "tag_guy14", "mp_raids_higgins_boat_idle_underfire_npc05", var_17 );
            var_23[var_23.size] = spawn_npc_on_boat_tag_and_play_anim( var_6[var_11], "tag_guy6", "mp_raids_higgins_boat_idle_underfire_npc06", var_18 );
            var_23[var_23.size] = spawn_npc_on_boat_tag_and_play_anim( var_6[var_11], "tag_guy5", "mp_raids_higgins_boat_idle_underfire_npc07", var_19 );
            var_23[var_23.size] = spawn_npc_on_boat_tag_and_play_anim( var_6[var_11], "tag_guy33", "mp_raids_higgins_boat_idle_underfire_npc08", var_20 );
            var_23[var_23.size] = spawn_npc_on_boat_tag_and_play_anim( var_6[var_11], "tag_guy10", "mp_raids_higgins_boat_idle_underfire_npc09", var_21 );
            var_23[var_23.size] = spawn_npc_on_boat_tag_and_play_anim( var_6[var_11], "tag_guy16", "mp_raids_higgins_boat_idle_underfire_npc10", var_22 );
        }
    }

    var_25 = [];
    var_26 = [ "mp_raids_normandy_axiswin_hero_axisturret_gunner_01", "mp_raids_normandy_axiswin_hero_axisturret_gunner_02" ];
    var_27 = _id_0502::_id_4627( game["defenders"] );
    var_27 = common_scripts\utility::array_randomize( var_27 );

    for ( var_11 = 0; var_11 < var_26.size; var_11++ )
    {
        var_28 = spawn( "script_model", var_1 );
        var_28 _meth_84C7( [ 2, 1, 2, 2, 2, 0 ], "axis" );
        var_28 _meth_8495( var_26[var_11], var_1, var_2 );
        var_25[var_25.size] = var_28;
    }

    var_29 = [];
    var_30 = getentarray( "armored_mg", "script_noteworthy" );
    common_scripts\utility::_id_0F71( var_30, ::_meth_805C );
    var_31 = [ "mp_raids_normandy_axiswin_hero_axis_turret_01", "mp_raids_normandy_axiswin_hero_axis_turret_02" ];

    foreach ( var_33 in var_31 )
    {
        var_34 = spawn( "script_model", var_1 );
        var_34 setmodel( "npc_ger_mg42_apc_halftrack_shield_turret" );
        var_34 _meth_8495( var_33, var_1, var_2 );
        var_29[var_29.size] = var_34;
    }

    var_36 = [];
    var_37 = [];
    var_38 = [ "mp_raids_normandy_axiswin_player_01", "mp_raids_normandy_axiswin_player_02", "mp_raids_normandy_axiswin_player_03", "mp_raids_normandy_axiswin_player_04", "mp_raids_normandy_axiswin_player_05", "mp_raids_normandy_axiswin_player_06", "mp_raids_normandy_axiswin_player_07", "mp_raids_normandy_axiswin_player_08", "mp_raids_normandy_axiswin_player_09", "mp_raids_normandy_axiswin_player_10", "mp_raids_normandy_axiswin_player_11", "mp_raids_normandy_axiswin_player_12", "mp_raids_normandy_axiswin_player_13", "mp_raids_normandy_axiswin_player_14", "mp_raids_normandy_axiswin_player_15", "mp_raids_normandy_axiswin_higgins_death_guy01", "mp_raids_normandy_axiswin_higgins_death_guy03", "mp_raids_normandy_axiswin_higgins_death_guy04", "mp_raids_normandy_axiswin_higgins_death_guy05", "mp_raids_normandy_axiswin_higgins_death_guy06", "mp_raids_normandy_axiswin_higgins_death_guy07", "mp_raids_normandy_axiswin_higgins_death_guy08", "mp_raids_normandy_axiswin_higgins_death_guy09", "mp_raids_normandy_axiswin_higgins_death_guy10" ];

    foreach ( var_11, var_40 in var_38 )
    {
        var_41 = spawn( "script_model", var_1 );
        var_41 _meth_84C7( [ 1, 1, 1, 1, 1, 0 ], "allies" );
        var_41 _meth_8495( var_40, var_1, var_2 );
        var_37[var_37.size] = var_41;
        var_42 = spawn( "weapon_m1garand_mp", ( 0, 0, 0 ), 1 );
        var_42 _meth_8055( var_41, "tag_weapon_right", ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_36[var_36.size] = var_42;
    }

    level._id_148C = spawnstruct();
    level._id_148C.axis_soldiers = var_25;
    level._id_148C._id_9F96 = var_29;
    level._id_148C.ally_soldiers = var_37;
    level._id_148C.boats = var_6;
    level._id_148C.boat_npc = var_23;
    level._id_148C._id_A9E7 = var_36;
}

outrovignette_axis_anim_custom( var_0, var_1, var_2, var_3 )
{
    level waittill( "next_anim" );

    foreach ( var_6, var_5 in var_0 )
        var_5 _meth_8495( var_1[var_6] + "_shot02", var_2, var_3 );

    level waittill( "next_anim" );
    var_0[0] _meth_8495( var_1[0] + "_shot03", var_2, var_3 );
}

_id_6C92()
{
    if ( isdefined( level._id_148C ) )
    {
        var_0 = level._id_148C.axis_soldiers;
        var_1 = level._id_148C._id_9F96;
        var_2 = level._id_148C.ally_soldiers;
        var_3 = level._id_148C.boats;
        var_4 = level._id_148C.boat_npc;
        var_5 = level._id_148C._id_A9E7;
        level._id_148C = undefined;
        common_scripts\utility::_id_0F71( var_0, ::delete );
        common_scripts\utility::_id_0F71( var_1, ::delete );
        common_scripts\utility::_id_0F71( var_2, ::delete );
        common_scripts\utility::_id_0F71( var_3, ::delete );
        common_scripts\utility::_id_0F71( var_4, ::delete );
        common_scripts\utility::_id_0F71( var_5, ::delete );
    }
}

_id_1487( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        self waittill( var_0, var_1 );
        thread _id_1488( var_0, var_1 );
    }
}

_id_1488( var_0, var_1 )
{
    self endon( "death" );

    switch ( var_1 )
    {
        case "hit_fx":
            _id_04F3::_id_79CF( "b17_mid_air_expl_close", self, "tag_origin" );
            _id_04F3::_id_79CF( "b17_death_fall", self, "tag_origin" );
            wait 2.333;
            break;
        case "fire_artillery":
            _id_04F3::_id_79CB( "flak88_fire", self gettagorigin( "tag_flash" ) + ( 0, 0, 8 ) );
            break;
        default:
            break;
    }
}

_id_9DC5( var_0, var_1 )
{
    wait( var_1 );
    _func_14C( var_0, 1 );
}

_id_7FC0()
{
    level endon( "game_ended" );
    waittillframeend;
    _id_7F92();
    _id_0502::_id_7B35();
    rundestroycommequipment();
    _id_0502::_id_7B35();
    _id_7FA6();
    _id_0502::_id_7B35();
    _id_0502::_id_7F9A();
}

_id_7FCF()
{
    _func_2E9( "A", "A", "A" );
    thread _id_7F98();
    thread _id_7F82();
    level waittill( "bunkers_done" );
    thread _id_8B04();
    thread _id_8B02();
    level waittill( "comm_equipment_done" );
    level thread _id_8B03();
    level thread _id_8B01();
    level waittill( "guns_done" );
}

_id_7F98()
{
    level endon( "game_ended" );
    level endon( "bunkers_done" );
    level waittill( "objectiveComplete", var_0 );

    if ( var_0 == "bunker_hp_a" )
        _id_0502::_id_90A4( "B" );
    else
        _id_0502::_id_90A4( "C" );
}

_id_7F82()
{
    level waittill( "objectiveComplete" );
    _id_0502::_id_90A4( undefined, "Z" );
}

_id_8B04()
{
    level thread _id_0502::_id_90A4( "D" );
    wait 0.1;
    level endon( "objectiveComplete" );
    maps\mp\gametypes\_hostmigration::_id_A6F5( 14.9 );
    level thread _id_0502::_id_90A4( "E" );
}

_id_8B02()
{
    wait 0.1;
    level endon( "objectiveComplete" );
    maps\mp\gametypes\_hostmigration::_id_A6F5( 14.9 );
    level thread _id_0502::_id_90A4( undefined, "E" );
}

_id_8B03()
{
    level thread _id_0502::_id_90A4( "G" );
}

_id_8B01()
{
    maps\mp\gametypes\_hostmigration::_id_A6F5( 20 );
    _id_0502::_id_90A4( undefined, "G" );
}

_id_7F92()
{
    level notify( "runBunkersObjective" );
    thread _id_7F84();
    _id_04FF::_id_6972( "capture_bunkers" );
    level.bots_build_walls_radius = 2000;
    _func_032( "ui_raid_objective_index_allies", 0 );
    _func_032( "ui_raid_objective_index_axis", 3 );
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_0502::_id_86DE( _id_0501::_id_4647( "capture2x_objectiveTime" ), 1 );
    var_0 = _id_0502::_id_6514();
    _id_04FF::_id_6982( "capture_bunkers" );
    level.bots_build_walls_radius = undefined;
    level thread _id_0500::_id_1E85( game["defenders"], 15, "comm_equipment" );
    _id_0502::_id_697A( "capture_bunkers" );
    level notify( "bunkers_done" );
}

rundestroycommequipment()
{
    level notify( "run_objective_comm_equipment" );
    thread _id_7FA5();
    var_0 = "comm_equipment";
    _id_04FF::_id_6972( var_0 );
    _id_0502::_id_697F( var_0 );
    _func_032( "ui_raid_objective_index_allies", 1 );
    _func_032( "ui_raid_objective_index_axis", 4 );
    _id_0502::_id_86DE( _id_0501::_id_4647( "destroy_objectiveTime" ), 2 );
    _id_04FF::_id_6982( var_0 );
    level thread _id_0500::_id_1E85( game["defenders"], 15, "gun_01" );
    level notify( "comm_equipment_done" );
}

_id_7FA6()
{
    _func_032( "ui_raid_objective_index_allies", 2 );
    _func_032( "ui_raid_objective_index_axis", 5 );
    _id_04FF::_id_6972( "destroy_guns" );
    thread _id_7F97();
    var_0 = common_scripts\utility::_id_46B7( "gun_muzzle", "targetname" );

    foreach ( var_2 in level.artilleryguntop )
        thread _id_1F62( var_2 );

    _id_0502::_id_86DE( _id_0501::_id_4647( "multibomb_objectiveTime" ), 3 );
    _id_04FF::_id_6982( "destroy_guns" );
    _id_0502::_id_697A( "destroy_guns" );
    level notify( "guns_done" );
}

setupartilleryguns()
{
    level.artilleryguntop = getentarray( "artillery_top", "targetname" );
    level.artillerygunbottom = getentarray( "artillery_bottom", "targetname" );

    foreach ( var_1 in level.artilleryguntop )
        var_1 _meth_8276( "mp_raids_german_artillery_idle", "end_anim" );

    var_3 = common_scripts\utility::_id_46B7( "multiBombObjective", "script_noteworthy" );

    foreach ( var_1 in var_3 )
    {
        var_5 = undefined;
        var_6 = getentarray( var_1.target, "targetname" );

        foreach ( var_8 in var_6 )
        {
            if ( isdefined( var_8._id_0165 ) && var_8._id_0165 == "trigger" )
                var_5 = var_8;
        }

        var_10 = getentarray( var_5.target, "targetname" );

        foreach ( var_8 in var_10 )
        {
            if ( isdefined( var_8._id_0165 ) && var_8._id_0165 == "bomb_model" )
                var_8.origin = var_8.origin - ( 0, 0, 500 );
        }
    }
}

_id_1F62( var_0 )
{
    level endon( "game_ended" );
    level endon( "guns_done" );
    var_0 endon( "stop_firing" );
    var_1 = spawn( "script_origin", var_0.origin );
    var_2 = var_0 gettagorigin( "TAG_FLASH" );
    var_3 = var_0 _meth_8181( "TAG_FLASH" );
    var_4 = anglestoforward( var_3 );

    for (;;)
    {
        wait( _func_0A4( 20, 30 ) );
        var_0 _meth_8276( "mp_raids_german_artillery_fire", "end_anim" );
        playfx( common_scripts\utility::_id_44F5( "cannon_flash" ), var_2, var_4 );
        var_1 _id_0378::_id_8D74( "aud_cannon_firing" );
    }
}

checknojipscore()
{
    if ( !game["switchedsides"] )
        return;

    if ( !common_scripts\utility::_id_562E( self.ismultibomb ) )
        return;

    if ( !common_scripts\utility::_id_562E( self._id_651B ) )
        return;

    var_0 = self._id_6E78;
    var_1 = undefined;

    foreach ( var_3 in level._id_79AE._id_08DB )
    {
        if ( var_3._id_695A == var_0 )
        {
            var_1 = var_3;
            break;
        }
    }

    if ( !isdefined( var_1 ) )
        return;

    var_5 = 0;
    var_6 = 0;

    foreach ( var_8 in var_1._id_94CE )
    {
        var_5 = var_5 + var_8.numbombsplanted;
        var_6 = var_6 + var_8.numbombsrequired;
    }

    if ( var_6 <= 0 )
        return;

    if ( var_5 / var_6 < 0.5 )
        return;

    _func_246( 1 );
}

ongunexplode( var_0 )
{
    var_1 = [];
    var_1[1] = [ "day_german_artillery_01_top_des03_rig", "day_german_artillery_01_bot_des03_rig", "mp_raids_german_artillery_transition", "r_dday_cannon_explosion_rnr", "r_dday_bunker_rolling_smoke" ];
    var_1[2] = [ "day_german_artillery_01_top_des01_rig", "day_german_artillery_01_bot_des01_rig", "mp_raids_german_artillery_transition", "r_dday_cannon_explosion_rnr", "r_dday_cannon_fire_a" ];
    var_1[3] = [ "day_german_artillery_01_top_des02_rig", "day_german_artillery_01_bot_des02_rig", "mp_raids_german_artillery_destroyed_a", "r_dday_gun_exp_final_state", "r_dday_cannon_smoke_black" ];
    var_2 = undefined;
    var_3 = undefined;

    foreach ( var_5 in level.artilleryguntop )
    {
        if ( var_5._id_0165 == self.targetname )
            var_2 = var_5;
    }

    foreach ( var_8 in level.artillerygunbottom )
    {
        if ( var_8._id_0165 == self.targetname )
            var_3 = var_8;
    }

    _func_147( common_scripts\utility::_id_44F5( var_1[var_0.numbombsplanted][3] ), var_2, "TAG_YAW" );
    _func_147( common_scripts\utility::_id_44F5( var_1[var_0.numbombsplanted][4] ), var_2, "TAG_YAW" );
    var_2 setmodel( var_1[var_0.numbombsplanted][0] );
    var_2 _meth_8276( var_1[var_0.numbombsplanted][2], "end_anim" );
    var_3 setmodel( var_1[var_0.numbombsplanted][1] );

    if ( var_0.numbombsplanted == 3 )
    {
        _func_148( common_scripts\utility::_id_44F5( "r_dday_bunker_rolling_smoke" ), var_2, "TAG_YAW" );
        _func_148( common_scripts\utility::_id_44F5( "r_dday_cannon_fire_a" ), var_2, "TAG_YAW" );
        var_2 notify( "stop_firing" );
    }

    _id_0378::_id_8D74( "aud_cannon_bombed", var_2.origin, var_3.origin, var_0.numbombsplanted );
    checknojipscore();
    var_10 = getentarray( "bomb_dmg", "targetname" );
    var_10 = _func_1AC( var_10, var_2.origin );
    wait 0.25;

    foreach ( var_12 in level.players )
    {
        if ( var_12 istouching( var_10[0] ) )
            var_12 _meth_8059( 99999, var_10[0].origin, undefined, undefined, "MOD_EXPLOSIVE", "bomb_site_mp" );
    }
}

_id_7F84()
{
    level waittill( "kill_axis_intro" );
    level._id_16ED = common_scripts\utility::_id_46B7( "ally_beach_spawn", "targetname" );

    for ( var_0 = 0; var_0 < 20; var_0++ )
    {
        var_1 = common_scripts\utility::_id_46B5( level._id_16ED[var_0].target, "targetname" );
        _id_0C72( level._id_16ED[var_0], var_1 );
    }

    thread _id_16EC();
    thread _id_7B74();
}

_id_16EC()
{
    level endon( "bunkers_done" );

    for (;;)
    {
        while ( level._id_0BC2.size >= level._id_6071 )
            wait 0.5;

        if ( level._id_6071 <= 0 )
            break;

        var_0 = common_scripts\utility::random( level._id_16ED );
        var_1 = common_scripts\utility::_id_46B5( var_0.target, "targetname" );
        waitframe();
        _id_0C72( var_0, var_1 );
        waitframe();
    }
}

_id_7B74()
{
    while ( level._id_6071 > 0 )
    {
        wait 8.0;
        level._id_6071 = max( 0, level._id_6071 - 2 );
    }
}

_id_0C72( var_0, var_1 )
{
    var_2 = _func_082( var_0.origin, 8 );
    var_3 = [[ level._id_0A4D ]]( "beach_ally", game["attackers"], undefined, var_2, var_0.angles, undefined, 0, 0, "recruit" );

    if ( isdefined( var_3 ) )
    {
        if ( var_3.team == "axis" )
            var_3 _meth_866E( 1 );

        var_3 _meth_8528( 1, "allies" );
        var_3 thread _id_0C73( var_0, var_1 );
        level._id_0BC2[level._id_0BC2.size] = var_3;
    }
}

_id_0C73( var_0, var_1 )
{
    var_2 = _func_0B9( var_1.origin, 256, 0 );
    var_3 = [ "J_Hip_LE", "J_Neck", "J_Head", "J_Shoulder_RI" ];
    var_4 = _func_0A4( 0, 3 );
    var_5 = undefined;
    self _meth_837B( "default" );
    self _meth_8356( var_2[0].origin, 16, "critical" );
    self._id_0009 = undefined;
    self.agentspeedscale = 0.8;
    _id_0513::_id_A13B();
    self._id_00CA = 1;
    self.health = 55;
    thread _id_6366( var_0, var_1 );
    thread _id_0C6E();
}

_id_0C6E()
{
    self endon( "death" );
    level endon( "game_ended" );
    wait( _func_0A4( 15, 20 ) );
    var_0 = _func_0A4( 0, 10 );

    if ( var_0 < 4 )
    {
        var_1 = "MOD_EXPLOSIVE";
        playfx( common_scripts\utility::_id_44F5( "mortar_explosion_lrg" ), self.origin );
        _id_0378::_id_8D74( "aud_beach_mortar_explode_npc" );
    }
    else
    {
        var_1 = "MOD_RIFLE_BULLET";
        _func_147( common_scripts\utility::_id_44F5( "blood_impact" ), self, "J_Head" );
        _id_0380::_id_6844( "bullet_flesh_whiz_plr_shared", undefined, self, 0, 1.0 );
        wait 0.1;
    }

    self _meth_8059( 9999, self.origin, undefined, undefined, var_1 );
    _id_0380::_id_6844( "generic_death_american_1", undefined, self, 0, 1.0 );
}

_id_6366( var_0, var_1 )
{
    self waittill( "death" );
    level._id_0BC2 = common_scripts\utility::_id_0F93( level._id_0BC2, self );
}

runbeachcompletecleanup()
{
    var_0 = common_scripts\utility::_id_46B5( "destroy_shingle_1", "targetname" );
    var_1 = common_scripts\utility::_id_46B5( "destroy_shingle_2", "targetname" );
    var_2 = common_scripts\utility::_id_46B5( "destroy_shingle_3", "targetname" );
    _id_04F7::_id_5A4F( var_0.origin, 128 );
    _id_04F7::_id_5A4F( var_1.origin, 128 );
    _id_04F7::_id_5A4F( var_2.origin, 128 );
    var_3 = common_scripts\utility::_id_46B5( "destroy_beach_bunker_doors", "targetname" );
    _id_04F7::_id_5A4F( var_3.origin, 300 );
    _id_04F7::_id_2F99( var_3.origin, 300 );
    wait 1.0;
    var_4 = getentarray( "beach_post_gameplay_ladders", "script_noteworthy" );

    foreach ( var_6 in var_4 )
    {
        if ( var_6.classname == "script_brushmodel" )
        {
            var_6 _meth_82C1();
            var_7 = _id_04F7::_id_440F();
            var_8 = common_scripts\utility::_id_40B0( var_6.origin, var_7 );
            var_9 = var_8[0];
            _id_04F7::disable_wall( var_9 );
            var_10 = var_9 _id_0502::_id_207C( "build_ladder_traversal_start" )[0];
            var_11 = _func_0B5( var_10.target, "targetname" );
            _func_205( var_10, var_11, 1 );
            var_12 = var_9 _id_0502::_id_207C( "ladder_traversal_start" )[0];
            var_13 = _func_0B5( var_12.target, "targetname" );
            _func_206( var_12, var_13, 1 );
        }
        else if ( var_6.classname == "script_model" )
            var_6 _meth_805B();
    }
}

runbeachladdersetup()
{
    var_0 = getentarray( "beach_post_gameplay_ladders", "script_noteworthy" );

    foreach ( var_2 in var_0 )
    {
        if ( var_2.classname == "script_brushmodel" )
        {
            var_2 _meth_82C2();
            continue;
        }

        if ( var_2.classname == "script_model" )
            var_2 _meth_805C();
    }
}

_id_7FA5()
{
    thread runbeachcompletecleanup();
    var_0 = _func_0B6( "guns_mortars", "targetname" );
    var_1 = common_scripts\utility::_id_46B5( "guns_artillery", "targetname" );
    var_2 = common_scripts\utility::_id_46B5( var_1.target, "targetname" );
    var_3 = _func_0B8( var_1.origin, 310, 0, 200 );

    for ( var_4 = 0; var_4 < var_3.size; var_4++ )
    {
        var_5 = var_3[var_4];

        if ( !_func_200( var_5, 1 ) )
        {
            var_3 = common_scripts\utility::_id_0F93( var_3, var_5 );
            var_4--;
        }
    }

    var_6 = _func_190( "script_model", var_1.origin );
    var_7 = _func_190( "script_model", var_1.origin );
    thread _id_052A::_id_8C0B( "missile_strike", undefined, var_6, var_7, game["defenders"] );
    var_8 = 10000;
    var_9 = gettime();

    while ( gettime() - var_9 < var_8 )
    {
        var_10 = var_2.origin + ( _func_0A5( -200, 200, 0 ), _func_0A5( -200, 200, 0 ), 0 );
        var_11 = var_3[randomint( var_3.size )].origin;
        var_12 = _func_1B6( "missile_strike_projectile_axis_mp", var_10, var_11, 2.5, 3200 );
        var_12 thread _id_1000( var_1.origin );
        var_12 _id_0378::_id_8D74( "aud_interlude_artillery" );
        wait( _func_0A5( 0.5, 1.0 ) );
    }

    wait 2.0;
    thread _id_2378( var_6, var_7 );
}

_id_1000( var_0 )
{
    self waittill( "explode", var_1 );

    foreach ( var_3 in level.players )
    {
        if ( var_3.team == game["defenders"] )
            continue;

        if ( !maps\mp\_utility::isreallyalive( var_3 ) )
            continue;

        var_4 = distancesquared( var_0, var_3.origin );
        var_5 = 250000;
        var_6 = ( var_5 - var_4 ) / var_5;

        if ( var_6 > 0 )
        {
            var_7 = 50 + 500 * var_6;
            var_3 _meth_8059( var_7, var_0, undefined, undefined, "MOD_EXPLOSIVE" );
        }
    }
}

_id_2378( var_0, var_1 )
{
    if ( isdefined( var_0 ) )
        var_0 _meth_8352( 100, 0 );

    if ( isdefined( var_1 ) )
        var_1 _meth_8352( 100, 0 );

    wait 0.1;
    thread _id_052A::_id_238B( var_0, var_1 );
}

_id_7F8D()
{
    level notify( "runObjectiveBuildBarricade" );
    thread _id_7F97();
    _func_032( "ui_raid_objective_index_allies", 2 );
    _func_032( "ui_raid_objective_index_axis", 5 );
    _id_04FF::_id_6972( "build_barricade" );
    _id_0502::_id_86DE( 4, 3 );
    _id_04FF::_id_6982( "build_barricade" );
    _id_0502::_id_697A( "build_barricade" );
}

_id_6368()
{
    var_0 = 48;
    var_1 = 110;
    var_2 = common_scripts\utility::_id_46B5( "build_barricade", "targetname" );
    var_3 = getentarray( "build_barricade_model", "targetname" );
    level._id_15CD = 0;

    foreach ( var_5 in var_3 )
    {
        if ( isdefined( var_5.target ) )
        {
            var_6 = getentarray( var_5.target, "targetname" );

            if ( var_6.size )
            {
                foreach ( var_8 in var_6 )
                    var_8 _meth_8055( var_5 );
            }
        }

        var_5._id_92F0 = var_5.origin;

        if ( var_5._id_81E1 < 3 )
        {
            var_5.origin = var_5.origin - ( 0, 0, var_0 );
            continue;
        }

        var_5.origin = var_5.origin - ( 0, 0, var_1 );
    }

    level waittill( "guns_done" );

    for ( var_11 = 1; var_11 < 6; var_11++ )
    {
        var_2 waittill( "flag_captured" );
        level notify( "barricade_section_built" );
        level._id_15CD++;

        foreach ( var_5 in var_3 )
        {
            if ( var_11 == var_5._id_81E1 )
                var_5 _meth_82B1( var_5._id_92F0, 3, 1, 1 );
        }
    }
}

_id_7F95()
{
    level notify( "runBunkersObjective" );
    thread _id_7F97();
    _id_0502::_id_697F( "counterAttackObjective" );
    _id_04FF::_id_6972( "counter_attack" );
    _func_032( "ui_raid_objective_index_allies", 2 );
    _func_032( "ui_raid_objective_index_axis", 5 );
    var_0 = _id_0502::_id_6514();
    var_0 thread _id_0502::_id_6517( "counter_attack", _id_04FF::_id_6982, "counter_attack" );
    level waittill( "objectiveComplete", var_1 );
    _id_0502::_id_6936();
    _id_04FF::_id_6935( var_1 );
    _id_0502::_id_697A( "counterAttackObjective" );
}

_id_1BB2()
{
    var_0 = getentarray( "break_objects_tank", "targetname" );
    var_1 = getentarray( "break_objects_tank_collision", "targetname" );
    self waittill( "trigger" );

    foreach ( var_3 in var_0 )
        var_3 _meth_805C();

    foreach ( var_3 in var_1 )
        var_3 _meth_82C2();
}

_id_7F97()
{
    var_0 = _func_18E( "counter_tank", "targetname" );
    var_1 = _func_18E( "counter_tank", "targetname" );
    level.ddaytank = _id_2A3A( var_1 );
    var_2 = _func_18E( "tank_turret_trigger", "targetname" );
    level.ddaytank thread _id_2A3B( var_2, game["defenders"] );

    if ( isdefined( level.ddaytank._id_9EDD ) )
        level.ddaytank._id_9EDD thread _id_0504::_id_9F9B( game["defenders"] );

    level.ddaytank _meth_8280( 0, 15, 5 );
    wait 2;
    level.ddaytank _meth_827C( level.ddaytank._id_92ED );
    var_3 = _func_1DB( "break_objects", "targetname" );
    var_3 thread _id_1BB2();

    for (;;)
    {
        level.ddaytank _meth_8280( 0, 15, 5 );

        while ( !isdefined( level.ddaytank._id_9EDD._id_73C9 ) )
            wait 0.1;

        level.ddaytank _meth_8280( 5, 15, 5 );

        while ( isdefined( level.ddaytank._id_9EDD._id_73C9 ) )
        {
            wait 0.1;
            var_4 = level.ddaytank _meth_84C8();

            if ( !isdefined( var_4.target ) )
                level.ddaytank.reachedendnode = 1;
        }
    }
}

_id_7F89()
{
    waittillframeend;
    maps\mp\_utility::gameflagwait( "prematch_done" );
    _id_04F4::_id_863D( "allies_A", "active", 5 );
    _id_04F4::_id_863D( "axis_A", "active", 5 );
    _id_04F4::_id_863D( "axis_B", "active", 5 );
    _id_04F4::_id_863D( "axis_C", "active", 5 );
    _id_04F4::_id_8BEF( [ "allies_A", "axis_A" ] );
    level waittill( "bunkers_done" );
    _id_04F4::_id_863D( "axis_A", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_B", "axis_B" ] );
    level thread _id_04F4::_id_9C77( "allies_B", 20 );
    level waittill( "comm_equipment_done" );
    _id_04F4::_id_863D( "axis_B", "inactive" );
    _id_04F4::_id_7D4E();
    _id_04F4::_id_8BEF( [ "allies_C", "axis_C" ] );
    level thread _id_04F4::_id_9C77( "allies_C2", 20 );
    _id_04F4::_id_8C13( "allies_C", 1 );
    maps\mp\gametypes\_hostmigration::_id_A6F5( 20 );
    _id_04F4::_id_8C13( "allies_C", 0 );
}

_id_7F86()
{
    level endon( "bunkers_done" );
    var_0 = _func_0B6( "beach_mortar", "targetname" );
    maps\mp\gametypes\_hostmigration::_id_A6F5( 30 );

    for (;;)
    {
        wait( _func_0A4( 5, 8 ) );
        var_1 = 3;
        var_0 = common_scripts\utility::array_randomize( var_0 );
        var_2 = [];

        foreach ( var_4 in var_0 )
        {
            foreach ( var_6 in level.players )
            {
                if ( distancesquared( var_4.origin, var_6.origin ) >= 262144 )
                    var_2[var_2.size] = var_4;

                break;
            }

            if ( var_2.size >= var_1 )
                break;
        }

        for ( var_9 = 0; var_9 < var_2.size; var_9++ )
        {
            var_10 = var_2[var_9].origin;
            var_10 = ( var_10[0], var_10[1], 0 );
            thread _id_052A::_id_3216( -1, var_10, undefined, "axis", "mortar_strike", "axis", "mortar_strike_projectile_d_day_mp" );
            wait( _id_052A::_id_46E0( "mortar_strike" ) );
        }

        waitframe();
    }
}

_id_7F94()
{
    level endon( "game_ended" );
    var_0 = getentarray( "counterattack_hp_border", "targetname" );

    foreach ( var_2 in var_0 )
        var_2 _meth_805C();

    level waittill( "guns_done" );

    foreach ( var_2 in var_0 )
        var_2 _meth_805B();
}

_id_A90A()
{
    level endon( "game_ended" );
    var_0 = common_scripts\utility::_id_46B7( "shingle", "targetname" );

    foreach ( var_2 in var_0 )
        var_2 thread _id_63E1();

    level waittill( "shingle_breached" );
    level thread _id_0500::_id_1E85( game["attackers"], 5, "capture_bunkers" );
}

_id_63E1()
{
    level endon( "game_ended" );
    self._id_1D33 = "waypoint_buildable_active_map";
    waittillframeend;
    self._id_1D34 = self.origin;
    _func_1D2( self._id_6989, self._id_1D34 );
    self waittill( "trigger" );

    if ( self._id_6989 >= 0 )
        _func_1D0( self._id_6989, "invisible" );

    level notify( "shingle_breached" );
}

_id_2A3A( var_0 )
{
    var_1 = _func_1E0( var_0.model, var_0.targetname, var_0._id_01C8, var_0.origin, var_0.angles );
    var_1._id_01C8 = var_0._id_01C8;
    var_1 _meth_80B3();
    var_1 _meth_82C3( 0 );
    var_1.target = var_0.target;
    var_1._id_A045 = _id_0504::_id_A3FE;
    var_1._id_A3EF = 1;
    var_1 _meth_867B( 1 );
    var_1 thread _id_0502::_id_2FC4();
    var_1._id_4881 = 1;
    var_1._id_37D8 = var_1 getentitynumber();
    var_1._id_92ED = _func_1DB( var_1.target, "targetname" );
    _id_0502::_id_09FF( var_1 );
    var_2 = undefined;

    if ( var_1._id_01C8 == "ger_tank_king_tiger_mp" )
        var_2 = "TAG_TURRET_4";

    _id_0504::_id_794B( var_1, var_2, "npc_ger_mg42_tigerii_bucket_mp", "turretweapon_mg42_bucket_mp", game["defenders"] );
    self._id_A2C8 = var_1;
    self._id_5DC0 = self._id_A2C8;
    waittillframeend;
    var_1 _meth_827A( var_1._id_92ED );
    return var_1;
}

_id_2A3B( var_0, var_1 )
{
    var_0 endon( "death" );
    var_0 _meth_80B3();
    var_0 _meth_8070();
    var_0 _meth_83EF();
    var_0 _meth_80CE( &"RAIDS_USE_TANK_TURRET" );
    var_0 _meth_80CD( "HINT_NOICON" );

    if ( !isdefined( self._id_9EDD ) )
        return;

    var_0 _meth_8055( self );
    var_0._id_9EDD = self._id_9EDD;
    var_0 thread _id_0504::_id_9F9B( var_1 );
    var_0._id_6DB2 = var_1;
    level._id_79C2._id_9F96[level._id_79C2._id_9F96.size] = var_0;

    for (;;)
    {
        var_0 makeusable();
        self._id_9EDD._id_73C9 = undefined;
        var_0 waittill( "trigger", var_2 );
        var_2 thread _id_02F2::_id_8A9D( "mp_war_vehicle_turret", 0.1 );
        waittillframeend;

        if ( !isdefined( var_2 ) )
            continue;

        if ( var_2 _id_028D::_id_5855() )
            continue;

        self._id_9EDD _meth_8093( var_2 );
        var_2 _meth_86AA( 1 );
        self._id_9EDD._id_73C9 = var_2;
        var_0 _meth_80B3();
        self._id_9EDD waittill( "turretownerchange" );

        if ( isdefined( var_2 ) )
        {
            var_2 thread _id_02F2::_id_8A9F( "mp_war_vehicle_turret", 0.1 );
            var_2 _meth_86AA( 0 );
        }
    }
}

_id_9487()
{
    waitframe();
    maps\mp\_utility::gameflagwait( "prematch_done" );
    wait 5;
    maps\mp\_utility::gameflagset( "finished_intro_vignette_allies" );
    maps\mp\_utility::gameflagset( "finished_intro_vignette_axis" );
}

_id_7FCC()
{
    thread _id_7F85();
    thread runantenaambience();
    thread _id_7F91();
}

_id_7F85()
{

}

_id_7F87()
{
    level endon( "bunkers_done" );
    thread _id_90B7();
}

_id_90B7()
{
    wait 25;
    var_0 = common_scripts\utility::_id_46B7( "struct_vista_planes", "targetname" );

    foreach ( var_2 in var_0 )
    {
        var_3 = spawn( "script_model", self.origin );
        var_3 setmodel( "usa_bomber_b17_raid" );
        var_3 _meth_82B1( common_scripts\utility::_id_46B5( self.target, "targetname" ).origin, 20 );
        wait 20;
        var_3 delete();
    }
}

runantenaambience()
{
    level waittill( "bunkers_done" );
}

_id_7F91()
{
    level waittill( "comm_equipment_done" );
    thread runparatrooperfx();
}

runparatrooperfx()
{
    var_0 = common_scripts\utility::_id_46B7( "paratrooper_fx_spawn", "targetname" );

    foreach ( var_2 in var_0 )
        playfx( common_scripts\utility::_id_44F5( "paratrooper_deploy" ), var_2.origin, anglestoforward( var_2.angles ) );
}

_id_7F88()
{
    var_0 = common_scripts\utility::_id_46B7( "struct_vista_smoke", "script_noteworthy" );

    foreach ( var_2 in var_0 )
        playfx( common_scripts\utility::_id_44F5( "large_fire_smoke_mp" ), var_2.origin );
}

_id_7F90()
{
    wait 5;
    level._id_1DA4 = common_scripts\utility::_id_46B7( "ally_bunker_spawn", "targetname" );

    for ( var_0 = 0; var_0 < level._id_1DA4.size; var_0++ )
    {
        var_1 = common_scripts\utility::_id_46B5( level._id_1DA4[var_0].target, "targetname" );
        _id_0C72( level._id_1DA4[var_0], var_1 );
    }
}

initvignettemgs()
{
    var_0 = getentarray( "raid_turret_static", "targetname" );

    foreach ( var_2 in var_0 )
    {
        if ( isdefined( var_2._id_8260 ) && var_2._id_8260 == "d_day_vignette_mg" )
            var_2 thread watchvignettemguse();
    }
}

watchvignettemguse()
{

}

patchupdatebarbedwireexplosivemodel()
{
    wait 5;

    foreach ( var_1 in level._id_79C2._id_159A )
    {
        if ( isdefined( var_1.explosivemodel ) )
        {
            if ( distancesquared( var_1.explosivemodel.origin, ( 1188.3, -16319.4, -582.8 ) ) < 16384 )
            {
                var_1.explosivemodel.origin = ( 1199.2, -16306.1, -612.8 );
                var_1.explosivemodel.angles = ( 66.2977, 40.0982, -0.00115356 );
                continue;
            }

            if ( distancesquared( var_1.explosivemodel.origin, ( 876.2, -16060, -601.1 ) ) < 16384 )
            {
                var_1.explosivemodel.origin = ( 876.2, -16059.5, -601.1 );
                var_1.explosivemodel.angles = ( 43.3811, 30.3943, -19.9651 );
                continue;
            }

            if ( distancesquared( var_1.explosivemodel.origin, ( 710.6, -16633, -480.8 ) ) < 16384 )
            {
                var_1.explosivemodel.origin = ( 721.1, -16632, -504.3 );
                var_1.explosivemodel.angles = ( 37.3524, 302.787, -30.8398 );
                continue;
            }

            if ( distancesquared( var_1.explosivemodel.origin, ( -767.8, -16040.9, -559.9 ) ) < 16384 )
            {
                var_1.explosivemodel.origin = ( -748.4, -16026.7, -581.9 );
                var_1.explosivemodel.angles = ( 46.861, 30.5971, -35.8907 );
                continue;
            }

            if ( distancesquared( var_1.explosivemodel.origin, ( -929.699, -16746.2, -450.5 ) ) < 16384 )
            {
                var_1.explosivemodel.origin = ( -929.699, -16744.7, -450.5 );
                var_1.explosivemodel.angles = ( 52.0888, 36.98, -20.7503 );
            }
        }
    }
}

botgetmaxturretdistscalar( var_0 )
{
    if ( var_0.type == "trigger_on_vehicle" && isdefined( var_0._id_9EDD._id_A2C8 ) )
    {
        if ( !common_scripts\utility::_id_562E( var_0._id_9EDD._id_A2C8.reachedendnode ) )
            return 2.0;
    }

    return 1.0;
}

botgetincreasedturretchance( var_0 )
{
    if ( var_0.type == "trigger_on_vehicle" && isdefined( var_0._id_9EDD._id_A2C8 ) )
    {
        if ( !common_scripts\utility::_id_562E( var_0._id_9EDD._id_A2C8.reachedendnode ) )
            return 25;
    }

    return 0;
}
