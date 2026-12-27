// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_1058( var_0 )
{
    switch ( var_0 )
    {
        case "turret":
        case "init":
        case "whizby":
        case "move":
        case "combat":
        case "pain":
        case "grenade_return_throw":
        case "stop":
        case "civilian_stop":
        case "civilian_reactions":
        case "civilian_pain":
        case "civilian_move":
        case "civilian_init":
        case "civilian_grenade_response":
        case "civilian_flashed":
        case "civilian_death":
        case "civilian_cover_stand":
        case "civilian_cover_right":
        case "civilian_cover_prone":
        case "civilian_cover_left":
        case "civilian_cover_crouch":
        case "civilian_cover_arrival":
        case "civilian_combat":
        case "force_grenade_cower":
        case "grenade_throw_at_position":
        case "stealth":
        case "cover_stand":
        case "cover_crouch":
        case "melee":
        case "surrender":
        case "dog_stop":
        case "dog_reactions":
        case "dog_pain":
        case "dog_move":
        case "dog_init":
        case "dog_flashed":
        case "dog_death":
        case "dog_cover_arrival":
        case "dog_combat":
        case "improvised_cover":
        case "spotting":
        case "ammo_toss":
        case "reactions":
        case "grenade_cower":
        case "flashed":
        case "cover_swim_up":
        case "cover_swim_right":
        case "cover_swim_left":
        case "cover_right":
        case "cover_prone":
        case "cover_movable":
        case "cover_multi":
        case "cover_left":
        case "cover_arrival":
        case "death":
            return 1;
    }

    if ( animscripts\shg_asm\soldier\traverse::_id_5535( var_0 ) )
        return 1;

    return 0;
}

_id_104B()
{
    return self._id_1075._id_2916;
}

_id_104A()
{
    return animscripts\shg_asm\asm_runtime::_id_412D();
}

_id_104F()
{
    return self._id_1075._id_76CA;
}

_id_104C()
{
    return self._id_1075._id_66AF;
}

_id_1076( var_0 )
{
    return isdefined( var_0 ) && isdefined( anim._id_9329[self._id_0F48][var_0] );
}

_id_1043( var_0, var_1 )
{
    var_2 = _id_104B();

    if ( !_id_1076( var_0 ) )
        return;

    if ( var_2 == var_0 )
        return;

    if ( !isdefined( var_1 ) )
        var_1 = 0.2;

    self._id_1075._id_2DA1 = var_0;
    self._id_1075._id_788B = undefined;
    self._id_1075._id_66AF = undefined;
    self._id_1075._id_0E8D = 0;
    animscripts\shg_asm\asm_runtime::_id_106D( var_0, var_1 );
}

_id_1050()
{
    return self._id_1075._id_788B;
}

_id_1030()
{
    self._id_1075._id_788B = undefined;
}

_id_106C( var_0 )
{
    self._id_1075._id_788B = var_0;
}

_id_106A( var_0 )
{
    var_1 = _id_104B();

    if ( var_1 == var_0 )
        return;

    if ( _id_105C( var_1 ) )
    {
        _id_1043( var_0 );
        return;
    }

    var_2 = self._id_1075._id_788B;

    if ( isdefined( var_2 ) )
    {
        self._id_1075._id_788B = undefined;
        _id_106A( var_2 );
    }

    animscripts\shg_asm\asm_runtime::_id_2136();
    animscripts\shg_asm\asm_internals::_id_7887( self._id_1075._id_7D19, var_0 );

    if ( animscripts\shg_asm\asm_internals::_id_7888( self._id_1075._id_7D19 ) == 1 )
        self notify( "asm_pump_queue_now" );
}

_id_1059( var_0 )
{
    return _func_031( var_0 ) && var_0 == "#BLEND";
}

_id_1056( var_0 )
{
    return issubstr( var_0, "edge:" );
}

_id_1037( var_0 )
{
    return gettime() - self._id_1075._id_5B58 < var_0;
}

_id_1036( var_0 )
{
    return gettime() - self._id_1075._id_5271 < var_0;
}

_id_107D( var_0 )
{
    if ( self._id_1075._id_2916 == var_0 )
        return;

    self waittillmatch( "asm_state_enter", var_0 );
}

_id_107F( var_0, var_1 )
{
    if ( self._id_1075._id_2916 == var_0 )
        return;

    var_2 = _id_0321::_id_A743( "asm_state_enter", var_0, var_1 );
    return var_2;
}

_id_1080( var_0 )
{
    self waittillmatch( "asm_state_exit", var_0 );
}

_id_1081( var_0, var_1, var_2 )
{
    if ( isdefined( var_1 ) )
        self endon( var_1 );

    if ( isdefined( var_2 ) )
        self endon( var_2 );

    _id_1080( var_0 );
}

_id_107C()
{
    common_scripts\utility::_id_A732( "asm_state_enter", "asm_state_exit" );
}

_id_1082( var_0 )
{
    self waittillmatch( "asm_state_transition", var_0 );
}

_id_107A( var_0 )
{
    self waittillmatch( "anim_notetrack", var_0 );
}

_id_1035( var_0 )
{
    return _func_066( self._id_1075._id_28EB, var_0 );
}

_id_1079( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;

    for (;;)
    {
        self waittill( "anim_notetrack", var_4 );

        if ( isdefined( var_4 ) )
        {
            if ( isdefined( var_0 ) && var_4 == var_0 )
                break;

            if ( isdefined( var_1 ) && var_4 == var_1 )
                break;

            if ( isdefined( var_2 ) && var_4 == var_2 )
                break;

            if ( isdefined( var_3 ) && var_4 == var_3 )
                break;
        }
    }

    return var_4;
}

_id_107B( var_0, var_1, var_2 )
{
    if ( isdefined( var_1 ) )
        self endon( var_1 );

    if ( isdefined( var_2 ) )
        self endon( var_2 );

    self waittillmatch( "anim_notetrack", var_0 );
}

_id_105B( var_0 )
{
    var_1 = _id_104B();
    return var_1 == var_0;
}

_id_103C( var_0 )
{
    self endon( "killanimscript" );

    switch ( var_0.size )
    {
        case 1:
            return self [[ var_0[0] ]]();
        case 2:
            return self [[ var_0[0] ]]( var_0[1] );
        case 3:
            return self [[ var_0[0] ]]( var_0[1], var_0[2] );
        case 4:
            return self [[ var_0[0] ]]( var_0[1], var_0[2], var_0[3] );
        case 5:
            return self [[ var_0[0] ]]( var_0[1], var_0[2], var_0[3], var_0[4] );
        case 6:
            return self [[ var_0[0] ]]( var_0[1], var_0[2], var_0[3], var_0[4], var_0[5] );
        case 7:
            return self [[ var_0[0] ]]( var_0[1], var_0[2], var_0[3], var_0[4], var_0[5], var_0[6] );
        case 8:
            return self [[ var_0[0] ]]( var_0[1], var_0[2], var_0[3], var_0[4], var_0[5], var_0[6], var_0[7] );
    }
}

_id_103E( var_0, var_1 )
{
    _id_107D( var_0 );
    _id_103C( var_1 );
}

_id_103D( var_0, var_1 )
{
    childthread _id_103E( var_0, var_1 );
}

_id_1040( var_0, var_1 )
{
    _id_1080( var_0 );
    _id_103C( var_1 );
}

_id_103F( var_0, var_1, var_2 )
{
    if ( common_scripts\utility::_id_562E( var_2 ) )
        thread _id_1040( var_0, var_1 );
    else
        childthread _id_1040( var_0, var_1 );
}

_id_1042( var_0, var_1 )
{
    _id_1082( var_0 );
    _id_103C( var_1 );
}

_id_1041( var_0, var_1 )
{
    childthread _id_1042( var_0, var_1 );
}

_id_107E( var_0, var_1, var_2 )
{
    if ( isdefined( var_1 ) )
        self endon( var_1 );

    if ( isdefined( var_2 ) )
        self endon( var_2 );

    _id_107D( var_0 );
}

_id_103B()
{
    if ( _id_105A() )
        return;

    self._id_00DE = 0;
    animscripts\shg_asm\blackboard::_id_177B();
    animscripts\shg_asm\asm_runtime::_id_106D();
}

_id_1077( var_0, var_1 )
{
    foreach ( var_3 in anim._id_0EDA[self._id_0F48]._id_94CF )
    {
        if ( isdefined( var_1 ) && common_scripts\utility::_id_0F79( var_1, var_3 ) )
            continue;

        var_0 = _func_2FF( var_0, var_3 );
    }

    return var_0;
}

_id_1044( var_0, var_1 )
{
    if ( var_1.size == 1 )
        return var_1[0];

    if ( !isdefined( self._id_1075 ) )
        return var_1[randomint( var_1.size )];

    if ( !isdefined( self._id_1075._id_0DE7[var_0] ) )
        self._id_1075._id_0DE7[var_0] = var_1[randomint( var_1.size )];

    return self._id_1075._id_0DE7[var_0];
}

_id_102F( var_0 )
{
    self._id_1075._id_0DE7[var_0] = undefined;
}

_id_1046( var_0, var_1, var_2 )
{
    if ( !_id_1076( var_0 ) )
        return undefined;

    if ( isdefined( self._id_1075 ) && isdefined( self._id_1075._id_0E2A ) && isdefined( self._id_1075._id_0E2A[var_0] ) )
        return self._id_1075._id_0E2A[var_0];

    if ( !isdefined( var_2 ) )
    {
        var_3 = anim._id_9329[self._id_0F48][var_0]._id_0BBC;

        if ( !isdefined( var_3 ) )
            return undefined;

        if ( var_3.size == 0 )
            return undefined;

        var_2 = _id_1044( var_0, var_3 );
    }

    return animscripts\shg_asm\asm_runtime::_id_40A0( self._id_0F48, var_2, var_1 );
}

_id_1053( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_0 ) || !isdefined( var_1 ) )
        return undefined;

    var_4 = animscripts\shg_asm\asm_runtime::_id_4175( self._id_0F48, var_0 );

    if ( !isdefined( var_4 ) )
        return undefined;

    if ( !isdefined( var_4._id_9C80 ) || var_4._id_9C80.size == 0 )
        return undefined;

    foreach ( var_6 in var_4._id_9C80 )
    {
        if ( var_6["to"] == var_1 )
        {
            if ( !isdefined( var_3 ) )
            {
                var_7 = var_6["alias"];
                var_8 = "edge:" + var_0 + "->" + var_1;
                var_3 = _id_1044( var_8, var_7 );
            }

            var_9 = animscripts\shg_asm\asm_runtime::_id_40A0( self._id_0F48, var_3, var_2 );
            return var_9;
        }
    }

    return undefined;
}

_id_1057( var_0, var_1, var_2 )
{
    if ( _id_1076( var_0 ) )
    {
        var_3 = _id_1046( var_0 );
        var_4 = 1;
        var_5 = undefined;

        if ( _func_066( var_3, "start_ragdoll" ) )
            var_5 = _func_067( var_3, "start_ragdoll" )[0];
        else if ( _func_066( var_3, "start_ragdoll_impact" ) )
            var_5 = _func_067( var_3, "start_ragdoll_impact" )[0];

        if ( isdefined( var_5 ) )
            var_4 = var_5;

        var_6 = _func_083( var_3, 0, var_4 );
        var_7 = _func_212( var_3, 0, 1 );

        if ( !isdefined( var_1 ) )
            var_1 = self.origin;

        if ( !isdefined( var_2 ) )
            var_2 = self.angles;

        var_8 = _func_111( var_1, var_2, ( 0, 0, 0 ), ( 0, 0, 0 ), var_6, var_7 );
        var_9 = var_8["origin"];
        return _func_2DE( self.origin, var_9, self );
    }

    return 0;
}

_id_1071( var_0 )
{
    animscripts\shg_asm\blackboard::_id_177C( "turn_use_angles", var_0 );
}

_id_1070( var_0 )
{
    animscripts\shg_asm\blackboard::_id_177C( "arrivals_enabled", var_0 );
}

_id_106F( var_0 )
{
    animscripts\shg_asm\blackboard::_id_177C( "anim_rate", var_0 );

    if ( isdefined( self._id_1075._id_28EB ) )
        self _meth_83CC( self._id_1075._id_28EB, var_0 );
}

_id_106E()
{
    _id_106F( 1.0 );
}

_id_1049()
{
    var_0 = self._id_1075._id_28EB;

    if ( !isdefined( var_0 ) )
        return 0;

    var_1 = self _meth_814A( var_0 );
    return var_1;
}

_id_104E()
{
    return self._id_1075._id_76B8;
}

_id_1048()
{
    return self._id_1075._id_28EB;
}

_id_1047( var_0, var_1 )
{
    foreach ( var_3 in _func_2C7( var_0 ) )
    {
        if ( var_3["name"] == var_1 )
            return var_3["time"];
    }

    return 1;
}

_id_1045( var_0 )
{
    foreach ( var_2 in _func_2C7( var_0 ) )
    {
        if ( var_2["name"] == "finish" || var_2["name"] == "interrupt" )
            return var_2["time"];
    }

    return 1;
}

_id_1052()
{
    var_0 = self._id_1075._id_28EB;

    if ( !isdefined( var_0 ) )
        return 0;

    var_1 = _id_1045( var_0 );
    var_2 = self _meth_814A( var_0 );
    var_3 = _func_065( var_0 );
    return ( var_1 - var_2 ) * var_3;
}

_id_104D( var_0 )
{
    var_1 = undefined;
    var_2 = undefined;

    if ( self.type == "dog" )
    {
        switch ( var_0 )
        {
            case "run_forward":
                var_1 = "run";
                break;
            default:
                var_1 = "stop";
        }

        var_2 = "stand";
    }
    else
    {
        switch ( var_0 )
        {
            case "corner_stand_right_a":
            case "corner_stand_right_b":
            case "corner_stand_left_a":
            case "corner_stand_left_b":
            case "exposed_track_90r":
            case "exposed_track_90l":
            case "exposed_track_45r":
            case "exposed_track_45l":
            case "exposed_stow":
            case "melee_player_loop":
            case "grenade_return_default":
            case "grenade_return_short":
            case "cover_stand_peek":
            case "cover_stand_look":
            case "corner_stand_left_look":
            case "corner_stand_right_look":
            case "run_forward_turn_180":
            case "run_forward_turn_right_135":
            case "run_forward_turn_left_135":
            case "run_forward_turn_right_45":
            case "run_forward_turn_left_45":
            case "run_forward_turn_right_90":
            case "exposed_pain":
            case "run_forward_reload":
            case "run_forward_pain":
            case "run_forward_turn_left_90":
            case "walk_forward_flourish":
            case "cqb_walk":
            case "run_combat_right":
            case "run_combat_left":
            case "run_combat_backward":
            case "run_combat_forward":
            case "walk_combat_right":
            case "walk_combat_left":
            case "walk_combat_backward":
            case "walk_combat_forward":
            case "walk_forward":
            case "sprint_forward":
            case "stairs_down":
            case "stairs_up":
            case "burn_walk":
            case "smoke_walk":
            case "run_forward":
            case "turret_stand":
            case "exposed_idle":
            case "exposed":
            case "cover_stand_aim":
            case "cover_stand":
            case "casual_stand":
            case "corner_stand_right_lean":
            case "corner_stand_right":
            case "corner_stand_left_lean":
            case "corner_stand_left":
                var_2 = "stand";
                break;
            case "exposed_crouch_grenade_cower":
            case "exposed_grenade_cower_crouch":
            case "shuffle_right":
            case "shuffle_left":
            case "exposed_crouch_pain":
            case "cover_crouch_look":
            case "corner_crouch_left_look":
            case "corner_crouch_right_look":
            case "corner_crouch_left_b":
            case "corner_crouch_right_b":
            case "corner_crouch_left_a":
            case "corner_crouch_right_a":
            case "turret_crouch":
            case "cover_crouch_aim":
            case "cover_crouch":
            case "casual_crouch":
            case "exposed_crouch_idle":
            case "exposed_crouch":
            case "corner_crouch_right_lean":
            case "corner_crouch_right":
            case "corner_crouch_left_lean":
            case "corner_crouch_left":
                var_2 = "crouch";
                break;
            case "exposed_hero_last_stand_loop":
            case "exposed_grenade_cower_prone":
            case "prone_forward":
            case "dying_back_aim":
            case "dying_back_fire":
            case "dying_crawl":
            case "dying_crawl_back":
            case "prone":
                var_2 = "prone";
        }

        switch ( var_0 )
        {
            case "prone_forward":
            case "shuffle_right":
            case "shuffle_left":
            case "walk_forward_flourish":
            case "walk_combat_right":
            case "walk_combat_left":
            case "walk_combat_backward":
            case "walk_combat_forward":
            case "walk_forward":
            case "burn_walk":
            case "smoke_walk":
                var_1 = "walk";
                break;
            case "run_forward_turn_180":
            case "run_forward_turn_right_135":
            case "run_forward_turn_left_135":
            case "run_forward_turn_right_45":
            case "run_forward_turn_left_45":
            case "run_forward_turn_right_90":
            case "run_forward_reload":
            case "run_forward_pain":
            case "run_forward_turn_left_90":
            case "cqb_walk":
            case "run_combat_right":
            case "run_combat_left":
            case "run_combat_backward":
            case "run_combat_forward":
            case "sprint_forward":
            case "stairs_down":
            case "stairs_up":
            case "run_forward":
                var_1 = "run";
                break;
            case "corner_stand_right_a":
            case "corner_stand_right_b":
            case "corner_stand_left_a":
            case "corner_stand_left_b":
            case "exposed_track_90r":
            case "exposed_track_90l":
            case "exposed_track_45r":
            case "exposed_track_45l":
            case "exposed_stow":
            case "exposed_hero_last_stand_loop":
            case "exposed_grenade_cower_prone":
            case "exposed_crouch_grenade_cower":
            case "exposed_grenade_cower_crouch":
            case "exposed_crouch_pain":
            case "cover_crouch_look":
            case "corner_crouch_left_look":
            case "corner_crouch_right_look":
            case "melee_player_loop":
            case "grenade_return_default":
            case "grenade_return_short":
            case "cover_stand_peek":
            case "cover_stand_look":
            case "corner_stand_left_look":
            case "corner_stand_right_look":
            case "exposed_pain":
            case "dying_back_aim":
            case "dying_back_fire":
            case "dying_crawl":
            case "dying_crawl_back":
            case "corner_crouch_left_b":
            case "corner_crouch_right_b":
            case "corner_crouch_left_a":
            case "corner_crouch_right_a":
            case "turret_crouch":
            case "turret_stand":
            case "exposed_idle":
            case "exposed":
            case "prone":
            case "cover_stand_aim":
            case "cover_stand":
            case "cover_crouch_aim":
            case "cover_crouch":
            case "casual_stand":
            case "casual_crouch":
            case "exposed_crouch_idle":
            case "exposed_crouch":
            case "corner_stand_right_lean":
            case "corner_crouch_right_lean":
            case "corner_crouch_right":
            case "corner_stand_right":
            case "corner_stand_left_lean":
            case "corner_crouch_left_lean":
            case "corner_crouch_left":
            case "corner_stand_left":
                var_1 = "stop";
        }
    }

    return [ var_2, var_1 ];
}

_id_105D( var_0, var_1, var_2 )
{
    var_3 = self._id_1075._id_28EB;

    if ( !isdefined( var_3 ) )
        return 0;

    var_4 = _func_2C7( var_3, var_0, var_1 );

    if ( var_4.size == 0 )
    {
        if ( !common_scripts\utility::_id_562E( var_2 ) )
        {

        }

        return undefined;
    }
    else if ( var_4.size > 1 )
    {

    }

    var_5 = var_4[0]["time"];
    var_6 = self _meth_814A( var_3 );

    if ( var_6 >= var_5 )
        return 1;

    return 0;
}

_id_1051()
{
    if ( !isdefined( anim._id_0EDA ) )
        return undefined;

    if ( !isdefined( self._id_0F48 ) )
        return undefined;

    var_0 = anim._id_0EDA[self._id_0F48]._id_7EDE;
    return var_0;
}

_id_105A()
{
    return self._id_1075._id_2F74;
}

_id_105C( var_0 )
{
    return var_0 == "<none>";
}

_id_1078()
{
    while ( self._id_1075._id_0E8D )
        _id_107C();
}

_id_105E()
{
    return self._id_1075._id_0E8D;
}

_id_105F()
{
    return isdefined( self._id_1075._id_0E8C );
}

_id_1055()
{
    self._id_1075._id_0E8D = 0;
    self notify( "asm_end_transition" );
}

_id_1068( var_0, var_1 )
{
    if ( !isdefined( var_0 ) || !_func_0C0( var_0 ) || var_0.size == 0 )
        return;

    var_2 = self._id_0F48;
    var_3 = anim._id_9329[var_2][var_0[0]]._id_0BBC.size;

    if ( !isdefined( var_1 ) )
        var_1 = randomint( var_3 );

    foreach ( var_5 in var_0 )
    {
        var_6 = anim._id_9329[var_2][var_5]._id_0BBC;
        self._id_1075._id_0DE7[var_5] = var_6[var_1];
    }

    return var_1;
}

_id_102A( var_0 )
{
    if ( !isdefined( var_0 ) )
        return;

    var_1 = _func_2C7( var_0, "footstep", 1, 1 );

    if ( isdefined( var_1 ) && var_1.size > 0 )
        return issubstr( var_1[0]["name"], "right" );

    return 1;
}

_id_102C( var_0 )
{
    var_1 = _id_1046( var_0 );
    return _id_102B( var_1 );
}

_id_102B( var_0 )
{
    if ( !common_scripts\utility::_id_562E( self._id_0AB2._id_3DDC ) )
        return 1;

    var_1 = _id_102A( var_0 );

    if ( var_1 == animscripts\shg_asm\blackboard::_id_1772( "foot_left" ) )
        return 1;

    var_2 = self gettagorigin( "J_Ball_LE" );
    var_3 = self gettagorigin( "J_Ball_RI" );
    var_4 = anglestoforward( self.angles );
    var_5 = vectordot( var_4, var_2 - self.origin );
    var_6 = vectordot( var_4, var_3 - self.origin );

    if ( var_1 )
    {
        var_7 = var_5 - var_6;

        if ( var_7 > 0 && var_3[2] - var_2[2] > 0.2 || var_7 > 30.0 )
            return 1;
    }
    else
    {
        var_8 = var_6 - var_5;

        if ( var_8 > 0 && var_2[2] - var_3[2] > 0.2 || var_8 > 30.0 )
            return 1;
    }

    return 0;
}
