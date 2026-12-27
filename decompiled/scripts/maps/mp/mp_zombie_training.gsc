// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_04C1::main();
    _id_0428::main();
    maps\mp\mp_zombie_training_fx::main();
    _id_0483::main();
    maps\mp\mp_zombie_training_lighting::main();
    maps\mp\mp_zombie_training_aud::main();
    _func_13F( "vignette_hud" );
    _id_0472::_id_8A2F( "compass_map_mp_zombie_training" );
    game["attackers"] = "allies";
    game["defenders"] = "axis";
    level._id_6BA5 = ::_id_9C4C;
    level._id_A9C5 = ::_id_9C4A;
    level._id_477F = ::_id_9C4B;
    level._id_2986 = "mp/zombieEnemyWavesTraining.csv";
    level._id_8C8D = 1;
    level._id_ACA3 = 1;
    level._id_0C25 = 0;
    level._id_ABDA = 1;
    level._id_7F24 = 1000;
    level._id_3230 = 1;
    level._id_3C00 = 0;
    level._id_7F1B = 10;
    level._id_3C5E = 1;
    level._id_4EF0 = 0;
    level._id_0BCE = 1;
    level._id_323A = 1;
    level._id_8C7C = 1;
    level.block_self_revive_use = 1;
    _func_032( "ui_zm_intermission_swaptime_1", 6 );
    _func_032( "ui_zm_intermission_swaptime_2", 2 );
    setdvar( "2494", "0.12, 0, 0" );
    level._id_9C48 = [];
    level._id_9C48["melee1"] = &"ZOMBIE_TRAINING_POPUP_MELEE_1";
    level._id_9C48["melee1_pc"] = &"ZOMBIE_TRAINING_POPUP_MELEE_1_PC";
    level._id_9C48["melee2"] = &"ZOMBIE_TRAINING_POPUP_MELEE_2";
    level._id_9C48["shovel"] = &"ZOMBIE_TRAINING_POPUP_EQUIP_SHOVEL";
    level._id_9C48["special1"] = &"ZOMBIE_TRAINING_POPUP_SPECIAL";
    level._id_9C48["economy1"] = &"ZOMBIE_TRAINING_POPUP_ECONOMY_1";
    level._id_9C48["economy2"] = &"ZOMBIE_TRAINING_POPUP_ECONOMY_2";
    level._id_9C48["hintmode"] = &"ZOMBIE_TRAINING_POPUP_HINTMODE";
    level._id_9C48["hintmode2"] = &"ZOMBIE_TRAINING_POPUP_HINTMODE_2";
    level._id_9C48["doorbuy"] = &"ZOMBIE_TRAINING_POPUP_DOORBUY";
    level._id_9C48["wallbuy"] = &"ZOMBIE_TRAINING_POPUP_WALLBUY";
    level._id_9C48["rounds"] = &"ZOMBIE_TRAINING_POPUP_ROUNDS";
    level._id_9C48["boards"] = &"ZOMBIE_TRAINING_POPUP_BOARDS";
    level._id_9C48["consumables"] = &"ZOMBIE_TRAINING_POPUP_CONSUMABLES";
    level._id_9C48["pickups"] = &"ZOMBIE_TRAINING_POPUP_PICKUPS";
    level._id_9C48["ammo"] = &"ZOMBIE_TRAINING_POPUP_AMMO";
    level._id_9C48["exit"] = &"ZOMBIE_TRAINING_POPUP_ENOUGH_CASH";
    level._id_9C48["blitz"] = &"ZOMBIE_TRAINING_POPUP_BLITZ";
    level._id_9C48["armor"] = &"ZOMBIE_TRAINING_POPUP_ARMOR";
    _id_055A::init();
    _id_055A::_id_530A( "zone_training_start", 1 );
    _id_055A::_id_530A( "zone_training_field", 0 );
    _id_055A::_id_530A( "zone_training_yard", 0 );
    _id_055A::_id_530A( "zone_training_house", 0 );
    _id_055A::_id_530A( "zone_training_end", 0 );
    _id_055A::_id_0993( "zone_training_start", "zone_training_field", "flag_link_field" );
    _id_055A::_id_0993( "zone_training_field", "zone_training_yard", "field_to_yard" );
    _id_055A::_id_0993( "zone_training_yard", "zone_training_house", "flag_link_house" );
    _id_055A::_id_0993( "zone_training_house", "zone_training_end", "house_to_end" );
    _id_055A::_id_088A();
    common_scripts\utility::flag_set( "flag_link_field" );
    common_scripts\utility::flag_set( "flag_link_house" );
    common_scripts\utility::flag_init( "flag_dlg_german_death_done" );
    common_scripts\utility::flag_init( "flag_all_lamps_hit" );
    common_scripts\utility::flag_init( "flag_all_field_zombies_dead" );
    common_scripts\utility::flag_init( "flag_player_close_to_first_zombie" );
    common_scripts\utility::flag_init( "flag_player_has_weapon" );
    common_scripts\utility::flag_init( "flag_first_zombie_dead" );
    common_scripts\utility::flag_init( "flag_light_melee_popup_shown" );
    common_scripts\utility::flag_init( "flag_boards_popup_shown" );
    common_scripts\utility::flag_init( "flag_germans_start_search" );
    common_scripts\utility::flag_init( "flag_patrol_spots_zombie" );
    common_scripts\utility::flag_init( "flag_wallbuy_bought" );
    common_scripts\utility::flag_init( "flag_exit_door_seen" );
    common_scripts\utility::flag_init( "flag_exit_door_opened" );
    common_scripts\utility::flag_init( "flag_player_in_house" );
    common_scripts\utility::flag_init( "flag_enable_2nd_floor_spawns" );
    common_scripts\utility::flag_init( "flag_enable_all_1st_floor_spawns" );
    common_scripts\utility::flag_init( "flag_player_revived" );
    common_scripts\utility::flag_init( "flag_player_awoke_horde" );
    common_scripts\utility::flag_init( "flag_player_reached_exit" );
    common_scripts\utility::flag_init( "flag_player_got_electro" );
    common_scripts\utility::flag_init( "flag_player_ability_enabled" );
    common_scripts\utility::flag_init( "player_heartbeat_sound" );
    common_scripts\utility::flag_init( "flag_stop_crawl_sway" );
    common_scripts\utility::flag_init( "flag_stop_aftermath_sway" );
    common_scripts\utility::flag_init( "flag_player_used_ability" );
    common_scripts\utility::flag_init( "flag_patrol_timeout" );
    common_scripts\utility::flag_init( "flag_hit_patrol_trig" );
    common_scripts\utility::flag_init( "flag_spawn_first_zombie" );
    common_scripts\utility::flag_init( "flag_perk_popup_shown" );
    common_scripts\utility::flag_init( "flag_armor_popup_shown" );
    common_scripts\utility::flag_init( "flag_all_initial_house_zombies_dead" );
    common_scripts\utility::flag_init( "flag_show_round_ui" );
    common_scripts\utility::flag_init( "flag_shovel_popup_shown" );
    common_scripts\utility::flag_init( "flag_spawn_crawler" );
    common_scripts\utility::flag_init( "flag_show_inventory" );
    thread _id_327D();
    level._id_0C11 = 0;
    thread _id_357A();
    thread _id_4055();
    level._id_28F0 = 0;
    level._id_21DA = getdvarint( "scr_zombieCheckpoint", 0 );
    _id_5338();
    thread _id_057D::_id_5162();
    thread _id_0551::_id_3D50( 0 );
    thread maps\mp\mp_zombie_falldamage_modifier::main();
    level thread maps\mp\zquests\dlc1_secrets_mp_zombie_training::init_dlc1_secrets_mp_zombie_training();
    _id_0565::_id_7C07( "mountain_man_set" );
    thread _id_3FD2();
    level thread maps\mp\_utility::_id_6F74( ::_id_9FFA );
}

_id_21D9()
{
    var_0 = [ "flag_dlg_german_death_done", "flag_patrol_spots_zombie", "flag_player_revived", "flag_player_got_electro", "flag_germans_start_search", "flag_stop_crawl_sway", "flag_stop_aftermath_sway", "flag_hit_patrol_trig", "flag_spawn_first_zombie" ];

    foreach ( var_2 in var_0 )
        common_scripts\utility::flag_set( var_2 );

    thread _id_4056();
    thread _id_284C();
    var_4 = [ "trig_call_out", "trig_kill_germans", "trig_lightset", "trig_pickup_elec_crawl", "trig_awaken_first_z", "trig_buckle_beam", "trig_see_corpse", "trig_see_corpse_2", "trig_see_massacre" ];

    foreach ( var_6 in var_4 )
    {
        var_7 = _func_18E( var_6, "targetname" );

        if ( isdefined( var_7 ) )
            var_7 common_scripts\utility::_id_9D9F();
    }

    level._id_A980 = 1;
    level._id_28F0 = 1;
}

_id_21D8()
{
    _id_21D9();
    var_0 = [ "flag_light_melee_popup_shown", "flag_player_awoke_horde", "flag_player_in_house", "flag_player_close_to_first_zombie", "flag_player_has_weapon", "flag_first_zombie_dead", "flag_light_melee_popup_shown", "flag_spawn_first_zombie", "flag_show_inventory" ];
    thread _id_284D();

    foreach ( var_2 in var_0 )
        common_scripts\utility::flag_set( var_2 );

    var_4 = [ "trig_awaken_field_horde", "trig_entered_house", "trig_awaken_first_z_lure", "trig_reach_shovel", "trig_awaken_first_z_tree" ];

    foreach ( var_6 in var_4 )
    {
        var_7 = _func_18E( var_6, "targetname" );

        if ( isdefined( var_7 ) )
            var_7 common_scripts\utility::_id_9D9F();
    }

    level._id_A980 = 1;
    level._id_28F0 = 2;
    thread _id_21D5();
}

_id_21D5()
{
    wait 2;
    common_scripts\utility::flag_set( "collectible_gate_reached" );
    wait 0.5;
    common_scripts\utility::flag_set( "collectible_farmhouse_reached" );
}

_id_21D7()
{
    level._id_28F0 = 1;
}

_id_5338()
{
    _id_0557::_id_786C();
    _id_0557::_id_7846( "Training Quest", _id_0557::_id_30D8, undefined, &"ZOMBIE_TRAINING_HINT_QUEST", "ZOMBIE_TRAINING_HINT_QUEST" );
    common_scripts\utility::flag_init( "collectible_gun_purchased" );
    common_scripts\utility::flag_init( "collectible_blitz_purchased" );
    common_scripts\utility::flag_init( "collectible_gate_reached" );
    common_scripts\utility::flag_init( "collectible_farmhouse_reached" );
    common_scripts\utility::flag_init( "collectible_escape" );
    _id_0557::_id_AB8C( "collectible_gate_reached" );
    _id_0557::_id_AB8C( "collectible_farmhouse_reached" );
    _id_0557::_id_AB8C( "collectible_gun_purchased" );
    _id_0557::_id_AB8C( "collectible_blitz_purchased" );
    _id_0557::_id_AB8C( "collectible_escape" );
    thread _id_7825();

    switch ( level._id_21DA )
    {
        case 1:
        case 0:
            _id_0557::_id_781E( "Training Quest", "Reach Farmhouse", ::_id_787D, _id_0557::_id_30D8, &"ZOMBIE_TRAINING_HINT_STEP_HOUSE" );
        case 2:
            _id_0557::_id_781E( "Training Quest", "Find Weapon", ::_id_787B, _id_0557::_id_30D8, &"ZOMBIE_TRAINING_HINT_STEP_WEAPON" );
            _id_0557::_id_781E( "Training Quest", "Earn Current", ::_id_7875, _id_0557::_id_30D8, &"ZOMBIE_TRAINING_HINT_STEP_CURRENT" );
            _id_0557::_id_781E( "Training Quest", "Exit Farmhouse", ::_id_7878, _id_0557::_id_30D8, &"ZOMBIE_TRAINING_HINT_STEP_EXIT_HOUSE" );
            _id_0557::_id_781E( "Training Quest", "Rendezvouse with Squad", ::_id_7876, _id_0557::_id_30D8, &"ZOMBIE_TRAINING_HINT_STEP_END" );
    }
}

_id_7825()
{
    for (;;)
    {
        level waittill( "player_spawned", var_0 );
        var_0 thread _id_7829();
        var_0 thread quest_collectible_purchase_blitz_think();
    }
}

_id_7829()
{
    self waittill( "new_wallbuy_weapon", var_0 );
    _id_0557::_id_AB88( "collectible_gun_purchased" );
}

quest_collectible_purchase_blitz_think()
{
    self waittill( "perkmachine_activated", var_0 );
    _id_0557::_id_AB88( "collectible_blitz_purchased" );
}

_id_787D()
{
    var_0 = _func_18E( "first_door_lock", "targetname" );
    var_1 = _id_0557::_id_782F( undefined, var_0 );
    _id_0557::_id_781D( "Training Quest", var_1 );
    var_2 = _id_053F::_id_44A6( "field_to_yard" );
    var_2 waittill( "open" );
    common_scripts\utility::flag_set( "collectible_gate_reached" );
    _id_0557::_id_7847( "Training Quest", var_1 );
    var_0 delete();
    common_scripts\utility::_id_3C9F( "field_to_yard" );
}

_id_787B()
{
    var_0 = getentarray( "wallbuy", "targetname" );
    var_1 = _id_0557::_id_782F( undefined, var_0 );
    _id_0557::_id_781D( "Training Quest", var_1 );
    common_scripts\utility::flag_set( "collectible_farmhouse_reached" );
}

_id_7875()
{

}

_id_7878()
{

}

_id_7876()
{
    common_scripts\utility::flag_set( "collectible_escape" );
}

_id_9FFA()
{
    var_0 = self;
    var_0 thread _id_9FF6();
    var_0 thread _id_9FF8();
    var_0 thread _id_9FF9();
    var_0 thread _id_9FF5();
    var_0 thread _id_9FF7();
}

_id_9FF6()
{
    common_scripts\utility::_id_3C9F( "flag_player_close_to_first_zombie" );
    _id_0547::_id_ABCA( self, 0 );
}

_id_9FF8()
{
    common_scripts\utility::_id_3C9F( "flag_show_round_ui" );
    _id_0547::_id_ABCA( self, 3 );
}

_id_9FF9()
{
    common_scripts\utility::_id_3C9F( "flag_wallbuy_bought" );
    _id_0547::_id_ABCA( self, 6 );
    _id_0547::_id_ABCA( self, 8 );
}

_id_9FF5()
{
    common_scripts\utility::_id_3C9F( "flag_player_ability_enabled" );
    _id_0547::_id_ABCA( self, 1 );
}

_id_9FF7()
{
    common_scripts\utility::_id_3C9F( "flag_show_inventory" );
    _id_0547::_id_ABCA( self, 4 );
    _id_0547::_id_ABCA( self, 9 );
}

_id_3FD2()
{
    level waittill( "player_spawned", var_0 );
    var_0 maps\mp\_utility::freezecontrolswrapper( 1 );
    _id_0378::_id_8D0B( "silence_fx" );

    while ( !level.gamehasstarted )
        waitframe();

    _id_0378::_id_8D18( "silence_fx" );
    var_0 _id_0547::_id_7B37( 1 );
    thread _id_7331();
    level._id_1F4F["normal"] = ::_id_9C49;
    level._id_7F22["normal"] = ::_id_9C4D;
    level._id_0A41["zombie_generic"]["move_mode"] = ::_id_9C4E;
    level._id_AC80._id_9065 = _id_055A::_id_1E58;
    level._effect["zmb_player_attached_light"] = loadfx( "vfx/lights/mp_zombie_training/zmb_player_attached_light_2" );
    _id_327C();
    var_1 = _id_325F();
    var_1 thread _id_3263();
    var_0 maps\mp\gametypes\zombies::_id_7D63( 0 );
    _id_737F( 0 );
    _id_0547::_id_7BA9( ::_id_ABD4 );
    _id_9FF1( var_0 );
    thread _id_326E();
    var_0 thread _id_9FB0();
    var_0 thread _id_9FA6();
    var_0 thread _id_9FAB();
    var_0 thread _id_9FB2();
    var_0 thread _id_9FAD();
    var_0 thread _id_9FA7();
    var_0 thread _id_9FAE();
    var_0 thread _id_9FAA( var_1 );
    var_0 thread _id_725C();
    var_0 thread _id_7254();

    switch ( level._id_21DA )
    {
        case 0:
            thread _id_4051();
            thread _id_2845( var_0 );

            foreach ( var_3 in level._id_4EE7 )
                _id_3281( var_3, 1 );

            thread _id_8A43();
            thread _id_8A44();
            thread _id_3AA2();
            thread _id_4EE8();
            break;
        case 1:
            var_0 maps\mp\_utility::freezecontrolswrapper( 0 );

            foreach ( var_3 in level._id_4EE7 )
                maps\mp\_utility::_id_2CED( 2, ::_id_3281, var_3, 1 );

            thread _id_8A43();
            thread _id_8A44();
            thread _id_AC02();
            thread _id_3AA2();
            thread _id_284F();
            var_0 maps\mp\_utility::_id_2CED( 0.5, maps\mp\gametypes\zombies::_id_7D63, 850 );
            var_0 maps\mp\_utility::_id_2CED( 0.5, ::player_stripmods );
            var_0 maps\mp\_utility::_id_2CED( 0.5, _id_0547::_id_7454, 0 );
            var_0.zombietrainingmovespeedscale = 0.3;
            var_0 _id_0513::_id_A13B();
            var_0 _meth_8308( 0 );
            var_0 _meth_8670();
            var_0 thread _id_0378::_id_8D74( "see_massacre" );

            if ( 1 )
                var_0 maps\mp\_utility::_id_2CED( 1, ::player_flashlightmonitor );

            thread _id_4EE8();
            thread _id_2846();
            _id_21D9();
            break;
        case 2:
            var_0 maps\mp\_utility::freezecontrolswrapper( 0 );

            foreach ( var_3 in level._id_4EE7 )
                thread _id_3281( var_3, 0 );

            var_0 maps\mp\_utility::_id_2CED( 0.5, ::_id_728D );
            var_0 maps\mp\_utility::_id_2CED( 0.5, _id_0547::_id_7454, 0 );
            var_0 maps\mp\_utility::_id_2CED( 0.5, ::player_stripmods );
            var_0 maps\mp\_utility::_id_2CED( 0.5, maps\mp\gametypes\zombies::_id_7D63, 1000 );
            var_0 _meth_8670();
            thread _id_4EE6( var_0 );
            thread _id_2846();
            _id_21D8();
            _id_0557::_id_7848( "Training Quest" );
            break;
    }

    thread _id_5FED();
}

_id_2845( var_0 )
{
    thread _id_2849();
    thread _id_2846();
    thread _id_2843();
    thread _id_2844();
    thread _id_404A();
    thread _id_1319( var_0 );

    if ( 0 )
        thread _id_ABFC();

    var_0 _id_2850();
    var_0 thread player_stripmods();
    thread _id_2847( 1 );
    var_1 = _id_0547::_id_AAFA( "trig_call_out", "targetname" );
    thread _id_2E78();
    var_1 = _id_0547::_id_AAFA( "trig_kill_germans", "targetname" );
    common_scripts\utility::flag_set( "flag_hit_patrol_trig" );
    thread _id_2E8C();
    common_scripts\utility::_id_3C9F( "flag_player_got_electro" );
    common_scripts\utility::flag_set( "flag_spawn_first_zombie" );
    common_scripts\utility::flag_set( "flag_stop_crawl_sway" );
    thread _id_AC02();
    common_scripts\utility::_id_3C9F( "flag_player_revived" );
    _id_ABD0();
    _id_284F();
}

_id_284F()
{
    thread _id_284E();
    var_0 = _func_18E( "static_creek_shovel", "targetname" );
    var_1 = _id_0547::_id_AAFA( "trig_reach_shovel", "targetname" );
    var_1 maps\mp\_utility::freezecontrolswrapper( 1 );
    var_2 = common_scripts\utility::_id_46B5( "shovel_lerp_struct", "targetname" );
    var_3 = undefined;

    if ( isdefined( var_2 ) )
    {
        var_3 = spawn( "script_model", var_1.origin );
        var_3 setmodel( "tag_origin" );
        var_4 = var_2.angles * ( 1, 0, 0 ) + var_1.angles * ( 0, 1, 0 );
        var_3.angles = var_4;
        var_1 _meth_807B( var_3, "tag_origin", 0.25 );
        var_3 _meth_82B1( var_2.origin, 0.25 );
        var_3 _meth_82B8( var_2.angles, 0.25 );
        var_5 = var_0.origin - var_1 geteye();
        var_1 _meth_833E( vectortoangles( var_5 ) );
        wait 0.25;
        _id_0378::_id_8D74( "aud_pickup_shovel" );
    }

    var_1 _id_728D();
    common_scripts\utility::flag_set( "flag_player_has_weapon" );
    common_scripts\utility::flag_set( "flag_stop_aftermath_sway" );
    wait 1.37;
    _id_21D7();
    _id_0555::_id_83DD( "training_melee_2", var_1 );
    var_1 thread creek_firstzombiekillnotifyhide();
    var_1 maps\mp\_utility::freezecontrolswrapper( 0 );

    if ( !var_1 common_scripts\utility::_id_0668() )
        var_1 common_scripts\utility::_id_0617();

    var_1 _meth_812B( 1 );
    var_1 _meth_812A( 1 );

    if ( isdefined( var_3 ) )
    {
        var_1 _meth_8057( var_3 );
        var_3 delete();
    }

    thread _id_AC03();
    thread _id_AC01();
    _id_284B();
}

creek_firstzombiekillnotifyhide()
{
    var_0 = level common_scripts\utility::_id_A74D( "flag_first_zombie_dead", 10 );

    if ( _id_0547::_id_5565( var_0, "timeout" ) )
        return;
    else
        _id_0555::_id_83DD( "force_hide", self );
}

_id_284B()
{
    var_0 = level.player;
    var_0.zombietrainingmovespeedscale = 0.3;
    var_0 _id_0513::_id_A13B();
    var_0 = _id_0547::_id_AAFA( "trig_awaken_first_z_tree", "targetname" );
    thread _id_5C82( var_0, "jumpscare_door_lerp_struct" );
    _id_AC00();
    level._id_3C5F._id_8386 = 1;
    level._id_3C5F thread _id_ABAF();
    level.player _id_0378::_id_8D74( "first_zombie_tree_jumpscare" );
    wait 0.33333334;
    common_scripts\utility::flag_set( "flag_player_close_to_first_zombie" );
    _id_ABAE( level._id_3C5F, var_0, 1 );
    var_1 = 5;
    var_0 _meth_82E1( "melee_pressed", "+attack" );
    var_0 _meth_82E1( "melee_pressed", "+melee" );
    var_0 _meth_82E1( "melee_pressed", "+melee_zoom" );
    var_0 _meth_82E1( "melee_pressed", "+melee_breath" );
    var_0 _meth_82E1( "heavy_melee_pressed", "+smoke" );
    common_scripts\utility::_id_A70D( var_1, var_0, "heavy_melee_pressed", level, "flag_first_zombie_dead", var_0, "damage", var_0, "melee_pressed" );
    var_0 _meth_8546( 1 );
    var_0 _meth_84A7( "heavy_melee_pressed", "+smoke" );
    var_0 _meth_84A7( "melee_pressed", "+attack" );
    var_0 _meth_84A7( "melee_pressed", "+melee" );
    var_0 _meth_84A7( "melee_pressed", "+melee_zoom" );
    var_0 _meth_84A7( "melee_pressed", "+melee_breath" );

    if ( !common_scripts\utility::_id_3C77( "flag_first_zombie_dead" ) )
        _id_0555::_id_83DD( "force_hide", var_0 );

    var_0.zombietrainingmovespeedscale = 1;
    var_0 _id_0513::_id_A13B();
    var_0 _meth_8305( 1 );
    var_0 _meth_8113( 1 );
    var_0 _meth_8114( 1 );
}

_id_5C82( var_0, var_1 )
{
    var_0 _meth_8546( 0 );
    var_2 = common_scripts\utility::_id_46B5( var_1, "targetname" );
    var_3 = undefined;

    if ( isdefined( var_2 ) )
    {
        var_3 = spawn( "script_model", var_0.origin );
        var_3 setmodel( "tag_origin" );
        var_4 = var_2.angles * ( 1, 0, 0 ) + var_0.angles * ( 0, 1, 0 );
        var_3.angles = var_4;
        var_0 _meth_807B( var_3, "tag_origin", 0.15 );
        var_3 _meth_82B1( var_2.origin, 0.15 );
        var_3 _meth_82B8( var_2.angles, 0.15 );
        wait 0.15;
    }

    if ( isdefined( var_3 ) )
    {
        var_0 _meth_8057( var_3 );
        var_3 delete();
    }

    var_0 _meth_8546( 1 );
}

_id_0A37()
{
    thread _id_0A38();
    thread _id_0A39();
    level endon( "flag_stop_aftermath_sway" );
    level._id_A089 = 3.0;
    var_0 = 0;
    var_1 = 0;
    var_2 = 0.1;

    for (;;)
    {
        var_3 = distance( ( 0, 0, 0 ), level.player _meth_833D() );
        var_0 = var_0 + var_3 * 0.026 * level._id_A089;

        if ( var_3 == 0 )
            var_0 = var_0 + 1.5;
        else
            var_0 = var_0 + _func_0A5( 0, 2 );

        var_1 = var_1 + var_3 * 0.01 * level._id_A089;

        if ( var_3 == 0 )
            var_1 = var_1 + 1.5;
        else
            var_1 = var_1 + _func_0A5( 0, 2 );

        if ( _func_0A7( var_0 ) > 0 )
            var_0 = var_0 + var_3 * 0.1;

        var_4 = _func_0A6( var_0 ) - 1;
        var_5 = var_4 * 1.8 * level._id_A089;
        var_6 = _func_0A6( var_0 ) * 1 * level._id_A089;
        var_7 = _func_0A6( var_1 ) * 1.8 * level._id_A089;
        level._id_953D _meth_82B8( ( var_5, var_7, var_6 ), var_2, var_2 * 0.5, var_2 * 0.5 );
        waitframe();
    }
}

_id_0A39()
{
    level endon( "flag_stop_aftermath_sway" );
    var_0 = _func_18E( "trig_see_corpse", "targetname" );
    var_0 common_scripts\utility::_id_A71A( 5, "trigger" );
    level._id_A089 = 2.0;
    level.player _meth_866F( 1.5, 0.75, 0.75 );
    var_0 = _func_18E( "trig_see_corpse_2", "targetname" );
    var_0 common_scripts\utility::_id_A71A( 5, "trigger" );
    level._id_A089 = 1.0;
    level.player _meth_866F( 1, 0.5, 0.5 );
    var_0 = _func_18E( "trig_reach_shovel", "targetname" );
    var_0 common_scripts\utility::_id_A71A( 5, "trigger" );
    level._id_A089 = 0.5;
    level.player _meth_866F( 0.5, 0.25, 0.25 );
}

_id_0A38()
{
    common_scripts\utility::_id_3C9F( "flag_stop_aftermath_sway" );
    var_0 = 0.8;
    level._id_953D _meth_82B8( ( 0, 0, 0 ), var_0, var_0 * 0.5, var_0 * 0.5 );
    wait( var_0 );
    level._id_953D delete();
    level.player _meth_808B( undefined );
    _func_0A1( 0.95, 1, 0.5 );
}

_id_0A3A()
{
    thread _id_0A3B();
    level endon( "flag_stop_aftermath_sway" );
    level.player _meth_866F( 2, 1, 1 );

    for (;;)
    {
        waitframe();

        if ( randomint( 50 ) > 10 )
            continue;

        var_0 = randomint( 5 ) + 2;
        var_1 = _func_0A5( 0.3, 0.9 );
        var_2 = _func_0A5( 0.3, 1 );
        level.player _meth_82DD( var_0 * 1.2, var_1 );
        wait( var_1 );
        level.player _meth_82DD( 0, var_2 );
        wait( var_2 );
    }
}

_id_0A3B()
{
    common_scripts\utility::_id_3C9F( "flag_stop_aftermath_sway" );
    level.player _meth_82DD( 0, 0.1 );
    level.player _meth_8670();
}

#using_animtree("animated_props_zombies");

_id_2850()
{
    _id_0378::_id_8D74( "aud_wakeup_submix_start" );
    var_0 = common_scripts\utility::_id_46B5( "player_start_crawl_pos", "targetname" );
    var_1 = common_scripts\utility::_id_46B5( "player_wakeup_point", "targetname" );
    level._id_7317 = spawn( "script_model", var_0.origin );
    level._id_7317.angles = var_0.angles;
    level._id_7317 setmodel( "player_zom_marie_world_arms" );
    self _meth_8179( "stand" );
    self _meth_848D();
    self setorigin( level._id_7317.origin );
    self _meth_833E( level._id_7317.angles );
    self _meth_807A( level._id_7317, "tag_player" );
    level._id_7317 _meth_8278( "s2_zom_va_intro_wake_up" );
    var_2 = _func_065( %s2_zom_va_intro_wake_up );
    var_3 = 12;
    thread _id_74BB();
    self _meth_8182( "zm_training_injured", var_2 );
    thread _id_A002( self, 5, 1, 0, 0 );
    wait( var_3 );
    thread _id_2EBC();
    wait( var_2 - ( var_3 + 2 ) );
    _id_A002( self, 1, 0, 1, 0 );
    var_4 = level._id_7317 gettagorigin( "tag_player" );
    var_4 = var_4 + ( 0, 0, 64 );
    level._id_7317 _meth_8277();
    level._id_7317.origin = level._id_7317.origin + ( 0, 0, 32 );
    self _meth_8057();
    level._id_7317 delete();
    self _meth_812A( 0 );
    self _meth_812B( 0 );
    self _meth_8113( 0 );
    self _meth_8308( 0 );
    self _meth_8114( 1 );
    self _meth_8179( "prone" );
    waittillframeend;
    self _meth_8112( 0 );
    maps\mp\_utility::freezecontrolswrapper( 1 );
    self setorigin( var_1.origin );
    self _meth_833E( var_1.angles );
    self _meth_8546( 0 );
    wait 0.5;
    self _meth_848C();

    if ( self _meth_8178() != "prone" )
        self _meth_8179( "prone" );

    self _meth_8112( 0 );
    _id_737F( 1 );
    _id_0586::_id_078C( "training_unarmed_zm" );
    _id_0586::_id_078E( "training_unarmed_zm" );
    self setspawnweapon( "training_unarmed_zm", 0, 0 );
    level._id_953D = spawn( "script_model", ( 0, 0, 0 ) );
    self _meth_808B( level._id_953D );
    self _meth_82FF( "ui_hide_hud", 1 );
    thread _id_2851();
    thread _id_2852();
    thread _id_A002( self, 5, 1, 0, 1 );
    wait 3;
    maps\mp\_utility::freezecontrolswrapper( 0 );
    self _meth_8546( 1 );
    self.zombietrainingmovespeedscale = 1;
    _id_0513::_id_A13B();
    thread _id_2853();
}

_id_2853()
{
    level endon( "flag_player_revived" );
}

_id_2851()
{
    level endon( "flag_stop_crawl_sway" );

    while ( !common_scripts\utility::_id_3C77( "flag_stop_crawl_sway" ) )
    {
        var_0 = _func_0A5( 0.25, 1 );
        var_1 = _func_0A5( 3, 4 );
        level._id_953D _meth_82B8( ( var_0, 0, 0 ), var_1, var_1 * 0.5, var_1 * 0.5 );
        wait( var_1 );
        level._id_953D _meth_82B8( ( 0 - var_0, 0, 0 ), var_1, var_1 * 0.5, var_1 * 0.5 );
        wait( var_1 );
    }
}

_id_2852()
{
    level endon( "flag_player_revived" );
    self._id_729F = 2.4;
    common_scripts\utility::flag_set( "player_heartbeat_sound" );

    for (;;)
    {
        if ( common_scripts\utility::_id_3C77( "player_heartbeat_sound" ) )
        {
            waitframe();
            self _meth_809F( "damage_light" );
        }

        wait( self._id_729F );
        wait( 0 + _func_0A3( 0.1 ) );

        if ( isdefined( self.zombietrainingmovespeedscale ) && randomint( 50 ) > self.zombietrainingmovespeedscale * 190 )
            wait( _func_0A3( 1 ) );
    }
}

_id_3AA2()
{
    common_scripts\utility::_id_3C9F( "field_to_yard" );
    common_scripts\utility::flag_set( "flag_player_awoke_horde" );

    foreach ( var_1 in level._id_3A72 )
        var_1 thread _id_AB50();
}

_id_4EE8()
{
    var_0 = _id_0547::_id_AAFA( "trig_entered_house", "targetname" );
    common_scripts\utility::flag_set( "flag_player_in_house" );
    thread _id_4EF5();

    foreach ( var_2 in level._id_52D1 )
    {
        if ( isdefined( var_2 ) && isalive( var_2 ) )
            var_2 thread _id_AB50();
    }

    level._id_28F0 = 2;
    _id_0557::_id_782D( "Training Quest", "Reach Farmhouse" );
    var_4 = 0;

    if ( common_scripts\utility::_id_24A6() )
        var_4 = 10;
    else
        var_4 = 20;

    if ( var_0._id_62D6 < 960 )
        var_0 maps\mp\gametypes\zombies::_id_4798( 960 - var_0._id_62D6 + var_4 );

    foreach ( var_6 in level._id_4EE7 )
        thread _id_3281( var_6, 0 );

    wait 1;

    foreach ( var_2 in level._id_3A72 )
    {
        foreach ( var_10 in level._id_4EE7 )
        {
            if ( isdefined( var_2 ) && isalive( var_2 ) )
            {
                if ( var_2 istouching( var_10 ) )
                    var_2 suicide();
            }
        }
    }

    var_0.zombietrainingmovespeedscale = 1;
    var_0 _id_0513::_id_A13B();
    var_0 _meth_8308( 1 );
    var_0 _meth_8113( 1 );
    var_0 _meth_8114( 1 );
    common_scripts\utility::_id_A70D( 20, level, "flag_wallbuy_bought", level, "flag_all_initial_house_zombies_dead" );
    _id_4EE6( var_0 );
}

_id_4EF5()
{
    level endon( "disable_upper_floor_trig" );
    _id_0547::_id_AAFB( "trig_awaken_upper_zombies" );
    _id_4EF4();
}

_id_4EF4()
{
    if ( !isdefined( level._id_52D2 ) || level._id_52D2.size <= 0 )
        return;

    foreach ( var_1 in level._id_52D2 )
    {
        if ( isdefined( var_1 ) && isalive( var_1 ) )
            var_1 thread _id_AB50();
    }
}

_id_4EE6( var_0 )
{
    common_scripts\utility::flag_set( "flag_link_field" );
    common_scripts\utility::flag_set( "flag_link_house" );
    _id_0378::_id_8D74( "player_entered_house" );

    if ( level._id_21DA != 2 )
        level._id_28F0 = 2;

    level._id_A981 = 1;
    level notify( "zombies_manual_start" );
    wait 10;
    common_scripts\utility::flag_set( "flag_show_round_ui" );
    level notify( "disable_upper_floor_trig" );
    _id_4EF4();
}

_id_5FED()
{
    common_scripts\utility::_id_3C9F( "flag_exit_door_opened" );

    if ( !_id_0557::_id_783E( "Training Quest", "Find Weapon" ) )
        _id_0557::_id_782D( "Training Quest", "Find Weapon" );

    if ( !_id_0557::_id_783E( "Training Quest", "Earn Current" ) )
        _id_0557::_id_782D( "Training Quest", "Earn Current" );

    _id_0557::_id_782D( "Training Quest", "Exit Farmhouse" );
    var_0 = _id_0547::_id_AAFA( "trig_training_end", "targetname" );
    common_scripts\utility::flag_set( "flag_player_reached_exit" );
    _id_056D::_id_8A6E( 1 );
    _id_0557::_id_782D( "Training Quest", "Rendezvouse with Squad" );
    _id_0555::_id_83DD( "force_hide", var_0 );
    level._id_9C47.blockall = 1;
    var_0 thread _id_36A6();
    var_0 _meth_84C0( 1 );
    var_0 _id_3698();

    foreach ( var_2 in maps\mp\agents\_agent_utility::_id_43FD( "all" ) )
        var_2 suicide();

    level._id_28F0 = 0;
    setdvar( "scr_zombieCheckpoint", 0 );
    level._id_8C7C = 0;
    level._id_7DD2 = 0;
    level._id_3B5C = level._id_746E;
    level thread maps\mp\gametypes\_gamelogic::_id_36B9( level._id_746E, game["end_reason"]["zombies_completed"] );
    _func_246( 0 );
    thread maps\mp\_achievement_engine_z_utils::ae_sendmapwon_zm( var_0 );
    waitframe();
    _id_0554::_id_20CB( "game_over" );
}

_id_3698()
{
    var_0 = 8;
    var_1 = 2;
    self.zombietrainingmovespeedscale = 0.5;
    _id_0513::_id_A13B();
    self _meth_8308( 0 );
    var_2 = _func_19B( self );
    var_2.x = 0;
    var_2.y = 0;
    var_2 setshader( "vignette_hud", 640, 480 );
    var_2.alignx = "left";
    var_2.aligny = "top";
    var_2._id_00C6 = "fullscreen";
    var_2._id_01CA = "fullscreen";
    var_2.alpha = 0;
    var_2 thread _id_9FF3( 2, 1 );
    self _meth_82FF( "ui_hide_hud", 1 );
    _id_0555::_id_83DD( "force_hide", self );
    thread _id_2E82();
    wait( var_0 );
    thread _id_A002( self, var_1, 0, 1 );
    wait( var_1 );
    self _meth_82FF( "ui_hide_hud", 0 );
}

_id_36A6()
{
    _id_0547::_id_AAFB( "trig_end_slow_walk" );
    self.zombietrainingmovespeedscale = 0.25;
    _id_0513::_id_A13B();
}

_id_7331()
{
    for (;;)
    {
        level waittill( "player_spawned", var_0 );

        if ( level.players.size > 1 )
        {
            var_1 = var_0 getentitynumber();
            _func_134( var_1, "EXE_PLAYERKICKED_BOT_BALANCE" );
        }
    }
}

_id_725C()
{
    level common_scripts\utility::_id_A70A( "player_disconnected", "exitLevel_called" );
    level._id_28F0 = 0;
    _id_737F( 0 );
    setdvar( "scr_zombieCheckpoint", 0 );
}

_id_7254()
{
    common_scripts\utility::_id_A70C( level, "player_bleedout", self, "death" );
    setdvar( "scr_zombieCheckpoint", level._id_28F0 );
    level._id_8C7C = 0;
    _id_737F( 0 );

    if ( isdefined( self._id_1780 ) )
        self._id_1780 destroy();

    foreach ( var_1 in level._id_A7DE )
    {
        var_2 = _func_21F( var_1.target, "targetname" );

        foreach ( var_4 in var_2 )
            var_4 _meth_83FF();
    }
}

player_flashlightmonitor()
{
    self endon( "disconnect" );

    for (;;)
    {
        if ( isalive( self ) )
        {
            if ( playerinstartorfield() )
            {
                if ( !isdefined( self._id_3D4C ) )
                    _id_0551::_id_3D52( 1 );
            }
            else if ( isdefined( self._id_3D4C ) )
                _id_0551::_id_3D52( 0 );
        }
        else if ( isdefined( self._id_3D4C ) )
            _id_0551::_id_3D52( 0 );

        wait 1;
    }
}

_id_7404()
{
    if ( !isdefined( self ) )
        return 0;

    if ( !isplayer( self ) )
        return 0;

    return _id_055A::_id_7413( self, "zone_training_yard" ) || _id_055A::_id_7413( self, "zone_training_house" ) || _id_055A::_id_7413( self, "zone_training_end" );
}

playerinstartorfield()
{
    if ( !isdefined( self ) )
        return 0;

    if ( !isplayer( self ) )
        return 0;

    return _id_055A::_id_7413( self, "zone_training_start" ) || _id_055A::_id_7413( self, "zone_training_field" );
}

_id_728D()
{
    if ( !isplayer( self ) )
        return;

    if ( 0 )
    {
        self _meth_8349( "frag_grenade_zm" );
        maps\mp\_utility::_giveweapon( "frag_grenade_zm" );
        self setweaponammoclip( "frag_grenade_zm", 4 );
    }

    var_0 = "shovel_zm";
    _id_0586::_id_078C( var_0, 0, undefined, undefined, 1 );
    _id_0586::_id_078E( var_0 );
    self setspawnweapon( var_0, 1, 1 );
}

player_stripmods()
{
    if ( _id_0547::_id_5767( self ) && isplayer( self ) )
    {
        if ( isdefined( level._id_AB22 ) )
        {
            foreach ( var_2, var_1 in level._id_AB22 )
            {
                if ( _id_0547::_id_4BA7( var_2 ) )
                    _id_0547::_id_A086( var_2 );
            }
        }
    }
}

_id_737F( var_0 )
{

}

_id_7268()
{
    maps\mp\_utility::_giveweapon( "role_ability_mad_minute_zm" );
    level._id_AB43 = 1;
    common_scripts\utility::flag_set( "flag_player_ability_enabled" );

    if ( 0 )
        self _meth_85B9( 1 );
}

_id_1351()
{
    var_0 = common_scripts\utility::_id_46B7( "sfx_horde_right_pos", "targetname" );

    while ( !common_scripts\utility::_id_3C77( "flag_player_has_weapon" ) )
    {
        var_1 = common_scripts\utility::random( var_0 );
        thread _id_0378::_id_8D74( "random_growl", var_1 );
        wait( _func_0A5( 5, 10 ) );
    }
}

_id_1319( var_0 )
{
    _id_0547::_id_AAFA( "trig_see_massacre", "targetname" );
    var_0 thread _id_0378::_id_8D74( "see_massacre" );
}

_id_4051()
{
    var_0 = spawnstruct();
    var_0._id_6ED0 = common_scripts\utility::_id_46B5( "ridge_patrol_path_1", "targetname" );
    var_0._id_6EC2 = common_scripts\utility::_id_46B5( var_0._id_6ED0.target, "targetname" );
    var_1 = spawnstruct();
    var_1._id_6ED0 = common_scripts\utility::_id_46B5( "ridge_patrol_path_2", "targetname" );
    var_1._id_6EC2 = common_scripts\utility::_id_46B5( var_1._id_6ED0.target, "targetname" );
    var_2 = common_scripts\utility::_id_46B5( "ger_death_pos", "targetname" );
    var_3 = var_2 common_scripts\utility::_id_8FFC();
    var_4 = common_scripts\utility::_id_46B5( "ger2_death_pos", "targetname" );
    var_5 = var_4 common_scripts\utility::_id_8FFC();
    level._id_404C = var_3;
    level._id_4057 = var_5;
    common_scripts\utility::_id_3C9F( "flag_germans_start_search" );
    _id_0547::_id_AAFA( "trig_kill_germans", "targetname" );
    common_scripts\utility::flag_set( "flag_hit_patrol_trig" );
}

_id_404A()
{
    var_0 = _func_18E( "creek_crawl2_body", "targetname" );
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;

    if ( isdefined( var_0 ) )
        var_1 = _func_18E( var_0.target, "targetname" );

    if ( isdefined( var_1 ) )
    {
        var_2 = _func_18E( var_1.target, "targetname" );
        var_2 _meth_8055( var_1, "J_Head" );
    }

    if ( isdefined( var_2 ) )
    {
        var_3 = _func_18E( var_2.target, "targetname" );
        var_3 _meth_8055( var_0 );
    }

    var_4 = _func_18E( "crawler_elec", "targetname" );

    if ( isdefined( var_0 ) )
    {
        if ( isdefined( var_1 ) )
        {
            var_1 _meth_8055( var_0, "j_spineupper", ( -1, 0, 0 ), ( 0, 0, 0 ) );
            var_0._id_39F2 = var_1;
        }

        var_4 _meth_8055( var_0, "J_MainRoot" );
        _func_147( common_scripts\utility::_id_44F5( "zmb_electroschnelle_reg_chg_wv" ), var_4, "J_Gun" );
        var_0 _meth_8495( var_0._id_8109, var_0.origin, var_0.angles );

        if ( isdefined( var_3 ) )
            var_3 _meth_8495( var_0._id_8109, var_0.origin, var_0.angles );

        wait 1;
        var_0 _meth_84CA( 1 );

        if ( isdefined( var_3 ) )
            var_3 _meth_84CA( 1 );

        if ( 0 )
            common_scripts\utility::_id_3C9F( "flag_spawn_crawler" );
        else
            _id_0547::_id_AAFA( "trig_spawn_crawler2", "targetname" );

        var_0 _meth_84CA( 0 );

        if ( isdefined( var_3 ) )
            var_3 _meth_84CA( 0 );

        var_0 _id_0378::_id_8D74( "aud_german_crawling_foley" );
        common_scripts\utility::_id_3C9F( "flag_player_got_electro" );
        _func_149( common_scripts\utility::_id_44F5( "zmb_electroschnelle_reg_chg_wv" ), var_4, "J_Gun" );
        var_4 delete();
    }
}

_id_4049()
{
    var_0 = _func_18E( "creek_crawl2_body", "targetname" );
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;

    if ( isdefined( var_0 ) )
        var_1 = _func_18E( var_0.target, "targetname" );

    if ( isdefined( var_1 ) )
        var_2 = _func_18E( var_1.target, "targetname" );

    if ( isdefined( var_2 ) )
        var_3 = _func_18E( var_2.target, "targetname" );

    var_4 = _func_18E( "crawler_elec", "targetname" );

    if ( isdefined( var_0 ) )
        var_0 delete();

    if ( isdefined( var_1 ) )
        var_1 delete();

    if ( isdefined( var_2 ) )
        var_2 delete();

    if ( isdefined( var_3 ) )
        var_3 delete();

    if ( isdefined( var_4 ) )
        var_4 delete();
}

_id_4056()
{
    thread _id_4049();
}

_id_284E()
{
    var_0 = _func_18E( "static_creek_shovel", "targetname" );
    common_scripts\utility::_id_3C9F( "flag_player_has_weapon" );
    _id_284D();
}

_id_284D()
{
    var_0 = _func_18E( "static_creek_shovel", "targetname" );

    if ( isdefined( var_0 ) )
        var_0 delete();
}

_id_2849()
{
    var_0 = _id_0547::_id_AAFA( "trig_pickup_elec_crawl", "targetname" );
    common_scripts\utility::flag_set( "flag_player_got_electro" );
    var_0 _meth_808B( undefined );
    thread _id_2E9B();
    var_0 common_scripts\utility::_id_0603();
    var_0 common_scripts\utility::_disableoffhandweapons();
    var_0 _meth_8546( 0 );
    var_0 _meth_8115( 0 );
    var_0 _id_0586::_id_078C( "elec_inspect_zm" );
    wait 0.25;
    var_0 _id_0586::_id_078E( "elec_inspect_zm", 1 );
    wait 2.083;
    var_0 thread _id_0378::_id_8D74( "play_revive_sound" );
    _id_737F( 0 );
    var_0._id_729F = 0.8;
    var_0 _meth_8305( 0 );
    var_0 _meth_8308( 0 );
    var_0 _meth_8113( 1 );
    var_0 _meth_8112( 1 );
    wait 0.1;
    var_0 _meth_8179( "stand" );
    var_0 _meth_8113( 0 );
    var_0 _meth_8114( 0 );
    wait 0.25;
    var_0 thread player_flashlightmonitor();
    var_0 _meth_82FF( "ui_hide_hud", 0 );
    var_0 _meth_808B( level._id_953D );
    thread _id_2EB8();
    wait 3.017;
    var_0.zombietrainingmovespeedscale = 0.3;
    common_scripts\utility::flag_set( "flag_player_revived" );
    var_0 maps\mp\gametypes\zombies::_id_4798( 850 );
    thread _id_0A37();
    thread _id_0A3A();
    wait 0.25;
    var_0 _id_0586::_id_078E( var_0 _id_0547::_id_AB2B() );
    var_0 common_scripts\utility::_id_0617();
    var_0 common_scripts\utility::_id_0614();

    if ( var_0 _meth_8319( "elec_inspect_zm" ) )
        var_0 _id_0586::_id_0790( "elec_inspect_zm" );

    var_0 _meth_8546( 1 );
    var_0 _meth_8115( 1 );
}

_id_2847( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    var_1 = getentarray( "creek_corpse_blocker", "targetname" );

    foreach ( var_3 in var_1 )
    {
        if ( var_0 )
        {
            var_3 _meth_82C1();
            continue;
        }

        var_3 delete();
    }
}

_id_2846()
{
    common_scripts\utility::_id_3C9F( "flag_player_revived" );
    thread _id_2847( 0 );
}

_id_2843()
{
    var_0 = _func_18E( "crawl_buckle_beam", "targetname" );
    var_1 = common_scripts\utility::_id_46B5( "crawl_buckle_beam_dest", "targetname" );
    var_2 = common_scripts\utility::_id_46B5( "crawl_buckle_beam_fx", "targetname" );
    var_3 = _id_0547::_id_AAFB( "trig_buckle_beam" );
    thread _id_0378::_id_8D74( "crawl_beam_buckle" );

    if ( isdefined( var_0 ) && isdefined( var_1 ) )
    {
        var_0 _meth_82B1( var_1.origin, 0.15, 0.05, 0 );
        var_0 _meth_82B8( var_1.angles, 0.15, 0.05, 0 );
    }

    if ( isdefined( var_2 ) )
    {
        var_4 = _id_0547::_id_8FBA( var_2, "zmb_fire_falling_beam_1" );
        _func_14C( var_4 );
    }

    level thread common_scripts\_exploder::activate_clientside_exploder( 203 );
}

_id_2844()
{
    var_0 = _func_18E( "crawl_collapse_beam", "targetname" );
    var_1 = common_scripts\utility::_id_46B5( "crawl_collapse_beam_dest", "targetname" );
    var_2 = common_scripts\utility::_id_46B5( "crawl_buckle_beam_fx", "targetname" );
    var_3 = _func_18E( "creek_beam_blocker", "targetname" );

    if ( isdefined( var_3 ) )
        var_3 _meth_82C2();

    var_4 = _id_0547::_id_AAFB( "trig_spawn_crawler2" );
    thread _id_0378::_id_8D74( "crawl_beam_collapse" );

    if ( isdefined( var_0 ) && isdefined( var_1 ) )
    {
        var_0 _meth_82B1( var_1.origin, 0.15, 0.05, 0 );
        var_0 _meth_82B8( var_1.angles, 0.15, 0.05, 0 );
    }

    if ( isdefined( var_2 ) )
    {
        var_5 = _id_0547::_id_8FBA( var_2, "zmb_fire_falling_beam_1" );
        _func_14C( var_5 );
    }

    if ( isdefined( var_3 ) )
        var_3 _meth_82C1();
}

_id_284C()
{
    var_0 = _func_18E( "crawl_buckle_beam", "targetname" );
    var_1 = common_scripts\utility::_id_46B5( "crawl_buckle_beam_dest", "targetname" );
    var_2 = _func_18E( "crawl_collapse_beam", "targetname" );
    var_3 = common_scripts\utility::_id_46B5( "crawl_collapse_beam_dest", "targetname" );
    var_4 = _func_18E( "creek_beam_blocker", "targetname" );

    if ( isdefined( var_4 ) )
        var_4 _meth_82C1();

    if ( isdefined( var_0 ) )
    {
        var_0 _meth_82B1( var_1.origin, 0.15, 0.05, 0 );
        var_0 _meth_82B8( var_1.angles, 0.15, 0.05, 0 );
    }

    if ( isdefined( var_2 ) )
    {
        var_2 _meth_82B1( var_3.origin, 0.15, 0.05, 0 );
        var_2 _meth_82B8( var_3.angles, 0.15, 0.05, 0 );
    }
}

_id_8A43()
{
    _id_0547::_id_AAFB( "trig_see_farmhouse" );
    thread _id_2EA9();
}

_id_8A44()
{
    _id_0547::_id_AAFB( "trig_awaken_field_horde" );
    thread _id_2E74();
}

_id_4055()
{
    _id_0547::_id_AAFB( "trig_near_wallbuy_corpse" );
    thread _id_2EAC();
}

_id_8387()
{
    for (;;)
    {
        self waittill( "trigger", var_0 );

        if ( !isplayer( var_0 ) )
            continue;
        else
            break;

        wait 0.1;
    }

    self delete();
}

_id_4EF3( var_0 )
{
    var_1 = common_scripts\utility::_id_46B7( "farmhouse_upper_traverse", "script_noteworthy" );

    foreach ( var_3 in var_1 )
    {
        var_4 = _func_0B8( var_3.origin, 15, 0, 90 );

        foreach ( var_6 in var_4 )
        {
            if ( _id_0547::_id_55C2( var_6 ) )
                _func_32B( var_6, var_0 );
        }
    }
}

_id_74BB()
{
    _id_0378::_id_8D74( "aud_pre_flare" );
    wait 18;
    level thread common_scripts\_exploder::activate_clientside_exploder( 201 );
    _id_0378::_id_8D74( "aud_intro_flare" );
    wait 1.4;
    level thread common_scripts\_exploder::activate_clientside_exploder( 201 );
}

_id_ABD0()
{
    level._id_A980++;
    level._id_A98C = gettime();
    level notify( "waveupdate" );
    level._id_ACC3++;
}

_id_AC00()
{
    common_scripts\utility::_id_3C9F( "flag_spawn_first_zombie" );
    var_0 = common_scripts\utility::_id_46B5( "first_z_spawn_tree_door_1", "targetname" );
    level._id_3C5F = _id_054D::_id_90BA( "zombie_generic", var_0, "first zombie", 0, 1, 0, "guts" );
    level._id_3C5F._id_9C4F = 1;
    level._id_3C5F._id_8386 = 0;
    level._id_3C5F._id_56F1 = 1;
    level._id_3C5F._id_8065 = 0.3;
    level._id_3C5F _id_ABB0();
    level._id_3C5F _id_0547::_id_84CB();
}

_id_ABFF()
{
    common_scripts\utility::_id_3C9F( "flag_spawn_first_zombie" );

    if ( level._id_3C5E == 0 )
    {
        var_0 = common_scripts\utility::_id_46B5( "first_z_spawn_stander", "targetname" );
        var_1 = common_scripts\utility::_id_46B5( "first_z_goal", "targetname" );
        level._id_3C5F = _id_054D::_id_90BA( "zombie_generic", var_0, "first zombie", 0, 1, 0, "guts" );
        level._id_3C5F._id_9C4F = 1;
        level._id_3C5F._id_8386 = 0;
        level._id_3C5F._id_56F1 = 1;
        level._id_3C5F._id_8065 = 0.3;
        level._id_3C5F _id_ABB0();
        level._id_3C5F _id_0547::_id_84CB();
        level._id_3C5F _meth_83A2( 1 );
        level._id_3C5F _meth_839C( "anim deltas" );
        level._id_3C5F maps\mp\agents\_scripted_agent_anim_util::_id_8732( 1, "training" );
        level._id_3C5F._id_509A = 1;
        level._id_3C5F._id_00CA = 1;
        level._id_3C5F maps\mp\agents\_scripted_agent_anim_util::_id_71FD( "s2_training_entry", 0, "scripted_anim" );
        level._id_3C5F _id_ABAD( 0 );
    }
}

_id_ABF4( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( var_0 )
        self._id_6701 = 1;
    else
        self._id_6701 = 0;
}

_id_AC02()
{
    var_0 = common_scripts\utility::_id_46B5( "first_z_spawn_stander", "targetname" );
    var_1 = common_scripts\utility::_id_46B5( "first_z_goal", "targetname" );
    level._id_3C60 = _id_054D::_id_90BA( "zombie_generic", var_0, "first zombie", 0, 1, 0, "guts" );
    level._id_3C60._id_8386 = 1;
    level._id_3C60._id_5750 = 1;
    level._id_3C60._id_8065 = 0.6;
    level._id_3C60 _id_0547::_id_84CB();
    level._id_3C60 _id_ABD9();
    level._id_3C60 _meth_83A2( 1 );
    level._id_3C60 _meth_839C( "anim deltas" );
    level._id_3C60 maps\mp\agents\_scripted_agent_anim_util::_id_8732( 1, "training" );
    level._id_3C60._id_509A = 1;
    level._id_3C60._id_00CA = 1;
    level._id_3C60 thread _id_ABD8();
    level._id_3C60._id_56DC = 1;
    level._id_3C60 maps\mp\agents\_scripted_agent_anim_util::_id_71FD( "s2_training_entry", 0, "scripted_anim" );
    level._id_3C60 _id_ABAD( 0 );
    level._id_3C60._id_56DC = 0;
}

_id_ABD8()
{
    var_0 = _func_18E( "trig_awaken_first_z_lure", "targetname" );
    [var_2, var_3] = common_scripts\utility::_id_A70E( level, "flag_first_zombie_dead", var_0, "trigger" );

    if ( var_2 == "flag_first_zombie_dead" )
        wait 3;

    while ( common_scripts\utility::_id_562E( level._id_3C60._id_56DC ) )
        wait 1;

    if ( isalive( level._id_3C60 ) )
        level._id_3C60 thread _id_ABAC();
}

_id_ABFC()
{
    common_scripts\utility::_id_3C9F( "flag_spawn_first_zombie" );
    var_0 = common_scripts\utility::_id_46B7( "first_z_spawn_faker_fakes", "targetname" );

    foreach ( var_2 in var_0 )
    {
        var_3 = _id_054D::_id_90BA( "zombie_generic", var_2, "first zombie", 0, 1, 0 );
        var_3 _id_ABF4( 1 );
        var_3 suicide();
    }
}

_id_ABAD( var_0 )
{
    self _meth_83A2( 1 );
    self._id_57C0 = 1;
    maps\mp\agents\_scripted_agent_anim_util::_id_8415( "passive_idle", var_0 );
    maps\mp\agents\_scripted_agent_anim_util::_id_8732( 1, "training" );
}

_id_ABAC()
{
    maps\mp\agents\_scripted_agent_anim_util::_id_8732( 0, "training" );
    self _meth_83A2( 0 );
    self._id_57C0 = 0;
    self._id_509A = 0;
    self._id_00CA = 0;
}

_id_ABAF()
{
    level endon( "flag_first_zombie_dead" );
    level endon( "flag_player_in_house" );
    self endon( "death" );

    for (;;)
    {
        if ( common_scripts\utility::within_fov( level.player.origin, level.player.angles, self.origin, _func_0A7( 45 ) ) && _func_211( level.player.origin, self.origin ) < _func_0DA( 500 ) )
        {
            if ( !self._id_8386 )
            {
                _id_0555::_id_83DD( "training_melee_2", level.player );
                level.player thread creek_firstzombiekillnotifyhide();
                self._id_8386 = 1;
            }

            if ( _func_211( level.player.origin, self.origin ) < _func_0DA( 75 ) )
            {
                common_scripts\utility::flag_set( "flag_player_close_to_first_zombie" );
                break;
            }
        }

        wait 0.2;
    }
}

_id_ABB0()
{
    self.headmodel = "zom_head_fdr02_org1";
    self._id_4B5A = 0;
    self._id_4B6E = 0;
    self._id_18B0 = "guts";
    _id_0547::_id_A19E();
}

_id_ABD9()
{
    self.headmodel = "zom_head_fdr04_org1";
    self._id_4B5A = 0;
    self._id_4B6E = 1;
    self._id_4CAA = "zom_m40helmet_net1";
    self._id_18B0 = "poncho";
    _id_0547::_id_A19E();
}

_id_ABAE( var_0, var_1, var_2 )
{
    if ( isalive( var_0 ) )
        var_0._id_5ED1 = var_0 gettagorigin( "TAG_EYE" );
    else
        return;

    var_3 = 1;

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( var_2 )
        var_3 = var_0 _id_55E2( var_1 );

    if ( var_3 )
    {
        var_4 = var_0._id_5ED1 - var_1 geteye();
        var_1 _meth_833E( vectortoangles( var_4 ) );
    }
}

_id_ABDC( var_0 )
{
    level endon( "flag_player_in_house" );
    level endon( "flag_light_melee_popup_shown" );

    if ( !isdefined( var_0 ) )
        var_0 = "melee1";

    for (;;)
    {
        if ( common_scripts\utility::within_fov( level.player.origin, level.player.angles, self.origin, _func_0A7( 45 ) ) && _func_211( level.player.origin, self.origin ) < _func_0DA( 150 ) )
        {
            _id_0555::_id_83DD( "training_melee_1", level.player );
            common_scripts\utility::flag_set( "flag_light_melee_popup_shown" );
            break;
        }

        wait 0.2;
    }
}

_id_AC03()
{
    level notify( "waveupdate" );
    level._id_ACC3++;
    var_0 = common_scripts\utility::_id_46B7( "yard_spawners", "targetname" );
    level._id_3A72 = [];
    var_1 = "wave 3";
    var_2 = 0;
    var_3 = 1;
    var_4 = 0;
    var_5 = undefined;
    var_6 = 0;
    var_7 = undefined;

    for ( var_8 = 0; var_8 < var_0.size; var_8++ )
    {
        var_9 = _id_054D::_id_90BA( "zombie_generic", var_0[var_8], var_1, var_2, var_3, var_4, var_5, var_6, var_7 );
        var_9._id_9C4F = 4;
        level._id_3A72[level._id_3A72.size] = var_9;
        var_9._id_509A = 1;
        var_9 thread _id_ABDC( "melee1" );
        var_9 _id_0547::_id_84CB();
        var_9 _id_ABB1();
    }
}

_id_AC01()
{
    var_0 = common_scripts\utility::_id_46B7( "initial_house_upper_spawners", "targetname" );
    var_1 = common_scripts\utility::_id_46B7( "initial_house_lower_spawners", "targetname" );
    level._id_52D2 = [];
    level._id_52D1 = [];
    level._id_52D3 = [];
    var_2 = "wave 3";
    var_3 = 0;
    var_4 = 1;
    var_5 = 0;
    var_6 = undefined;
    var_7 = 0;
    var_8 = undefined;

    for ( var_9 = 0; var_9 < var_1.size; var_9++ )
    {
        var_10 = _id_054D::_id_90BA( "zombie_generic", var_1[var_9], var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
        var_10._id_9C4F = 3;
        level._id_52D1[level._id_52D1.size] = var_10;
        var_10 thread _id_ABDC( "melee1" );
        var_10 _id_0547::_id_84CB();
        var_10 _id_ABB1();
    }

    for ( var_9 = 0; var_9 < var_0.size; var_9++ )
    {
        var_10 = _id_054D::_id_90BA( "zombie_generic", var_0[var_9], var_2, var_3, var_4, var_5, var_6, var_7, var_8 );
        var_10._id_9C4F = 3;
        level._id_52D2[level._id_52D2.size] = var_10;
        var_10 thread _id_ABDC( "melee1" );
        var_10 _id_0547::_id_84CB();
        var_10 _id_ABB1();
    }

    level._id_52D3 = common_scripts\utility::_id_0F73( level._id_52D1, level._id_52D2 );

    foreach ( var_10 in level._id_52D3 )
        var_10 _id_ABB1();
}

_id_ABD4( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    if ( isplayer( self ) )
        return;

    if ( 0 )
    {
        if ( !common_scripts\utility::_id_3C77( "flag_player_ability_enabled" ) )
        {
            if ( level._id_A980 >= 2 )
                level._id_4EF0++;

            if ( level._id_4EF0 > 15 )
                level.player _id_7268();
        }
    }

    if ( isdefined( self._id_9C4F ) )
    {
        switch ( self._id_9C4F )
        {
            case 1:
                common_scripts\utility::flag_set( "flag_first_zombie_dead" );
                wait 3;
                _id_0555::_id_83DD( "training_econ_1", self );
                maps\mp\_utility::_id_2CED( 2, ::_id_2E91 );
                maps\mp\_utility::_id_2CED( 6, _id_0555::_id_83DD, "training_econ_2", self );
                break;
            case 2:
                break;
            case 3:
                level._id_3A72 = common_scripts\utility::_id_0F93( level._id_3A72, self );

                if ( level._id_3A72.size == 0 )
                    common_scripts\utility::flag_set( "flag_all_field_zombies_dead" );

                break;
            case 4:
                level._id_52D3 = common_scripts\utility::_id_0F93( level._id_52D3, self );

                if ( level._id_52D3.size == 0 )
                    common_scripts\utility::flag_set( "flag_all_initial_house_zombies_dead" );

                break;
            default:
                break;
        }
    }
}

_id_ABB1( var_0 )
{
    self _meth_83A2( 1 );
    self._id_57C0 = 1;
    self._id_00CA = 1;
    maps\mp\agents\_scripted_agent_anim_util::_id_8415( "passive_idle", var_0 );
    maps\mp\agents\_scripted_agent_anim_util::_id_8732( 1, "training" );
    self._id_509A = 1;
}

_id_AB50()
{
    maps\mp\agents\_scripted_agent_anim_util::_id_8732( 0, "training" );
    self _meth_83A2( 0 );
    self._id_57C0 = 0;
    self._id_509A = 0;
    self._id_00CA = 0;
}

_id_9FAF()
{
    level endon( "flag_player_reached_exit" );

    for (;;)
    {
        self waittill( "weapon_change", var_0 );

        if ( var_0 == "role_ability_mad_minute_zm" )
            break;
    }

    _id_0378::_id_8D74( "aud_stop_player_vox" );
    waitframe();
    _func_0A1( 1, 0.25, 0.05 );
    self _meth_84C0( 1 );
    common_scripts\utility::waittill_notify_or_timeout( "zm_role_putaway", 4 );
    _func_0A1( 0.25, 1, 0.05 );
    self _meth_84C0( 0 );
    level._id_AB43 = 0;
    waitframe();
    _id_0378::_id_8D74( "aud_start_player_vox" );
}

_id_9FB0()
{
    level endon( "flag_player_reached_exit" );
    level endon( "challenge_kill_highlights" );
    level._id_5B5D = undefined;
    common_scripts\utility::_id_3C9F( "flag_player_ability_enabled" );
    thread _id_9FAF();

    for (;;)
    {
        var_0 = self _meth_85BA( "ready" );
        var_1 = self _meth_85BA( "active" );

        if ( var_1 )
        {
            common_scripts\utility::flag_set( "flag_player_used_ability" );
            wait 1;
            continue;
        }

        if ( isdefined( level._id_5B5D ) && level._id_5B5D + 30000 > gettime() )
        {
            wait 1;
            continue;
        }

        if ( var_0 && !_id_9FFB() )
        {
            common_scripts\utility::_id_3C7B( "flag_player_used_ability" );
            level._id_5B5D = gettime();

            if ( !level._id_258F && !common_scripts\utility::_id_55E0() )
                _id_0555::_id_83DD( "training_special_pc", self );
            else
                _id_0555::_id_83DD( "training_special", self );

            thread tut_playerusedabilitynotifyhide();
            continue;
        }

        waitframe();
    }
}

tut_playerusedabilitynotifyhide()
{
    var_0 = level common_scripts\utility::_id_A74D( "flag_player_used_ability", 10 );

    if ( _id_0547::_id_5565( var_0, "timeout" ) )
        return;
    else
        _id_0555::_id_83DD( "force_hide", self );
}

_id_9FAA( var_0 )
{
    level endon( "flag_exit_door_opened" );
    level endon( "challenge_kill_highlights" );
    common_scripts\utility::_id_3C9F( "flag_player_in_house" );
    var_1 = 0;
    var_2 = 0;
    var_3 = var_0._id_8140;

    for (;;)
    {
        self waittill( "money_update" );
        var_4 = self._id_62D6;

        if ( var_4 >= var_3 )
        {
            if ( !common_scripts\utility::_id_3C77( _id_0557::_id_7838( "Training Quest", "Earn Current" ) ) )
                _id_0557::_id_782D( "Training Quest", "Earn Current" );

            if ( !var_1 )
            {
                _id_0555::_id_83DD( "training_exit", self );
                var_1 = 1;

                if ( !var_2 )
                {
                    if ( isdefined( var_0._id_8301 ) )
                    {
                        foreach ( var_6 in var_0._id_8301 )
                            var_6 _meth_8427( self, 0, 0 );

                        var_2 = 1;
                    }
                }
            }
        }
        else
        {
            if ( var_1 )
                var_1 = 0;

            if ( var_2 )
            {
                if ( isdefined( var_0._id_8301 ) )
                {
                    foreach ( var_6 in var_0._id_8301 )
                        var_6 _meth_83FF();

                    var_2 = 0;
                }
            }
        }

        waitframe();
    }
}

_id_9FA5()
{
    level endon( "flag_player_reached_exit" );
    common_scripts\utility::_id_3C9F( "flag_player_in_house" );
    var_0 = 0;
    var_1 = [];

    foreach ( var_3 in level._id_A7DE )
    {
        if ( isdefined( var_3._id_0165 ) )
            var_1[var_1.size] = var_3._id_0165;
    }

    for (;;)
    {
        var_5 = self getcurrentweapon();

        if ( common_scripts\utility::_id_0F79( var_1, var_5 ) )
        {
            var_6 = self _meth_8338( var_5 );

            if ( var_6 < 0.25 && !var_0 && !_id_9FFB() )
            {
                _id_0555::_id_83DD( "training_ammo", self );
                var_0 = 1;
                break;
            }
        }

        wait 0.5;
    }
}

_id_9FA6()
{
    level endon( "flag_player_reached_exit" );
    level endon( "challenge_kill_highlights" );
    common_scripts\utility::_id_3C9F( "flag_player_in_house" );
    var_0 = 0;
    var_1 = [];
    var_2 = [];
    var_3 = 0;

    foreach ( var_5 in level._id_A7DE )
    {
        if ( isdefined( var_5._id_0165 ) )
            var_1[var_1.size] = var_5._id_0165;
    }

    level._id_5B5E = undefined;

    for (;;)
    {
        var_7 = self getcurrentweapon();

        if ( !isdefined( var_7 ) )
        {
            wait 1;
            continue;
        }

        var_8 = self _meth_8338( var_7 );

        if ( var_8 >= 0.25 )
        {
            if ( var_3 )
            {
                foreach ( var_10 in var_2 )
                    var_10 _meth_83FF();

                var_2 = [];
                var_3 = 0;
            }

            wait 1;
            continue;
        }

        if ( isdefined( level._id_5B5E ) && level._id_5B5E + 20000 > gettime() )
        {
            wait 1;
            continue;
        }

        var_12 = undefined;
        var_13 = [];

        foreach ( var_5 in level._id_A7DE )
        {
            if ( isdefined( var_5._id_0165 ) )
            {
                if ( var_5._id_0165 == _func_05F( var_7 ) )
                {
                    var_12 = var_5;
                    var_13 = _func_21F( var_12.target, "targetname" );
                }
            }
        }

        if ( !_id_9FFB() )
        {
            if ( common_scripts\utility::_id_0F79( var_1, var_7 ) )
            {
                level._id_5B5E = gettime();
                _id_0555::_id_83DD( "training_ammo", self );

                if ( isdefined( var_12 ) )
                {
                    foreach ( var_10 in var_13 )
                    {
                        var_10 _meth_8427( self, 0, 0 );
                        var_2[var_2.size] = var_10;
                    }

                    var_3 = 1;
                }
            }
        }

        wait 1;
    }
}

_id_9FAB()
{
    level endon( "flag_player_in_house" );
    _id_0547::_id_AAFB( "trig_show_hint_tut" );
    _id_0555::_id_83DD( "training_hint_1", self );
    common_scripts\utility::flag_set( "flag_show_inventory" );
    self _meth_82E1( "toggleScoresDown", "togglescores" );
    self._id_00CE = 1;
    _func_0A1( 1, 0.25, 0.5 );
    thread _id_A002( self, 0.25, 0, 1, 0, "vignette_hud" );
    common_scripts\utility::waittill_notify_or_timeout( "toggleScoresDown", 2 );
    _id_0557::_id_7848( "Training Quest" );
    _id_0555::_id_83DD( "training_hint_2", self );
    self._id_00CE = 0;
    _func_0A1( 0.25, 1, 0.5 );
    thread _id_A002( self, 0.25, 1, 0, 1 );
    self _meth_84A7( "toggleScoresDown", "togglescores" );
}

_id_9FAD()
{
    common_scripts\utility::_id_3C9F( "flag_player_in_house" );

    for (;;)
    {
        var_0 = _id_0547::_id_AAFB( "trig_near_perk" );

        if ( !_id_9FFB() )
        {
            if ( !common_scripts\utility::_id_3C77( "flag_perk_popup_shown" ) )
            {
                _id_0555::_id_83DD( "training_blitz", var_0 );
                common_scripts\utility::flag_set( "flag_perk_popup_shown" );
                break;
            }
        }

        wait 1;
    }
}

_id_9FA7()
{
    common_scripts\utility::_id_3C9F( "flag_player_in_house" );

    for (;;)
    {
        var_0 = _id_0547::_id_AAFB( "trig_near_armor" );

        if ( !_id_9FFB() )
        {
            if ( !common_scripts\utility::_id_3C77( "flag_armor_popup_shown" ) )
            {
                _id_0555::_id_83DD( "training_armor", var_0 );
                common_scripts\utility::flag_set( "flag_armor_popup_shown" );
                break;
            }
        }

        wait 1;
    }
}

_id_9FAE()
{
    common_scripts\utility::_id_3C9F( "flag_wallbuy_bought" );

    if ( !_id_0557::_id_783E( "Training Quest", "Find Weapon" ) )
        _id_0557::_id_782D( "Training Quest", "Find Weapon" );

    for (;;)
    {
        wait 5;

        if ( !_id_9FFB() )
        {
            if ( !common_scripts\utility::_id_3C77( "flag_shovel_popup_shown" ) )
            {
                _id_0555::_id_83DD( "training_shovel", level.player );
                common_scripts\utility::flag_set( "flag_shovel_popup_shown" );
                break;
            }
        }
    }
}

_id_9FB2()
{
    level endon( "flag_player_reached_exit" );
    level endon( "challenge_kill_highlights" );
    common_scripts\utility::_id_3C9F( "flag_player_in_house" );
    var_0 = [];

    foreach ( var_2 in level._id_A7DE )
    {
        if ( isdefined( var_2._id_0165 ) )
            var_0[var_0.size] = var_2._id_0165;

        var_2 thread _id_9FB1( self );
        var_3 = _func_21F( var_2.target, "targetname" );

        foreach ( var_5 in var_3 )
            var_5 _meth_8427( self, 0, 0 );
    }

    var_8 = 0;

    for (;;)
    {
        self waittill( "weapon_change", var_9 );

        if ( !isalive( self ) )
            break;

        foreach ( var_11 in var_0 )
        {
            if ( _id_0586::_id_0791( var_11, var_9 ) )
            {
                thread _id_2EB9();
                common_scripts\utility::flag_set( "flag_wallbuy_bought" );

                if ( !0 )
                    _id_7268();

                var_8 = 1;
            }
        }

        if ( var_8 )
            break;
    }

    foreach ( var_2 in level._id_A7DE )
    {
        var_3 = _func_21F( var_2.target, "targetname" );

        foreach ( var_5 in var_3 )
            var_5 _meth_83FF();
    }
}

_id_9FB1( var_0 )
{
    level endon( "flag_player_reached_exit" );
    level._id_5B64 = undefined;

    while ( !common_scripts\utility::_id_3C77( "flag_wallbuy_bought" ) )
    {
        if ( isdefined( level._id_5B64 ) && level._id_5B64 + 20000 > gettime() )
        {
            wait 1;
            continue;
        }

        if ( _func_211( var_0.origin, self.origin ) < _func_0DA( 100 ) )
        {
            level._id_5B64 = gettime();
            _id_0555::_id_83DD( "training_wallbuy", self );
            thread tut_playerboughtwallbuynotifyhide();
            wait 5;
        }

        wait 0.5;
    }
}

tut_playerboughtwallbuynotifyhide()
{
    var_0 = level common_scripts\utility::_id_A74D( "flag_wallbuy_bought", 5 );

    if ( _id_0547::_id_5565( var_0, "timeout" ) )
        return;
    else
        _id_0555::_id_83DD( "force_hide", self );
}

_id_A00F( var_0, var_1, var_2, var_3 )
{
    var_4 = 0.35;
    var_5 = 0.35;

    if ( !isdefined( var_0 ) )
        return;

    if ( common_scripts\utility::_id_562E( level._id_9C47.blockall ) )
        return;

    var_6 = level._id_9C48[var_0];

    if ( _id_9FFB() && common_scripts\utility::_id_562E( var_3 ) )
        _id_9FF4( 1 );

    level._id_9C47 settext( var_6 );
    level._id_9C47 thread _id_9FF3( var_4, 1 );
    level._id_9C47._id_2940 = var_0;

    if ( isdefined( var_1 ) || isdefined( var_2 ) )
    {
        if ( isdefined( var_1 ) && _func_2A2( var_1 ) && isdefined( var_2 ) )
            common_scripts\utility::_id_A64B( var_2, var_1 );
        else if ( isdefined( var_1 ) && _func_2A2( var_1 ) )
            wait( var_1 );
        else if ( isdefined( var_2 ) )
            common_scripts\utility::_id_3C9F( var_2 );

        if ( _id_9FFB() && level._id_9C47.alpha == 1 && _id_0547::_id_5565( level._id_9C47._id_2940, var_0 ) )
        {
            level._id_9C47 thread _id_9FF3( var_5, 0 );
            level._id_9C47._id_2940 = undefined;
        }
    }
    else
    {

    }
}

_id_A00E( var_0, var_1, var_2 )
{
    if ( !_id_9FFB() )
        _id_A00F( var_0, var_1, var_2 );
}

_id_9FF4( var_0 )
{
    if ( common_scripts\utility::_id_562E( var_0 ) )
        level._id_9C47.alpha = 0;
    else
        level._id_9C47 _id_9FF3( 0.35, 0 );

    level._id_9C47._id_2940 = undefined;
}

_id_9FFB()
{
    return level._id_9C47.alpha > 0;
}

_id_9FF1( var_0 )
{
    level._id_9C47 = _func_19B( var_0 );
    level._id_9C47.foreground = 1;
    level._id_9C47.sort = 2;
    level._id_9C47.hidewheninmenu = 0;
    level._id_9C47.alignx = "center";
    level._id_9C47.aligny = "bottom";
    level._id_9C47._id_00C6 = "center";
    level._id_9C47._id_01CA = "top";
    level._id_9C47._id_017A = 1;
    level._id_9C47.fontscale = 1.25;
    level._id_9C47.x = 0;
    level._id_9C47.y = 100;
    level._id_9C47.color = ( 1, 1, 1 );
    level._id_9C47.alpha = 0;
}

_id_A002( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_5 ) )
        var_5 = "black";

    if ( !isdefined( var_0._id_1780 ) )
    {
        var_0._id_1780 = _func_19B( var_0 );
        var_0._id_1780.x = 0;
        var_0._id_1780.y = 0;
        var_0._id_1780 setshader( var_5, 640, 480 );
        var_0._id_1780.alignx = "left";
        var_0._id_1780.aligny = "top";
        var_0._id_1780._id_00C6 = "fullscreen";
        var_0._id_1780._id_01CA = "fullscreen";
        var_0._id_1780.alpha = var_2;
    }

    var_0._id_1780 _id_9FF3( var_1, var_3 );

    if ( common_scripts\utility::_id_562E( var_4 ) )
        var_0._id_1780 destroy();
}

_id_9FF3( var_0, var_1 )
{
    self fadeovertime( var_0 );
    self.alpha = var_1;
    wait( var_0 );
}

_id_2EBC()
{
    level.player thread _id_0378::_id_307E( "zmb_train_mari_whatwasthatthing" );
}

_id_2E80()
{
    level.player thread _id_0378::_id_307E( "zmb_train_mari_maybesomebodysurvivedthey" );
}

_id_2E78()
{
    level.player thread _id_0378::_id_307E( "zmb_train_mari_drostenoliviajefferson" );
    wait 4;
    common_scripts\utility::flag_set( "flag_germans_start_search" );
    wait 1;
    var_0 = common_scripts\utility::_id_46B5( "ger_start_pos", "targetname" );
    thread _id_0378::_id_8D74( "ger_search", var_0, level._id_404C );
    wait 2;
    level.player thread _id_0378::_id_307E( "zmb_train_mari_ohshit" );

    if ( 0 )
    {
        wait 2.6;
        common_scripts\utility::flag_set( "flag_patrol_spots_zombie" );
        wait 3;
        _id_0378::_id_8D74( "training_dist_gunfire" );
        wait 2;
        common_scripts\utility::flag_set( "flag_spawn_crawler" );
        wait 2;
        thread _id_1351();
    }
}

_id_2E8C()
{
    if ( !0 )
    {
        _id_0378::_id_8D74( "ger_combat1", level._id_404C );
        common_scripts\utility::flag_set( "flag_patrol_spots_zombie" );
        wait 4;
        _id_0378::_id_8D74( "training_dist_gunfire" );
        wait 2;
        common_scripts\utility::flag_set( "flag_spawn_crawler" );
        wait 2;
        thread _id_1351();
    }
}

_id_2EA8()
{
    wait 1.5;
    level.player thread _id_0378::_id_307E( "zmb_train_mari_whatwhatinthehell" );
}

_id_2EAE()
{
    level.player thread _id_0378::_id_307E( "zmb_train_mari_ohgodnono" );
}

_id_2EAF()
{
    level.player thread _id_0378::_id_307E( "zmb_train_mari_ihavetogetawayihavetomove" );
    level.player thread _id_0378::_id_307E( "zmb_train_mari_thatsoldieraheadmaybeheha" );
}

_id_2E9B()
{
    level.player _id_0378::_id_8D74( "uber_battery_pickup" );
    level.player thread _id_0378::_id_307E( "zmb_train_mari_whatisthisklausmentioneds" );
}

_id_2EB8()
{
    wait 0.5;
    level.player thread _id_0378::_id_307E( "zmb_train_mari_itclosedmywounds" );
}

_id_2E7F()
{
    wait 1;
    level.player thread _id_0378::_id_307E( "zmb_train_mari_gottimhimmel" );
}

_id_2E91()
{
    level.player thread _id_0378::_id_307E( "zmb_train_mari_thatsoldierheshouldnotbea" );
}

_id_2E97()
{

}

_id_2EA9()
{
    level.player thread _id_0378::_id_307E( "zmb_train_mari_irememberthatfarmhouseits" );
}

_id_2E74()
{
    level.player thread _id_0378::_id_307E( "zmb_train_mari_moreofthosebrokensoldiers" );
}

_id_2EBD( var_0 )
{
    wait 2;

    if ( var_0 == 3 )
        level.player thread _id_0367::_id_8E3C( "comeinwaves" );
    else if ( var_0 == 4 )
        level.player thread _id_0367::_id_8E3C( "gettingstronger" );
}

_id_2EAC()
{

}

_id_2EB9()
{
    level.player thread _id_0378::_id_307E( "zmb_train_mari_thenazisusethisenergyfrom" );
}

_id_2EAB()
{
    level.player thread _id_0367::_id_8E3C( "opendoor" );
}

_id_2E82()
{
    level.player thread _id_0367::_id_8E3C( "townahead", undefined, 1, 1 );
    level.player thread _id_0367::_id_8E3C( "hopealive", undefined, 1, 1 );
}

_id_357A()
{
    level._id_5AF2 = getentarray( "lamp_mystery_box", "targetname" );

    foreach ( var_1 in level._id_5AF2 )
    {
        var_1 _meth_82C3( 1 );
        var_1._id_4DC9 = 0;
        var_1 thread _id_3579();
    }

    if ( !isdefined( level._id_5F74 ) )
    {
        for (;;)
        {
            if ( isdefined( level._id_5F74 ) )
                break;
            else
                wait 1;
        }
    }

    if ( level._id_5F74.size == 0 )
        return;

    foreach ( var_4 in level._id_5F74 )
        thread _id_0548::_id_135B( var_4 );

    common_scripts\utility::_id_3C9F( "flag_all_lamps_hit" );

    foreach ( var_4 in level._id_5F74 )
        thread _id_0548::_id_135C( var_4 );

    foreach ( var_9 in level._id_65F6 )
        _id_3281( var_9, 1 );

    thread _id_357C();
}

_id_357C()
{
    while ( !isdefined( level._id_5F7F ) )
        wait 1;

    _id_0548::_id_7CEA( "fliegerfaust_zm" );
    _id_0548::_id_7CEA( "karabin_zm" );
    _id_0548::_id_7CEA( "kar98_zm" );
    _id_0548::_id_7CEA( "springfield_zm" );
    _id_0548::_id_7CEA( "leeenfield_zm" );
}

_id_3579()
{
    self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 );
    self._id_4DC9 = 1;
    var_10 = ( 0, 0, 0 );

    if ( self.model == "ger_oil_lamp_01_a" )
        var_10 = ( 0, 0, 8 );
    else if ( self.model == "ger_oil_lamp_01_b" )
        var_10 = ( 0, 0, -22 );

    playfx( common_scripts\utility::_id_44F5( "ee_lamp_fx" ), self.origin + var_10, anglestoforward( self.angles ), anglestoup( self.angles ) );
    thread _id_0378::_id_8D74( "ee_update" );
    var_11 = 1;

    foreach ( var_13 in level._id_5AF2 )
    {
        if ( !var_13._id_4DC9 )
            var_11 = 0;
    }

    if ( var_11 )
    {
        common_scripts\utility::flag_set( "flag_all_lamps_hit" );
        thread _id_0378::_id_8D74( "ee_complete" );

        if ( level._id_A980 <= 25 && maps\mp\_utility::_id_4571() == "mp_zombie_training" )
            level._id_400E[level._id_400E.size] = [ "mountain_man_set 4 -1", "all" ];
    }
}

_id_AA3D()
{
    if ( !0 )
    {
        var_0 = getentarray( "zbarrier_window", "script_noteworthy" );

        foreach ( var_2 in var_0 )
            var_2 _meth_80B3();
    }
}

_id_327D()
{
    level._id_65F6 = getentarray( "mysterybox_door", "targetname" );

    foreach ( var_1 in level._id_65F6 )
    {
        var_2 = getentarray( var_1.target, "targetname" );

        foreach ( var_4 in var_2 )
        {
            if ( !isdefined( var_4._id_0165 ) )
                continue;

            var_5 = var_4._id_0165;

            switch ( var_5 )
            {
                case "door_model":
                    var_1._id_326B = var_4;
                    var_6 = common_scripts\utility::_id_46B5( var_4.target, "targetname" );
                    var_7 = common_scripts\utility::_id_46B5( var_6.target, "targetname" );
                    var_1._id_6BE3 = var_6.angles;
                    var_1._id_2443 = var_7.angles;
                    break;
                case "door_model_r":
                    var_1._id_326D = var_4;
                    var_8 = common_scripts\utility::_id_46B5( var_4.target, "targetname" );
                    var_9 = common_scripts\utility::_id_46B5( var_8.target, "targetname" );
                    var_1._id_6BF2 = var_8.origin;
                    var_1._id_2446 = var_9.origin;
                    break;
                case "door_model_l":
                    var_1._id_326C = var_4;
                    var_10 = common_scripts\utility::_id_46B5( var_4.target, "targetname" );
                    var_11 = common_scripts\utility::_id_46B5( var_10.target, "targetname" );
                    var_1._id_6BF1 = var_10.origin;
                    var_1._id_2445 = var_11.origin;
                    break;
                default:
                    break;
            }
        }

        _id_3281( var_1, 0 );
    }
}

_id_327C()
{
    level._id_4EE7 = getentarray( "house_door", "targetname" );

    foreach ( var_1 in level._id_4EE7 )
    {
        var_2 = _func_18E( var_1.target, "targetname" );
        var_3 = common_scripts\utility::_id_46B5( var_2.target, "targetname" );
        var_4 = common_scripts\utility::_id_46B5( var_3.target, "targetname" );
        var_1._id_326B = var_2;
        var_1._id_6BE3 = var_3.angles;
        var_1._id_2443 = var_4.angles;
    }
}

_id_3281( var_0, var_1 )
{
    if ( common_scripts\utility::_id_562E( var_1 ) )
    {
        if ( isdefined( var_0._id_326C ) && isdefined( var_0._id_326D ) )
        {
            if ( var_0._id_326C.origin != var_0._id_6BF1 )
                var_0._id_326C _meth_82B1( var_0._id_6BF1, 1, 0.25, 0.5 );

            if ( var_0._id_326D.origin != var_0._id_6BF2 )
                var_0._id_326D _meth_82B1( var_0._id_6BF2, 1, 0.25, 0.5 );
        }
        else if ( var_0._id_326B.angles != var_0._id_6BE3 )
            var_0._id_326B _meth_82B8( var_0._id_6BE3, 1, 0.25, 0.5 );

        var_0 _id_0378::_id_8D74( "door_open" );
        var_0 _meth_82C2();
        var_0 _meth_8060();
    }
    else
    {
        if ( isdefined( var_0._id_326C ) && isdefined( var_0._id_326D ) )
        {
            if ( var_0._id_326C.origin != var_0._id_2445 )
                var_0._id_326C _meth_82B1( var_0._id_2445, 1, 0.25, 0.5 );

            if ( var_0._id_326D.origin != var_0._id_2446 )
                var_0._id_326D _meth_82B1( var_0._id_2446, 1, 0.25, 0.5 );
        }
        else if ( var_0._id_326B.angles != var_0._id_2443 )
            var_0._id_326B _meth_82B8( var_0._id_2443, 1, 0.25, 0.5 );

        var_0 _id_0378::_id_8D74( "door_close" );
        var_0 _meth_82C1();
        var_0 _meth_805F();
    }
}

_id_325F()
{
    var_0 = "house_to_end";

    foreach ( var_2 in level._id_AC1D )
    {
        if ( _id_0547::_id_5565( var_2._id_819A, var_0 ) )
            return var_2;
    }
}

_id_3263()
{
    childthread _id_3279();
    self waittill( "open", var_0 );
    common_scripts\utility::flag_set( "flag_exit_door_opened" );

    if ( isdefined( self._id_8301 ) )
    {
        foreach ( var_2 in self._id_8301 )
            var_2 _meth_83FF();
    }
}

_id_3279()
{
    self endon( "flag_exit_door_opened" );
    var_0 = _func_18E( "trig_near_door", "targetname" );

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        if ( !isplayer( var_1 ) )
            continue;

        if ( var_1._id_62D6 < self._id_267B && !common_scripts\utility::_id_3C77( "flag_exit_door_opened" ) )
        {
            thread _id_2EAB();
            common_scripts\utility::flag_set( "flag_exit_door_seen" );
            break;
        }

        wait 0.1;
    }
}

_id_326E()
{
    level endon( "field_to_yard" );
    var_0 = _func_18E( "trig_near_yard_door", "targetname" );

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        if ( !isplayer( var_1 ) )
            continue;
        else
        {
            _id_0555::_id_83DD( "training_door", var_1 );
            break;
        }

        wait 0.1;
    }
}

_id_9C4C()
{
    if ( getdvarint( "scr_zombieCheckpoint", 0 ) == 0 )
    {
        self _meth_82FF( "ui_hide_hud", 1 );
        thread _id_A002( self, 0.25, 1, 1, 0 );
    }

    if ( _id_0547::_id_5767( self ) && isplayer( self ) )
        _id_0586::_id_078F();

    player_stripmods();
    _id_0547::_id_7454( 0 );
}

_id_9C4E()
{
    if ( isdefined( level._id_A980 ) )
    {
        if ( level._id_A980 <= 1 )
        {
            if ( common_scripts\utility::_id_562E( self._id_56F1 ) || common_scripts\utility::_id_562E( self._id_5750 ) )
            {
                if ( self._id_00CA )
                    return "walk";

                self._id_6481 = self._id_8065;
                return "run";
            }
            else
            {
                if ( !isdefined( self._id_8065 ) )
                {
                    self._id_8065 = _func_0A5( 0.0, 1.0 );
                    self._id_6481 = self._id_8065;
                }

                return "walk";
            }
        }
    }

    return _id_054D::_id_AC6E();
}

_id_9C4D()
{
    common_scripts\utility::flag_set( "flag_enable_2nd_floor_spawns" );

    if ( common_scripts\utility::_id_3C77( "flag_player_reached_exit" ) )
        return;

    switch ( level._id_A980 )
    {
        case 2:
            if ( level._id_0BCE )
                common_scripts\utility::flag_set( "flag_enable_all_1st_floor_spawns" );

            break;
        case 3:
            thread _id_2EBD( 3 );
            maps\mp\_utility::_id_2CED( 5, _id_0555::_id_83DD, "training_rounds", self );

            if ( !level._id_0BCE )
                common_scripts\utility::flag_set( "flag_enable_all_1st_floor_spawns" );

            break;
        case 4:
            thread _id_2EBD( 4 );
            break;
        case 7:
            break;
        case 10:
            level notify( "challenge_kill_highlights" );
            var_0 = _id_325F();

            if ( isdefined( var_0._id_8301 ) )
            {
                foreach ( var_2 in var_0._id_8301 )
                    var_2 _meth_8428( level.player );
            }

            break;
        case 20:
            maps\mp\gametypes\zombies::_id_47A8( "ZM_TRAINING_20" );
            break;
    }
}

_id_9C49( var_0 )
{
    return 0;
}

_id_9C4A( var_0, var_1, var_2 )
{
    waittillframeend;
}

_id_9C4B( var_0 )
{
    var_0 = 2;
    _id_0547::_id_4780( var_0 );
}

_id_74EC( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = 0;

    common_scripts\utility::_id_0603();
    common_scripts\utility::_disableoffhandweapons();
    maps\mp\_utility::freezecontrolswrapper( 1 );
    _id_0586::_id_078C( var_0 );
    wait 0.25;

    if ( var_2 )
        _id_0586::_id_078E( var_0, 1 );
    else
        _id_0586::_id_078E( var_0 );

    wait( var_1 );
    _id_0586::_id_078E( _id_0547::_id_AB2B() );
    common_scripts\utility::_id_0617();
    common_scripts\utility::_id_0614();

    if ( self _meth_8319( var_0 ) )
        _id_0586::_id_0790( var_0 );

    maps\mp\_utility::freezecontrolswrapper( 0 );
}

_id_5CA4( var_0 )
{
    var_1 = self getplayerangles();
    var_2 = 0;

    while ( var_2 <= 1 )
    {
        var_3 = _id_3886( var_1, var_0, var_2 );
        self _meth_833E( var_3 );
        var_2 = var_2 + 0.1;
        waitframe();
    }
}

_id_0DD1( var_0, var_1, var_2 )
{
    return _func_0DC( var_0 + _func_0DD( var_1 - var_0 ) * var_2 );
}

_id_3886( var_0, var_1, var_2 )
{
    return ( _id_0DD1( var_0[0], var_1[0], var_2 ), _id_0DD1( var_0[1], var_1[1], var_2 ), _id_0DD1( var_0[2], var_1[2], var_2 ) );
}

_id_4205( var_0 )
{
    if ( isdefined( self._id_5ED1 ) )
        var_1 = self._id_5ED1 - var_0 geteye();
    else
        var_1 = self.origin - var_0 geteye();

    var_2 = vectornormalize( ( var_1[0], var_1[1], 0 ) );
    var_3 = anglestoforward( var_0.angles );
    var_4 = vectornormalize( ( var_3[0], var_3[1], 0 ) );
    var_5 = vectordot( var_2, var_4 );
    var_5 = clamp( var_5, -1, 1 );
    var_6 = _func_0AA( var_5 );
    return var_6;
}

_id_55DC( var_0 )
{
    var_1 = var_0 < 45;
    return var_1;
}

_id_55E2( var_0 )
{
    var_1 = _id_4205( var_0 );
    var_2 = _id_55DC( var_1 );
    return var_2;
}
