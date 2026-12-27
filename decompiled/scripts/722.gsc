// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( !isdefined( level._id_3F02 ) )
        level._id_3F02 = [];

    level._id_3F02["setsaveddvar"] = ::_func_0C8;
    level._id_3F02["useanimtree"] = ::_meth_810F;
    level._id_3F02["setanim"] = ::_meth_8146;
    level._id_3F02["setanimknob"] = ::_meth_813E;
    level._id_3F02["setflaggedanimknob"] = ::_meth_814D;
    level._id_3F02["setflaggedanimknobrestart"] = ::_meth_8107;
    level._id_3F02["setanimlimited"] = ::_meth_8147;
    level._id_3F02["setanimtime"] = ::_meth_8111;
    level._id_3F02["getanimtime"] = ::_meth_814A;
    level._id_3F02["getanimlength"] = ::_func_065;
    level._id_3F02["clearanim"] = ::_meth_813D;
    level._id_3F02["kill"] = ::_meth_805A;
    level._id_3F02["magicgrenade"] = ::_meth_8040;
    _id_847E();
    _id_0321::_id_843E();
    level._id_47D3 = [];
    level._id_47D3["_autosave_stealthcheck"] = ::_id_47DB;
    level._id_47D3["_spawner_stealth_default"] = ::_id_47DB;
    level._id_47D3["_idle_call_idle_func"] = ::_id_47DB;
    common_scripts\utility::flag_init( "_cloaked_stealth_enabled" );

    if ( !isdefined( level._id_A570 ) )
        level._id_A570 = "default";

    _func_0EB( level._id_A570 );
    _func_0EC( "near_death" );
    level._id_3F02["damagefeedback"] = _id_02A7::_id_A102;
    _id_0321::_id_0F7B( getentarray( "trigger_multiple_softlanding", "classname" ) );

    if ( getdvar( "debug" ) == "" )
        setdvar( "debug", "0" );

    if ( getdvar( "fallback" ) == "" )
        setdvar( "fallback", "0" );

    if ( getdvar( "angles" ) == "" )
        setdvar( "angles", "0" );

    if ( getdvar( "noai" ) == "" )
        setdvar( "noai", "off" );

    if ( getdvar( "scr_RequiredMapAspectratio" ) == "" )
        setdvar( "scr_RequiredMapAspectratio", "1" );

    setdvar( "ac130_player_num", -1 );
    setdvar( "ui_remotemissile_playernum", 0 );
    setdvar( "ui_pmc_won", 0 );
    setdvar( "ui_actionSlot_1_forceActive", "off" );
    setdvar( "ui_actionSlot_2_forceActive", "off" );
    setdvar( "ui_actionSlot_3_forceActive", "off" );
    setdvar( "ui_actionSlot_4_forceActive", "off" );
    setdvar( "ui_dog_grenade", 0 );
    setdvar( "ui_securing", "" );
    setdvar( "ui_securing_progress", 0.0 );
    setdvar( "hud_showObjectives", 1 );
    setdvar( "hud_showIntel", 1 );
    _func_0C8( "1734", 1 );
    _func_0C8( "2373", 1 );
    _func_0C8( "1946", 1 );
    setdvar( "minimap_sp", 0 );
    setdvar( "minimap_full_sp", 0 );

    if ( !isdefined( anim._id_67D0 ) )
    {
        anim._id_67D0 = [];
        anim._id_67D5 = [];
        animscripts\notetracks::_id_7BF0();
    }

    common_scripts\utility::flag_init( "introscreen_complete" );
    _id_0321::_id_0966( "no_game", ::_id_9250 );
    _id_0948();
    level._id_0674 = 1;
    level._id_3C51 = 1;
    level._id_5CB8 = 0;
    thread _id_7C99();
    level._id_A63D = [];
    level._id_7F62 = [];
    level._id_7F5A = [];
    level._id_7F67 = [];
    level._id_30FF = [];
    level._id_0846 = [];

    if ( !isdefined( level._id_015D ) )
        level._id_015D = _func_117( getdvar( "1673" ) );

    _func_0C8( "2976", 1 );
    _func_0C8( "5539", 1 );
    _func_0C8( "1394", 2 );
    _func_0C8( "1173", 5 );
    _func_0C8( "726", 0.35 );
    _func_0C8( "2197", 0.35 );
    _func_0C8( "31", 0.15 );

    if ( getdvarint( "disable_health_packs", 0 ) == 0 && ( level._id_015D == "marigny" || level._id_015D == "cobra" || level._id_015D == "aachen" || level._id_015D == "aachen_b" || level._id_015D == "hurtgen" || level._id_015D == "hill" || level._id_015D == "normandy" || level._id_015D == "train" || level._id_015D == "paris" || level._id_015D == "remagen" || level._id_015D == "taken" || level._id_015D == "bulge" ) )
        setdvar( "disable_player_regen", 1 );
    else
        setdvarifuninitialized( "disable_player_regen", 0 );

    if ( getdvarint( "disable_player_regen", 0 ) == 1 )
    {
        precachestring( &"player_no_medkits_flash" );
        precachestring( &"player_full_health_medkit_attempt" );
        precachestring( &"update_health_perk" );
        _id_02E5::_id_3632();
    }

    _func_13F( "black" );
    _func_13F( "white" );
    _func_13F( "fullscreen_lit_bloodsplat_01" );
    level._id_0AB5 = 0;

    if ( !isdefined( level._id_3C77 ) )
        common_scripts\utility::_id_51D1();
    else
    {
        var_0 = getarraykeys( level._id_3C77 );
        common_scripts\utility::_id_0F8A( var_0, ::_id_215A );
    }

    _id_51F5();
    level.player._id_77A9 = 0;
    level.player._id_650F = 0;
    level.player._id_5B3E = gettime();
    level._id_4029 = 0;
    _func_13F( "moral_system_ammo" );
    _func_13F( "moral_system_grenade" );
    _func_13F( "hud_ability_icon_bouncingbetty" );
    _func_13F( "hud_ability_icon_m1a1" );
    _func_13F( "hud_ability_icon_mine" );
    _func_13F( "thermite_grenade_hud" );
    thread watch_for_actionslot_buttons();
    thread _id_02E9::main();
    common_scripts\utility::_id_0FB2( getentarray( "script_model_pickup_claymore", "classname" ), ::_id_232E );
    common_scripts\utility::_id_0FB2( getentarray( "ammo_cache", "targetname" ), ::_id_0D9B );
    common_scripts\utility::_id_0FB2( getentarray( "grenade_cache", "targetname" ), ::_id_4856 );

    if ( _func_135() )
        _func_0C8( "3078", "0.75" );
    else
        _func_0C8( "3078", "1" );

    level._id_78B1 = 0;
    common_scripts\utility::flag_init( "missionfailed" );
    common_scripts\utility::flag_init( "auto_adjust_initialized" );
    common_scripts\utility::flag_init( "_radiation_poisoning" );
    common_scripts\utility::flag_init( "gameskill_selected" );
    common_scripts\utility::flag_init( "battlechatter_on_thread_waiting" );
    common_scripts\utility::flag_init( "start_is_set" );
    thread _id_02BA::_id_07E1();
    thread _id_7251();
    level._id_2BB6 = 190;
    _func_0C8( "5502", level._id_2BB6 );

    if ( _id_0321::_id_5612() || isdefined( level._id_283F ) || level._id_015D == "mission_select" )
        _func_0C8( "2545", 0 );
    else
        _func_0C8( "2545", 1 );

    common_scripts\utility::_id_27A6( "mg42_drones" );
    common_scripts\utility::_id_27A6( "mg42_drones_target_trace" );
    level._id_3443 = [];

    foreach ( var_3, var_2 in level.struct )
    {
        if ( !isdefined( var_2.targetname ) )
            continue;

        if ( var_2.targetname == "delete_on_load" )
            level.struct[var_3] = undefined;
    }

    common_scripts\utility::_id_947B();
    common_scripts\utility::flag_init( "player_flashed" );
    level._id_2587 = ::_meth_8060;
    level._id_2FC3 = ::_meth_805F;
    level._id_14F6 = ::_func_01E;
    level._id_14F7 = ::_func_01D;
    level._id_5665 = ::_func_0C1;
    level._id_27D9 = _id_02C6::_id_27D8;
    level._id_4F76 = _id_02C6::setpoint;
    level._id_5FB7 = ::_meth_8134;
    level._id_3E87 = ::_meth_8135;
    level._id_5B0E = ::_meth_80A4;
    level._id_5B0C = ::_meth_80A5;
    level._id_9313 = _id_02E7::_id_7BB3;
    level._id_9312 = _id_02E7::_id_7BD1;
    level._id_13A6 = 1;
    level._id_45B4 = ::_func_0B5;
    level._id_45B1 = ::_func_0B6;
    level._id_0994 = ::_meth_8049;

    if ( !isdefined( level._id_0686 ) )
        level._id_0686 = [];

    _id_02A8::_id_2A51();
    _id_02A8::_id_2A46();

    foreach ( var_5 in level.players )
    {
        var_5.maxhealth = level.player.health;
        var_5._id_8AEF = 0;
        var_5._id_5525 = 0;
        var_5 thread _id_A957();
        var_5 thread _id_02A8::_id_72B0();
    }

    level thread _id_0320::init();
    level._id_5B32 = -5000;
    level._id_4CB5 = [];
    _id_02D3::_id_5244();
    animscripts\shg_asm\soldier\common\shared::_id_1069();
    thread _id_764B();
    thread animscripts\notetracks::_id_763E();
    thread animscripts\notetracks::_id_763D();
    animscripts\shg_asm\soldier\init::precache();

    for ( var_7 = 0; var_7 < level.players.size; var_7++ )
    {
        var_5 = level.players[var_7];
        var_5 thread _id_0321::_id_3D54();
        var_5 thread _id_0321::_id_8B0C();
        var_5 thread _id_0321::_id_6681();
    }

    precachemodel( "fx" );
    precachemodel( "tag_origin" );
    precachemodel( "tag_ik_scripted_left_target" );
    precachemodel( "tag_ik_scripted_right_target" );
    precachemodel( "tag_ik_left_target" );
    precachemodel( "tag_ik_right_target" );
    _func_13E( "default" );
    _func_13E( "flashbang" );
    _func_13E( "dog_bite" );
    _func_13E( "dog_bite_hit_shield" );
    _func_13E( "ear_ring_sp" );
    _func_142( "damage_heavy" );
    _func_142( "damage_light" );
    _func_142( "grenade_rumble" );
    _func_142( "artillery_rumble" );
    _func_142( "artillery_lrg_rumble" );
    _func_142( "slide_start" );
    _func_142( "slide_loop" );
    precachestring( &"GAME_GET_TO_COVER" );
    precachestring( &"GAME_LAST_STAND_GET_BACK_UP" );
    precachestring( &"SCRIPT_GRENADE_DEATH_LINE1" );
    precachestring( &"SCRIPT_GRENADE_DEATH_LINE2" );
    precachestring( &"SCRIPT_GRENADE_SUICIDE_LINE1" );
    precachestring( &"SCRIPT_GRENADE_SUICIDE_LINE2" );
    precachestring( &"SCRIPT_EXPLODING_VEHICLE_DEATH" );
    precachestring( &"SCRIPT_EXPLODING_DESTRUCTIBLE_DEATH" );
    precachestring( &"SCRIPT_EXPLODING_BARREL_DEATH" );
    _func_13F( "hud_grenadeicon" );
    _func_13F( "frag_grenade_ger_hud" );
    _func_13F( "hud_grenadepointer" );
    _func_13F( "hud_burningcaricon" );
    _func_13F( "death_juggernaut" );
    _func_13F( "hud_destructibledeathicon" );
    _func_13F( "hud_burningbarrelicon" );
    _func_13F( "waypoint_ammo" );
    precachestring( &"init_hud" );
    precachestring( &"close_hud" );
    precachestring( &"setup_chyron_text" );
    precachestring( &"setup_nameslocs_text" );
    precachestring( &"setup_objective_messaging" );
    precachestring( &"create_warning_elem" );
    precachestring( &"destroy_warning_elem" );
    _func_238( "nvg_laser" );
    animscripts\shared::_id_5327();
    level._id_27F6 = getdvar( "1459" ) != "";
    _id_8CB7();
    _id_02D7::main();
    common_scripts\_exploder::_id_8A1A();
    _id_0298::main();
    _id_02BA::_id_8724();
    _id_0293::init();
    thread common_scripts\_fx::_id_52BD();

    if ( level._id_27F6 )
    {

    }

    _id_02BD::init();
    _id_02BC::main();
    _id_2B9A();
    _id_02AB::init();
    _id_02D0::_id_5D0F();
    _id_02D1::_id_528C();
    _id_02DF::_id_8970();

    if ( isdefined( level._id_4A64 ) )
        thread [[ level._id_4A64 ]]();
    else
        thread _id_4A63();

    if ( getdvar( "5178" ) == "1" )
        thread _id_3F1C();

    if ( !isdefined( level._id_9D7B ) )
        common_scripts\utility::_id_5275();

    _id_0359::_id_125B();
    _id_0363::_id_8D5E();
    _id_0319::_id_5258();
    _func_0C8( "88", "0" );
    _id_02C5::init();
    _id_30D4();

    if ( getdvar( "3560" ) == "2" )
        level waittill( "eternity" );

    _id_0299::main();
    thread _id_02FB::init();

    if ( !isdefined( level._id_0EE5 ) )
        thread _id_5160();

    _id_0293::init();

    if ( isdefined( level._id_1364 ) )
        _id_0359::_id_8597( level._id_1364 );

    anim._id_A20B = 0;

    if ( !isdefined( level._id_6256 ) )
        level._id_6256 = 0;

    if ( !_id_0321::_id_5612() )
    {
        _id_02D3::_id_51FA();
        _func_0C8( "17", level._id_1EF4 );
    }

    thread _id_A8C5();
    _id_0286::init();
    thread _id_031A::_id_527B();
    _id_0334::_id_5285();
    thread _id_0323::_id_5282();
    _id_86DD();
    _id_0287::init();
    thread _id_0299::_id_1714();
    thread _id_02CB::main();
    thread _id_02B3::main();
    thread _id_02CA::main();
    thread _id_02A7::init();
    _id_02B8::main();
    thread _id_0AB1();
    thread _id_165A();
    thread _id_3DA2();
    common_scripts\utility::_id_0F8A( getentarray( "badplace", "targetname" ), ::_id_14F9 );
    common_scripts\utility::_id_0F8A( getentarray( "delete_on_load", "targetname" ), _id_0321::_id_2D36 );
    common_scripts\utility::_id_0FB2( _func_0B6( "traverse", "targetname" ), ::_id_9D0F );
    common_scripts\utility::_id_0FB2( getentarray( "piano_key", "targetname" ), ::_id_6FB1 );
    common_scripts\utility::_id_0FB2( getentarray( "piano_damage", "targetname" ), ::_id_6FB0 );
    common_scripts\utility::_id_0FB2( getentarray( "water", "targetname" ), ::_id_A96D );
    common_scripts\utility::_id_0FB2( getentarray( "kill_all_players", "targetname" ), ::_id_59F3 );

    if ( level._id_015D != "credits_s1" )
    {
        thread _id_02BA::_id_73FD();

        for ( var_7 = 0; var_7 < level.players.size; var_7++ )
        {
            var_5 = level.players[var_7];

            if ( !( getdvarint( "toss_me_health" ) == 1 ) )
                var_5 thread _id_02BA::_id_73FC();

            var_5 thread _id_73CE();
        }
    }

    thread _id_02E3::main();
    level.player thread maps\camera_proc_code::main();
    thread _id_601B();
    thread _id_02AA::_id_5210();
    common_scripts\utility::_id_0FB2( getentarray( "window_poster", "targetname" ), ::_id_AA2B );

    if ( !isdefined( level._id_9D88 ) )
    {
        level._id_9D88 = [];
        level._id_9D87 = [];
    }

    level._id_8FB8 = [];
    level._id_8FB8["allies"] = [];
    level._id_8FB8["axis"] = [];
    level._id_8FB8["team3"] = [];
    level._id_8FB8["neutral"] = [];
    thread _id_02FC::_id_3EC0();
    thread _id_02FC::_id_3EBF();
    _id_02FC::main();
    common_scripts\utility::_id_0FB2( getentarray( "background_block", "targetname" ), ::_id_14E7 );
    thread _id_5DE4();
    thread _id_0295::main();
    thread _id_A99C();

    foreach ( var_10, var_9 in level._id_6258._id_5CC3 )
    {
        if ( var_9.name == level._id_015D )
        {
            _func_0C8( "5701", var_10 );
            break;
        }
    }

    if ( level._id_015D == level._id_6258._id_5CC3[0].name && !level.player _meth_820E( "hasEverPlayed_SP" ) )
        _id_0321::_id_2CED( 0.1, ::_id_A0A9 );

    var_11 = level.player _meth_820D( "gameskill" );
    var_12 = level._id_2F09[int( var_11 )];
    _func_287( "start_difficulty", var_12 );
    _func_287( "final_difficulty", var_12 );
    level notify( "load_finished" );
    _id_7F6D();
    thread _id_02AD::_id_060D();

    if ( level._id_015D != "credits_s1" )
    {
        level.player thread _id_0321::_id_5E8C();
        thread animscripts\shg_asm\soldier\common\shared::_id_7269();
        thread _id_0319::_id_1B5A();
        thread _id_02DC::main();
        thread _id_028F::main();
        thread _id_02E8::main();
        thread _id_02AE::main();
        _id_0333::init();
        thread _id_02D5::main();
        thread _id_02DD::main();
        thread _id_02EC::main();
        thread _id_02A6::main();
        thread _id_0317::main();
        thread _id_02AC::main();
        thread _id_031D::_id_7431();
        thread _id_02BB::main();
        thread _id_02E5::main();
        common_scripts\utility::_id_0FB2( getentarray( "health_pack", "targetname" ), ::_id_4C10 );
        thread _id_02B5::main();
        thread _id_02BE::main();
        thread _id_02E6::main();
        thread _id_02C7::main();
        thread _id_02C4::_id_4D98();
        thread _id_029B::_id_1B5E();
    }
}

_id_A8C5()
{
    level.player endon( "death" );
    var_0 = getdvarint( "2104", 0 );

    for (;;)
    {
        var_1 = var_0;
        var_2 = level.player _meth_84A8();

        if ( var_2["valid"] && !( var_2["surface_flags"] & 4096 ) )
            var_0 = 1;
        else
            var_0 = 0;

        if ( var_1 != var_0 )
            _func_0C8( "2104", var_0 );

        waitframe();
    }
}

_id_A0A9()
{
    level.player _meth_820F( "hasEverPlayed_SP", 1 );
    _func_02B();
}

_id_7F6D()
{
    if ( isdefined( level._id_75CD ) )
    {
        foreach ( var_1 in level._id_75CD )
            [[ var_1 ]]();
    }
}

_id_847E()
{
    level._id_3536 = [];
    level._id_3536["dunkirk"] = 1;
    level._id_3536["normandy"] = 1;
    level._id_3536["cobra"] = 1;
    level._id_3536["marigny"] = 1;
    level._id_3536["train"] = 0;
    level._id_3536["paris"] = 0;
    level._id_3536["aachen"] = 0;
    level._id_3536["hurtgen"] = 0;
    level._id_3536["hill"] = 0;
    level._id_3536["bulge"] = 0;
    level._id_3536["remagen"] = 0;
    level._id_3536["labor_camp"] = 0;
}

_id_A99C()
{
    var_0 = getentarray();

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        if ( isdefined( var_0[var_1].classname ) && getsubstr( var_0[var_1].classname, 0, 7 ) == "weapon_" )
        {
            var_2 = var_0[var_1];
            var_3 = getsubstr( var_2.classname, 7 );

            if ( isdefined( var_2._id_8105 ) )
            {
                var_4 = _func_1A3( var_3 );
                var_5 = _func_1D6( var_3 );
                var_2 _meth_817E( var_4, var_5, var_4, 0 );
                var_6 = weaponaltweaponname( var_3 );

                if ( var_6 != "none" )
                {
                    var_7 = _func_1A3( var_6 );
                    var_8 = _func_1D6( var_6 );
                    var_2 _meth_817E( var_7, var_8, var_7, 1 );
                }
            }
            else
            {
                var_9 = 0;
                var_4 = undefined;
                var_10 = undefined;
                var_11 = 0;
                var_12 = undefined;
                var_13 = undefined;

                if ( isdefined( var_2._id_8104 ) )
                {
                    var_4 = var_2._id_8104;
                    var_9 = 1;
                }

                if ( isdefined( var_2._id_8106 ) )
                {
                    var_10 = var_2._id_8106;
                    var_9 = 1;
                }

                if ( isdefined( var_2._id_8102 ) )
                {
                    var_12 = var_2._id_8102;
                    var_11 = 1;
                }

                if ( isdefined( var_2._id_8103 ) )
                {
                    var_13 = var_2._id_8103;
                    var_11 = 1;
                }

                if ( var_9 )
                {
                    if ( !isdefined( var_4 ) )
                    {

                    }

                    if ( !isdefined( var_10 ) )
                    {

                    }

                    var_2 _meth_817E( var_4, var_10 );
                }

                if ( var_11 )
                {
                    if ( !isdefined( var_12 ) )
                    {

                    }

                    if ( !isdefined( var_13 ) )
                    {

                    }

                    var_2 _meth_817E( var_12, var_13, 0, 1 );
                }
            }
        }
    }
}

_id_3938( var_0 )
{
    level endon( "killexplodertridgers" + var_0._id_8186 );
    var_0 waittill( "trigger" );

    if ( isdefined( var_0._id_8136 ) && _func_0A3( 1 ) > var_0._id_8136 )
    {
        if ( !var_0 common_scripts\utility::script_delay() )
            wait 4;

        level thread _id_3938( var_0 );
        return;
    }

    if ( !var_0 common_scripts\utility::script_delay() && isdefined( var_0._id_8187 ) )
        wait( var_0._id_8187 );

    common_scripts\_exploder::exploder( var_0._id_8186 );
    level notify( "killexplodertridgers" + var_0._id_8186 );
}

_id_14F9( var_0 )
{
    if ( !isdefined( level._id_14FD ) )
        level._id_14FD = 0;

    level._id_14FD++;
    _func_01E( "badplace" + level._id_14FD, -1, var_0.origin, var_0.radius, 1024 );
}

_id_73CE()
{
    for (;;)
    {
        self waittill( "damage", var_0 );

        if ( isdefined( self._id_90CF ) )
            continue;

        self _meth_809F( "damage_heavy" );
    }
}

_id_5FE3()
{
    if ( isdefined( level._id_3536[level._id_015D] ) )
        return level._id_3536[level._id_015D];
    else
        return 0;
}

_id_9D0F()
{
    var_0 = _func_18E( self.target, "targetname" );
    self._id_9D08 = var_0.origin[2];
    self._id_9D09 = var_0.origin[2] - self.origin[2];
    var_0 delete();
}

_id_6FB0()
{
    var_0 = self _meth_808F();
    var_1[0] = "large";
    var_1[1] = "small";

    for (;;)
    {
        self waittill( "trigger" );
        thread common_scripts\utility::_id_71A9( "bullet_" + common_scripts\utility::random( var_1 ) + "_piano", var_0 );
    }
}

_id_6FB1()
{
    var_0 = self _meth_808F();
    var_1 = "piano_" + self._id_0165;
    self _meth_80CE( &"SCRIPT_PLATFORM_PIANO" );

    for (;;)
    {
        self waittill( "trigger" );
        thread common_scripts\utility::_id_71A9( var_1, var_0 );
    }
}

_id_A96D()
{
    var_0 = _func_18E( self.target, "targetname" );
    var_1 = var_0.origin[2];
    var_0 = undefined;
    level._id_2D89 = 8;
    level._id_2D88 = 33;
    level._id_2D8A = 50;
    var_2 = 0;

    for (;;)
    {
        waitframe();

        if ( !level.player._id_5525 && var_2 )
        {
            var_2 = 0;
            level.player _meth_8114( 1 );
            level.player _meth_8113( 1 );
            level.player _meth_8112( 1 );
            thread _id_A96E( level._id_2BB6 );
        }

        self waittill( "trigger" );
        level.player._id_5525 = 1;
        var_2 = 1;

        while ( level.player istouching( self ) )
        {
            level.player._id_5525 = 1;
            var_3 = level.player _meth_808F();
            var_4 = var_3[2] - var_1;

            if ( var_4 > 0 )
                break;

            var_5 = int( level._id_2BB6 - _func_0AE( var_4 * 5 ) );

            if ( var_5 < 50 )
                var_5 = 50;

            thread _id_A96E( var_5 );

            if ( _func_0AE( var_4 ) > level._id_2D88 )
                level.player _meth_8113( 0 );
            else
                level.player _meth_8113( 1 );

            if ( _func_0AE( var_4 ) > level._id_2D89 )
                level.player _meth_8114( 0 );
            else
                level.player _meth_8114( 1 );

            wait 0.5;
        }

        level.player._id_5525 = 0;
        waitframe();
    }
}

_id_A96E( var_0 )
{
    level notify( "ramping_water_movement_speed" );
    level endon( "ramping_water_movement_speed" );
    var_1 = 0.5;
    var_2 = int( var_1 * 20 );
    var_3 = getdvarint( "5502" );
    var_4 = 0;

    if ( var_0 < var_3 )
        var_4 = 1;

    var_5 = int( _func_0AE( var_3 - var_0 ) );
    var_6 = int( var_5 / var_2 );

    for ( var_7 = 0; var_7 < var_2; var_7++ )
    {
        var_3 = getdvarint( "5502" );

        if ( var_4 )
            _func_0C8( "5502", var_3 - var_6 );
        else
            _func_0C8( "5502", var_3 + var_6 );

        waitframe();
    }

    _func_0C8( "5502", var_0 );
}

_id_601B()
{
    var_0 = _func_0B7();
    thread _id_02FC::_id_5228( var_0 );
    thread _id_02D7::_id_1381( var_0 );
    thread _id_02D7::_id_8072( var_0 );
    thread _id_02A0::_id_5193( var_0 );
    thread _id_031A::_id_5277( var_0 );
    thread _id_02D7::_id_5278();
}

_id_5103( var_0 )
{
    var_1 = newhudelem();
    var_1.alignx = "left";
    var_1.aligny = "middle";
    var_1.x = 10;
    var_1.y = 400;
    var_1 settext( var_0 );
    var_1.alpha = 0;
    var_1.fontscale = 3;
    wait 1;
    var_1 fadeovertime( 1 );
    var_1.alpha = 1;
    wait 5;
    var_1 fadeovertime( 1 );
    var_1.alpha = 0;
    wait 1;
    var_1 destroy();
}

_id_4A63()
{
    level._id_9286 = spawnstruct();
    common_scripts\utility::_id_2793( "start", "" );

    if ( getdvar( "scr_generateClipModels" ) != "" && getdvar( "scr_generateClipModels" ) != "0" )
        return;

    if ( !isdefined( level._id_9210 ) )
        level._id_9210 = [];

    var_0 = _func_117( getdvar( "start" ) );
    var_1 = _id_434A();

    if ( isdefined( level._id_9267 ) )
        var_0 = level._id_9267;

    var_2 = 0;

    for ( var_3 = 0; var_3 < var_1.size; var_3++ )
    {
        if ( var_0 == var_1[var_3] )
        {
            var_2 = var_3;
            level._id_9267 = var_1[var_3];
            break;
        }
    }

    if ( isdefined( level._id_2BB9 ) && !isdefined( level._id_9267 ) )
    {
        foreach ( var_6, var_5 in var_1 )
        {
            if ( level._id_2BB9 == var_5 )
            {
                var_2 = var_6;
                level._id_9267 = var_5;
                break;
            }
        }
    }

    if ( !isdefined( level._id_9267 ) )
    {
        if ( isdefined( level._id_2BB8 ) )
            level._id_9267 = "default";
        else if ( _id_0321::_id_5CB3() )
            level._id_9267 = level._id_9210[0]["name"];
        else
            level._id_9267 = "default";
    }

    var_7 = getdvarint( "1324", 0 );

    if ( var_7 != 0 )
    {
        var_8 = getdvar( "780", "" );

        if ( var_8 == "" )
            _func_210( "" );
        else
        {
            var_9 = strtok( var_8, "," );
            _func_210( var_9 );
        }
    }
    else if ( level._id_9267 != "default" )
    {
        var_10 = level._id_918B[level._id_9267];

        if ( isdefined( var_10["transients_to_load"] ) )
        {
            var_11 = var_10["transients_to_load"];

            if ( var_11.size > 0 )
                _func_210( var_11 );
            else
                _func_210( "" );
        }
    }

    waittillframeend;
    common_scripts\utility::flag_set( "start_is_set" );
    thread _id_924A();

    if ( level._id_9267 == "default" )
    {
        if ( isdefined( level._id_2BB8 ) )
            level thread [[ level._id_2BB8 ]]();
    }
    else
    {
        var_10 = level._id_918B[level._id_9267];

        if ( isdefined( level.player ) )
        {
            level.player _meth_86A4( 1 );

            if ( isdefined( var_10["visionset"] ) )
                _id_0321::_id_A566( var_10["visionset"], 0 );

            if ( isdefined( var_10["lightset"] ) )
                level.player _meth_83C6( var_10["lightset"], 0 );

            if ( isdefined( var_10["clut"] ) )
                level.player _meth_849A( var_10["clut"], 0 );
        }

        thread [[ var_10["start_func"] ]]();
    }

    if ( _id_0321::_id_5564() )
    {
        var_12 = _id_4356( var_1 );
        setdvar( "start", var_12 );
    }

    waittillframeend;

    if ( var_7 != 0 )
        wait 0.1;

    var_13 = [];

    if ( !_id_0321::_id_5564() && level._id_9267 != "no_game" )
    {
        var_14 = gettime();

        for ( var_3 = 0; var_3 < level._id_9210.size; var_3++ )
        {
            var_10 = level._id_9210[var_3];

            if ( var_10["name"] == level._id_9267 )
                break;

            if ( !isdefined( var_10["catchup_function"] ) )
                continue;

            [[ var_10["catchup_function"] ]]();
        }
    }

    for ( var_3 = var_2; var_3 < level._id_9210.size; var_3++ )
    {
        var_10 = level._id_9210[var_3];

        if ( !isdefined( var_10["logic_func"] ) )
            continue;

        if ( _id_0CA0( var_10["logic_func"], var_13 ) )
            continue;

        level._id_9286 [[ var_10["logic_func"] ]]();
        var_13[var_13.size] = var_10["logic_func"];
    }
}

_id_0CA0( var_0, var_1 )
{
    foreach ( var_3 in var_1 )
    {
        if ( var_3 == var_0 )
            return 1;
    }

    return 0;
}

_id_4356( var_0 )
{
    var_1 = " ** No starts have been set up for this map with maps_utility::add_start().";

    if ( var_0.size )
    {
        var_1 = " ** ";

        for ( var_2 = var_0.size - 1; var_2 >= 0; var_2-- )
            var_1 = var_1 + var_0[var_2] + " ";
    }

    setdvar( "start", var_1 );
    return var_1;
}

_id_27BD( var_0, var_1 )
{
    var_2 = 1;
    var_3 = ( 0.9, 0.9, 0.9 );

    if ( var_1 != -1 )
    {
        var_4 = 5;

        if ( var_1 != var_4 )
            var_2 = 1 - _func_0AE( var_4 - var_1 ) / var_4;
        else
            var_3 = ( 1, 1, 0 );
    }

    if ( var_2 == 0 )
        var_2 = 0.05;

    var_5 = newhudelem();
    var_5.alignx = "left";
    var_5.aligny = "middle";
    var_5.x = 80;
    var_5.y = 80 + var_1 * 18;
    var_5 settext( var_0 );
    var_5.alpha = 0;
    var_5.foreground = 1;
    var_5.color = var_3;
    var_5.fontscale = 1.75;
    var_5 fadeovertime( 0.5 );
    var_5.alpha = var_2;
    return var_5;
}

_id_924A()
{

}

_id_9250()
{
    common_scripts\utility::_id_0F71( _func_0CB(), ::delete );
    common_scripts\utility::_id_0F71( _func_0CD(), ::delete );
    _id_0363::_id_8D74( "start_nogame" );
}

_id_434A()
{
    var_0 = [];

    for ( var_1 = 0; var_1 < level._id_9210.size; var_1++ )
        var_0[var_0.size] = level._id_9210[var_1]["name"];

    return var_0;
}

_id_3000()
{
    level._id_3001 = 1;

    if ( level._id_9210.size <= 0 )
        return;

    var_0 = _id_434A();
    var_0[var_0.size] = "default";
    var_0[var_0.size] = "cancel";
    var_1 = _id_9241();
    var_2 = _id_27BD( "Selected Start:", -1 );
    var_2.color = ( 1, 1, 1 );
    var_3 = [];

    for ( var_4 = 0; var_4 < var_0.size; var_4++ )
    {
        var_5 = var_0[var_4];
        var_6 = "[" + var_0[var_4] + "]";

        if ( var_5 != "cancel" && var_5 != "default" )
        {
            if ( isdefined( level._id_918B[var_5]["start_loc_string"] ) )
            {
                var_6 = var_6 + " -> ";
                var_6 = var_6 + level._id_918B[var_5]["start_loc_string"];
            }
        }

        var_3[var_3.size] = var_6;
    }

    var_7 = var_0.size - 1;
    var_8 = 0;
    var_9 = 0;

    for ( var_10 = 0; var_7 > 0; var_7-- )
    {
        if ( var_0[var_7] == level._id_9267 )
        {
            var_10 = 1;
            break;
        }
    }

    if ( !var_10 )
        var_7 = var_0.size - 1;

    _id_9242( var_1, var_3, var_7 );
    var_11 = var_7;

    for (;;)
    {
        if ( !level.player buttonpressed( "F10" ) )
            level._id_3001 = 0;

        if ( var_11 != var_7 )
        {
            _id_9242( var_1, var_3, var_7 );
            var_11 = var_7;
        }

        if ( !var_8 )
        {
            if ( level.player buttonpressed( "UPARROW" ) || level.player buttonpressed( "DPAD_UP" ) || level.player buttonpressed( "APAD_UP" ) )
            {
                var_8 = 1;
                var_7--;
            }
        }
        else if ( !level.player buttonpressed( "UPARROW" ) && !level.player buttonpressed( "DPAD_UP" ) && !level.player buttonpressed( "APAD_UP" ) )
            var_8 = 0;

        if ( !var_9 )
        {
            if ( level.player buttonpressed( "DOWNARROW" ) || level.player buttonpressed( "DPAD_DOWN" ) || level.player buttonpressed( "APAD_DOWN" ) )
            {
                var_9 = 1;
                var_7++;
            }
        }
        else if ( !level.player buttonpressed( "DOWNARROW" ) && !level.player buttonpressed( "DPAD_DOWN" ) && !level.player buttonpressed( "APAD_DOWN" ) )
            var_9 = 0;

        if ( var_7 < 0 )
            var_7 = var_0.size - 1;

        if ( var_7 >= var_0.size )
            var_7 = 0;

        if ( level.player buttonpressed( "BUTTON_B" ) )
        {
            _id_91E5( var_1, var_2 );
            break;
        }

        if ( level.player buttonpressed( "kp_enter" ) || level.player buttonpressed( "BUTTON_A" ) || level.player buttonpressed( "enter" ) )
        {
            if ( var_0[var_7] == "cancel" )
            {
                _id_91E5( var_1, var_2 );
                break;
            }

            setdvar( "start", var_0[var_7] );
        }

        waitframe();
    }
}

_id_9241()
{
    var_0 = [];

    for ( var_1 = 0; var_1 < 11; var_1++ )
    {
        var_2 = _id_27BD( "", var_1 );
        var_0[var_0.size] = var_2;
    }

    return var_0;
}

_id_9242( var_0, var_1, var_2 )
{
    for ( var_3 = 0; var_3 < var_0.size; var_3++ )
    {
        var_4 = var_3 + ( var_2 - 5 );

        if ( isdefined( var_1[var_4] ) )
            var_5 = var_1[var_4];
        else
            var_5 = "";

        var_0[var_3] settext( var_5 );
    }
}

_id_91E5( var_0, var_1 )
{
    var_1 destroy();

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
        var_0[var_2] destroy();
}

_id_14E7()
{
    self.origin = self.origin - self._id_8127;
}

_id_855B( var_0 )
{
    level._id_739C = var_0;
    precachemodel( level._id_739C );
}

_id_86DD()
{
    var_0 = "1.0 1.0 1.0";
    var_1 = "0.9 0.9 0.9";
    var_2 = "0.85 0.85 0.85";
    _func_0C8( "4499", var_0 );
}

_id_7C99()
{
    waitframe();
    level._id_3C51 = -1;
}

_id_5DE4()
{
    if ( isdefined( game["total characters"] ) )
        var_0 = game["total characters"];
    else
        return;

    var_1 = _func_0CB( "allies" );
    var_2 = var_1.size;
    var_3 = 0;
    var_4 = _func_0CF( "allies" );
    var_5 = var_4.size;
    var_6 = 0;

    for (;;)
    {
        if ( var_2 <= 0 && var_5 <= 0 || var_0 <= 0 )
            return;

        if ( var_2 > 0 )
        {
            if ( isdefined( var_1[var_3]._id_81B6 ) )
            {
                var_2--;
                var_3++;
                continue;
            }

            var_1[var_3] codescripts\character::new();
            var_1[var_3] thread codescripts\character::load( game["character" + ( var_0 - 1 )] );
            var_2--;
            var_3++;
            var_0--;
            continue;
        }

        if ( var_5 > 0 )
        {
            if ( isdefined( var_4[var_6]._id_81B6 ) )
            {
                var_5--;
                var_6++;
                continue;
            }

            var_7 = game["character" + ( var_0 - 1 )];
            _id_0321::precache( var_7["model"] );
            _id_0321::precache( var_7["model"] );
            var_4[var_6] thread _id_0321::_id_8FF2( game["character" + ( var_0 - 1 )] );
            var_5--;
            var_6++;
            var_0--;
            continue;
        }
    }
}

_id_215A( var_0 )
{
    if ( !common_scripts\utility::_id_57EF( var_0, "aa_" ) )
        return;

    [[ level._id_8F64 ]]( var_0 );
}

_id_764B()
{
    waittillframeend;

    if ( !isdefined( level._id_80CD ) )
        return;

    var_0 = getarraykeys( level._id_80CD );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        if ( _func_0C0( level._id_80CD[var_0[var_1]] ) )
        {
            for ( var_2 = 0; var_2 < level._id_80CD[var_0[var_1]].size; var_2++ )
                precachemodel( level._id_80CD[var_0[var_1]][var_2] );
        }
        else
            precachemodel( level._id_80CD[var_0[var_1]] );
    }
}

_id_7251()
{
    setdvar( "player_died_recently", "0" );
    thread _id_725A();
    level _id_0321::_id_098B( common_scripts\utility::_id_3C9F, "missionfailed" );
    level.player _id_0321::_id_098B( _id_0321::_id_A745, "death" );
    _id_0321::_id_30FE();
    var_0 = [];
    var_0[0] = 70;
    var_0[1] = 30;
    var_0[2] = 0;
    var_0[3] = 0;
    setdvar( "player_died_recently", var_0[level._id_3FD4] );
}

_id_725A()
{
    for (;;)
    {
        var_0 = getdvarint( "player_died_recently", 0 );

        if ( var_0 > 0 )
        {
            var_0 = var_0 - 5;
            setdvar( "player_died_recently", var_0 );
        }

        wait 5;
    }
}

_id_7B09()
{
    self notify( "new_recon_player" );
    self endon( "new_recon_player" );
    self waittill( "death", var_0, var_1, var_2 );

    if ( !isdefined( var_2 ) )
        var_2 = "script_kill";

    var_3 = 0;
    var_4 = "none";
    var_5 = ( 0, 0, 0 );

    if ( isdefined( var_0 ) )
    {
        var_4 = var_0.classname;
        var_5 = var_0.origin;
        var_6 = vectornormalize( var_5 - self.origin );
        var_7 = anglestoforward( self getplayerangles() );
        var_3 = vectordot( var_6, var_7 );
    }

    _func_0F6( self.origin, "script_player_death: playerid %s, enemy %s, enemyposition %v, enemydotproduct %f, cause %s, weapon %s", self._id_A01E, var_4, var_5, var_3, var_1, var_2 );

    if ( isdefined( var_0 ) )
        _func_0F6( var_0.origin, "script_player_killer: playerid %s, enemy %s, playerposition %v, enemydotproduct %f, cause %s, weapon %s", self._id_A01E, var_4, self.origin, var_3, var_1, var_2 );
}

_id_7B0A()
{
    self notify( "new_player_downed_recon" );
    self endon( "new_player_downed_recon" );
    self endon( "death" );

    for (;;)
    {
        self waittill( "player_downed" );
        var_0 = _func_0F2() * 0.05;
        var_1 = var_0;

        if ( isdefined( self._id_5B1F ) )
            var_0 = var_1 - self._id_5B1F;

        self._id_5B1F = var_1;
        _func_0F6( self.origin, "script_player_downed: playerid %s, leveltime %d, deltatime %d", self._id_A01E, var_1, var_0 );
    }
}

_id_51F5()
{
    level.players = getentarray( "player", "classname" );

    for ( var_0 = 0; var_0 < level.players.size; var_0++ )
        level.players[var_0]._id_A01E = "player" + var_0;

    level.player = level.players[0];

    if ( level.players.size > 1 )
        level._id_73AB = level.players[1];

    level notify( "level.players initialized" );

    foreach ( var_2 in level.players )
    {
        var_2 thread _id_7B09();

        if ( _id_0321::_id_5612() )
            var_2 thread _id_7B0A();
    }
}

_id_59F3()
{
    self waittill( "trigger", var_0 );
    var_0 _id_0321::_id_5A26();
}

_id_A957()
{
    self endon( "death" );
    var_0 = self getcurrentweapon();

    if ( _id_A998( var_0 ) )
        thread _id_35D6();
    else if ( _id_A999( var_0 ) )
        thread _id_4BC5();
    else if ( _id_7299() )
        thread _id_4D79();

    for (;;)
    {
        self waittill( "weapon_change", var_1 );

        if ( _id_A998( var_1 ) )
            thread _id_35D6();

        if ( _id_A999( var_1 ) )
            thread _id_4BC5();

        if ( _id_7299() )
            thread _id_4D79();

        var_2 = issubstr( var_1, "smg" ) || issubstr( var_1, "greasegun" );

        if ( var_2 && ( issubstr( var_1, "suppressor" ) || issubstr( var_1, "suppressed" ) ) )
        {
            if ( _id_0321::_id_5670( var_1 ) )
            {
                _func_032( "ui_suppressor_state", 1 );
                self.pers["altModeActive"] = 1;
            }
            else
            {
                _func_032( "ui_suppressor_state", 0 );
                self.pers["altModeActive"] = 0;
            }
        }
        else
            _func_032( "ui_suppressor_state", -1 );

        if ( var_1 == "none" )
        {
            _func_032( "ui_show_smg_ability_prompt", 0 );
            _func_032( "ui_show_rifle_grenade_ability_prompt", 0 );
            _func_032( "ui_show_shotgun_ability_prompt", 0 );
            continue;
        }

        var_3 = _func_061( var_1, 1 );
        self._id_4B45 = 0;
        self._id_4B2D = 0;
        self._id_4B47 = 0;
        self._id_4B20 = 0;

        if ( isdefined( var_3 ) )
        {
            foreach ( var_5 in var_3 )
            {
                if ( var_5 == "stock" )
                {
                    self._id_4B45 = 1;
                    continue;
                }

                if ( issubstr( var_5, "fmj" ) )
                {
                    self._id_4B2D = 1;
                    continue;
                }

                if ( issubstr( var_5, "suppressor" ) )
                {
                    self._id_4B47 = 1;
                    continue;
                }

                if ( issubstr( var_5, "akimbo" ) )
                {
                    self._id_4B20 = 1;
                    continue;
                }
            }
        }

        if ( self._id_4B47 && var_2 )
            _func_032( "ui_show_smg_ability_prompt", 1 );
        else
            _func_032( "ui_show_smg_ability_prompt", 0 );

        if ( issubstr( var_1, "rifle_grenade" ) )
        {
            var_7 = "";

            if ( !_id_0321::_id_5670( var_1 ) )
                var_7 = "alt+" + var_1;
            else
                var_7 = var_1;

            _func_032( "ui_show_rifle_grenade_ability_prompt", 1 );
            var_8 = issubstr( var_1, "alt+" );

            if ( var_8 )
                _func_032( "ui_rifle_grenade_state", 1 );
            else
                _func_032( "ui_rifle_grenade_state", 0 );
        }
        else
        {
            _func_032( "ui_show_rifle_grenade_ability_prompt", 0 );
            _func_032( "ui_rifle_grenade_state", -1 );
        }

        if ( issubstr( var_1, "dragon_breath" ) )
        {
            _func_032( "ui_show_shotgun_ability_prompt", 1 );
            var_8 = issubstr( var_1, "alt+" );

            if ( var_8 )
                _func_032( "ui_shotgun_ability_state", 1 );
            else
                _func_032( "ui_shotgun_ability_state", 0 );
        }
        else
        {
            _func_032( "ui_show_shotgun_ability_prompt", 0 );
            _func_032( "ui_shotgun_ability_state", -1 );
        }
    }
}

_id_35D7()
{
    common_scripts\utility::_id_A70A( "death", "weapon_change", "em1_heat_meter" );
    _func_032( "ui_em1", 0 );
    _func_032( "ui_em1_heat", 0 );
}

_id_35D6()
{
    self endon( "death" );
    self endon( "weapon_change" );
    self notify( "em1_heat_meter" );
    self endon( "em1_heat_meter" );
    thread _id_35D7();
    _func_032( "ui_em1", 1 );
    _func_032( "ui_em1_heat", 0 );

    for (;;)
    {
        var_0 = self getcurrentweapon();
        var_1 = self _meth_83BF( var_0 );
        _func_032( "ui_em1_heat", var_1 );
        waitframe();
    }
}

_id_A998( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( weaponclass( var_0 ) == "beam" && issubstr( var_0, "_em1" ) )
        return 1;

    return 0;
}

_id_4BC6()
{
    common_scripts\utility::_id_A70A( "death", "weapon_change", "hbra3_signature" );
    _func_032( "ui_hbra3", 0 );
}

_id_4BC5()
{
    self endon( "death" );
    self endon( "weapon_change" );
    self notify( "hbra3_signature" );
    self endon( "hbra3_signature" );
    thread _id_4BC6();
    _func_032( "ui_hbra3", 1 );
}

_id_A999( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( weaponclass( var_0 ) == "rifle" && issubstr( var_0, "_hbra3" ) )
        return 1;

    return 0;
}

_id_4D79()
{
    self endon( "death" );
    self endon( "himar_print_ammo_stop" );

    if ( isdefined( self._id_4D7A ) && self._id_4D7A )
        return;

    self._id_4D7A = 1;
    self notify( "himar_print_ammo" );
    self endon( "himar_print_ammo" );
    _func_032( "ui_himar", 1 );
    _func_032( "ui_himar_printing", 0 );
    var_0 = undefined;

    foreach ( var_2 in self getweaponlistprimaries() )
    {
        if ( issubstr( var_2, "himar" ) )
        {
            var_0 = var_2;
            break;
        }
    }

    if ( !isdefined( var_0 ) )
        return;

    for (;;)
    {
        var_4 = self _meth_8338( var_0 );
        _func_032( "ui_himar_printing", var_4 );

        if ( var_4 < 1.0 )
        {
            thread _id_4D7B( var_0 );
            common_scripts\utility::waittill_notify_or_timeout( "himar_ammo_full", 30 );
            self notify( "stop_himar_printing_ammo_full_check" );
            var_5 = self getweaponammostock( var_0 );
            var_6 = _func_1D6( var_0 );
            var_7 = var_5 + _func_1A3( var_0 );

            if ( var_7 > var_6 )
                var_7 = var_6;

            self setweaponammostock( var_0, var_7 );
        }
        else
            wait 1;
    }
}

_id_4D7B( var_0 )
{
    self endon( "stop_himar_printing_ammo_full_check" );

    while ( self _meth_8338( var_0 ) != 1 )
        wait 0.5;

    self notify( "himar_ammo_full" );
}

_id_A99A( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( weaponclass( var_0 ) == "rifle" && issubstr( var_0, "_himar" ) )
        return 1;

    return 0;
}

_id_7299()
{
    foreach ( var_1 in self getweaponlistprimaries() )
    {
        if ( issubstr( var_1, "iw5_himar_sp" ) && issubstr( var_1, "himarscope" ) )
            return 1;
    }

    self._id_4D7A = undefined;
    self notify( "himar_print_ammo_stop" );
    _func_032( "ui_himar", 0 );
    _func_032( "ui_himar_printing", 0 );
    return 0;
}

_id_232E()
{
    self endon( "deleted" );
    self _meth_80CD( "HINT_NOICON" );
    self _meth_80CE( &"WEAPON_CLAYMORE_PICKUP" );
    self makeusable();
    var_0 = _func_1D6( "claymore" ) + _func_1A3( "claymore" );

    if ( isdefined( self._id_8104 ) )
        var_0 = self._id_8104;

    while ( var_0 > 0 )
    {
        self waittill( "trigger", var_1 );
        var_1 playsound( "null" );
        var_2 = 0;

        if ( !var_1 _meth_8319( "claymore" ) )
            var_1 giveweapon( "claymore" );
        else
            var_2 = var_1 getammocount( "claymore" );

        if ( isdefined( var_0 ) && var_0 > 0 )
        {
            var_0 = var_2 + var_0;
            var_3 = _func_1D6( "claymore" );
            var_4 = _func_1A3( "claymore" );

            if ( var_0 >= var_4 )
            {
                var_0 = var_0 - var_4;
                var_1 setweaponammoclip( "claymore", var_4 );
            }

            if ( var_0 >= var_3 )
            {
                var_0 = var_0 - var_3;
                var_1 setweaponammostock( "claymore", var_3 );
            }
            else if ( var_0 > 0 )
            {
                var_1 setweaponammostock( "claymore", var_0 );
                var_0 = 0;
            }
        }
        else
            var_1 givemaxammo( "claymore" );

        var_5 = 4;

        if ( isdefined( var_1._id_7C64 ) && var_1._id_7C64 == 4 )
            var_5 = 2;

        var_1 setactionslot( var_5, "weapon", "claymore" );
        var_1 switchtoweapon( "claymore" );
    }

    if ( isdefined( self.target ) )
    {
        var_6 = getentarray( self.target, "targetname" );

        foreach ( var_8 in var_6 )
            var_8 delete();
    }

    self _meth_80B3();
    self delete();
}

_id_0D9B( var_0 )
{
    thread _id_7DA4( var_0, "AMMO", &"WEAPON_CACHE_USE_HINT", &"WEAPON_CACHE_USE_CONTROLLER_HINT" );
}

_id_4C10()
{
    thread _id_02E5::_id_3480( self );
}

_id_4856( var_0 )
{
    thread _id_7DA4( var_0, "GRENADES", &"WEAPON_GRENADE_CACHE_USE_HINT", &"WEAPON_CACHE_USE_CONTROLLER_HINT" );
}

_id_7DA4( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;
    var_5 = "moral_system_ammo";
    var_6 = ( 0, 0, 15 );

    if ( isdefined( self._id_0165 ) )
    {
        var_1 = "SPECIFIED_AMMO";

        if ( self._id_0165 == "bouncingbetty_sp" )
        {
            var_6 = ( 0, 0, 17 );
            var_5 = "hud_ability_icon_bouncingbetty";
            var_2 = &"WEAPON_CACHE_BOUNCINGBETTY_USE_HINT";
        }

        if ( self._id_0165 == "t43_mine_sp" )
        {
            var_6 = ( 0, 0, 18 );
            var_5 = "hud_ability_icon_mine";
            var_2 = &"WEAPON_CACHE_DISCMINE_GER_USE_HINT";
        }

        if ( self._id_0165 == "m1a1_mine_sp" )
        {
            var_6 = ( 0, 0, 15 );
            var_5 = "hud_ability_icon_m1a1";
            var_2 = &"WEAPON_CACHE_DISCMINE_USA_USE_HINT";
        }

        if ( self._id_0165 == "molotov_cocktail" )
        {
            var_6 = ( 0, 0, 15 );
            var_5 = "thermite_grenade_hud";
            var_2 = &"WEAPON_CACHE_MOLOTOV_COCKTAIL_USE_HINT";
        }
    }

    if ( var_1 == "GRENADES" )
    {
        var_6 = ( 0, 0, 15 );
        var_5 = "moral_system_grenade";
    }

    if ( isdefined( self._id_8260 ) && int( self._id_8260 ) > -1 )
    {
        self._id_0DA7 = int( self._id_8260 );
        var_7 = getentarray( self.target, "targetname" );

        if ( self._id_0DA7 < var_7.size )
            _id_0D9A( self._id_0165, var_7.size - self._id_0DA7, var_7 );
    }

    self endon( "remove_ammo_cache" );
    thread _id_02E9::_id_0956( self.origin + var_6, undefined, "use", undefined, undefined, 1, "ammo_cache_triggered", 0, "hide_trigger_notify", undefined, undefined, 0.75, undefined, undefined, 0.4, var_5, var_2, 0, [ self ], undefined, undefined, 1 );

    if ( var_1 == "GRENADES" )
        var_4 = getentarray( self.target, "targetname" );

    for (;;)
    {
        self waittill( "ammo_cache_triggered", var_8 );
        var_8._id_3633 = 0;
        var_9 = self._id_0165;
        var_10 = undefined;
        var_11 = var_8 _meth_85EB();
        var_12 = var_8 _meth_82CF();
        var_8 _meth_8326();
        var_8 _meth_82CD();

        if ( var_1 == "AMMO" )
        {
            _id_7DA5( var_8, 1 );
            var_13 = spawnstruct();
            var_14 = var_8 getweaponlistprimaries();

            foreach ( var_9 in var_14 )
            {
                if ( var_9 == "claymore" )
                    continue;

                if ( var_9 == "c4" )
                    continue;

                if ( weaponclass( var_9 ) == "gas" )
                    continue;

                var_13 = _id_031D::_id_2689( var_13, var_9 );
                var_8 givemaxammo( var_9 );
                var_16 = _func_1A3( var_9 );

                if ( isdefined( var_16 ) )
                {
                    if ( var_8 getweaponammoclip( var_9 ) < var_16 )
                        var_8 setweaponammoclip( var_9, var_16 );
                }
            }

            _id_031D::_id_83D3( var_13 );
        }
        else if ( var_1 == "GRENADES" )
        {
            _id_7DA5( var_8, 1 );
            var_13 = spawnstruct();
            var_18 = var_8 _meth_82D1();

            foreach ( var_20 in var_18 )
            {
                if ( issubstr( var_20, "grenade" ) )
                {
                    var_13 = _id_031D::_id_2689( var_13, var_20 );
                    var_16 = _func_1A3( var_20 );

                    if ( isdefined( var_16 ) )
                    {
                        var_21 = var_8 getweaponammoclip( var_20 );

                        if ( isdefined( var_21 ) && var_21 < var_16 )
                        {
                            var_22 = var_16 - var_21;

                            if ( issubstr( var_20, "frag" ) )
                                thread _id_0D9A( "frag", var_22, var_4 );
                            else if ( issubstr( var_20, "smoke" ) )
                                thread _id_0D9A( "smoke", var_22, var_4 );
                        }
                    }

                    var_8 givemaxammo( var_20 );
                }
            }

            _id_031D::_id_83D3( var_13 );
        }
        else if ( var_1 == "SPECIFIED_AMMO" )
        {
            var_9 = self._id_0165;
            var_24 = undefined;
            var_25 = undefined;
            var_10 = 0;

            if ( var_9 == "bouncingbetty_sp" )
            {
                if ( !var_8 _meth_8319( "bouncingbetty_sp" ) || var_8 _id_4722( var_9 ) == 0 && var_8 getweaponammostock( var_9 ) == 0 )
                    var_10 = 1;
            }
            else if ( var_9 == "t43_mine_sp" )
            {
                if ( !var_8 _meth_8319( "t43_mine_sp" ) || var_8 _id_4722( var_9 ) == 0 && var_8 getweaponammostock( var_9 ) == 0 )
                    var_10 = 1;
            }
            else if ( var_9 == "m1a1_mine_sp" )
            {
                if ( !var_8 _meth_8319( "m1a1_mine_sp" ) || var_8 _id_4722( var_9 ) == 0 && var_8 getweaponammostock( var_9 ) == 0 )
                    var_10 = 1;
            }
            else if ( var_9 == "molotov_cocktail" )
            {
                if ( !var_8 _meth_8319( "molotov_cocktail" ) || var_8 _id_4722( var_9 ) == 0 && var_8 getweaponammostock( var_9 ) == 0 )
                {
                    var_10 = 1;
                    var_26 = var_8 _meth_834A();
                    var_8 takeweapon( var_26 );
                    var_8 _meth_8349( "molotov_cocktail" );
                }
            }

            if ( var_10 )
                var_8 giveweapon( var_9 );

            if ( var_9 == "molotov_cocktail" )
                _id_7DA5( var_8, 1 );
            else
                _id_7DA5( var_8, 1, var_9 );

            if ( var_10 )
            {
                var_24 = 0;
                var_25 = 0;
            }
            else
            {
                var_24 = var_8 _id_4722( var_9 );
                var_25 = var_8 getweaponammostock( var_9 );
            }

            var_27 = _id_A9C0( var_9 ) - var_24;
            var_28 = _func_1D6( var_9 ) - var_25 - var_27;
            var_29 = var_27;
            var_30 = var_28;

            if ( isdefined( self._id_0DA7 ) || self._id_0DA7 > 0 )
            {
                var_29 = _func_0AF( self._id_0DA7, var_27 );
                self._id_0DA7 = self._id_0DA7 - var_29;

                if ( self._id_0DA7 < 0 )
                    self._id_0DA7 = 0;
            }

            if ( isdefined( self._id_0DA7 ) || self._id_0DA7 > 0 )
            {
                var_30 = _func_0AF( self._id_0DA7, var_28 );
                self._id_0DA7 = self._id_0DA7 - var_30;

                if ( self._id_0DA7 < 0 )
                    self._id_0DA7 = 0;
            }

            if ( var_29 > 0 )
                var_8 setweaponammoclip( var_9, int( var_29 ) + var_24 );

            if ( var_30 > 0 )
                var_8 setweaponammostock( var_9, int( var_30 ) + var_25 );

            if ( var_29 + var_30 > 0 )
                var_8 notify( "pickup_ammo", var_9 );

            var_7 = getentarray( self.target, "targetname" );
            _id_0D9A( var_9, var_29 + var_30, var_7 );
        }

        var_8._id_3633 = 1;
        _id_7DA3( var_8, var_10, var_9, var_11, var_12 );
    }
}

_id_7DA5( var_0, var_1, var_2 )
{
    if ( isdefined( var_0._id_322E ) )
        return 0;

    var_0._id_A24E = 1;
    self notify( "used_ammo_cache" );
    var_3 = getentarray( "ammo_cache", "targetname" );
    var_4 = getentarray( "grenade_cache", "targetname" );
    var_5 = common_scripts\utility::_id_0F73( var_3, var_4, 0 );

    foreach ( var_7 in var_5 )
        var_7 notify( "hide_trigger_notify", 1 );

    var_0 playsound( "player_refill_all_ammo" );

    if ( var_1 )
    {
        if ( isdefined( var_2 ) )
            var_0 switchtoweapon( var_2 );

        var_9 = var_0 _meth_8648();
        var_0 _meth_8322();
        wait 1;

        if ( var_9 )
            var_0 _meth_8323();
    }

    return 1;
}

_id_7DA3( var_0, var_1, var_2, var_3, var_4 )
{
    wait 1.4;

    if ( isdefined( var_1 ) && var_1 )
    {
        if ( var_2 == "m1a1_mine_sp" )
        {
            if ( var_0 _meth_8319( "bouncingbetty_sp" ) )
                var_0 takeweapon( "bouncingbetty_sp" );

            if ( var_0 _meth_8319( "t43_mine_sp" ) )
                var_0 takeweapon( "t43_mine_sp" );
        }
        else if ( var_2 == "t43_mine_sp" )
        {
            if ( var_0 _meth_8319( "m1a1_mine_sp" ) )
                var_0 takeweapon( "m1a1_mine_sp" );

            if ( var_0 _meth_8319( "bouncingbetty_sp" ) )
                var_0 takeweapon( "bouncingbetty_sp" );
        }
        else if ( var_2 == "bouncingbetty_sp" )
        {
            if ( var_0 _meth_8319( "m1a1_mine_sp" ) )
                var_0 takeweapon( "m1a1_mine_sp" );

            if ( var_0 _meth_8319( "t43_mine_sp" ) )
                var_0 takeweapon( "t43_mine_sp" );
        }
    }

    var_0._id_A24E = undefined;

    if ( var_3 )
        var_0 _meth_8327();

    if ( var_4 )
        var_0 _meth_82CE();

    var_5 = getentarray( "ammo_cache", "targetname" );
    var_6 = getentarray( "grenade_cache", "targetname" );
    var_7 = common_scripts\utility::_id_0F73( var_5, var_6, 0 );

    foreach ( var_9 in var_7 )
        var_9 notify( "hide_trigger_notify", 0 );

    if ( isdefined( self._id_0DA7 ) && self._id_0DA7 == 0 )
    {
        _id_02E9::_id_7CAD();
        self notify( "remove_ammo_cache" );
    }
}

_id_A9C0( var_0 )
{
    var_1 = _func_1A3( var_0 );

    if ( isdefined( var_1 ) )
        return var_1;
    else
        return 0;
}

_id_4722( var_0 )
{
    var_1 = self getweaponammoclip( var_0 );

    if ( isdefined( var_1 ) )
        return var_1;
    else
        return 0;
}

_id_0D9A( var_0, var_1, var_2 )
{
    var_3 = var_1;
    var_4 = [];

    foreach ( var_6 in var_2 )
    {
        if ( issubstr( var_6._id_0165, var_0 ) && !issubstr( var_6._id_0165, "hidden" ) )
            var_4 = common_scripts\utility::_id_0F6F( var_4, var_6 );
    }

    if ( isdefined( var_4 ) && var_4.size > 0 )
    {
        var_4 = common_scripts\utility::array_randomize( var_4 );

        if ( var_1 > var_4.size )
            var_3 = var_4.size;

        for ( var_8 = 0; var_8 < var_3; var_8++ )
        {
            var_4[var_8]._id_0165 = var_0 + "_hidden";
            var_4[var_8] _meth_805C();

            if ( !isdefined( self._id_8260 ) || int( self._id_8260 ) == -1 )
                var_4[var_8] thread _id_4857( var_0 );
        }
    }
}

_id_4857( var_0 )
{
    wait 10;

    while ( _func_07F( level.player geteye(), self.origin, 0, level.player ) )
        wait 1;

    self _meth_805B();
    self._id_0165 = var_0;
}

_id_0DA5()
{
    self endon( "remove_ammo_cache" );
    var_0 = spawn( "trigger_radius", self.origin, 0, 320, 72 );
    var_1 = newhudelem();
    var_1 setshader( "waypoint_ammo", 1, 1 );
    var_1.alpha = 0;
    var_1.color = ( 1, 1, 1 );
    var_1.x = self.origin[0];
    var_1.y = self.origin[1];
    var_1._id_01D9 = self.origin[2] + 8;
    var_1 _meth_80CB( 1, 1 );
    self._id_0DA2 = var_1;
    self._id_0DA6 = var_0;

    if ( isdefined( self._id_4FF7 ) && self._id_4FF7 )
    {
        _id_0DA3( var_1 );
        return;
    }

    waitframe();

    for (;;)
    {
        var_0 waittill( "trigger", var_2 );

        if ( !isplayer( var_2 ) )
            continue;

        while ( var_2 istouching( var_0 ) )
        {
            var_3 = 1;
            var_4 = var_2 getcurrentweapon();

            if ( var_4 == "none" )
                var_3 = 0;
            else if ( var_2 _meth_8338( var_4 ) > 0.9 )
                var_3 = 0;

            if ( _id_0321::_id_72E5( self.origin, 0.8, 1 ) && var_3 )
                _id_0DA3( var_1 );
            else
                _id_0DA4( var_1 );

            wait 0.25;
        }

        _id_0DA4( var_1 );
    }
}

_id_0DA3( var_0 )
{
    if ( var_0.alpha != 0 )
        return;

    var_0 fadeovertime( 0.2 );
    var_0.alpha = 0.3;
    wait 0.2;
}

_id_0DA4( var_0 )
{
    if ( var_0.alpha == 0 )
        return;

    var_0 fadeovertime( 0.2 );
    var_0.alpha = 0;
    wait 0.2;
}

_id_AA2B()
{
    var_0 = _func_1C8( self.target );

    if ( !isdefined( var_0 ) )
        return;

    if ( isdefined( self._id_0165 ) )
    {
        if ( self._id_0165 == "ondamage" || self._id_0165 == "ondamage_appear" )
        {
            if ( self._id_0165 == "ondamage_appear" )
                self _meth_805C();

            level waittillmatch( "glass_damaged", var_0 );

            if ( self._id_0165 == "ondamage_appear" )
            {
                self _meth_805B();
                level waittillmatch( "glass_destroyed", var_0 );
            }

            self delete();
        }
        else
        {
            level waittillmatch( "glass_destroyed", var_0 );
            self delete();
        }
    }
    else
    {
        level waittillmatch( "glass_destroyed", var_0 );
        self delete();
    }
}

_id_47DB( var_0, var_1, var_2, var_3, var_4 )
{

}

_id_A9A9()
{
    common_scripts\utility::_id_2793( "weaponlist", "0" );

    if ( !getdvarint( "weaponlist" ) )
        return;

    var_0 = getentarray();
    var_1 = [];

    foreach ( var_3 in var_0 )
    {
        if ( !isdefined( var_3.classname ) )
            continue;

        if ( !isdefined( var_3._id_003B ) )
            continue;

        if ( issubstr( var_3._id_003B, "weapon" ) )
            var_1[var_3.classname] = 1;
    }

    foreach ( var_7, var_6 in var_1 )
    {

    }

    var_8 = _func_0CD();
    var_9 = [];

    foreach ( var_11 in var_8 )
        var_9[var_11._id_003B] = 1;

    foreach ( var_14, var_6 in var_9 )
    {

    }
}

_id_8CB7()
{
    level._id_8CAB = spawnstruct();
    _id_8CB6();
    _func_00C( "_cheat_player_press_slowmo", "+melee" );
    _func_00C( "_cheat_player_press_slowmo", "+melee_breath" );
    _func_00C( "_cheat_player_press_slowmo", "+melee_zoom" );
}

_id_8CB6()
{
    level._id_8CAB._id_5C9C = 0.0;
    level._id_8CAB._id_5C9D = 0.25;
    level._id_8CAB._id_90EF = 0.4;
    level._id_8CAB._id_90EB = 1.0;
}

_id_0948()
{
    var_0 = getentarray( "script_origin_start_nogame", "classname" );

    if ( !var_0.size )
        return;

    foreach ( var_2 in var_0 )
    {
        if ( !isdefined( var_2._id_829C ) )
            continue;

        _id_0321::_id_0966( "no_game_" + var_2._id_829C, ::_id_9250 );
    }
}

_id_30D4()
{
    if ( !_id_0321::_id_55C4() )
        return;

    _func_0C8( "88", "1" );
    level._id_93D3 = 1;

    if ( isdefined( level._id_296F ) )
        level [[ level._id_296F ]]();

    _id_02D3::_id_51FA();
    _id_0359::_id_125B();
    _id_0363::_id_8D5E();
    _id_02BC::main();
    _id_30D5();
    common_scripts\utility::_id_0F71( getentarray( "truckjunk", "targetname" ), ::delete );
    common_scripts\utility::_id_0F71( getentarray( "truckjunk", "script_noteworthy" ), ::delete );
    level waittill( "eternity" );
}

_id_30D5()
{
    var_0 = getentarray( "script_origin_start_nogame", "classname" );

    if ( !var_0.size )
        return;

    var_0 = _func_1AC( var_0, level.player.origin );

    if ( level._id_9267 == "no_game" )
    {
        level.player _id_0321::_id_98A3( var_0[0] );
        return;
    }

    var_1 = getsubstr( level._id_9267, 8 );
    var_2 = 0;

    foreach ( var_4 in var_0 )
    {
        if ( !isdefined( var_4._id_829C ) )
            continue;

        if ( var_1 != var_4._id_829C )
            continue;

        if ( isdefined( var_4._id_82E2 ) )
            _id_0321::_id_A566( var_4._id_82E2, 0 );

        level.player _id_0321::_id_98A3( var_4 );
        var_2 = 1;
        break;
    }

    if ( !var_2 )
        level.player _id_0321::_id_98A3( var_0[0] );
}

_id_5160()
{
    level._id_0EE5 = [];
    level._id_0EDD = [];
    waittillframeend;
    waittillframeend;
    var_0 = getarraykeys( level._id_80CE );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        _id_522A( var_0[var_1] );

    var_0 = getarraykeys( level._id_80C7 );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        _id_5161( var_0[var_1] );
}

_id_5161( var_0 )
{
    var_1 = getarraykeys( level._id_80C7[var_0] );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        var_3 = var_1[var_2];
        var_4 = level._id_80C7[var_0][var_3];
        level._id_0EDD[var_0][var_3]["#" + var_3]["soundalias"] = var_4;
        level._id_0EDD[var_0][var_3]["#" + var_3]["created_by_animSound"] = 1;
    }
}

_id_522A( var_0 )
{
    foreach ( var_10, var_2 in level._id_80CE[var_0] )
    {
        foreach ( var_9, var_4 in var_2 )
        {
            foreach ( var_6 in var_4 )
            {
                var_7 = var_6["sound"];

                if ( !isdefined( var_7 ) )
                    continue;

                level._id_0EDD[var_0][var_10][var_9]["soundalias"] = var_7;

                if ( isdefined( var_6["created_by_animSound"] ) )
                    level._id_0EDD[var_0][var_10][var_9]["created_by_animSound"] = 1;
            }
        }
    }
}

_id_8687( var_0, var_1 )
{
    if ( !isdefined( anim._id_6C1A ) )
        anim._id_6C1A = [];

    anim._id_6C1A[var_0] = 1;
    level._effect["step_" + var_0] = var_1;
}

_id_8688( var_0, var_1 )
{
    if ( !isdefined( anim._id_6C1C ) )
        anim._id_6C1C = [];

    anim._id_6C1C[var_0] = 1;
    level._effect["step_small_" + var_0] = var_1;
}

_id_A063( var_0 )
{
    if ( isdefined( anim._id_6C1A ) )
        anim._id_6C1A[var_0] = undefined;

    level._effect["step_" + var_0] = undefined;
}

_id_A064( var_0 )
{
    if ( isdefined( anim._id_6C1C ) )
        anim._id_6C1C[var_0] = undefined;

    level._effect["step_small_" + var_0] = undefined;
}

_id_86D6( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_2 ) )
        var_2 = "all";

    if ( !isdefined( level._id_0686 ) )
        level._id_0686 = [];

    level._id_0686[var_0][var_2] = spawnstruct();
    level._id_0686[var_0][var_2]._id_95A6 = var_1;
    level._id_0686[var_0][var_2].fx = var_3;
    anim._id_67D0[var_0] = animscripts\notetracks::_id_297E;
    _id_86D7( var_0, var_2, var_4, var_5 );
}

_id_86D7( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_1 ) )
        var_1 = "all";

    if ( !isdefined( level._id_0686 ) )
        level._id_0686 = [];

    if ( isdefined( level._id_0686[var_0][var_1] ) )
        var_4 = level._id_0686[var_0][var_1];
    else
    {
        var_4 = spawnstruct();
        level._id_0686[var_0][var_1] = var_4;
    }

    anim._id_67D0[var_0] = animscripts\notetracks::_id_297E;

    if ( isdefined( var_2 ) )
        var_4._id_8F3A = var_2;

    if ( isdefined( var_3 ) )
        var_4._id_8F3C = var_3;
}

_id_2B9A()
{
    _id_8687( "default", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "asphalt", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "brick", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "carpet", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "cloth", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "concrete", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "cushion", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "dirt", loadfx( "vfx/treadfx/footstep_dust" ) );
    _id_8687( "foliage", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "grass", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "gravel", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "mud", loadfx( "vfx/treadfx/footstep_mud" ) );
    _id_8687( "rock", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "sand", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "wood", loadfx( "vfx/unique/no_fx" ) );
    _id_8687( "water_waist", loadfx( "vfx/treadfx/footstep_water" ) );
    _id_8687( "water_ankle", loadfx( "vfx/treadfx/footstep_water" ) );
    _id_8687( "water_knee", loadfx( "vfx/treadfx/footstep_water" ) );
    _id_8687( "snow", loadfx( "vfx/treadfx/footstep_snow" ) );
    _id_8687( "snow_hard", loadfx( "vfx/treadfx/footstep_snow" ) );
    _id_8687( "ice", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "default", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "asphalt", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "brick", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "carpet", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "cloth", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "concrete", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "cushion", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "dirt", loadfx( "vfx/treadfx/footstep_dust" ) );
    _id_8688( "foliage", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "grass", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "gravel", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "mud", loadfx( "vfx/treadfx/footstep_mud" ) );
    _id_8688( "rock", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "sand", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "wood", loadfx( "vfx/unique/no_fx" ) );
    _id_8688( "water_waist", loadfx( "vfx/treadfx/footstep_water" ) );
    _id_8688( "water_ankle", loadfx( "vfx/treadfx/footstep_water" ) );
    _id_8688( "water_knee", loadfx( "vfx/treadfx/footstep_water" ) );
    _id_8688( "snow", loadfx( "vfx/treadfx/footstep_snow" ) );
    _id_8688( "snow_hard", loadfx( "vfx/treadfx/footstep_snow" ) );
    _id_8688( "ice", loadfx( "vfx/unique/no_fx" ) );
    var_0 = "bodyfall small";
    var_1 = "J_SpineLower";
    var_2 = "bodyfall_";
    var_3 = "_small";
    _id_86D6( var_0, var_1, "dirt", loadfx( "vfx/treadfx/bodyfall_default_runner" ), var_2, var_3 );
    _id_86D6( var_0, var_1, "concrete", loadfx( "vfx/treadfx/bodyfall_default_runner" ), var_2, var_3 );
    _id_86D6( var_0, var_1, "asphalt", loadfx( "vfx/treadfx/bodyfall_default_runner" ), var_2, var_3 );
    _id_86D6( var_0, var_1, "rock", loadfx( "vfx/treadfx/bodyfall_default_runner" ), var_2, var_3 );
    var_4 = [ "brick", "carpet", "foliage", "grass", "gravel", "ice", "metal", "painted metal", "mud", "plaster", "sand", "snow", "slush", "water", "wood", "ceramic" ];

    foreach ( var_6 in var_4 )
        _id_86D7( var_0, var_6, var_2, var_3 );

    var_0 = "bodyfall small";
    var_1 = "J_SpineLower";
    var_2 = "bodyfall_";
    var_3 = "_large";
    _id_86D6( var_0, var_1, "dirt", loadfx( "vfx/treadfx/bodyfall_default_runner" ), var_2, var_3 );
    _id_86D6( var_0, var_1, "concrete", loadfx( "vfx/treadfx/bodyfall_default_runner" ), var_2, var_3 );
    _id_86D6( var_0, var_1, "asphalt", loadfx( "vfx/treadfx/bodyfall_default_runner" ), var_2, var_3 );
    _id_86D6( var_0, var_1, "rock", loadfx( "vfx/treadfx/bodyfall_default_runner" ), var_2, var_3 );

    foreach ( var_6 in var_4 )
        _id_86D7( var_0, var_6, var_2, var_3 );
}

_id_3F1C()
{
    wait 3;

    if ( level._id_9210.size <= 0 )
        return;

    var_0 = _id_434A();

    if ( !isdefined( var_0 ) || !isdefined( level._id_9267 ) )
        return;

    var_1 = 0;

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        if ( var_0[var_1] == level._id_9267 )
        {
            var_1++;
            break;
        }
    }

    if ( var_1 >= var_0.size )
        return;

    setdvar( "start", var_0[var_1] );
}

_id_0AB1()
{
    level notify( "ai_lod_control_watcher" );
    level endon( "ai_lod_control_watcher" );
    setdvarifuninitialized( "ai_lod_enable", 1 );
    setdvarifuninitialized( "ai_lod_default", "high" );
    waitframe();
    var_0 = 0.5;
    var_1 = int( var_0 * 20 );

    for (;;)
    {
        wait( var_0 );
        var_2 = _func_0CB( "axis" );
        var_3 = _func_0CB( "allies" );

        if ( !getdvarint( "ai_lod_enable", 1 ) )
        {
            var_4 = getdvar( "ai_lod_default", "high" );

            foreach ( var_6 in var_2 )
            {
                if ( var_4 == "low" )
                {
                    var_6 animscripts\shg_asm\soldier\common\shared::_id_851B( var_1 );
                    continue;
                }

                var_6 animscripts\shg_asm\soldier\common\shared::_id_84D2( var_1 );
            }

            foreach ( var_6 in var_3 )
            {
                if ( var_4 == "low" )
                {
                    var_6 animscripts\shg_asm\soldier\common\shared::_id_851B( var_1 );
                    continue;
                }

                var_6 animscripts\shg_asm\soldier\common\shared::_id_84D2( var_1 );
            }

            continue;
        }

        var_10 = 18;
        var_11 = 12;
        var_2 = _func_1AC( var_2, level.player.origin, undefined, 1 );
        var_3 = _func_1AC( var_3, level.player.origin, undefined, 1 );
        var_12 = 0;

        foreach ( var_6 in var_2 )
        {
            if ( !var_6 _meth_8196() && isalive( var_6 ) && var_12 < var_11 )
            {
                var_12++;
                var_6 animscripts\shg_asm\soldier\common\shared::_id_84D2( var_1 );
                continue;
            }

            var_6 animscripts\shg_asm\soldier\common\shared::_id_851B( var_1 );
        }

        var_15 = max( var_10 - var_11, var_10 - var_12 );
        var_16 = 0;

        foreach ( var_6 in var_3 )
        {
            if ( !var_6 _meth_8196() && isalive( var_6 ) && var_16 < var_15 )
            {
                var_16++;
                var_6 animscripts\shg_asm\soldier\common\shared::_id_84D2( var_1 );
                continue;
            }

            var_6 animscripts\shg_asm\soldier\common\shared::_id_851B( var_1 );
        }
    }
}

_id_165A()
{
    var_0 = level.player;
    var_1 = var_0 _meth_8679();
    var_2 = 65;
    var_3 = spawnstruct();
    var_3.intensity = 0.2;
    var_3._id_0093 = 1.2;
    var_3._id_015A = 1;
    var_3._id_015B = 1;
    var_3._id_018B = 0;
    var_3._id_00EC = 0.4;
    var_4 = 0;
    var_5 = 0;
    var_6 = 1;

    for (;;)
    {
        var_7 = var_0 _meth_8317();

        if ( !issubstr( var_7, "bayonet" ) )
        {
            _func_032( "ui_show_division_rifle_ability_prompt", 0 );
            var_0 notify( "end_sprint_watch" );
            var_0 waittill( "weapon_change" );
            var_6 = 1;
            continue;
        }

        if ( var_6 )
        {
            var_0 thread _id_A944();
            var_6 = 0;
        }

        var_4 = var_0 _meth_83DE();

        if ( var_4 && !var_5 )
        {
            var_0 _meth_8035( 68, 1 );
            var_0 _meth_866F( 2, 0, 1 );
            var_0 _meth_806B( var_3.intensity, var_3._id_0093, var_3._id_015A, var_3._id_015B, var_3._id_018B, var_3._id_00EC );
            _func_032( "ui_show_division_rifle_ability_prompt", 0 );
            _id_0363::_id_8D74( "snd_dan_bayo_charge_start" );
        }
        else if ( var_5 && !var_4 )
        {
            _id_0363::_id_8D74( "snd_dan_bayo_charge_end" );

            if ( var_0 _meth_8345() > 0 )
                var_0 _meth_8035( var_2, 0.05 );
            else
                var_0 _meth_8035( var_2, 0.2 );

            var_0 _meth_8670();
            var_0 _meth_806B( var_1.intensity, var_1._id_0093, var_1._id_015A, var_1._id_015B, var_1._id_018B, var_1._id_00EC );

            if ( var_0 _meth_83DD() )
                _func_032( "ui_show_division_rifle_ability_prompt", 1 );
        }

        waitframe();
        var_5 = var_4;
    }
}

_id_A944()
{
    self notify( "watch_sprint" );
    self endon( "watch_sprint" );
    self endon( "end_sprint_watch" );

    for (;;)
    {
        self waittill( "sprint_begin" );
        var_0 = gettime();
        _func_032( "ui_show_division_rifle_ability_prompt", 1 );
        self waittill( "sprint_end" );
        _func_032( "ui_show_division_rifle_ability_prompt", 0 );
    }
}

_id_3DA2()
{
    for (;;)
    {
        if ( level.player _meth_8667() )
        {
            var_0 = gettime();

            while ( level.player _meth_8667() )
                waitframe();

            var_1 = ( gettime() - var_0 ) / getdvarfloat( "1439", 0.25 );
            var_2 = var_1 / 1000.0;
            var_3 = level.player _meth_820E( "ach_slowAndSteady" );

            if ( var_3 < 180 )
            {
                level.player _meth_820F( "ach_slowAndSteady", var_3 + var_2 );

                if ( var_3 + var_2 >= 180 )
                    _id_0321::_id_476F( "FOCUS" );
            }
        }

        waitframe();
    }
}

_id_A775()
{
    level.player endon( "weapon_fired" );
    level.player endon( "reload" );
    level.player endon( "x_pressed" );
    level.player endon( "offhand_end" );
    level.player endon( "weaponchange" );
    level.player endon( "dpad_up" );
    level.player endon( "dpad_down" );
    level.player endon( "dpad_left" );
    level.player endon( "dpad_right" );
    level.player waittill( "weapon_switch_started" );
}

_id_8BE7()
{
    level.player notify( "show_weaponhud_stop" );
    level.player endon( "show_weaponhud_stop" );
    _func_0C8( "2192", 0 );
    level.player _id_02FA::_id_8BE6();
    wait 3;
    _func_0C8( "2192", 1 );
    level.player _id_02FA::_id_4CFE();
}

watch_for_actionslot_buttons()
{
    level.player endon( "death" );
    level.player.actionslot1_pressed_time = 0;
    level.player.actionslot2_pressed_time = 0;
    level.player.actionslot3_pressed_time = 0;
    level.player.actionslot4_pressed_time = 0;
    level.player _meth_82E1( "qte_actionslot1", "+actionslot 1" );
    level.player _meth_82E1( "qte_actionslot2", "+actionslot 2" );
    level.player _meth_82E1( "qte_actionslot3", "+actionslot 3" );
    level.player _meth_82E1( "qte_actionslot4", "+actionslot 4" );
    childthread watch_for_actionslot();
}

watch_for_actionslot()
{
    for (;;)
    {
        var_0 = level.player common_scripts\utility::_id_A715( "qte_actionslot1", "qte_actionslot2", "qte_actionslot3", "qte_actionslot4" );

        if ( var_0 == "qte_actionslot1" )
        {
            level.player.actionslot1_pressed_time = gettime();
            continue;
        }

        if ( var_0 == "qte_actionslot2" )
        {
            level.player.actionslot2_pressed_time = gettime();
            continue;
        }

        if ( var_0 == "qte_actionslot3" )
        {
            level.player.actionslot3_pressed_time = gettime();
            continue;
        }

        if ( var_0 == "qte_actionslot4" )
            level.player.actionslot4_pressed_time = gettime();
    }
}

_id_4A9F()
{
    level.player endon( "death" );
    level.player _meth_82E1( "dpad_down", "+actionslot 2" );
    level.player _meth_82E1( "dpad_left", "+actionslot 3" );
    level.player _meth_82E1( "dpad_right", "+actionslot 4" );
    level.player _meth_82E1( "dpad_up", "+actionslot 1" );
    level.player _meth_82E1( "x_pressed", "+usereload" );
    level.player _meth_82E1( "x_pressed", "+reload" );

    for (;;)
    {
        thread _id_8BE7();
        waitframe();
        _id_A775();
    }
}
