// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_1034( var_0, var_1, var_2 )
{
    var_3 = anim._id_9329[var_0][var_1]._id_9C80.size;
    var_4 = undefined;

    for ( var_5 = 0; var_5 < var_3; var_5++ )
    {
        var_6 = anim._id_9329[var_0][var_1]._id_9C80[var_5];

        if ( var_6["table"] == var_2["table"] && var_6["to"] == var_2["to"] )
        {
            var_4 = var_5;
            break;
        }
    }

    if ( !isdefined( var_4 ) )
        anim._id_9329[var_0][var_1]._id_9C80[var_3] = var_2;
    else if ( !animscripts\shg_asm\asm_interface::_id_1059( var_2["alias"] ) )
        anim._id_9329[var_0][var_1]._id_9C80[var_4]["alias"] = common_scripts\utility::_id_0F73( anim._id_9329[var_0][var_1]._id_9C80[var_4]["alias"], var_2["alias"] );
}

_id_1033( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( !isdefined( anim._id_9329[var_0][var_1] ) )
    {
        var_3 = spawnstruct();
        var_3.name = var_1;
        var_3._id_552A = var_2;
        anim._id_9329[var_0][var_1] = var_3;
    }

    if ( !isdefined( anim._id_9329[var_0][var_1]._id_9C80 ) )
        anim._id_9329[var_0][var_1]._id_9C80 = [];

    if ( !isdefined( anim._id_9329[var_0][var_1]._id_0BBC ) )
        anim._id_9329[var_0][var_1]._id_0BBC = [];
}

_id_1061( var_0 )
{
    var_1 = "sp/anim_table/" + var_0 + "_states.csv";

    if ( !_func_1B2( var_1 ) )
        return;

    if ( !isdefined( anim._id_9329 ) )
        anim._id_9329 = [];

    if ( !isdefined( anim._id_9329[var_0] ) )
        anim._id_9329[var_0] = [];
    else
        return;

    anim._id_5DEC = 1;

    for ( var_2 = _func_27A( var_1 ) - 1; var_2 >= 0; var_2-- )
    {
        var_3 = [];

        for ( var_4 = 0; var_4 < 6; var_4++ )
        {
            var_5 = _func_1AE( var_1, var_2, var_4 );

            if ( isdefined( var_5 ) && var_5 != "" )
                var_3[var_3.size] = var_5;
        }

        if ( var_3.size == 2 )
        {
            var_6 = var_3[0];
            var_7 = var_3[1];
            _id_1033( var_0, var_6 );

            if ( !isdefined( anim._id_9329[var_0][var_6]._id_0BBC ) )
                anim._id_9329[var_0][var_6]._id_0BBC = [];

            anim._id_9329[var_0][var_6]._id_0BBC[anim._id_9329[var_0][var_6]._id_0BBC.size] = var_7;
        }
        else if ( var_3.size == 4 )
        {
            var_6 = var_3[0];
            var_8 = var_3[1];
            var_7 = var_3[2];
            var_9 = _func_0AD( var_3[3] );
            _id_1033( var_0, var_6 );
            _id_1033( var_0, var_8 );
            var_10 = [];
            var_10["table"] = anim._id_9329[var_0][var_8];
            var_10["from"] = var_6;
            var_10["to"] = var_8;

            if ( animscripts\shg_asm\asm_interface::_id_1059( var_7 ) )
                var_10["alias"] = var_7;
            else
                var_10["alias"] = [ var_7 ];

            var_10["blendTime"] = var_9;
            _id_1034( var_0, var_6, var_10 );
        }
        else if ( var_3.size == 6 )
        {
            var_6 = var_3[0];
            var_11 = var_3[1];
            var_8 = var_3[2];
            var_7 = var_3[3];
            var_9 = _func_0AD( var_3[4] );
            var_12 = _func_0AD( var_3[5] );
            _id_1033( var_0, var_6 );
            _id_1033( var_0, var_11, 1 );
            _id_1033( var_0, var_8 );

            if ( !isdefined( anim._id_9329[var_0][var_11]._id_0BBC ) )
                anim._id_9329[var_0][var_11]._id_0BBC = [];

            var_13 = 0;

            for ( var_14 = 0; var_14 < anim._id_9329[var_0][var_11]._id_0BBC.size; var_14++ )
            {
                if ( anim._id_9329[var_0][var_11]._id_0BBC[var_14] == var_7 )
                    var_13 = 1;
            }

            if ( !var_13 )
                anim._id_9329[var_0][var_11]._id_0BBC[anim._id_9329[var_0][var_11]._id_0BBC.size] = var_7;

            var_15 = [];
            var_15["table"] = anim._id_9329[var_0][var_11];
            var_15["from"] = var_6;
            var_15["to"] = var_11;
            var_15["alias"] = "#BLEND";
            var_15["blendTime"] = var_9;
            _id_1034( var_0, var_6, var_15 );
            var_16 = [];
            var_16["table"] = anim._id_9329[var_0][var_8];
            var_16["from"] = var_6;
            var_16["to"] = var_8;
            var_16["alias"] = "#BLEND";
            var_16["blendTime"] = var_12;
            _id_1034( var_0, var_11, var_16 );
        }
    }

    anim._id_5DEC = undefined;
}

_id_1060( var_0, var_1 )
{
    var_2 = "sp/anim_table/" + var_0 + "_alias.csv";

    if ( !_func_1B2( var_2 ) )
        return;

    if ( !isdefined( anim._id_0BB8 ) )
        anim._id_0BB8 = [];

    if ( isdefined( anim._id_0BB8[var_0] ) )
        return;

    anim._id_0BB8[var_0] = [];
    anim._id_0BB9 = [];
    var_3 = _func_27A( var_2 );
    var_4 = _func_27B( var_2 );
    var_5 = 0;
    var_6 = [];

    for ( var_7 = 1; var_7 < var_4; var_7++ )
    {
        var_8 = _func_1AE( var_2, 0, var_7 );
        var_6[var_6.size] = var_8;
    }

    for ( anim._id_0BB9[var_0] = var_6; var_3 > 0; var_3-- )
    {
        var_9 = [];
        var_10 = [];

        for ( var_7 = 0; var_7 < var_4; var_7++ )
        {
            var_8 = _func_1AE( var_2, var_3, var_7 );

            if ( var_7 == 0 )
            {
                var_9["alias"] = var_8;
                continue;
            }

            var_10[var_10.size] = var_8;
        }

        var_11 = var_9["alias"];

        for ( var_12 = 0; var_12 < var_10.size; var_12++ )
        {
            var_13 = var_10[var_12];
            var_14 = var_6[var_12];

            if ( var_13 == "" )
                continue;

            if ( var_13 == "#BLEND" )
            {
                anim._id_0BB8[var_0][var_11][var_14] = var_13;
                continue;
            }

            var_15 = _func_2CB( var_1, var_13 );

            if ( !isdefined( var_15 ) )
                continue;

            if ( !isdefined( anim._id_0BB8[var_0][var_11] ) )
                anim._id_0BB8[var_0][var_11] = [];

            if ( !isdefined( anim._id_0BB8[var_0][var_11][var_14] ) )
                anim._id_0BB8[var_0][var_11][var_14] = [];

            anim._id_0BB8[var_0][var_11][var_14] = var_15;
            var_5++;
        }
    }
}

_id_1062( var_0, var_1 )
{
    _id_1060( var_0, var_1 );
    _id_1061( var_0 );

    if ( self._id_0F48 != "civilian" )
        _id_1063( var_0, var_1 );
}

_id_1063( var_0, var_1 )
{
    var_2 = 0;
    var_3 = 1;
    var_4 = 2;
    var_5 = 3;
    var_6 = 4;
    var_7 = "";

    if ( var_0 == "soldier" )
        var_7 = "sp/anim_table/traversal_data.csv";
    else if ( var_0 == "dog" )
        var_7 = "sp/anim_table/dog_traversal_data.csv";

    if ( var_7 == "" || !_func_1B2( var_7 ) )
        return;

    if ( isdefined( anim._id_9D05[var_0] ) )
        return;

    anim._id_9D05[var_0] = [];

    for ( var_8 = _func_27A( var_7 ); var_8 >= 0; var_8-- )
    {
        var_9 = _func_1AE( var_7, var_8, var_2 );

        if ( isdefined( var_9 ) && var_9 != "" )
        {
            var_10 = _func_1AE( var_7, var_8, var_3 );
            var_11 = _id_910C( var_10, "#", var_1 );

            if ( var_11.size == 0 )
            {

            }

            var_12 = _func_1AE( var_7, var_8, var_4 );
            var_13 = _id_910C( var_12, "#", var_1 );
            var_14 = [];
            var_14["traversal_anims"] = var_11;
            var_14["traversal_exit_anims"] = var_13;
            var_14["project"] = _func_1AE( var_7, var_8, var_5 );
            var_14["type"] = _func_1AE( var_7, var_8, var_6 );
            anim._id_9D05[var_0][var_9] = var_14;
        }
    }
}

_id_910C( var_0, var_1, var_2 )
{
    var_3 = [];

    if ( isdefined( var_0 ) && var_0 != "" )
    {
        var_4 = strtok( var_0, var_1 );

        foreach ( var_6 in var_4 )
        {
            if ( var_6 == "undefined" )
            {
                var_3[var_3.size] = var_6;
                continue;
            }

            var_7 = _func_2CB( var_2, var_6 );

            if ( isdefined( var_7 ) )
            {
                var_3[var_3.size] = var_7;
                continue;
            }
        }
    }

    return var_3;
}

_id_9465( var_0, var_1, var_2 )
{
    var_3 = strtok( var_0, var_1 );
    var_4 = var_3[0];

    for ( var_5 = 1; var_5 < var_3.size; var_5++ )
        var_4 = var_4 + var_2 + var_3[var_5];

    return var_4;
}

_id_910D( var_0, var_1 )
{
    var_2 = [];

    if ( isdefined( var_0 ) && var_0 != "" )
    {
        var_3 = strtok( var_0, var_1 );

        foreach ( var_5 in var_3 )
            var_2[var_2.size] = _func_0AD( var_5 );
    }

    return var_2;
}

_id_1065()
{
    var_0 = 0;
    var_1 = "sp/anim_table/weapon_tuning.csv";

    if ( !_func_1B2( var_1 ) )
        return;

    if ( isdefined( anim._id_A9B9 ) )
        return;

    anim._id_A9B9 = [];
    var_2 = _func_27A( var_1 );

    for ( var_3 = _func_27B( var_1 ); var_2 >= 0; var_2-- )
    {
        var_4 = _func_1AE( var_1, var_2, var_0 );

        if ( isdefined( var_4 ) && var_4 != "" )
        {
            var_5 = [];

            for ( var_6 = var_0 + 1; var_6 < var_3; var_6++ )
            {
                var_7 = _func_1AE( var_1, var_2, var_6 );

                if ( issubstr( var_7, "[" ) )
                {
                    var_7 = _id_9465( var_7, "[", "" );
                    var_7 = _id_9465( var_7, "]", "" );
                    var_7 = _id_910D( var_7, "," );
                }
                else
                    var_7 = _func_0AD( var_7 );

                var_5[var_6] = var_7;
            }

            anim._id_A9B9[var_4] = var_5;
        }
    }
}

_id_1064()
{
    var_0 = 0;
    var_1 = 0;
    var_2 = "sp/anim_table/weapon_behavior.csv";

    if ( !_func_1B2( var_2 ) )
        return;

    if ( isdefined( anim._id_A9A3 ) )
        return;

    anim._id_A9A3 = [];
    var_3 = _func_27A( var_2 );
    var_4 = _func_27B( var_2 );
    var_5 = [];

    for ( var_6 = var_0 + 1; var_6 < var_4; var_6++ )
        var_5[var_6] = _func_1AE( var_2, var_1, var_6 );

    while ( var_3 > 0 )
    {
        var_7 = _func_1AE( var_2, var_3, var_0 );

        if ( isdefined( var_7 ) && var_7 != "" )
        {
            var_8 = [];

            for ( var_6 = var_0 + 1; var_6 < var_4; var_6++ )
            {
                var_9 = var_5[var_6];
                var_10 = _func_1AE( var_2, var_3, var_6 );

                if ( _func_30E( var_10 ) )
                    var_10 = int( var_10 );

                var_8[var_9] = var_10;
            }

            anim._id_A9A3[var_7] = var_8;
        }

        var_3--;
    }
}

_id_528F()
{
    level._id_5B6D = [];
    level._id_5B6D["axis"] = 0;
    level._id_5B6D["allies"] = 0;
    level._id_5B6D["team3"] = 0;
    level._id_5B6D["neutral"] = 0;
    level._id_5B6B = [];
    level._id_5B6B["axis"] = ( 0, 0, 0 );
    level._id_5B6B["allies"] = ( 0, 0, 0 );
    level._id_5B6B["team3"] = ( 0, 0, 0 );
    level._id_5B6B["neutral"] = ( 0, 0, 0 );
    level._id_5B6C = [];
    level._id_5B6C["axis"] = ( 0, 0, 0 );
    level._id_5B6C["allies"] = ( 0, 0, 0 );
    level._id_5B6C["team3"] = ( 0, 0, 0 );
    level._id_5B6C["neutral"] = ( 0, 0, 0 );
    level._id_5B6A = [];
    level._id_0A17 = [];
    level._id_0A17["axis"] = 0;
    level._id_0A17["allies"] = 0;
    level._id_0A17["team3"] = 0;
    level._id_0A17["neutral"] = 0;
    level._id_0A19 = 30000;
    level._id_0A18 = 3;
}

_id_1031()
{
    if ( isdefined( anim._id_0EDA ) )
        return;

    anim._id_0EDA = [];
    anim._id_9D05 = [];
    _id_02D2::_id_51F5();
    anim._id_6C1B = animscripts\notetracks::_id_749E;
    anim._id_6C19 = animscripts\notetracks::_id_749D;
    level animscripts\shg_asm\blackboard::_id_1775();
    level._id_0A6F = [];
}

_id_1032()
{
    self._id_1075 = spawnstruct();
    self._id_1075._id_2F74 = 0;
    self._id_1075._id_7D19 = animscripts\shg_asm\asm_internals::_id_7882();
    self._id_0A6F = [];
    self._id_7EDC = animscripts\shg_asm\asm_interface::_id_1051();
    var_0 = gettime();
    self._id_1075._id_2DA1 = "none";
    self._id_1075._id_5271 = var_0;
    self._id_1075._id_5B58 = var_0;
    self._id_1075._id_0E8D = 0;
    self._id_1075._id_0E2A = [];
    self._id_1075._id_0DE7 = [];
    self._id_0794 = spawnstruct();
    self._id_0794._id_7587 = "stop";
    self._id_0794._id_64B0 = "stand";
    self._id_0794._id_6718 = 0;
    self._id_3E25 = 0;
    thread animscripts\shg_asm\asm_runtime::_id_77B6();
    thread animscripts\shg_asm\asm_runtime::_id_678F();
    thread _id_98BE();
    animscripts\shg_asm\blackboard::_id_1775();
    animscripts\shg_asm\blackboard::_id_177A( 1, "anim_rate", 1.0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "preferred_anim_alias", "none" );
    animscripts\shg_asm\blackboard::_id_177A( 1, "melee_state", "none" );
    animscripts\shg_asm\blackboard::_id_177A( 1, "arrivals_enabled", 1 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "exits_enabled", 1 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "foot_left", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "turn_use_angles", 0 );
}

#using_animtree("generic_human");

_id_1072()
{
    _id_1031();
    var_0 = "soldier";
    self._id_0E8E = #animtree;
    self._id_0F48 = var_0;

    if ( isdefined( anim._id_0EDA[self._id_0F48] ) )
        return;

    var_1 = spawnstruct();
    var_1._id_0F48 = self._id_0F48;
    var_1._id_0EEB = #animtree;
    var_1._id_7EDE = %animscript_root;
    var_1._id_1E20 = [];
    anim._id_0EDA[var_0] = var_1;
    anim._id_0DE5 = [ %aim_2, %aim_4, %aim_6, %aim_8 ];
    anim._id_0DE6 = [ %w_aim_2, %w_aim_4, %w_aim_6, %w_aim_8 ];
    anim._id_0DFB = [ %dying_back_aim_2_wrapper, %dying_back_aim_4_wrapper, %dying_back_aim_6_wrapper, %dying_back_aim_8_wrapper ];
    anim._id_3BCD = %add_fire;
    anim._id_0E25 = [];
    anim._id_0E25 = common_scripts\utility::_id_0F73( anim._id_0E25, anim._id_0DE5 );
    anim._id_0E25 = common_scripts\utility::_id_0F73( anim._id_0E25, anim._id_0DE6 );
    anim._id_0E25 = common_scripts\utility::_id_0F73( anim._id_0E25, anim._id_0DFB );
    anim._id_0E25 = common_scripts\utility::_id_0F6F( anim._id_0E25, anim._id_3BCD );
    anim._id_0E25 = common_scripts\utility::_id_0F6F( anim._id_0E25, %s2_additive_pose_correction );
    anim._id_0EDA[var_0]._id_6714 = [ "corner_crouch_left", "corner_crouch_right", "corner_stand_left", "corner_stand_right", "exposed", "exposed_idle", "exposed_smoke", "exposed_burn", "exposed_crouch", "exposed_crouch_idle", "cover_crouch", "cover_crouch", "cover_stand", "turret_stand", "turret_crouch", "prone" ];
    anim._id_0EDA[var_0]._id_94CF = [ "_lean", "_look", "_idle", "_aim", "_fire" ];
    level._id_66C1 = 0;
    anim._id_252F = 10000;
    anim._id_2530 = 6000;
    level._id_60D2 = [];
    var_2 = gettime();
    level animscripts\shg_asm\blackboard::_id_177A( 1, "num_deaths_until_crawling_pain", _func_0A4( 0, 15 ) );
    level animscripts\shg_asm\blackboard::_id_177A( 1, "next_crawling_pain_time", var_2 + _func_0A4( 0, 20000 ) );
    level animscripts\shg_asm\blackboard::_id_177A( 1, "next_crawling_pain_time_from_leg_damage", var_2 + _func_0A4( 0, 10000 ) );
    level animscripts\shg_asm\blackboard::_id_177A( 1, "next_grenade_throw_by_allies", var_2 );
    level animscripts\shg_asm\blackboard::_id_177A( 1, "next_grenade_throw_by_axis", var_2 );
    level animscripts\shg_asm\blackboard::_id_177A( 1, "hero_last_stand_tracker", [] );
    _id_1062( var_0, var_1._id_0EEB );
    _id_1065();
    _id_1064();
    _id_528F();
    _id_02DF::_id_8970();
    thread animscripts\shg_asm\common\head_tracking_poi::_id_5245();
}

_id_1073()
{
    var_0 = gettime();
    _id_1032();
    self._id_0B67 = spawnstruct();
    self._id_0B67._id_0B62 = 0;
    self._id_0B67._id_0B64 = 0;
    self._id_0B67._id_5B4C = 0;
    self._id_0B67._id_557A = 0;
    self._id_0AB2 = spawnstruct();
    animscripts\shg_asm\soldier\common\shared::_id_84D2( 1 );
    self._id_2534 = 0;
    self._id_0794._id_252B = gettime();
    self._id_0794._id_5B0D = 0;
    self._id_0794._id_A9E5["left"] = "none";
    self._id_0794._id_A9E5["right"] = "none";
    self._id_0794._id_A9E5["chest"] = "none";
    self._id_0794._id_A9E5["back"] = "none";
    self._id_0794._id_A9E6["left"] = "none";
    self._id_0794._id_A9E6["right"] = "none";
    self._id_0794._id_A9E6["chest"] = "none";
    self._id_0794._id_A9E6["back"] = "none";
    self._id_15F2 = 1;
    self._id_2BBD = self._id_01B8;
    self._id_005B = 0.707;
    self.primaryweapon = self._id_01D0;
    var_2 = "luger_sp";

    if ( !isdefined( self._id_8C3C ) || self._id_8C3C == "" )
        self._id_8C3C = var_2;
    else if ( !animscripts\shg_asm\soldier\common\shared::_id_55D9( self._id_8C3C ) )
        self._id_8C3C = var_2;

    animscripts\init::_id_5368( self.primaryweapon );
    animscripts\init::_id_5368( self._id_8C3C );
    animscripts\shared::_id_7008( self.primaryweapon, "right" );
    animscripts\shg_asm\soldier\common\shared::_id_7B7F();

    if ( self.team == "allies" )
        animscripts\shg_asm\blackboard::_id_177A( 1, "aim_on_target_threshold", 0.9962 );
    else
        animscripts\shg_asm\blackboard::_id_177A( 1, "aim_on_target_threshold", 0.9848 );

    var_4 = var_0 + _func_0A4( 8000, 24000 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "next_reaction_time", var_0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "next_reaction_time_to_player", var_0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "did_drop_gun", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "dangerous_node_cooldown_time", var_0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "next_melee_player_time", var_0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "next_cheat_ammo_time", var_0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "did_pop_helmet", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "sprint_min_distance", animscripts\shg_asm\soldier\common\shared::_id_4143() );
    animscripts\shg_asm\blackboard::_id_177A( 1, "look_for_better_cover_time", var_0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "in_smoke_behavior", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "force_smoke_behavior", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "next_smoke_blindfire_time", var_0 + animscripts\shg_asm\soldier\common\shared::_id_4335() );
    animscripts\shg_asm\blackboard::_id_177A( 1, "dont_shoot", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "whizby_shooter", undefined );
    animscripts\shg_asm\blackboard::_id_177A( 1, "force_suppressive_fire", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "force_frantic", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "last_player_ads_aim_blocked_time", var_0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "is_shooting_through_smoke", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "smoke_ent_shooting_through", undefined );
    animscripts\shg_asm\blackboard::_id_177A( 1, "last_enemy_pos_before_smoke", undefined );
    animscripts\shg_asm\blackboard::_id_177A( 1, "arrival_node", undefined );
    animscripts\shg_asm\blackboard::_id_177A( 1, "hero_last_stand_enabled", 1 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "hero_last_stand_damage", [] );
    animscripts\shg_asm\blackboard::_id_177A( 1, "force_combat_walk", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "force_combat_run", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "next_blindfire_time", var_0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "aim_at_target", undefined );
    animscripts\shg_asm\blackboard::_id_177A( 1, "is_in_dying_anim", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "headtrack_script_override", undefined );
    animscripts\shg_asm\blackboard::_id_177A( 1, "headtrack_current_poi", undefined );
    animscripts\shg_asm\blackboard::_id_177A( 1, "headtrack_target_poi_endtime", undefined );
    animscripts\shg_asm\blackboard::_id_177A( 1, "force_use_sidearm", 0 );
    self._id_1075._id_2F74 = 0;
    self._id_0102 = animscripts\shg_asm\soldier\common\shared::_id_4214();
    var_5 = "exposed_idle";

    if ( isdefined( self._id_8298 ) )
    {
        if ( self._id_8298 == "crouch" )
            var_5 = "exposed_crouch_idle";
        else if ( self._id_8298 == "prone" )
            var_5 = "prone";
    }

    thread animscripts\shg_asm\asm_runtime::_id_5EFA( var_5, 0 );

    if ( !common_scripts\utility::_id_562E( self._id_8241 ) )
    {
        thread animscripts\shg_asm\soldier\common\aim_and_fire::_id_8EFD();
        thread animscripts\shg_asm\soldier\common\aim_and_fire::_id_8F06();
    }

    if ( !common_scripts\utility::_id_562E( self._id_8242 ) )
    {
        thread animscripts\shg_asm\common\head_tracking::main();
        thread animscripts\shg_asm\common\head_tracking_poi::_id_4C00();
    }

    _id_0290::_id_0AAC();
    _id_02DF::_id_4238();
    _id_1074( 1 );
}

_id_1074( var_0 )
{
    self _meth_81C6( "stand", "crouch", "prone" );

    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
    {
        self _meth_81C8( "cover_stand", 16 );
        self _meth_81C8( "cover_crouch", 16 );
        self _meth_81C8( "prone", 16 );
        _id_0321::_id_2F3B();
    }
    else if ( animscripts\shg_asm\soldier\common\shared::_id_560E() )
        self _meth_81C8( "exposed", -16 );
    else if ( animscripts\shg_asm\soldier\common\shared::_id_55FE() )
    {
        self _meth_81C8( "exposed", -16 );
        self _meth_81C8( "prone", -16 );
    }
    else if ( animscripts\shg_asm\soldier\common\shared::_id_557F() )
    {
        self _meth_81C6( "stand" );
        self _meth_81C8( "exposed", 100 );
        self._id_0022 = 0.5;
    }

    var_1 = animscripts\shg_asm\soldier\common\shared::_id_43D3( self._id_01D0 );

    foreach ( var_4, var_3 in anim._id_A9A3[var_1] )
    {
        switch ( var_4 )
        {
            case "health":
                if ( common_scripts\utility::_id_562E( var_0 ) )
                    self.health = var_3;

                continue;
            case "ignore_supression":
                self._id_00D2 = var_3;
                continue;
            case "combat_mode":
                self._id_0057 = var_3;
                continue;
        }

        if ( !animscripts\shg_asm\blackboard::_id_1776( var_4 ) )
        {
            animscripts\shg_asm\blackboard::_id_177A( 1, var_4, var_3 );
            continue;
        }

        animscripts\shg_asm\blackboard::_id_177C( var_4, var_3 );
    }

    self._id_0B67._id_A9AD = 0;

    if ( issubstr( self._id_01D0, "stg44" ) || issubstr( self._id_01D0, "fg42" ) || issubstr( self._id_01D0, "m1941" ) )
        self._id_0B67._id_A9AD = 1;
}

_id_102D()
{
    _id_1031();
    var_0 = "civilian";
    self._id_0F48 = var_0;
    self._id_0E8E = #animtree;

    if ( isdefined( anim._id_0EDA[self._id_0F48] ) )
        return;

    var_1 = spawnstruct();
    var_1._id_0F48 = self._id_0F48;
    var_1._id_0EEB = #animtree;
    var_1._id_7EDE = %animscript_root;
    var_1._id_1E20 = [];
    anim._id_0EDA[var_0] = var_1;
    _id_1062( var_0, var_1._id_0EEB );
}

_id_102E()
{
    _id_1032();
    thread animscripts\shg_asm\asm_runtime::_id_5EFA( "exposed", 0 );
}

#using_animtree("dog");

_id_1039()
{
    _id_1031();
    var_0 = "dog";
    self._id_0F48 = var_0;
    self._id_0E8E = #animtree;
    self _meth_810F( self._id_0E8E );

    if ( isdefined( anim._id_0EDA[self._id_0F48] ) )
        return;

    var_1 = spawnstruct();
    var_1._id_0F48 = self._id_0F48;
    var_1._id_0EEB = #animtree;
    var_1._id_7EDE = %body;
    var_1._id_1E20 = [];
    anim._id_0EDA[var_0] = var_1;
    anim._id_0EDA[var_0]._id_6714 = [ "exposed" ];
    anim._id_0EDA[var_0]._id_0E1D = [ %dog_lean_4, %dog_lean_6 ];
    _id_1062( var_0, var_1._id_0EEB );
    _id_87EE();
}

_id_103A()
{
    _id_1032();
    self._id_0AB2 = spawnstruct();
    self._id_0AB2._id_64B3 = 0.05;
    animscripts\shg_asm\blackboard::_id_177A( 1, "dog_time_since_last_normal_attack", gettime() );
    animscripts\shg_asm\blackboard::_id_177A( 1, "dog_time_between_normal_attacks_ms", 2000 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "dog_time_since_last_bite_mash_attack", gettime() );
    animscripts\shg_asm\blackboard::_id_177A( 1, "dog_time_between_bite_mash_attacks_ms", 10000 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "dog_damage_per_bite_player", 20 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "dog_damage_per_bite_non_player", 30 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "turns_enabled", 1 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "sprint_enabled", 0 );
    animscripts\shg_asm\blackboard::_id_177A( 1, "sprint_min_distance", animscripts\shg_asm\soldier\common\shared::_id_4143() );
    self._id_0102 = 75;
    self._id_017C = 48;
    self._id_0135 = 75;
    self._id_017E = 72;
    self._id_0192 = 40000;
    self._id_00CB = 1;
    self._id_0100 = 490000;
    self._id_00D2 = 1;
    self._id_2BBD = self._id_01B8;

    if ( isdefined( anim._id_31A3 ) )
        self.health = int( anim._id_31A3 * self.health );

    _id_0290::_id_0AAC();
    thread animscripts\shg_asm\asm_runtime::_id_5EFA( "exposed", 0 );
}

_id_87EE()
{
    level._id_80C5["dog"]["s2_dog_qte_start"] = %s2_dog_qte_start_dog;
    level._id_80C5["dog"]["s2_dog_qte_success"] = %s2_dog_qte_success_dog;
    level._id_80C5["dog"]["s2_dog_qte_fail"] = %s2_dog_qte_fail_dog;
    level._id_80C5["dog"]["s2_dog_qte_behind_start"] = %s2_dog_qte_v2_start_dog;
    level._id_80C5["dog"]["s2_dog_qte_behind_success"] = %s2_dog_qte_v2_success_dog;
    level._id_80C5["dog"]["s2_dog_qte_behind_fail"] = %s2_dog_qte_v2_fail_dog;
    _id_87EF();
}

#using_animtree("player");

_id_87EF()
{
    level._id_80C5["player_world_body"]["s2_dog_qte_start"] = %s2_dog_qte_start_wb;
    level._id_80C5["player_world_body"]["s2_dog_qte_success"] = %s2_dog_qte_success_wb;
    level._id_80C5["player_world_body"]["s2_dog_qte_fail"] = %s2_dog_qte_fail_wb;
    level._id_80C5["player_world_body"]["s2_dog_qte_behind_start"] = %s2_dog_qte_v2_start_wb;
    level._id_80C5["player_world_body"]["s2_dog_qte_behind_success"] = %s2_dog_qte_v2_success_wb;
    level._id_80C5["player_world_body"]["s2_dog_qte_behind_fail"] = %s2_dog_qte_v2_fail_wb;
    _id_0293::_id_09CC( "player_world_body", "qte_killplayer", ::_id_6770, "s2_dog_qte_fail" );
    _id_0293::_id_09CC( "player_world_body", "qte_killplayer", ::_id_6770, "s2_dog_qte_behind_fail" );
    _id_0293::_id_09CC( "player_world_body", "qte_dog_bite", ::_id_6767 );
    _id_0293::_id_09CC( "dog", "qte_dog_bite_grab", ::_id_6787 );
    _id_0293::_id_09CC( "dog", "dog_bite_fx", ::_id_6771 );
    _id_0293::_id_09CC( "dog", "hide_and_unhide", ::_id_6781 );
}

_id_6787( var_0 )
{
    var_1 = level.player._id_489A._id_319B * var_0 animscripts\shg_asm\blackboard::_id_1772( "dog_damage_per_bite_player" ) * ( 1 / getdvarfloat( "356" ) );
    var_2 = level.player.health * ( 1 / getdvarfloat( "356" ) );

    if ( var_1 > var_2 )
        var_1 = var_2 - 1;

    var_1 = _func_0D5( var_1 );

    if ( var_1 > 0 )
        level.player _meth_8059( var_1, var_0.origin, var_0, var_0, "MOD_MELEE_DOG" );
}

_id_6770( var_0 )
{
    level notify( "qte_dog_killplayer" );
}

_id_6767( var_0 )
{
    _func_147( level._effect["dog_bite_blood2"], var_0._id_3190, "jaw_JNT" );
    level.player _meth_809F( "damage_heavy" );
    level notify( "qte_dog_bite" );
}

_id_6781( var_0 )
{
    var_0 _meth_805C();
    wait 3;
    var_0 _meth_805B();
}

_id_6771( var_0 )
{
    _func_147( level._effect["dog_bite_blood2"], var_0._id_3190, "jaw_JNT" );
}

_id_98BE()
{
    while ( !_func_279( self ) )
    {
        self waittill( "ai_did_teleport", var_0, var_1, var_2 );

        if ( _func_279( self ) || !isalive( self ) )
            return;

        if ( self _meth_81E0() || self._id_015D == "death" )
            continue;

        if ( self _meth_8196() )
            continue;

        if ( distancesquared( var_0, self.origin ) > 625 || var_2 )
        {
            self._id_1075._id_5B58 = gettime();
            var_3 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( isdefined( self._id_010D ) && distancesquared( self._id_010D.origin, self.origin ) < 1 )
            {
                var_4 = animscripts\shg_asm\soldier\common\shared::_id_4249( self._id_010D );
                var_5 = self._id_010D.angles + animscripts\shg_asm\soldier\common\shared::_id_4062( var_4 );
                self _meth_81C2( self.origin, var_5 );

                if ( var_3 != var_4 )
                    animscripts\shg_asm\asm_interface::_id_1043( var_4, 0 );
            }
            else if ( var_3 != "exposed" )
                animscripts\shg_asm\asm_interface::_id_1043( "exposed", 0 );

            if ( self._id_015D == "move" )
                self _meth_823D();
        }
    }
}
