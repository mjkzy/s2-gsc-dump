// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_51FA()
{
    if ( !isdefined( level._id_1EF4 ) )
        level._id_1EF4 = "american";

    _id_475C();
    _id_02D4::_id_5DF0();
}

_id_475C()
{
    if ( isdefined( level._id_3140 ) )
        return;

    var_0 = _id_02D4::_id_41FD();
    level.player _id_02D4::_id_865E();
    level._id_4B33 = 0;
    _id_02D4::_id_1EF4( "xslice" );
    _id_02D4::_id_6F75( "sanfran_b", "sanfran" );
    _id_02D4::_id_6F75( "aachen_b", "aachen" );
    _id_02D4::_id_5DEE( "dunkirk", "m1garand_sp", "m1911_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_infantry_view_arms" );
    _id_02D4::_id_5DEE( "transport_ship", "m1garand_sp", "m1911_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_infantry_view_arms_org1_bm2", 0 );
    _id_02D4::_id_5DEE( "normandy", "m1garand_sp", "m1911_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_infantry_view_arms_org1_bm2", 2 );
    _id_02D4::_id_5DEE( "cobra", "m1garand_sp_bayonet", "m1911_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_infantry_view_arms_org1_mm3", 2 );
    _id_02D4::_id_5DEE( "marigny", "thompson_sp", "m1911_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_infantry_view_arms_org1_mm3", 2 );
    _id_02D4::_id_5DEE( "train", "greasegun_sp_suppressed", "model21_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_infantry_view_arms_org1_mm3", 2 );
    _id_02D4::_id_5DEE( "paris", "m1garand_sp", "bar_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_ger_rousseau_view_arms", 0 );
    _id_02D4::_id_5DEE( "aachen", "thompson_sp", "bazooka_straight", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_infantry_view_arms_org1_mm3", 2 );
    _id_02D4::_id_5DEE( "aachen_b", "thompson_sp", "bazooka_straight", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_infantry_view_arms_org1_mm3", 2 );
    _id_02D4::_id_5DEE( "hurtgen", "m1a1_sp", "m1911_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_infantry_view_arms_org1_mm3", 2 );
    _id_02D4::_id_5DEE( "hill", "m1a1_sp", "m1911_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_infantry_view_arms_org1_mm3", 2 );
    _id_02D4::_id_5DEE( "bulge", "leeenfield_sp", "m1garand_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_winterdaniels_view_arms", 0 );
    _id_02D4::_id_5DEE( "taken", "bar_sp", "m1a1_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa", "player_usa_winterdaniels_view_arms", 2 );
    _id_02D4::_id_5DEE( "remagen", "m1a1_sp", "bar_sp", undefined, "grenade_frag_usa", "grenade_smoke_usa_remagen", "player_usa_remagendaniels_view_arms", 2 );
    _id_02D4::_id_5DEE( "labor_camp", "m1garand_sp", "m1911_sp", undefined, undefined, undefined, "player_usa_remagendaniels_view_arms" );
    _id_02D4::_id_5DEE( "firingrange_s1", "iw5_asm1_sp+variablereddot", "iw5_titan45_sp", undefined, "tracking_grenade_var", "paint_grenade_var", "viewhands_sentinel" );
    _id_02D4::_id_5DEE( "seoul", "iw5_himar_sp+himarscope", "iw5_titan45_sp", undefined, "tracking_grenade_var", "paint_grenade_var", "viewhands_marines_mitchell" );
    _id_02D4::_id_5DEE( "recovery", "iw5_bal27_sp+silencer01+variablereddot", "iw5_titan45_sp+silencerpistol", undefined, "fraggrenade", "flash_grenade", "viewhands_atlas_pmc_smp" );
    _id_02D4::_id_5DEE( "lagos", "iw5_asm1_sp+variablereddot", "iw5_uts19_sp", undefined, "fraggrenade", "flash_grenade", "viewhands_atlas_pmc_smp" );
    _id_02D4::_id_5DEE( "fusion", "iw5_bal27_sp+glsp+variablereddot", "iw5_em1_sp+opticsreddot", undefined, "fraggrenade", "flash_grenade", "viewhands_atlas_pmc_smp" );
    _id_02D4::_id_5DEE( "detroit", "iw5_bal27_sp+silencer01+variablereddot", undefined, undefined, "fraggrenade", "flash_grenade", "viewhands_atlas_military" );
    _id_02D4::_id_5DEE( "greece", "iw5_titan45_sp+opticsreddot+silencerpistol", undefined, undefined, "fraggrenade", "flash_grenade", "viewhands_atlas_military" );
    _id_02D4::_id_5DEE( "betrayal", "iw5_sn6_sp+opticsreddot", undefined, undefined, undefined, undefined, "viewhands_atlas_military_smp" );
    _id_02D4::_id_5DEE( "irons_estate", "iw5_kf5singleshot_sp+opticsreddot+silencer01", "iw5_pbwsingleshot_sp+silencerpistol", undefined, undefined, undefined, "viewhands_sentinel_udt_mitchell" );
    _id_02D4::_id_5DEE( "crash", "iw5_hbra3_sp+opticstargetenhancer", "iw5_kf5_sp", undefined, "fraggrenade", "flash_grenade", "viewhands_sentinel_arctic_mitchell" );
    _id_02D4::_id_5DEE( "lab", "iw5_unarmed", undefined, undefined, "fraggrenade", "flash_grenade", "viewhands_player_sentinel" );
    _id_02D4::_id_5DEE( "sanfran", "iw5_hbra3_sp+opticsacog2", "iw5_microdronelauncher_sp", undefined, "fraggrenade", "flash_grenade", "viewhands_player_sentinel" );
    _id_02D4::_id_5DEE( "sanfran_b", "iw5_hbra3_sp+opticsacog2", "iw5_microdronelauncher_sp", undefined, "fraggrenade", "flash_grenade", "viewhands_player_sentinel" );
    _id_02D4::_id_5DEE( "df_baghdad", "iw5_asm1_sp+variablereddot", "iw5_em1_sp+opticsreddot", undefined, "fraggrenade", "flash_grenade", "viewhands_sentinel_pilot_mitchell" );
    _id_02D4::_id_5DEE( "captured", "iw5_titan45onearm_sp", undefined, undefined, undefined, undefined, "viewhands_atlas_mitchell_prosthetic_smashed" );
    _id_02D4::_id_5DEE( "finale", "iw5_unarmedfinale", undefined, undefined, undefined, undefined, "viewhands_sentinel_mitchell_prosthetic_smashed" );
    _id_02D4::_id_2BAC();
}

#using_animtree("player");

_id_5244()
{
    if ( !isdefined( level._id_80CD ) )
    {
        level._id_80CD = [];
        level._id_80C8 = [];
    }

    if ( !isdefined( level._id_80CD["player_world_body"] ) )
    {
        level._id_80CD["player_world_body"] = "player_generic_world_body";
        level._id_80C8["player_world_body"] = #animtree;
    }

    if ( !isdefined( level._id_80CD["player_world_arms"] ) )
    {
        level._id_80CD["player_world_arms"] = "player_generic_world_arms";
        level._id_80C8["player_world_arms"] = #animtree;
    }
}
