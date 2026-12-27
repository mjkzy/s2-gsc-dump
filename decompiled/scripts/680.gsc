// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_2A51()
{
    if ( getdvarint( "2357", 1 ) == 0 )
        return;

    level._id_2A3D = spawnstruct();
    level._id_2A3D._id_4C24 = 0.25;
    level._id_2A3D._id_6040 = 6;
    level._id_2A3D._id_A2AE = 17;
    level._id_2A3D._id_204C = 2;
    level._id_2A3D._id_830B = 2;
    level._id_2A3D._id_7DBA = 500;
    level._id_2A3D._id_4DC6 = [];
    level._id_2A3D._id_4DC7 = 15;
    level._id_2A3D._id_4DC8 = 0;
    level._id_2A3D._id_7DBB = 0.25;
    level._id_2A3D._id_7DBC = 0.25;
    level._id_2A3D._id_9DB4 = "trig";
    level._id_2A3D._id_4C39 = 96.0;
    level._id_2A3D._id_A253 = 0;
    level._id_2A3D._id_7C12 = [];
    anim._id_688E = 6;
    anim._id_688A = 6;
    _id_51AE();
    _id_51AC();
    _id_51AD();
    _id_51AF();
    _id_51AA();
    _id_51AB();
    _id_51A9();
    setdvarifuninitialized( "dds_debug_table_active", 1 );
    setdvarifuninitialized( "dds_drawDebugTable", 0 );
    setdvarifuninitialized( "dds_logErrorsAndRequests", 0 );
    setdvarifuninitialized( "dds_drawDebugInfo", 0 );
    setdvarifuninitialized( "dds_drawDebugVerbose", 0 );
    setdvarifuninitialized( "dds_drawDebugFlank", 0 );
    setdvarifuninitialized( "debug_playfacethread", 0 );
    setdvar( "dds_battlechater_disable", 0 );

    if ( !isdefined( anim.bcs_locations ) )
        common_scripts\_bcs_location_trigs::_id_1671();

    level.player thread _id_A936();
    _id_6CBB();
}

_id_51AE( var_0, var_1 )
{
    level._id_2A3D._id_20D6 = 0;
    level._id_2A3D._id_269F = [];
    _id_091A( "british", "UK", 2 );
    _id_091A( "american", "US", 6 );
    _id_091A( "seal", "NS", 4 );
    _id_091A( "taskforce", "TF", 1 );
    _id_091A( "secretservice", "SS", 4 );
    _id_091A( "delta", "DF", 3 );
    _id_091A( "french", "FR", 3 );
    _id_091A( "czech", "CZ", 3 );
    _id_091A( "pmc", "PC", 3 );
    _id_091A( "russian", "RU", 3 );
    _id_091A( "arab", "AB", 3 );
    _id_091A( "portugese", "PG", 3 );
    _id_091A( "shadowcompany", "SC", 4 );
    _id_091A( "african", "AF", 3 );
    _id_091A( "seal", "GS", 1 );
    _id_091A( "shadowcompany", "SP", 1 );
    _id_091A( "xslice", "XS", 3 );
    _id_091A( "atlas", "AT", 3 );
    _id_091A( "kva", "KV", 3 );
    _id_091A( "sentinel", "SE", 3 );
    _id_091A( "squad", "SQ", 3 );
    _id_091A( "northkorea", "NK", 3 );
    _id_091A( "german", "DE", 6 );
}

_id_091A( var_0, var_1, var_2 )
{
    level._id_2A3D._id_269F[var_0] = spawnstruct();
    level._id_2A3D._id_269F[var_0].label = var_1;
    level._id_2A3D._id_269F[var_0]._id_005C = 0;
    level._id_2A3D._id_269F[var_0]._id_606C = var_2;

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        var_4 = var_1 + var_3;
        level._id_2A3D._id_20D7[var_4] = 0;
    }
}

_id_51AC()
{
    level._id_2A3D._id_204D = [];
    _id_0918( "oclock", 5 );
}

_id_0918( var_0, var_1 )
{
    level._id_2A3D._id_204D[var_0] = spawnstruct();
    level._id_2A3D._id_204D[var_0]._id_9A02 = var_1;
    level._id_2A3D._id_204D[var_0]._id_9A01 = 0;
    level._id_2A3D._id_204D[var_0]._id_2049 = [];
    level._id_2A3D._id_204D[var_0]._id_5B65 = var_1;
    level._id_2A3D._id_204D[var_0]._id_5B5C = gettime();
    level._id_2A3D._id_204D[var_0]._id_14E9 = 0;
}

_id_51AD()
{
    level._id_2A3D._id_204E = [];
    _id_0919( "oclock", 5 );
}

_id_0919( var_0, var_1 )
{
    level._id_2A3D._id_204E[var_0] = spawnstruct();
    level._id_2A3D._id_204E[var_0]._id_9A02 = var_1;
    level._id_2A3D._id_204E[var_0]._id_9A01 = 0;
    level._id_2A3D._id_204E[var_0]._id_2049 = [];
    level._id_2A3D._id_204E[var_0]._id_5B65 = var_1;
    level._id_2A3D._id_204E[var_0]._id_5B5C = gettime();
    level._id_2A3D._id_204E[var_0]._id_14E9 = 0;
}

_id_51AF()
{
    common_scripts\utility::flag_init( "dds_running_allies" );
    level thread _id_2A61( "allies" );
    common_scripts\utility::flag_init( "dds_running_axis" );
    level thread _id_2A61( "axis" );
}

_id_51AA()
{
    if ( !isdefined( level._id_2A3D._id_2049 ) )
        level._id_2A3D._id_2049 = [];

    _id_0916( "heydanielsigotanaidkit", "heydanielsigotanaidkit", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 1, 5, 0, "", undefined, undefined );
    _id_0916( "firstaidkitoverhere", "firstaidkitoverhere", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 1, 5, 0, "", undefined, undefined );
    _id_0916( "gotanaidkitforya", "gotanaidkitforya", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 1, 5, 0, "", undefined, undefined );
    _id_0916( "firstaidkitreadytogo", "firstaidkitreadytogo", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 1, 5, 0, "", undefined, undefined );
    _id_0916( "gotyouraidkitbuddy", "gotyouraidkitbuddy", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 1, 5, 0, "", undefined, undefined );
    _id_0916( "goteyesontheenemy", "goteyesontheenemy", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 1, 5, 0, "", undefined, undefined );
    _id_0916( "krautsinbound", "krautsinbound", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 1, 5, 0, "", undefined, undefined );
    _id_0916( "enemyadvancing", "enemyadvancing", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 1, 5, 0, "", undefined, undefined );
    _id_0916( "germansspotted", "germansspotted", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 1, 5, 0, "", undefined, undefined );
    _id_0916( "fritzisonthemove", "fritzisonthemove", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 1, 5, 0, "", undefined, undefined );
    _id_0916( "act_dying", "act_dying", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 0.8, 1, 0, "", undefined, undefined );
    _id_0916( "act_dying_offscreen", "act_dying_offscreen", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 0.8, 1, 0, "", undefined, undefined );
    _id_0916( "act_laststand", "act_laststand", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 0.8, 1, 0, "", undefined, undefined );
    _id_0916( "act_pairedmelee", "act_pairedmelee", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 0.8, 1, 0, "", undefined, undefined );
    _id_0916( "act_advancing", "act_advancing", 0.75, "rspns_act", 1, ::_id_2A64, ::_id_431F, 4000, 0.8, 1.5, 0, "", undefined, undefined );
    _id_0916( "react_ast", "react_ast", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 240, 0, "", undefined, undefined );
    _id_0916( "react_zipliners", "react_zipliners", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 240, 0, "", undefined, undefined );
    _id_0916( "react_man_down", "react_man_down", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 240, 0, "", undefined, undefined );
    _id_0916( "react_microwave", "react_microwave", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 240, 0, "", undefined, undefined );
    _id_0916( "react_boost_jumpers", "react_boost_jumpers", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 240, 0, "", undefined, undefined );
    _id_0916( "react_drones", "react_drones", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 240, 0, "", undefined, undefined );
    _id_0916( "react_elite", "react_elite", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 240, 0, "", undefined, undefined );
    _id_0916( "react_dogs", "react_dogs", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 240, 0, "", undefined, undefined );
    _id_0916( "react_mmg", "react_mmg", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 240, 0, "", undefined, undefined );
    _id_0916( "react_friendly_fire", "react_friendly_fire", 3, "", 1, ::_id_2A64, ::_id_431F, 2500, 0.8, 1, 0, "", undefined, undefined );
    _id_0916( "react_sniper", "react_sniper", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 60, 0, "", undefined, undefined );
    _id_0916( "react_flamethrower", "react_flamethrower", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 60, 0, "", undefined, undefined );
    _id_0916( "react_mg", "react_mg", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 60, 0, "", undefined, undefined );
    _id_0916( "react_shotgun", "react_shotgun", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.5, 60, 0, "", undefined, undefined );
    _id_0916( "react_rpg", "react_rpg", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 10, 0, "", undefined, undefined );
    _id_0916( "react_emp", "react_emp", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 1.5, 0, "", undefined, undefined );
    _id_0916( "react_grenade", "react_grenade", 1.25, "grenade_rspns", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 1.5, 0, "", undefined, undefined );
    _id_0916( "kill_confirm", "act_kill_confirm", 2, "rspns_killfirm", 1, ::_id_2A64, ::_id_423F, 2500, 0.7, 1.5, 0, "", undefined, undefined );
    _id_0916( "headshot", "act_headshot_confirm", 0.75, "rspns_killfirm", 1, ::_id_2A64, ::_id_423F, 2500, 0.7, 1.5, 0, "", undefined, undefined );
    _id_0916( "rspns_killfirm", "rspns_killfirm", 0.75, "", 1, ::_id_2A64, ::_id_423F, 2500, 1, 1.5, 0, "", undefined, undefined );
    _id_0916( "rspns_movement", "rspns_movement", 0.5, "", 1, ::_id_2A64, ::_id_431F, 4000, 0.2, 10, 0, "", undefined, undefined );
    _id_0916( "fragout", "act_fragout", 0.75, "rspns_act", 1, ::_id_2A64, ::_id_431F, 4000, 0.8, 1.5, 0, "", undefined, undefined );
    _id_0916( "smokeout", "act_smokeout", 0.75, "rspns_act", 1, ::_id_2A64, ::_id_431F, 4000, 0.8, 1.5, 0, "", undefined, undefined );
    _id_0916( "empout", "act_empout", 0.5, "rspns_act", 1, ::_id_2A64, ::_id_431F, 4000, 0.7, 1.5, 0, "", undefined, undefined );
    _id_0916( "frag_throwback", "frag_throwback", 0.75, "rspns_act", 1, ::_id_2A64, ::_id_431F, 4000, 0.8, 1.5, 0, "", undefined, undefined );
    _id_0916( "trigger", level._id_2A3D._id_9DB4, 0.5, "rspns_act", 1, ::_id_2A64, ::_id_423F, 2000, 0.95, 20, 1, "rspns_affirm", ::_id_0CA9, undefined );
    _id_0916( "act_melee", "act_melee", 0.25, "", 1, ::_id_2A64, ::_id_423F, 1000, 0.1, 5.0, 0, "", undefined, undefined );
    _id_0916( "rspns_suppress", "react_suppress", 0.5, "", 1, ::_id_2A64, ::_id_423F, 2000, 0.8, 10, 0, "", undefined, undefined );
    _id_0916( "casualty", "react_casualty", 2.0, "", 1, ::_id_2A64, ::_id_423F, 2800, 1, 1.4, 0, "", undefined, undefined );
    _id_0916( "act_reload", "act_reload", 2, "action_rspns", 1, ::_id_2A64, ::_id_431F, 5000, 0.5, 3.5, 0, "", undefined, undefined );
    _id_0916( "kill_melee", "kill_melee", 0.75, "", 1, ::_id_2A64, ::_id_40B7, 400, 1, 3.5, 0, "", undefined, undefined );
    _id_0916( "thrt_left", "thrt_left", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0916( "thrt_right", "thrt_right", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0916( "thrt_behind", "thrt_behind", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0916( "thrt_front", "thrt_front", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0916( "thrt_flankleft", "thrt_flankleft", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0916( "thrt_flankright", "thrt_flankright", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0916( "thrt_flank", "thrt_flank", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0916( "thrt_clock01", "thrt_clock01", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0916( "thrt_clock10", "thrt_clock10", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0916( "thrt_clock11", "thrt_clock11", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0916( "thrt_clock12", "thrt_clock12", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0916( "thrt_clock02", "thrt_clock02", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0916( "thrt_clock03", "thrt_clock03", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0916( "thrt_clock04", "thrt_clock04", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0916( "thrt_clock05", "thrt_clock05", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0916( "thrt_clock06", "thrt_clock06", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0916( "thrt_clock07", "thrt_clock07", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0916( "thrt_clock08", "thrt_clock08", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0916( "thrt_clock09", "thrt_clock09", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0916( "thrt_dist10", "thrt_dist10", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 3000, 0.4, 15, 0, "", undefined, undefined );
    _id_0916( "thrt_dist20", "thrt_dist20", 2.5, "react_cover", 1, ::_id_2A64, ::_id_431F, 3000, 0.4, 15, 0, "", undefined, undefined );
    _id_0916( "thrt_dist30", "thrt_dist30", 2.5, "react_cover", 1, ::_id_2A64, ::_id_431F, 3000, 0.4, 15, 0, "", undefined, undefined );
    _id_0916( "thrt_dist40", "thrt_dist40", 2.5, "react_cover", 1, ::_id_2A64, ::_id_431F, 3000, 0.4, 15, 0, "", undefined, undefined );
    _id_0916( "thrt_open", "thrt_open", 2.5, "rspns_suppress", 1, ::_id_2A64, ::_id_431F, 2000, 0.4, 18, 0, "", undefined, undefined );
    _id_0916( "thrt_exposed", "thrt_exposed", 2.5, "rspns_suppress", 1, ::_id_2A64, ::_id_431F, 2000, 0.4, 18, 0, "", undefined, undefined );
    _id_0916( "thrt_movement", "thrt_movement", 2.5, "thrt_rspns", 1, ::_id_2A64, ::_id_431F, 2000, 0.4, 18, 0, "", undefined, undefined );
    _id_0916( "thrt_breaking", "thrt_breaking", 2.5, "rspns_lm", 1, ::_id_2A64, ::_id_423F, 2000, 0.4, 7.5, 0, "", undefined, undefined );
    _id_0916( "thrt_acquired", "thrt_acquired", 2.5, "", 1, ::_id_2A64, ::_id_423F, 2000, 0.4, 16.5, 0, "", undefined, undefined );
    _id_0916( "rspns_act", "rspns_act", 2.0, "", 1, ::_id_2A64, ::_id_423F, 2000, 0.2, 4, 0, "", undefined, undefined );
    _id_0916( "rspns_affirm", "rspns_affirm", 2.0, "", 1, ::_id_2A64, ::_id_423F, 2000, 0.2, 4, 0, "", undefined, undefined );
    _id_0916( "rspns_neg", "rspns_neg", 2.0, "", 1, ::_id_2A64, ::_id_423F, 2000, 0.2, 4, 0, "", undefined, undefined );
    _id_0916( "thrt_cardinaln", "thrt_cardinaln", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 3000, 0.5, 30, 1, "", undefined, undefined );
    _id_0916( "thrt_cardinalne", "thrt_cardinalne", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 3000, 0.5, 30, 1, "", undefined, undefined );
    _id_0916( "thrt_cardinale", "thrt_cardinale", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 3000, 0.5, 30, 1, "", undefined, undefined );
    _id_0916( "thrt_cardinalse", "thrt_cardinalse", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 3000, 0.5, 30, 1, "", undefined, undefined );
    _id_0916( "thrt_cardinals", "thrt_cardinals", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 3000, 0.5, 30, 1, "", undefined, undefined );
    _id_0916( "thrt_cardinalsw", "thrt_cardinalsw", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 3000, 0.5, 30, 1, "", undefined, undefined );
    _id_0916( "thrt_cardinalw", "thrt_cardinalw", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 3000, 0.5, 30, 1, "", undefined, undefined );
    _id_0916( "thrt_cardinalnw", "thrt_cardinalnw", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 3000, 0.5, 30, 1, "", undefined, undefined );
    _id_0916( "order_combatmove", "order_combatmove", 3, "rspns_act", 1, ::_id_2A64, ::_id_431F, 2500, 0.3, 8, 0, "", undefined, undefined );
    _id_0916( "order_noncombatmove", "order_noncombatmove", 3, "rspns_act", 1, ::_id_2A64, ::_id_431F, 2500, 0.3, 8, 0, "", undefined, undefined );
    _id_0916( "order_coverme", "order_coverme", 3, "rspns_act", 1, ::_id_2A64, ::_id_431F, 2500, 0.7, 8, 0, "", undefined, undefined );
    _id_0916( "react_leave_cover", "react_leave_cover", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 1.5, 0, "", undefined, undefined );
    _id_0916( "react_cantsee", "react_cantsee", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 300, 1.5, 0, "", undefined, undefined );
    _id_0916( "act_moving", "act_moving", 0.75, "", 1, ::_id_2A64, ::_id_431F, 4000, 0.8, 1.5, 0, "", undefined, undefined );
    _id_0916( "order_suppress", "order_suppress", 3, "", 1, ::_id_2A64, ::_id_431F, 2500, 0.3, 8, 0, "", undefined, undefined );
    _id_0916( "order_coverme", "order_coverme", 3, "", 1, ::_id_2A64, ::_id_431F, 2500, 0.3, 8, 0, "", undefined, undefined );
    _id_0916( "order_flush", "order_flush", 1.25, "", 1, ::_id_2A64, ::_id_423C, 3000, 0.4, 26.5, 0, "", undefined, undefined );
    _id_0916( "order_kill_command", "order_kill_command", 3, "", 1, ::_id_2A64, ::_id_431F, 2500, 0.3, 8, 0, "", undefined, undefined );
}

_id_51AB()
{
    if ( !isdefined( level._id_2A3D._id_204A ) )
        level._id_2A3D._id_204A = [];

    _id_0917( "act_dying", "act_dying", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 0.8, 1, 0, "", undefined, undefined );
    _id_0917( "act_dying_offscreen", "act_dying_offscreen", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 0.8, 1, 0, "", undefined, undefined );
    _id_0917( "act_laststand", "act_laststand", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 0.8, 1, 0, "", undefined, undefined );
    _id_0917( "act_pairedmelee", "act_pairedmelee", 1.25, "", 1, ::_id_2A64, ::_id_431F, 2500, 0.8, 1, 0, "", undefined, undefined );
    _id_0917( "react_em1", "react_em1", 1.25, "", 1, ::_id_2A64, ::_id_423C, 3000, 0.8, 26.5, 0, "", undefined, undefined );
    _id_0917( "react_smart", "react_smart", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 26.5, 0, "", undefined, undefined );
    _id_0917( "react_rpg", "react_rpg", 1.25, "", 1, ::_id_2A64, ::_id_423F, 3000, 0.8, 10, 0, "", undefined, undefined );
    _id_0917( "react_emp", "react_emp", 1.25, "", 1, ::_id_2A64, ::_id_423C, 3000, 0.8, 1.5, 0, "", undefined, undefined );
    _id_0917( "react_grenade", "react_grenade", 1.25, "grenade_rspns", 1, ::_id_2A64, ::_id_423C, 3000, 0.8, 1.5, 0, "", undefined, undefined );
    _id_0917( "react_sniper", "react_sniper", 1.25, "", 1, ::_id_2A64, ::_id_423C, 3000, 0.4, 26.5, 0, "", undefined, undefined );
    _id_0917( "thrt_acquired", "thrt_acquired", 0.5, "", 1, ::_id_2A64, ::_id_431F, 5000, 0.3, 16.5, 0, "", undefined, undefined );
    _id_0917( "kill_confirm", "act_kill_confirm", 2, "rspns_killfirm", 1, ::_id_2A64, ::_id_423F, 2500, 0.7, 1.5, 0, "", undefined, undefined );
    _id_0917( "headshot", "act_kill_confirm", 0.75, "rspns_killfirm", 1, ::_id_2A64, ::_id_423F, 2500, 0.7, 1.5, 0, "", undefined, undefined );
    _id_0917( "rspns_killfirm", "rspns_killfirm", 0.75, "", 1, ::_id_2A64, ::_id_423F, 2500, 0.3, 7, 0, "", undefined, undefined );
    _id_0917( "rspns_movement", "rspns_movement", 0.5, "", 1, ::_id_2A64, ::_id_431F, 4000, 0.2, 13.5, 0, "", undefined, undefined );
    _id_0917( "fragout", "act_fragout", 0.75, "rspns_act", 1, ::_id_2A64, ::_id_431F, 4000, 0.8, 1.5, 0, "", undefined, undefined );
    _id_0917( "empout", "act_empout", 0.5, "rspns_act", 1, ::_id_2A64, ::_id_431F, 4000, 0.7, 1.5, 0, "", undefined, undefined );
    _id_0917( "rspns_suppress", "react_suppress", 0.5, "", 1, ::_id_2A64, ::_id_423C, 2000, 0.8, 14, 0, "", undefined, undefined );
    _id_0917( "casualty", "react_casualty", 2.0, "", 1, ::_id_2A64, ::_id_423F, 2800, 1, 1.4, 0, "", undefined, undefined );
    _id_0917( "act_reload", "act_reload", 2, "action_rspns", 1, ::_id_2A64, ::_id_431F, 5000, 0.3, 3.5, 0, "", undefined, undefined );
    _id_0917( "kill_melee", "kill_melee", 0.75, "", 1, ::_id_2A64, ::_id_40B7, 400, 1, 3.5, 0, "", undefined, undefined );
    _id_0917( "trigger", level._id_2A3D._id_9DB4, 0.5, "rspns_act", 1, ::_id_2A64, ::_id_423F, 2000, 0.95, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_dist10", "thrt_dist10", 0.5, "react_cover", 1, ::_id_2A64, ::_id_431F, 3000, 0.2, 15, 0, "", undefined, undefined );
    _id_0917( "thrt_dist20", "thrt_dist20", 0.5, "react_cover", 1, ::_id_2A64, ::_id_431F, 3000, 0.2, 15, 0, "", undefined, undefined );
    _id_0917( "thrt_dist30", "thrt_dist30", 0.5, "react_cover", 1, ::_id_2A64, ::_id_431F, 3000, 0.2, 15, 0, "", undefined, undefined );
    _id_0917( "thrt_dist40", "thrt_dist40", 0.5, "react_cover", 1, ::_id_2A64, ::_id_431F, 3000, 0.2, 15, 0, "", undefined, undefined );
    _id_0917( "thrt_open", "thrt_open", 1.0, "rspns_suppress", 1, ::_id_2A64, ::_id_431F, 2000, 0.7, 18, 0, "", undefined, undefined );
    _id_0917( "thrt_exposed", "thrt_exposed", 2.5, "rspns_suppress", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, 18, 0, "", undefined, undefined );
    _id_0917( "thrt_movement", "thrt_movement", 1.0, "thrt_rspns", 1, ::_id_2A64, ::_id_431F, 2000, 0.7, 18, 0, "", undefined, undefined );
    _id_0917( "thrt_breaking", "thrt_breaking", 1.0, "rspns_lm", 1, ::_id_2A64, ::_id_423C, 2000, 0.7, 7.5, 0, "", undefined, undefined );
    _id_0917( "rspns_act", "rspns_act", 0.5, "", 1, ::_id_2A64, ::_id_423C, 2000, 0.2, 4, 0, "", undefined, undefined );
    _id_0917( "rspns_affirm", "rspns_affirm", 0.5, "", 1, ::_id_2A64, ::_id_423C, 2000, 0.2, 4, 0, "", undefined, undefined );
    _id_0917( "rspns_neg", "rspns_neg", 0.5, "", 1, ::_id_2A64, ::_id_423C, 2000, 0.2, 4, 0, "", undefined, undefined );
    _id_0917( "thrt_clock01", "thrt_clock01", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock02", "thrt_clock02", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock03", "thrt_clock03", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock04", "thrt_clock04", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock05", "thrt_clock05", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock06", "thrt_clock06", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock07", "thrt_clock07", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock08", "thrt_clock08", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock09", "thrt_clock09", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock10", "thrt_clock10", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock11", "thrt_clock11", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock12", "thrt_clock12", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock01h", "thrt_clock01h", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock02h", "thrt_clock02h", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock03h", "thrt_clock03h", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock04h", "thrt_clock04h", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock05h", "thrt_clock05h", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock06h", "thrt_clock06h", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock07h", "thrt_clock07h", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock08h", "thrt_clock08h", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock09h", "thrt_clock09h", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock10h", "thrt_clock10h", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock11h", "thrt_clock11h", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_clock12h", "thrt_clock12h", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, "use_group", 1, "", undefined, "oclock" );
    _id_0917( "thrt_left", "thrt_left", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_right", "thrt_right", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_behind", "thrt_behind", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_front", "thrt_front", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_flankleft", "thrt_flankleft", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_flankright", "thrt_flankright", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_flank", "thrt_flank", 2.0, "react_cover", 1, ::_id_2A64, ::_id_431F, 2000, 0.1, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_cardinaln", "thrt_cardinaln", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.15, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_cardinalne", "thrt_cardinalne", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.15, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_cardinale", "thrt_cardinale", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.15, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_cardinalse", "thrt_cardinalse", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.15, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_cardinals", "thrt_cardinals", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.15, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_cardinalsw", "thrt_cardinalsw", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.15, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_cardinalw", "thrt_cardinalw", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.15, 20, 1, "", undefined, undefined );
    _id_0917( "thrt_cardinalnw", "thrt_cardinalnw", 2.0, "react_cover", 1, ::_id_2A64, ::_id_423F, 2000, 0.15, 20, 1, "", undefined, undefined );
    _id_0917( "order_combatmove", "order_combatmove", 3, "rspns_act", 1, ::_id_2A64, ::_id_431F, 2500, 0.3, 8, 0, "", undefined, undefined );
    _id_0917( "order_noncombatmove", "order_noncombatmove", 3, "rspns_act", 1, ::_id_2A64, ::_id_431F, 2500, 0.3, 8, 0, "", undefined, undefined );
    _id_0917( "order_coverme", "order_coverme", 3, "rspns_act", 1, ::_id_2A64, ::_id_431F, 2500, 0.7, 8, 0, "", undefined, undefined );
    _id_0917( "react_threat", "react_threat", 1.25, "", 1, ::_id_2A64, ::_id_423C, 3000, 0.4, 26.5, 0, "", undefined, undefined );
    _id_0917( "react_getting_away", "react_getting_away", 1.25, "", 1, ::_id_2A64, ::_id_423C, 3000, 0.4, 26.5, 0, "", undefined, undefined );
    _id_0917( "react_cantsee", "react_cantsee", 1.25, "", 1, ::_id_2A64, ::_id_423C, 3000, 0.4, 26.5, 0, "", undefined, undefined );
    _id_0917( "react_vehicle", "react_vehicle", 1.25, "", 1, ::_id_2A64, ::_id_423C, 3000, 0.4, 26.5, 0, "", undefined, undefined );
    _id_0917( "order_kill_command", "order_kill_command", 1.25, "", 1, ::_id_2A64, ::_id_423C, 3000, 0.4, 26.5, 0, "", undefined, undefined );
    _id_0917( "order_reinforce", "order_reinforce", 1.25, "", 1, ::_id_2A64, ::_id_423C, 3000, 0.4, 26.5, 0, "", undefined, undefined );
    _id_0917( "order_flush", "order_flush", 1.25, "", 1, ::_id_2A64, ::_id_423C, 3000, 0.4, 26.5, 0, "", undefined, undefined );
    _id_0917( "order_suppress", "order_suppress", 1.25, "", 1, ::_id_2A64, ::_id_423C, 3000, 0.4, 26.5, 0, "", undefined, undefined );
    _id_0917( "act_moving", "act_moving", 0.75, "rspns_act", 1, ::_id_2A64, ::_id_431F, 4000, 0.8, 1.5, 0, "", undefined, undefined );
    _id_0917( "act_advancing", "act_advancing", 0.75, "rspns_act", 1, ::_id_2A64, ::_id_431F, 4000, 0.8, 1.5, 0, "", undefined, undefined );
}

_id_6CBB()
{
    if ( isdefined( level._id_0723 ) )
    {
        _id_6CBD( "trigger", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_dist10", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_dist20", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_dist30", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_dist40", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_open", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_exposed", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_movement", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_breaking", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_clock01", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_clock02", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_clock03", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_clock04", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_clock05", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_clock06", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_clock07", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_clock08", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_clock09", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_clock10", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_clock11", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_clock12", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_acquired", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_cardinaln", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_cardinalne", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_cardinale", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_cardinalse", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_cardinals", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_cardinalsw", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_cardinalw", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        _id_6CBD( "thrt_cardinalnw", undefined, undefined, undefined, undefined, undefined, undefined, undefined, 30.0, undefined, undefined, undefined, undefined );
        level._id_2A3D._id_A253 = 1;
    }
}

_id_0916( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13 )
{
    if ( isdefined( level._id_2A3D._id_08C0 ) )
    {
        for ( var_14 = 0; var_14 < level._id_2A3D._id_2049.size; var_14++ )
        {
            if ( level._id_2A3D._id_2049[var_14].name == var_0 )
            {
                if ( isdefined( var_1 ) )
                    level._id_2A3D._id_2049[var_14]._id_0BB6 = var_1;

                if ( isdefined( var_2 ) )
                    level._id_2A3D._id_2049[var_14].duration = var_2;

                if ( isdefined( var_3 ) )
                    level._id_2A3D._id_2049[var_14]._id_7F3E = var_3;

                if ( isdefined( var_4 ) )
                    level._id_2A3D._id_2049[var_14]._id_23C6 = var_4;

                if ( isdefined( var_5 ) )
                    level._id_2A3D._id_2049[var_14]._id_7735 = var_5;

                if ( isdefined( var_6 ) )
                    level._id_2A3D._id_2049[var_14]._id_436F = var_6;

                if ( isdefined( var_7 ) )
                    level._id_2A3D._id_2049[var_14]._id_90BF = var_7;

                if ( isdefined( var_8 ) )
                    level._id_2A3D._id_2049[var_14]._id_7741 = var_8;

                if ( isdefined( var_9 ) )
                    level._id_2A3D._id_2049[var_14]._id_9A02 = var_9;

                if ( isdefined( var_10 ) )
                    level._id_2A3D._id_2049[var_14]._id_8B78 = var_10;

                if ( isdefined( var_11 ) )
                    level._id_2A3D._id_2049[var_14]._id_7F3F = var_11;

                if ( isdefined( var_12 ) )
                    level._id_2A3D._id_2049[var_14]._id_0CAA = var_12;

                if ( isdefined( var_13 ) )
                {
                    level._id_2A3D._id_2049[var_14]._id_488D = var_13;
                    level._id_2A3D._id_204D[var_13]._id_2049[level._id_2A3D._id_204D[var_13]._id_2049.size] = var_0;
                }

                return;
            }
        }
    }
    else
    {
        var_15 = spawnstruct();
        var_15.name = var_0;
        var_15._id_0BB6 = var_1;
        var_15.duration = var_2;
        var_15._id_7735 = var_5;
        var_15._id_7741 = var_8;
        var_15._id_436F = var_6;
        var_15._id_90BF = var_7;
        var_15._id_5B5C = gettime();
        var_15._id_14E9 = 0;
        var_15._id_9A01 = randomint( 10 );
        var_15._id_5B65 = var_15._id_9A01;
        var_15._id_9A02 = var_9;
        var_15._id_7F3E = var_3;
        var_15._id_23C6 = var_4;
        var_15._id_8B78 = var_10;
        var_15._id_7F3F = var_11;
        var_15._id_0CAA = var_12;
        var_15._id_488D = var_13;

        if ( isdefined( var_13 ) )
            level._id_2A3D._id_204D[var_13]._id_2049[level._id_2A3D._id_204D[var_13]._id_2049.size] = var_0;

        level._id_2A3D._id_2049[level._id_2A3D._id_2049.size] = var_15;
    }
}

_id_0917( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13 )
{
    if ( isdefined( level._id_2A3D._id_08C1 ) )
    {
        for ( var_14 = 0; var_14 < level._id_2A3D._id_2049.size; var_14++ )
        {
            if ( level._id_2A3D._id_204A[var_14].name == var_0 )
            {
                if ( isdefined( var_1 ) )
                    level._id_2A3D._id_204A[var_14]._id_0BB6 = var_1;

                if ( isdefined( var_2 ) )
                    level._id_2A3D._id_204A[var_14].duration = var_2;

                if ( isdefined( var_3 ) )
                    level._id_2A3D._id_204A[var_14]._id_7F3E = var_3;

                if ( isdefined( var_4 ) )
                    level._id_2A3D._id_204A[var_14]._id_23C6 = var_4;

                if ( isdefined( var_5 ) )
                    level._id_2A3D._id_204A[var_14]._id_7735 = var_5;

                if ( isdefined( var_6 ) )
                    level._id_2A3D._id_204A[var_14]._id_436F = var_6;

                if ( isdefined( var_7 ) )
                    level._id_2A3D._id_204A[var_14]._id_90BF = var_7;

                if ( isdefined( var_8 ) )
                    level._id_2A3D._id_204A[var_14]._id_7741 = var_8;

                if ( isdefined( var_9 ) )
                    level._id_2A3D._id_204A[var_14]._id_9A02 = var_9;

                if ( isdefined( var_11 ) )
                    level._id_2A3D._id_6689[var_14]._id_7F3F = var_11;

                if ( isdefined( var_12 ) )
                    level._id_2A3D._id_204A[var_14]._id_0CAA = var_12;

                if ( isdefined( var_13 ) )
                {
                    level._id_2A3D._id_204A[var_14]._id_488D = var_13;
                    level._id_2A3D._id_204E[var_13]._id_2049[level._id_2A3D._id_204E[var_13]._id_2049.size] = var_0;
                }

                return;
            }
        }
    }
    else
    {
        var_15 = spawnstruct();
        var_15.name = var_0;
        var_15._id_0BB6 = var_1;
        var_15.duration = var_2;
        var_15._id_7735 = var_5;
        var_15._id_7741 = var_8;
        var_15._id_436F = var_6;
        var_15._id_90BF = var_7;
        var_15._id_5B5C = gettime();
        var_15._id_14E9 = 0;
        var_15._id_9A01 = randomint( 10 );
        var_15._id_5B65 = var_15._id_9A01;
        var_15._id_9A02 = var_9;
        var_15._id_7F3E = var_3;
        var_15._id_23C6 = var_4;
        var_15._id_7F3F = var_11;
        var_15._id_0CAA = var_12;
        var_15._id_488D = var_13;

        if ( isdefined( var_13 ) )
            level._id_2A3D._id_204E[var_13]._id_2049[level._id_2A3D._id_204E[var_13]._id_2049.size] = var_0;

        level._id_2A3D._id_204A[level._id_2A3D._id_204A.size] = var_15;
    }
}

_id_51A9()
{
    level._id_2A3D._id_08C0 = [];
    level._id_2A3D._id_08C1 = [];

    for ( var_0 = 0; var_0 < level._id_2A3D._id_2049.size; var_0++ )
        level._id_2A3D._id_08C0[level._id_2A3D._id_2049[var_0].name] = [];

    for ( var_0 = 0; var_0 < level._id_2A3D._id_204A.size; var_0++ )
        level._id_2A3D._id_08C1[level._id_2A3D._id_204A[var_0].name] = [];
}

_id_6CBD( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 )
{
    _id_6CBC( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 );
    _id_6CBE( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 );
}

_id_6CBC( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 )
{
    _id_0916( var_0, undefined, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 );
}

_id_6CBE( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 )
{
    _id_0917( var_0, undefined, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 );
}

_id_7D31()
{
    _id_51AA();
    _id_51AB();
    level._id_2A3D._id_A253 = 0;
}

_id_2A42()
{
    for ( var_0 = 0; var_0 < level._id_2A3D._id_2049.size; var_0++ )
    {
        var_1 = level._id_2A3D._id_2049[var_0];

        for ( var_2 = 0; var_2 < level._id_2A3D._id_08C0[var_1.name].size; var_2++ )
        {
            level._id_2A3D._id_08C0[var_1.name][var_2].duration = level._id_2A3D._id_08C0[var_1.name][var_2].duration - level._id_2A3D._id_4C24;

            if ( level._id_2A3D._id_08C0[var_1.name][var_2].duration <= 0 || level._id_2A3D._id_08C0[var_1.name][var_2]._id_23B7 )
                level._id_2A3D._id_08C0[var_1.name] = common_scripts\utility::_id_0F93( level._id_2A3D._id_08C0[var_1.name], level._id_2A3D._id_08C0[var_1.name][var_2] );
        }
    }
}

_id_2A43()
{
    for ( var_0 = 0; var_0 < level._id_2A3D._id_204A.size; var_0++ )
    {
        var_1 = level._id_2A3D._id_204A[var_0];

        for ( var_2 = 0; var_2 < level._id_2A3D._id_08C1[var_1.name].size; var_2++ )
        {
            level._id_2A3D._id_08C1[var_1.name][var_2].duration = level._id_2A3D._id_08C1[var_1.name][var_2].duration - level._id_2A3D._id_4C24;

            if ( level._id_2A3D._id_08C1[var_1.name][var_2].duration <= 0 || level._id_2A3D._id_08C1[var_1.name][var_2]._id_23B7 )
                level._id_2A3D._id_08C1[var_1.name] = common_scripts\utility::_id_0F93( level._id_2A3D._id_08C1[var_1.name], level._id_2A3D._id_08C1[var_1.name][var_2] );
        }
    }
}

_id_2A40()
{
    for ( var_0 = 0; var_0 < level._id_2A3D._id_2049.size; var_0++ )
    {
        for ( var_1 = 0; var_1 < level._id_2A3D._id_08C0[level._id_2A3D._id_2049[var_0].name].size; var_1++ )
            level._id_2A3D._id_08C0[level._id_2A3D._id_2049[var_0].name] = [];
    }
}

_id_2A41()
{
    for ( var_0 = 0; var_0 < level._id_2A3D._id_204A.size; var_0++ )
    {
        for ( var_1 = 0; var_1 < level._id_2A3D._id_08C1[level._id_2A3D._id_204A[var_0].name].size; var_1++ )
            level._id_2A3D._id_08C1[level._id_2A3D._id_204A[var_0].name] = [];
    }
}

_id_2A53()
{
    if ( common_scripts\utility::_id_3C77( "dds_running_allies" ) )
        return;

    common_scripts\utility::flag_set( "dds_running_allies" );
    _id_2A4B( "allies", "axis" );
    var_0 = 0;

    while ( common_scripts\utility::_id_3C77( "dds_running_allies" ) )
    {
        if ( isdefined( level._id_6883 ) && level._id_6883 > 0 )
        {
            var_0 = 1;
            wait( level._id_2A3D._id_4C24 );
            continue;
        }

        if ( var_0 )
        {
            wait( level._id_2A3D._id_830B );
            _id_2A40();
            var_0 = 0;
        }

        if ( !_id_2A5E() )
            wait( level._id_2A3D._id_4C24 );
        else
            wait 0.1;

        _id_2A42();
    }
}

_id_2A54()
{
    if ( common_scripts\utility::_id_3C77( "dds_running_axis" ) )
        return;

    common_scripts\utility::flag_set( "dds_running_axis" );
    _id_2A4B( "axis", "allies" );
    var_0 = 0;

    while ( common_scripts\utility::_id_3C77( "dds_running_axis" ) )
    {
        if ( isdefined( level._id_6883 ) && level._id_6883 > 1 )
        {
            var_0 = 1;
            wait( level._id_2A3D._id_4C24 );
            continue;
        }

        if ( var_0 )
        {
            wait( level._id_2A3D._id_830B );
            _id_2A41();
            var_0 = 0;
        }

        if ( _id_2A5F() )
            wait( level._id_2A3D._id_4C24 );
        else
            wait 0.1;

        _id_2A43();
    }
}

_id_2A4B( var_0, var_1 )
{
    level thread _id_2A4A( var_0, var_1 );
}

_id_2A46( var_0 )
{
    if ( !isdefined( level._id_2A3D ) )
        return;

    if ( !isdefined( var_0 ) )
    {
        level thread _id_2A53();
        level thread _id_2A54();
    }
    else if ( var_0 == "allies" )
        level thread _id_2A53();
    else if ( var_0 == "axis" )
        level thread _id_2A54();
}

_id_2A44( var_0 )
{
    if ( !isdefined( level._id_2A3D ) )
        return;

    if ( !isdefined( var_0 ) )
    {
        _id_2A40();
        common_scripts\utility::_id_3C7B( "dds_running_allies" );
        _id_2A41();
        common_scripts\utility::_id_3C7B( "dds_running_axis" );
    }
    else
    {
        switch ( var_0 )
        {
            case "axis":
                _id_2A41();
                common_scripts\utility::_id_3C7B( "dds_running_axis" );
                break;
            case "allies":
                _id_2A40();
                common_scripts\utility::_id_3C7B( "dds_running_allies" );
                break;
            default:
                break;
        }
    }
}

_id_2A61( var_0 )
{
    for (;;)
    {
        common_scripts\utility::flag_waitopen( "dds_running_" + var_0 );
        level notify( "dds_running_" + var_0 );
        common_scripts\utility::_id_3C9F( "dds_running_" + var_0 );
    }
}

_id_555E()
{
    if ( !isdefined( level._id_2A3D ) )
        return 0;

    if ( level._id_27F6 || !common_scripts\utility::_id_3C77( "dds_running_allies" ) && !common_scripts\utility::_id_3C77( "dds_running_axis" ) )
        return 0;

    return 1;
}

exponent( var_0, var_1 )
{
    if ( var_1 == 0 )
        return 1;

    return var_0 * exponent( var_0, var_1 - 1 );
}

_id_2A5E()
{
    foreach ( var_1 in level._id_2A3D._id_204D )
    {
        if ( var_1._id_9A01 > 0 )
            var_1._id_9A01 = var_1._id_9A01 - level._id_2A3D._id_4C24;
    }

    for ( var_3 = 0; var_3 < level._id_2A3D._id_2049.size; var_3++ )
    {
        var_4 = level._id_2A3D._id_2049[var_3];

        if ( _func_031( var_4._id_9A02 ) && var_4._id_9A02 == "use_group" )
        {
            if ( level._id_2A3D._id_204D[var_4._id_488D]._id_9A01 > 0 )
                continue;
        }
        else if ( var_4._id_9A01 > 0 )
        {
            var_4._id_9A01 = var_4._id_9A01 - level._id_2A3D._id_4C24;
            continue;
        }

        if ( level._id_2A3D._id_08C0[var_4.name].size != 0 )
        {
            level._id_2A3D._id_08C0[var_4.name] = [[ var_4._id_7735 ]]( level._id_2A3D._id_08C0[var_4.name] );

            for ( var_5 = 0; var_5 < level._id_2A3D._id_08C0[var_4.name].size; var_5++ )
            {
                if ( _func_0A3( 1 ) >= var_4._id_7741 )
                {
                    level._id_2A3D._id_08C0[var_4.name][var_5]._id_23B7 = 1;
                    continue;
                }

                if ( level._id_2A3D._id_08C0[var_4.name][var_5]._id_7754 )
                    continue;

                var_6 = _id_2A47( level._id_2A3D._id_08C0[var_4.name][var_5], var_4._id_436F, var_4._id_90BF, var_4._id_7F3E, var_4._id_8B78, var_4._id_7F3F, var_4._id_0CAA );

                if ( var_6 )
                {
                    if ( !_func_031( var_4._id_9A02 ) && var_4._id_9A02 == 0 )
                        var_4._id_9A01 = var_4._id_9A02;
                    else
                    {
                        var_7 = undefined;

                        if ( _func_031( var_4._id_9A02 ) && var_4._id_9A02 == "use_group" )
                            var_7 = level._id_2A3D._id_204D[var_4._id_488D];
                        else
                            var_7 = var_4;

                        if ( gettime() - var_7._id_5B5C < var_7._id_5B65 * 1.5 * 1000 )
                        {
                            var_7._id_14E9++;

                            if ( var_7._id_14E9 > level._id_2A3D._id_204C )
                                var_7._id_14E9 = level._id_2A3D._id_204C;
                        }
                        else
                        {
                            var_7._id_14E9--;

                            if ( var_7._id_14E9 < 0 )
                                var_7._id_14E9 = 0;
                        }

                        var_7._id_9A01 = var_7._id_9A02 * exponent( 2, var_7._id_14E9 ) + randomint( 2 );
                        var_7._id_5B65 = var_7._id_9A01;
                        var_7._id_5B5C = gettime();
                    }

                    if ( var_4._id_23C6 )
                    {
                        level._id_2A3D._id_08C0[var_4.name] = [];

                        if ( isdefined( var_4._id_488D ) )
                        {
                            for ( var_8 = 0; var_8 < level._id_2A3D._id_204D[var_4._id_488D]._id_2049.size; var_8++ )
                                level._id_2A3D._id_08C0[level._id_2A3D._id_204D[var_4._id_488D]._id_2049[var_8]] = [];
                        }
                    }

                    return 1;
                }
                else
                    wait( level._id_2A3D._id_4C24 );
            }
        }
    }

    return 0;
}

_id_2A5F()
{
    foreach ( var_1 in level._id_2A3D._id_204E )
    {
        if ( var_1._id_9A01 > 0 )
            var_1._id_9A01 = var_1._id_9A01 - level._id_2A3D._id_4C24;
    }

    for ( var_3 = 0; var_3 < level._id_2A3D._id_204A.size; var_3++ )
    {
        var_4 = level._id_2A3D._id_204A[var_3];

        if ( _func_031( var_4._id_9A02 ) && var_4._id_9A02 == "use_group" )
        {
            if ( level._id_2A3D._id_204E[var_4._id_488D]._id_9A01 > 0 )
                continue;
        }
        else if ( var_4._id_9A01 > 0 )
        {
            var_4._id_9A01 = var_4._id_9A01 - level._id_2A3D._id_4C24;
            continue;
        }

        if ( level._id_2A3D._id_08C1[var_4.name].size != 0 )
        {
            level._id_2A3D._id_08C1[var_4.name] = [[ var_4._id_7735 ]]( level._id_2A3D._id_08C1[var_4.name] );

            for ( var_5 = 0; var_5 < level._id_2A3D._id_08C1[var_4.name].size; var_5++ )
            {
                if ( _func_0A3( 1 ) >= var_4._id_7741 )
                {
                    level._id_2A3D._id_08C1[var_4.name][var_5]._id_23B7 = 1;
                    continue;
                }

                if ( level._id_2A3D._id_08C1[var_4.name][var_5]._id_7754 )
                    continue;

                var_6 = _id_2A47( level._id_2A3D._id_08C1[var_4.name][var_5], var_4._id_436F, var_4._id_90BF, var_4._id_7F3E, 0, var_4._id_7F3F, var_4._id_0CAA );

                if ( var_6 )
                {
                    if ( !_func_031( var_4._id_9A02 ) && var_4._id_9A02 == 0 )
                        var_4._id_9A01 = var_4._id_9A02;
                    else
                    {
                        var_7 = undefined;

                        if ( _func_031( var_4._id_9A02 ) && var_4._id_9A02 == "use_group" )
                            var_7 = level._id_2A3D._id_204E[var_4._id_488D];
                        else
                            var_7 = var_4;

                        if ( gettime() - var_7._id_5B5C < var_7._id_5B65 * 1.5 * 1000 )
                        {
                            var_7._id_14E9++;

                            if ( var_7._id_14E9 > level._id_2A3D._id_204C )
                                var_7._id_14E9 = level._id_2A3D._id_204C;
                        }
                        else
                        {
                            var_7._id_14E9--;

                            if ( var_7._id_14E9 < 0 )
                                var_7._id_14E9 = 0;
                        }

                        var_7._id_9A01 = var_7._id_9A02 * exponent( 2, var_7._id_14E9 ) + randomint( 2 );
                        var_7._id_5B65 = var_7._id_9A01;
                        var_7._id_5B5C = gettime();
                    }

                    if ( var_4._id_23C6 )
                    {
                        level._id_2A3D._id_08C1[var_4.name] = [];

                        if ( isdefined( var_4._id_488D ) )
                        {
                            for ( var_8 = 0; var_8 < level._id_2A3D._id_204E[var_4._id_488D]._id_2049.size; var_8++ )
                                level._id_2A3D._id_08C1[level._id_2A3D._id_204E[var_4._id_488D]._id_2049[var_8]] = [];
                        }
                    }

                    return 1;
                }
                else
                    wait( level._id_2A3D._id_4C24 );
            }
        }
    }

    return 0;
}

dds_is_talker_part_of_player_squad()
{
    if ( isdefined( self.dds_playersquad ) && self.dds_playersquad )
        return 1;
    else
        return 0;
}

_id_2A47( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    var_7 = var_0._id_204F;

    if ( isdefined( var_0._id_2050 ) )
        var_7 = var_0._id_2050;

    var_8 = var_0 [[ var_1 ]]( isdefined( var_0._id_2050 ), var_2 );

    if ( !isdefined( var_8 ) || !isalive( var_8 ) )
    {
        var_0._id_7754 = 1;
        return 0;
    }

    if ( isdefined( var_8._id_2A44 ) && var_8._id_2A44 )
        return 0;

    var_10 = _id_2A4D( var_8, var_0._id_204B, var_0._id_378F, var_0._id_37AE );

    if ( !isdefined( var_10 ) )
        return 0;

    if ( var_8.team == "allies" && isdefined( level._id_6F46 ) && level._id_6F46 > 0 )
        return 0;

    if ( var_0._id_566C && 1 && var_8 dds_is_talker_part_of_player_squad() )
    {
        var_11 = _id_3B6D( level._id_2A3D._id_2049, var_7 );

        if ( isdefined( var_11._id_7741 ) && var_11._id_7741 < 1.0 )
        {
            var_12 = _func_0A3( 1.0 );

            if ( var_12 < 0.75 )
            {
                _id_0955( var_10 );
                return 1;
            }
        }
    }

    if ( isdefined( var_0._id_2050 ) )
    {
        if ( var_0._id_566C )
            wait( level._id_2A3D._id_7DBB );
        else
            wait( level._id_2A3D._id_7DBC );
    }

    if ( isdefined( var_0._id_6C16 ) && var_0._id_6C16 != "" )
    {
        var_13 = _id_2A4E( var_8, var_0._id_6C16 );

        if ( isdefined( var_13 ) )
        {
            _id_2A48( var_8, var_13 );
            wait 0.6;
        }
    }

    _id_2A48( var_8, var_10, var_4 );
    var_0._id_95FD = var_8;
    var_0._id_95FF = var_8.origin;
    var_0._id_6F97 = var_10;
    var_0._id_7754 = 1;
    _id_0955( var_10 );

    if ( var_3 != "" )
    {
        if ( var_5 != "" && isdefined( var_6 ) && var_0 [[ var_6 ]]() )
            _id_2A5B( var_0, var_8, var_10, var_5 );
        else
            _id_2A5B( var_0, var_8, var_10, var_3 );
    }

    return 1;
}

_id_2A48( var_0, var_1, var_2 )
{
    if ( !getdvarint( "snd_dsp_futz" ) )
        var_2 = 0;

    if ( isalive( var_0 ) )
    {
        if ( var_2 && !isplayer( var_0 ) && var_0._id_A600 != "russian_english" )
            var_0 animscripts\face::_id_7497( undefined, "dds_squelch_strt", "DDS_IMPORTANCE", "dds_squelch_strt" );

        var_0 _id_859E( var_0 );

        if ( _id_0321::_id_44AA( "dds_battlechater_disable" ) == 0 )
            var_0 thread animscripts\face::_id_7497( "auto", var_1, "DDS_IMPORTANCE", var_1 );

        var_0 _id_23CE( var_0, var_1 );
    }

    if ( var_2 && !isplayer( var_0 ) && isalive( var_0 ) && var_0._id_A600 != "russian_english" )
        var_0 animscripts\face::_id_7497( undefined, "dds_squelch_end", "DDS_IMPORTANCE", "dds_squelch_end" );
}

_id_95FE( var_0 )
{
    return level._id_2A3D._id_20D7[var_0._id_2A3F];
}

_id_859E( var_0 )
{
    level._id_2A3D._id_20D7[var_0._id_2A3F] = 1;
}

_id_23CE( var_0, var_1 )
{
    var_2 = var_0._id_2A3F;
    var_0 common_scripts\utility::_id_A71A( 5.0, var_1, "death" );
    level._id_2A3D._id_20D7[var_2] = 0;
}

_id_0955( var_0 )
{
    level._id_2A3D._id_4DC6[level._id_2A3D._id_4DC8] = var_0;
    level._id_2A3D._id_4DC8 = ( level._id_2A3D._id_4DC8 + 1 ) % level._id_2A3D._id_4DC7;
}

_id_423D( var_0, var_1, var_2 )
{
    var_3 = level.player;

    if ( self._id_566C )
    {
        var_4 = _func_0CB( "allies" );

        if ( var_1 )
            var_4[var_4.size] = var_3;
    }
    else
        var_4 = _func_0CB( "axis" );

    if ( var_4.size <= 0 )
        return undefined;

    var_4 = _id_7C71( var_4 );

    if ( var_0 && isdefined( self._id_95FD ) )
    {
        var_4 = _id_7C72( var_4, self._id_95FD._id_2A3F );
        var_5 = _id_0321::_id_4102( self._id_95FD.origin, var_4 );
    }
    else
        var_5 = _id_0321::_id_4102( var_3.origin, var_4 );

    if ( !isdefined( var_5 ) )
        return undefined;

    var_6 = distancesquared( var_3.origin, var_5.origin );

    if ( var_6 > var_2 * var_2 )
        return undefined;

    if ( var_0 && var_6 < level._id_2A3D._id_7DBA * level._id_2A3D._id_7DBA )
        return undefined;

    return var_5;
}

_id_7C71( var_0 )
{
    var_1 = [];

    foreach ( var_3 in var_0 )
    {
        if ( !isdefined( var_3._id_1CD0 ) )
            var_1[var_1.size] = var_3;
    }

    return var_1;
}

_id_7C72( var_0, var_1 )
{
    var_2 = 0;

    while ( var_2 < var_0.size )
    {
        if ( !isdefined( var_0[var_2]._id_2A3F ) )
        {
            var_0 = common_scripts\utility::_id_0F93( var_0, var_0[var_2] );
            continue;
        }

        if ( var_0[var_2]._id_2A3F == var_1 )
        {
            var_0 = common_scripts\utility::_id_0F93( var_0, var_0[var_2] );
            continue;
        }

        var_2++;
    }

    return var_0;
}

_id_423C( var_0, var_1 )
{
    return _id_423D( var_0, 1, var_1 );
}

_id_423F( var_0, var_1 )
{
    return _id_423D( var_0, 0, var_1 );
}

_id_40B7( var_0, var_1 )
{
    if ( isdefined( self._id_3791 ) && isalive( self._id_3791 ) )
    {
        if ( isdefined( self._id_37AD ) )
        {
            if ( isdefined( self._id_3791.team ) && self._id_37AD == self._id_3791.team )
                return undefined;

            if ( isdefined( self._id_3791._id_A636 ) && self._id_37AD == self._id_3791._id_A636 )
                return undefined;
        }

        return self._id_3791;
    }

    return undefined;
}

_id_431F( var_0, var_1 )
{
    if ( isdefined( self._id_378F ) && isalive( self._id_378F ) )
        return self._id_378F;

    return undefined;
}

_id_0CA9()
{
    return 1;
}

_id_2A4E( var_0, var_1 )
{
    return _id_2A4D( var_0, "name_" + var_1 );
}

_id_2A4D( var_0, var_1, var_2, var_3 )
{
    if ( !isalive( var_0 ) )
        return undefined;

    if ( !isdefined( var_0._id_2A3F ) )
        return undefined;

    if ( _id_95FE( var_0 ) )
        return undefined;

    var_4 = undefined;
    var_5 = "dds_" + var_0._id_2A3F + "_" + var_1;

    if ( isdefined( var_2 ) && var_1 == level._id_2A3D._id_9DB4 )
    {
        [var_7, var_4] = var_3 get_trigger_location_alias( var_5 );

        if ( isdefined( var_7 ) )
            var_5 = var_7;
    }

    if ( _func_344( var_5 ) )
        return var_5;

    return undefined;
}

_id_55D7( var_0 )
{
    for ( var_1 = 0; var_1 < level._id_2A3D._id_4DC6.size; var_1++ )
    {
        if ( level._id_2A3D._id_4DC6[var_1] == var_0 )
            return 1;
    }

    return 0;
}

_id_55AA()
{
    var_0 = [];
    var_0 = animscripts\battlechatter::_id_4087();
    return var_0.size > 0;
}

get_trigger_location_alias( var_0 )
{
    var_1 = undefined;
    var_2 = animscripts\battlechatter::_id_4087();

    if ( !isdefined( var_2 ) || var_2.size == 0 )
        return [ undefined, undefined ];

    var_3 = var_2[0];

    if ( var_3._id_5E5C.size == 0 )
        return [ undefined, var_3.classname ];

    foreach ( var_5 in var_3._id_5E5C )
    {
        var_1 = var_0 + "_" + var_5;

        if ( _func_344( var_1 ) )
            return [ var_1, var_3.classname ];
    }

    return [ var_1, var_3.classname ];
}

_id_2A4F( var_0 )
{
    var_1 = [];
    var_2 = getentarray( "actor_enemy_dog", "classname" );

    foreach ( var_4 in var_2 )
    {
        if ( _id_437E( var_4 ) == var_0 )
            var_1[var_1.size] = var_4;
    }

    var_6 = _id_0321::_id_4711();

    foreach ( var_4 in var_6 )
    {
        if ( _id_437E( var_4 ) == var_0 )
        {
            if ( _id_556A( var_4 ) )
                var_1[var_1.size] = var_4;
        }
    }

    var_9 = getentarray( "misc_turret", "classname" );

    foreach ( var_4 in var_9 )
    {
        if ( _id_437E( var_4 ) == var_0 )
        {
            if ( _id_562F( var_4 ) )
                var_1[var_1.size] = var_4;
        }
    }

    return var_1;
}

_id_437E( var_0 )
{
    if ( isdefined( var_0.team ) )
        return var_0.team;

    if ( isdefined( var_0._id_82B2 ) )
        return var_0._id_82B2;

    return "";
}

_id_556A( var_0 )
{
    if ( isdefined( var_0._id_01C8 ) && ( var_0._id_01C8 == "pdrone" || var_0._id_01C8 == "aerial_drone" || var_0._id_01C8 == "attack_drone_queen" || issubstr( var_0._id_01C8, "drone" ) ) )
        return 1;

    return 0;
}

_id_562F( var_0 )
{
    if ( var_0.classname == "misc_turret" && var_0 _meth_80D7() )
        return 1;

    return 0;
}

_id_2A4A( var_0, var_1 )
{
    var_2 = 0.0;
    var_3 = 3000;
    var_4 = var_1 == "allies";
    var_5 = 0;

    while ( common_scripts\utility::_id_3C77( "dds_running_" + var_0 ) )
    {
        var_6 = level.player;
        var_7 = _func_0CB( var_1 );
        var_8 = _func_0CB( var_0 );
        var_9 = _id_2A4F( var_0 );

        if ( var_0 == "allies" )
            var_8[var_8.size] = level.player;

        var_10 = 0;
        var_11 = 0;
        var_12 = 0;
        var_13 = 0;

        for ( var_14 = 0; var_14 < var_8.size + var_9.size; var_14++ )
        {
            var_15 = undefined;
            var_16 = 0;

            if ( var_14 >= var_8.size )
                var_16 = 1;

            if ( var_16 )
                var_15 = var_9[var_14 - var_8.size];
            else
                var_15 = var_8[var_14];

            if ( isdefined( var_15._id_00CE ) && var_15._id_00CE )
                continue;

            for ( var_17 = 0; var_17 < var_7.size; var_17++ )
            {
                if ( var_7.size >= 1 && _func_0A3( 1 ) < 0.5 )
                {
                    var_13++;
                    var_18 = var_7[var_17];

                    if ( var_18._id_00CA )
                        continue;

                    if ( var_18._id_2534 > 0.0 )
                        var_12 = 1;

                    var_19 = 0;

                    if ( distancesquared( var_18.origin, var_15.origin ) < 16000000 && var_18 _meth_81B9( var_15 ) )
                    {
                        var_19 = 1;
                        var_11 = 1;
                    }

                    if ( var_19 && distancesquared( var_18.origin, var_6.origin ) < 16000000 )
                    {
                        var_18 _id_2A5D( var_4, var_15 );

                        if ( var_16 )
                            continue;

                        var_18 _id_2A5C( var_4, var_15 );
                        var_10 = 1;

                        if ( gettime() > var_2 )
                        {
                            var_20 = undefined;

                            if ( var_18 _meth_8445( "TAG_EYE" ) != -1 )
                                var_20 = var_18 gettagorigin( "TAG_EYE" );
                            else
                                var_20 = var_18 gettagorigin( "J_head" );

                            var_21 = var_15.origin - var_20;
                            var_18 _id_8C57( var_15, var_21, var_4 );
                            var_18 _id_8056( var_15, var_21 );
                            var_2 = var_2 + var_3;
                        }

                        break;
                    }
                }
            }

            if ( var_10 )
                break;
        }

        if ( !var_4 && var_7.size > 0 && var_13 / var_7.size > 0.75 )
        {
            if ( !var_11 && var_11 != var_5 && var_12 )
                var_7[0] _id_2A56( "react_cantsee", var_4 );

            var_5 = var_11;
        }

        wait 2;
    }
}

_id_8056( var_0, var_1 )
{
    self._id_2A67 = var_0;
    self._id_2A66 = var_1;
    self._id_2A68 = self.origin;
}

_id_8C57( var_0, var_1, var_2 )
{
    var_3 = undefined;

    if ( !isdefined( self._id_2A67 ) )
    {
        self._id_2A67 = undefined;
        self._id_2A66 = undefined;
        return;
    }

    if ( var_0 != self._id_2A67 )
        return;

    if ( _func_211( self.origin, self._id_2A67.origin ) < 90000 )
        return;

    if ( _func_211( self.origin, self._id_2A68 ) > 10000 )
        return;

    var_4 = vectortoangles( self._id_2A66 )[1];
    var_5 = vectortoangles( var_1 )[1];
    var_6 = var_5 - var_4;

    if ( var_6 < -180 )
        var_6 = var_5 + 360 - var_4;

    if ( var_6 > 180 )
        var_6 = var_5 - 360 - var_4;

    if ( var_6 < -45.0 )
        var_3 = "RIGHT";

    if ( var_6 > 45.0 )
        var_3 = "LEFT";

    if ( isdefined( var_3 ) )
    {
        _id_2A56( "thrt_flank", var_2, self._id_2A67 );

        if ( var_3 == "RIGHT" )
            _id_2A56( "thrt_flankright", var_2, self._id_2A67, "" );

        if ( var_3 == "LEFT" )
            _id_2A56( "thrt_flankleft", var_2, self._id_2A67, "" );
    }
}

_id_2A50( var_0 )
{
    if ( !isdefined( level.player ) )
        return;

    var_1 = level.player getplayerangles();
    var_2 = anglestoforward( var_1 );
    var_3 = vectornormalize( var_2 );
    var_4 = level.player _meth_808F();
    var_5 = var_0 - var_4;
    var_6 = vectornormalize( var_5 );
    var_7 = vectordot( var_3, var_6 );
    var_8 = _func_0AA( var_7 );
    var_9 = _func_0E9( var_3, var_6 );
    var_10 = vectordot( var_9, anglestoup( var_1 ) );

    if ( var_10 < 0 )
        var_8 = var_8 * -1;

    var_11 = var_8 + 180;
    var_12 = 6;

    for ( var_13 = 15; var_13 < 375; var_13 = var_13 + 30 )
    {
        if ( var_11 < var_13 )
            break;

        var_12 = var_12 - 1;

        if ( var_12 < 1 )
            var_12 = 12;
    }

    return var_12;
}

_id_2A5D( var_0, var_1 )
{
    var_2 = "";

    if ( !isdefined( level.player ) )
        return;

    if ( _id_437E( self ) == level.player.team )
    {
        var_3 = level.player;
        var_4 = var_3.origin;
        var_5 = level.player.angles;
        var_6 = var_1.origin;
    }
    else
    {
        var_3 = self;
        var_4 = var_3.origin;
        var_5 = animscripts\battlechatter::_id_4662( var_3 );
        var_6 = var_1.origin;
    }

    if ( isdefined( var_1.type ) && var_1.type == "dog" || var_1.classname == "actor_enemy_dog" )
        _id_2A56( "react_dogs", var_0, var_1, var_2 );
    else if ( isdefined( var_1._id_563D ) && var_1._id_563D )
        _id_2A56( "react_boost_jumpers", var_0, var_1, var_2 );
    else if ( _id_556A( var_1 ) )
        _id_2A56( "react_drones", var_0, var_1, var_2 );
    else if ( isdefined( var_1._id_35D4 ) && var_1._id_35D4 )
        _id_2A56( "react_elites", var_0, var_1, var_2 );
    else if ( isdefined( var_1._id_0E94 ) && var_1._id_0E94 == "mech" || var_1.classname == "actor_enemy_mech" )
        _id_2A56( "react_ast", var_0, var_1, var_2 );
    else if ( isdefined( var_1._id_563F ) && var_1._id_563F )
        _id_2A56( "react_zipliners", var_0, var_1, var_2 );
    else if ( isdefined( var_1.primaryweapon ) && animscripts\shg_asm\soldier\common\shared::_id_560E( var_1.primaryweapon ) )
        _id_2A56( "react_sniper", var_0, var_1, var_2 );
    else if ( isdefined( var_1.primaryweapon ) && animscripts\shg_asm\soldier\common\shared::_id_557F( var_1.primaryweapon ) )
        _id_2A56( "react_flamethrower", var_0, var_1, var_2 );
    else if ( isdefined( var_1.primaryweapon ) && animscripts\shg_asm\soldier\common\shared::_id_55B8( var_1.primaryweapon ) )
        _id_2A56( "react_mg", var_0, var_1, var_2 );
    else if ( isdefined( var_1.primaryweapon ) && animscripts\shg_asm\soldier\common\shared::_id_5608( var_1.primaryweapon ) )
        _id_2A56( "react_shotgun", var_0, var_1, var_2 );
    else if ( _id_562F( var_1 ) )
        _id_2A56( "react_mmg", var_0, var_1, var_2 );
}

_id_2A5C( var_0, var_1 )
{
    var_2 = ( 0, 0, 0 );
    var_3 = ( 0, 0, 0 );
    var_4 = self;
    var_5 = "";

    if ( !isdefined( level.player ) )
        return;

    if ( self.team == level.player.team && !isdefined( var_1 ) )
        return;

    if ( self.team == level.player.team )
    {
        var_4 = level.player;
        var_3 = var_4.origin;
        var_6 = level.player.angles;
        var_2 = var_1.origin;

        if ( randomint( 100 ) > 50 )
            var_5 = var_4._id_2A3F;
    }
    else
    {
        var_4 = self;
        var_3 = var_4.origin;
        var_6 = animscripts\battlechatter::_id_4662( var_4 );
        var_2 = var_1.origin;
    }

    var_7 = distancesquared( var_2, var_3 );
    var_8 = var_2[2] - var_3[2];

    if ( var_1 _id_55AA() )
        _id_2A56( "trigger", var_0, var_1, var_5 );

    if ( var_7 < 200 )
        _id_2A56( "thrt_dist10", var_0, var_1, var_5 );
    else if ( var_7 < 500 )
        _id_2A56( "thrt_dist20", var_0, var_1, var_5 );
    else if ( var_7 < 1000 )
        _id_2A56( "thrt_dist30", var_0, var_1, var_5 );

    if ( var_1 animscripts\battlechatter::_id_56E7( 0 ) )
        _id_2A56( "thrt_exposed", var_0, var_1, var_5 );
    else
        _id_2A56( "thrt_open", var_0, var_1, var_5 );

    var_9 = animscripts\battlechatter::_id_4491( var_6, var_3, var_2 );
    var_10 = animscripts\battlechatter::_id_4493( var_9 );

    if ( var_8 > level._id_2A3D._id_4C39 )
    {
        if ( _id_0321::_id_9463( var_10 ) )
            var_10 = "0" + var_10;

        _id_2A56( "thrt_clockh" + var_10, var_0, var_1, var_5 );
    }

    if ( _id_0321::_id_9463( var_10 ) )
        var_10 = "0" + var_10;

    _id_2A56( "thrt_clock" + var_10, var_0, var_1, var_5 );

    if ( var_9 >= 45 && var_9 <= 135 )
        _id_2A56( "thrt_right", var_0, var_1, var_5 );
    else if ( var_9 > 135 && var_9 <= 225 )
        _id_2A56( "thrt_back", var_0, var_1, var_5 );
    else if ( var_9 >= 225 && var_9 <= 315 )
        _id_2A56( "thrt_left", var_0, var_1, var_5 );
    else
        _id_2A56( "thrt_front", var_0, var_1, var_5 );

    var_11 = animscripts\battlechatter::_id_4490( var_3, var_2 );
    var_12 = animscripts\battlechatter::_id_6745( var_11 );
    _id_2A56( "thrt_cardinal" + var_12, var_0, var_1, var_5 );
}

_id_72B0()
{
    if ( !isplayer( self ) )
        return;

    if ( !isdefined( level._id_2A3D ) )
        return;

    self._id_573F = 0;
    self._id_5A5E = 0;
    common_scripts\utility::_id_3799( "dds_killstreak" );
    common_scripts\utility::_id_3799( "dds_low_health" );
    thread _id_2A52();
    thread _id_2A6A();
    thread _id_2A55();
    self._id_2A3F = "player";

    while ( !isdefined( level._id_1EF4 ) )
        wait 0.1;

    self._id_269E = level._id_2A3D._id_269F[level._id_1EF4].label;
    level._id_2A3D._id_20D7[self._id_2A3F] = 0;
}

_id_2A55()
{
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        level common_scripts\utility::_id_3C9F( "dds_running_" + self.team );
        self waittill( "multikill" );
        _id_2A56( "multikill", self.team == "allies" );
    }
}

_id_2A6A()
{
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        level common_scripts\utility::_id_3C9F( "dds_running_" + self.team );
        wait 0.5;

        if ( self.health < self.maxhealth * 0.4 )
        {
            _id_2A56( "low_health", self.team == "allies" );
            common_scripts\utility::_id_379A( "dds_low_health" );
            thread _id_7D3B();
        }

        common_scripts\utility::_id_37A1( "dds_low_health" );
    }
}

_id_7D3B()
{
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        if ( self.health > self.maxhealth * 0.75 )
        {
            common_scripts\utility::_id_3796( "dds_low_health" );
            return;
        }

        wait 1;
    }
}

_id_2A52()
{
    self endon( "death" );
    self endon( "disconnect" );
    var_0 = _id_0321::_id_44AA( "dds_killstreak_kills", 3 );
    var_1 = _id_0321::_id_44AA( "dds_killstreak_timer", 10 );

    for (;;)
    {
        level common_scripts\utility::_id_3C9F( "dds_running_" + self.team );
        common_scripts\utility::_id_379C( "dds_killstreak" );
        self._id_5A5E++;

        if ( !self._id_573F )
        {
            self._id_573F = 1;
            thread _id_9B94( var_0, var_1 );
        }

        common_scripts\utility::_id_3796( "dds_killstreak" );
    }
}

_id_9B94( var_0, var_1 )
{
    var_2 = gettime() + var_1 * 1000;

    while ( gettime() < var_2 )
    {
        if ( self._id_5A5E >= var_0 )
        {
            _id_2A56( "killstreak", self.team == "allies" );
            self._id_5A5E = 0;
            var_2 = -1;
        }

        wait 0.1;
    }

    self._id_5A5E = 0;
    self._id_573F = 0;
}

_id_2A3E()
{
    waittillframeend;

    if ( !isdefined( level._id_2A3D ) )
        return;

    if ( !isalive( self ) )
        return;

    _id_2A4C();
    thread _id_2A69();
}

_id_2A4C()
{
    self._id_269E = level._id_2A3D._id_269F[self._id_A600].label;
    var_0 = 0;
    var_1 = 0;
    var_2 = _func_117( self.classname );

    if ( issubstr( var_2, "gideon" ) )
        self._id_2A3F = "gdn";
    else if ( issubstr( var_2, "carter" ) )
        self._id_2A3F = "ctr";
    else if ( issubstr( var_2, "joker" ) )
        self._id_2A3F = "jkr";
    else if ( issubstr( var_2, "cormack" ) )
        self._id_2A3F = "crk";
    else if ( issubstr( var_2, "knox" ) )
        self._id_2A3F = "knx";
    else if ( issubstr( var_2, "ilana" ) )
        self._id_2A3F = "iln";
    else if ( issubstr( var_2, "will" ) )
        self._id_2A3F = "wil";
    else if ( issubstr( var_2, "jackson" ) )
        self._id_2A3F = "jkn";
    else if ( issubstr( var_2, "ajani" ) )
        self._id_2A3F = "ajn";
    else if ( issubstr( var_2, "zussman" ) )
    {
        self._id_2A3F = "zsn";
        self.dds_playersquad = 1;
    }
    else if ( issubstr( var_2, "pierson" ) )
    {
        self._id_2A3F = "psn";
        self.dds_playersquad = 1;
    }
    else if ( issubstr( var_2, "turner" ) )
    {
        self._id_2A3F = "tlr";
        self.dds_playersquad = 1;
    }
    else if ( issubstr( var_2, "aiello" ) )
    {
        self._id_2A3F = "alo";
        self.dds_playersquad = 1;
    }
    else if ( issubstr( var_2, "stiles" ) )
    {
        self._id_2A3F = "sls";
        self.dds_playersquad = 1;
    }
    else if ( issubstr( var_2, "rousseau" ) )
        self._id_2A3F = "rous";
    else if ( issubstr( var_2, "crowley" ) )
        self._id_2A3F = "crow";
    else if ( issubstr( var_2, "vivian" ) )
        self._id_2A3F = "viv";
    else if ( issubstr( var_2, "howard" ) )
        self._id_2A3F = "how";
    else if ( self.team != "neutral" )
    {
        if ( isdefined( level._id_2A3D._id_269F[self._id_A600] ) )
        {
            var_1 = 1;
            var_0 = level._id_2A3D._id_269F[self._id_A600]._id_005C % level._id_2A3D._id_269F[self._id_A600]._id_606C;
            self._id_2A3F = level._id_2A3D._id_269F[self._id_A600].label + var_0;
            level._id_2A3D._id_269F[self._id_A600]._id_005C++;
        }
        else
        {

        }
    }
    else
    {

    }

    if ( isdefined( self._id_2A3F ) && !var_1 )
        level._id_2A3D._id_20D7[self._id_2A3F] = 0;

    if ( isdefined( self._id_2A3F ) && !animscripts\battlechatter::_id_1675() )
        self._id_683D = var_0 + 1;

    return;
}

_id_2A69()
{
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 );

        if ( isdefined( var_1 ) && isdefined( var_1.team ) && self.team == var_1.team )
            _id_2A56( "react_friendly_fire", self.team == "allies" );

        if ( isdefined( var_1 ) && isdefined( var_1.team ) && var_4 == "MOD_RIFLE_BULLET" && _id_4133( var_1 ) == "iw5_em1_sp" )
            _id_2A56( "react_em1", self.team == "allies" );
    }
}

_id_4133( var_0 )
{
    var_1 = "";

    if ( isplayer( var_0 ) )
    {
        var_1 = var_0 getcurrentweapon();
        var_1 = _func_05F( var_1 );
    }
    else if ( isdefined( var_0.primaryweapon ) )
        var_1 = _func_05F( var_0.primaryweapon );

    if ( !isdefined( var_1 ) )
        var_1 = "none";

    return var_1;
}

_id_A0C2( var_0 )
{
    if ( !_id_555E() )
        return;

    self._id_2A45 = var_0;
}

_id_A090( var_0, var_1 )
{
    if ( !_id_555E() )
        return;

    self._id_2A45 = var_0;

    if ( isplayer( var_0 ) )
    {
        switch ( var_1 )
        {
            case "MOD_IMPACT":
            case "MOD_GRENADE_SPLASH":
                return;
        }

        if ( self.team == var_0.team )
            self notify( "dds_friendly_fire" );
        else if ( self.team == "neutral" )
            _id_2A56( "civ_fire", var_0.team == "allies" );
    }
}

_id_388E()
{
    self endon( "death" );
    self endon( "removed from battleChatter" );

    if ( !_id_555E() )
        return;

    if ( !isdefined( self._id_010D ) )
        return;

    if ( !animscripts\battlechatter::_id_575C() )
        return;

    if ( !animscripts\battlechatter_ai::_id_660C() )
        return;

    var_0 = _id_4267( "order_combatmove" );

    if ( isdefined( var_0 ) )
        _id_2A56( "order_suppress", self.team == "allies", undefined, var_0._id_2A3F );
    else
        _id_2A56( "order_suppress", self.team == "allies" );

    var_0 = _id_4267( "order_kill_command" );

    if ( isdefined( var_0 ) )
        _id_2A56( "order_kill_command", self.team == "allies", undefined, var_0._id_2A3F );
    else
        _id_2A56( "order_kill_command", self.team == "allies" );

    var_0 = _id_4267( "order_flush" );

    if ( isdefined( var_0 ) )
        _id_2A56( "order_flush", self.team == "allies", undefined, var_0._id_2A3F );
    else
        _id_2A56( "order_flush", self.team == "allies" );
}

_id_3891( var_0 )
{
    self endon( "death" );
    self endon( "removed from battleChatter" );

    if ( !_id_555E() )
        return;

    if ( !isdefined( self._id_010D ) )
        return;

    var_1 = distance( self.origin, self._id_010D.origin );

    if ( !animscripts\battlechatter::_id_575C() )
        return;

    if ( !animscripts\battlechatter_ai::_id_660C() )
        return;

    if ( self._id_2534 > 0.0 )
    {
        if ( var_0 )
        {
            var_2 = _id_4267( "order_coverme" );

            if ( isdefined( var_2 ) )
                _id_2A56( "order_coverme", self.team == "allies", undefined, var_2._id_2A3F );
            else
                _id_2A56( "order_coverme", self.team == "allies" );

            var_2 = _id_4267( "order_combatmove" );

            if ( isdefined( var_2 ) )
                _id_2A56( "order_combatmove", self.team == "allies", undefined, var_2._id_2A3F );
            else
                _id_2A56( "order_combatmove", self.team == "allies" );
        }

        _id_388E();
    }
    else if ( animscripts\battlechatter_ai::_id_660D() )
    {
        var_2 = _id_4267( "order_noncombatmove" );

        if ( isdefined( var_2 ) )
            _id_2A56( "order_noncombatmove", self.team == "allies", undefined, var_2._id_2A3F );
        else
            _id_2A56( "order_noncombatmove", self.team == "allies" );
    }
}

_id_4267( var_0 )
{
    var_1 = _id_42F6( var_0 );

    if ( self.team == level.player.team )
    {
        if ( !isdefined( var_1 ) )
            var_1 = level.player;
        else if ( randomint( 100 ) < 50 )
            var_1 = level.player;
    }

    return var_1;
}

_id_42F6( var_0 )
{
    var_1 = undefined;
    var_2 = undefined;

    if ( self.team == "allies" )
        var_2 = _id_3B6D( level._id_2A3D._id_2049, var_0 );
    else
        var_2 = _id_3B6D( level._id_2A3D._id_204A, var_0 );

    if ( !isdefined( var_2 ) )
        return undefined;

    var_3 = var_2._id_7F3E;

    if ( self.team == "allies" )
        var_2 = _id_3B6D( level._id_2A3D._id_2049, var_3 );
    else
        var_2 = _id_3B6D( level._id_2A3D._id_204A, var_3 );

    if ( !isdefined( var_2 ) )
        return undefined;

    var_4 = spawnstruct();
    var_4._id_204F = var_3;
    var_4._id_378F = self;
    var_4._id_37AC = self.origin;
    var_4._id_37AD = self.team;
    var_4._id_566C = self.team == "allies";
    var_1 = var_4 [[ var_2._id_436F ]]( isdefined( var_2._id_7F3E ), var_2._id_90BF );
}

_id_2176( var_0, var_1 )
{
    if ( isdefined( self._id_2A45 ) && isdefined( self._id_2A45._id_2A45 ) )
    {
        if ( self == self._id_2A45._id_2A45 )
            return "kill_dmg_" + var_1;
    }

    return var_0;
}

_id_2A59( var_0, var_1 )
{
    if ( !_id_555E() )
        return;

    if ( !isdefined( self._id_0066 ) )
        return;

    if ( isdefined( self._id_2A45 ) && isdefined( self.team ) )
    {
        if ( isdefined( self._id_2A45.team ) && ( self._id_2A45.team == self.team || self.team == "neutral" ) )
            return;
        else if ( isdefined( self._id_2A45._id_A636 ) && self._id_2A45._id_A636 == self.team )
            return;
    }

    var_2 = 0;

    if ( !isdefined( var_1 ) )
    {
        switch ( self._id_0066 )
        {
            case "MOD_DROWN":
            case "MOD_HIT_BY_OBJECT":
            case "MOD_TRIGGER_HURT":
            case "MOD_SUICIDE":
            case "MOD_FALLING":
            case "MOD_TELEFRAG":
            case "MOD_CRUSH":
            case "MOD_BURNED":
            case "MOD_BURNED_OVER_TIME":
                break;
            case "MOD_BAYONET":
            case "MOD_PROJECTILE_SPLASH":
            case "MOD_PROJECTILE":
            case "MOD_UNKNOWN":
                break;
            case "MOD_MELEE":
                _id_2A56( _id_2176( "kill_melee", "melee" ), var_0 );
                break;
            case "MOD_GRENADE":
            case "MOD_GRENADE_SPLASH":
            case "MOD_EXPLOSIVE":
                _id_2A56( "kill_explo", var_0 );
                break;
            case "MOD_PISTOL_BULLET":
            case "MOD_RIFLE_BULLET":
                if ( animscripts\shg_asm\soldier\common\shared::_id_560E( self._id_006C ) )
                {
                    _id_2A56( _id_2176( "react_sniper", "shot" ), !var_0 );
                    var_2 = 1;
                    break;
                }
                else
                {
                    _id_2A56( _id_2176( "kill_confirm", "shot" ), var_0 );
                    var_2 = 1;
                    break;
                }
            case "MOD_HEAD_SHOT":
                var_2 = 1;
                break;
            default:
                break;
        }

        if ( level.player _meth_8214( self.origin, 65, 500 ) && _func_07F( self.origin + ( 0, 0, 30 ), level.player geteye(), 0, level.player ) )
            _id_2A56( "act_dying", var_0 );
        else
            _id_2A56( "act_dying_offscreen", var_0 );
    }
    else
    {
        _id_2A56( var_1, var_0 );
        var_2 = 1;
    }

    if ( isplayer( self._id_1180 ) && var_2 )
        self._id_1180 common_scripts\utility::_id_379A( "dds_killstreak" );
}

_id_2A57()
{
    var_0 = self.team == "allies";
    _id_2A56( "casualty", var_0 );
    thread _id_2A60( self.team );
}

_id_2A60( var_0 )
{
    if ( isdefined( level._id_2A3D._id_7C12[var_0] ) )
    {
        level._id_2A3D._id_7C12[var_0] = gettime() + 5000.0;
        return;
    }

    var_1 = _func_0CB( var_0 );
    var_2 = var_1.size;
    var_3 = 0;
    level._id_2A3D._id_7C12[var_0] = gettime() + 5000.0;

    while ( gettime() < level._id_2A3D._id_7C12[var_0] )
    {
        var_1 = _func_0CB( var_0 );

        if ( var_1.size > var_2 )
            var_3 = var_3 + ( var_1.size - var_2 );

        if ( var_3 >= 1 )
        {
            var_1[0] _id_2A56( "order_reinforce", var_0 == "allies" );
            break;
        }

        var_2 = var_1.size;
        waitframe();
    }

    level._id_2A3D._id_7C12[var_0] = undefined;
}

_id_2A58( var_0, var_1, var_2 )
{
    if ( !_id_555E() )
        return;

    if ( !var_2 )
    {
        switch ( var_0 )
        {
            case "willy_pete_80s_sp":
            case "willy_pete_sp":
                _id_2A56( "smokeout", var_1 );
                break;
            case "emp_grenade_sp":
                _id_2A56( "empout", var_1 );
                break;
            case "vc_grenade_sp":
            case "molotov_sp":
            case "claymore_80s_sp":
            case "claymore_sp":
            case "m8_white_smoke_sp":
            case "flash_grenade_80s_sp":
            case "flash_grenade_sp":
                break;
            case "frag_grenade_future_sp":
            case "frag_grenade_80s_sp":
            case "frag_grenade_sp":
            default:
                _id_2A56( "fragout", var_1 );
                break;
        }
    }
    else
        _id_2A56( "frag_throwback", var_1 );
}

_id_2A5A( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
    {
        _id_2A56( "reload", var_1 );
        return;
    }
    else if ( self _meth_82F6() > 0 )
        return;

    switch ( var_0 )
    {
        case "crossbow_explosive_alt_sp":
        case "crossbow_vzoom_alt_sp":
        case "crossbow_80s_sp":
        case "crossbow_sp":
            break;
        default:
            _id_2A56( "reload", var_1 );
            break;
    }
}

_id_2A56( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( level._id_2A3D ) )
        return;

    if ( !common_scripts\utility::_id_3C77( "dds_running_allies" ) && var_1 )
        return;

    if ( !common_scripts\utility::_id_3C77( "dds_running_axis" ) && !var_1 )
        return;

    if ( var_1 && !isdefined( level._id_2A3D._id_08C0[var_0] ) )
    {
        if ( _id_0321::_id_44AA( "dds_logErrorsAndRequests" ) )
        {

        }

        {

        }
    }
    else
    {
        if ( !var_1 && !isdefined( level._id_2A3D._id_08C1[var_0] ) )
        {
            if ( _id_0321::_id_44AA( "dds_logErrorsAndRequests" ) )
            {

            }

            return;
        }

        if ( !var_1 )
        {
            if ( level._id_2A3D._id_08C1[var_0].size > level._id_2A3D._id_6040 )
                return;
        }
        else if ( level._id_2A3D._id_08C0[var_0].size > level._id_2A3D._id_6040 )
            return;

        var_4 = spawnstruct();
        var_4._id_204F = var_0;
        var_4._id_378F = self;
        var_4._id_37AE = var_2;
        var_4._id_37AC = self.origin;
        var_4._id_37AD = self.team;
        var_4._id_23B7 = 0;
        var_4._id_7754 = 0;
        var_4._id_3791 = self._id_2A45;
        var_4._id_566C = var_1;
        var_4._id_6C16 = var_3;

        if ( !var_1 )
        {
            var_5 = _id_3B6D( level._id_2A3D._id_204A, var_0 );

            if ( !isdefined( var_5 ) )
                return;

            var_4.duration = var_5.duration;
            var_4._id_204B = var_5._id_0BB6;
            level._id_2A3D._id_08C1[var_0][level._id_2A3D._id_08C1[var_0].size] = var_4;
            return;
        }

        var_5 = _id_3B6D( level._id_2A3D._id_2049, var_0 );

        if ( !isdefined( var_5 ) )
            return;

        var_4.duration = var_5.duration;
        var_4._id_204B = var_5._id_0BB6;
        level._id_2A3D._id_08C0[var_0][level._id_2A3D._id_08C0[var_0].size] = var_4;
    }
}

_id_2A5B( var_0, var_1, var_2, var_3 )
{
    var_0._id_2050 = var_3;
    var_0._id_7754 = 0;

    if ( var_3 == "grenade_rspns" && isdefined( var_0._id_378F ) && isdefined( var_0._id_378F.grenade ) && isdefined( var_0._id_378F.grenade._id_6C54 ) && isdefined( var_0._id_378F.grenade._id_6C54.team != var_0._id_37AD ) )
        return;

    if ( !var_0._id_566C )
    {
        var_4 = _id_3B6D( level._id_2A3D._id_204A, var_0._id_2050 );

        if ( !isdefined( var_4 ) )
            return;

        var_0.duration = var_4.duration;
        var_0._id_204B = var_4._id_0BB6;
        level._id_2A3D._id_08C1[var_0._id_2050][level._id_2A3D._id_08C1[var_0._id_2050].size] = var_0;
    }
    else
    {
        var_4 = _id_3B6D( level._id_2A3D._id_2049, var_0._id_2050 );

        if ( !isdefined( var_4 ) )
            return;

        var_0.duration = var_4.duration;
        var_0._id_204B = var_4._id_0BB6;
        level._id_2A3D._id_08C0[var_0._id_2050][level._id_2A3D._id_08C0[var_0._id_2050].size] = var_0;
    }
}

_id_3B6D( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        if ( var_0[var_2].name == var_1 )
            return var_0[var_2];
    }

    return undefined;
}

_id_2A64( var_0 )
{
    var_1 = level.player;
    var_2 = [];
    var_3 = [];

    for ( var_4 = 0; var_4 < var_0.size; var_4++ )
    {
        var_5 = distancesquared( var_1.origin, var_0[var_4]._id_37AC );
        var_2[var_2.size] = var_5;
        var_3[var_3.size] = var_4;
    }

    var_6 = undefined;

    for ( var_4 = 0; var_4 < var_2.size - 1; var_4++ )
    {
        if ( var_2[var_4] <= var_2[var_4 + 1] )
            continue;

        var_6 = var_2[var_4];
        var_2[var_4] = var_2[var_4 + 1];
        var_2[var_4 + 1] = var_6;
        var_6 = var_3[var_4];
        var_3[var_4] = var_3[var_4 + 1];
        var_3[var_4 + 1] = var_6;
    }

    var_7 = [];

    for ( var_4 = 0; var_4 < var_3.size; var_4++ )
        var_7[var_4] = var_0[var_3[var_4]];

    return var_7;
}

_id_2A65( var_0 )
{
    return var_0;
}

_id_2A63( var_0 )
{
    return var_0;
}

_id_A936()
{
    self._id_57A3 = 0;
    self._id_5BD5 = -1;

    for (;;)
    {
        self waittill( "reload_start" );
        _id_2A5A( self getcurrentweapon(), self.team == "allies" );
    }
}

_id_29D0( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( self._id_0065 == var_0 )
        return 1;

    if ( !isdefined( var_1 ) )
        return 0;

    if ( self._id_0065 == var_1 )
        return 1;

    if ( !isdefined( var_2 ) )
        return 0;

    if ( self._id_0065 == var_2 )
        return 1;

    if ( !isdefined( var_3 ) )
        return 0;

    if ( self._id_0065 == var_3 )
        return 1;

    if ( !isdefined( var_4 ) )
        return 0;

    if ( self._id_0065 == var_4 )
        return 1;

    if ( !isdefined( var_5 ) )
        return 0;

    if ( self._id_0065 == var_5 )
        return 1;

    if ( !isdefined( var_6 ) )
        return 0;

    if ( self._id_0065 == var_6 )
        return 1;

    if ( !isdefined( var_7 ) )
        return 0;

    if ( self._id_0065 == var_7 )
        return 1;

    if ( !isdefined( var_8 ) )
        return 0;

    if ( self._id_0065 == var_8 )
        return 1;

    if ( !isdefined( var_9 ) )
        return 0;

    if ( self._id_0065 == var_9 )
        return 1;

    if ( !isdefined( var_10 ) )
        return 0;

    if ( self._id_0065 == var_10 )
        return 1;

    return 0;
}

_id_7210()
{
    if ( !_id_29D0( "head", "helmet" ) )
    {
        if ( !self._id_0076 )
        {
            if ( isdefined( self.team ) )
                _id_2A59( self.team != "allies" );
        }
    }
    else if ( isdefined( self.team ) )
        _id_2A59( self.team != "allies", "headshot" );
}
