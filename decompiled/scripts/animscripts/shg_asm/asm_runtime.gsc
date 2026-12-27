// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_77B6()
{
    while ( !_func_279( self ) )
    {
        if ( !isdefined( self._id_1075._id_5657 ) && animscripts\shg_asm\asm_internals::_id_7888( self._id_1075._id_7D19 ) > 0 && !self._id_1075._id_0E8D )
        {
            var_0 = animscripts\shg_asm\asm_internals::_id_7886( self._id_1075._id_7D19 );
            _id_846A( var_0 );
        }

        common_scripts\utility::waittill_notify_or_timeout( "asm_pump_queue_now", 0.05 );
    }
}

_id_412D()
{
    if ( isdefined( self._id_1075._id_788B ) )
    {
        var_0 = self._id_1075._id_788B;
        self._id_1075._id_788B = undefined;
        return var_0;
    }

    if ( !isdefined( self._id_1075._id_66AF ) )
        return self._id_1075._id_2916;

    var_1 = undefined;
    var_2 = undefined;
    var_3 = anim._id_9329[self._id_0F48][self._id_1075._id_2916];

    if ( isdefined( var_3 ) && var_3._id_552A )
    {
        var_1 = var_3._id_9C80[0]["from"];
        var_2 = self._id_1075._id_66AF;
    }
    else
    {
        var_1 = self._id_1075._id_76CA;
        var_2 = self._id_1075._id_66AF;
    }

    [var_5, var_6] = animscripts\shg_asm\asm_interface::_id_104D( var_1 );
    [var_8, var_9] = animscripts\shg_asm\asm_interface::_id_104D( var_2 );
    var_10 = 0;
    var_11 = 0;
    var_12 = 0;

    if ( isdefined( var_5 ) && isdefined( var_8 ) && var_5 != var_8 )
    {
        var_11 = 1;
        var_13 = animscripts\shg_asm\asm_interface::_id_105D( "anim_pose", 1 );

        if ( !isdefined( var_13 ) )
            var_13 = 0;

        if ( var_13 )
            var_10 = 1;
    }

    if ( !var_10 && isdefined( var_6 ) && isdefined( var_9 ) && var_6 != var_9 )
    {
        var_12 = 1;
        var_13 = animscripts\shg_asm\asm_interface::_id_105D( "anim_movement", 1 );

        if ( !isdefined( var_13 ) )
            var_13 = 0;

        if ( var_13 )
            var_10 = 1;
    }

    if ( !var_11 && !var_12 )
    {
        var_14 = self._id_1075._id_28EB;

        if ( isdefined( var_14 ) )
            var_10 = self _meth_814A( var_14 ) > 0.5;
        else
            var_10 = 1;
    }

    if ( !var_10 )
        return var_1;

    return var_2;
}

_id_106D( var_0, var_1 )
{
    self notify( "asm_reset" );
    self._id_1075._id_932A = undefined;
    self._id_1075._id_5657 = undefined;
    animscripts\shg_asm\asm_internals::_id_7880( self._id_1075._id_7D19 );

    if ( !isdefined( var_1 ) )
        var_1 = 0.2;

    if ( !animscripts\shg_asm\asm_interface::_id_1058( self._id_015D ) || ( self _meth_81E0() || self._id_3E25 ) && self._id_015D == "death" || animscripts\shg_asm\asm_interface::_id_105C( self._id_1075._id_2916 ) && !isdefined( var_0 ) )
    {
        self._id_1075._id_76CA = self._id_1075._id_2916;
        self._id_1075._id_2916 = "<none>";
        self._id_1075._id_66AF = undefined;
        self._id_1075._id_28EB = undefined;
        self._id_1075._id_0E8D = 0;
        self notify( "end_shoot_weapon_internal" );

        if ( self._id_015D == "scripted" )
        {
            var_2 = animscripts\shg_asm\asm_interface::_id_1051();
            self _meth_813D( var_2, var_1 );
            self._id_0794._id_64B0 = "stop";
            self._id_0794._id_7587 = "stand";
        }

        return;
    }

    var_3 = isdefined( var_0 );

    if ( self._id_015D == "cover_arrival" || self._id_015D == "pain" || self._id_015D == "death" && !animscripts\shg_asm\blackboard::_id_1772( "is_in_dying_anim" ) || self._id_015D == "melee" || self._id_002F )
        self._id_1075._id_0E8D = 0;
    else if ( isdefined( self._id_1075._id_28EB ) && self _meth_814A( self._id_1075._id_28EB ) >= 1.0 )
        self._id_1075._id_0E8D = 0;

    if ( self._id_1075._id_0E8D )
    {
        thread _id_7B40( var_1 );
        return;
    }

    if ( !var_3 )
        var_0 = _id_412D();

    thread _id_5EFA( var_0, var_1, var_3 );
}

_id_7B40( var_0 )
{
    self endon( "asm_reset" );
    self endon( "killanimscript" );
    var_1 = animscripts\shg_asm\asm_interface::_id_104C();

    if ( _id_2136() )
        self._id_1075._id_0E8D = 0;
    else
        _id_A65F( 1 );

    thread _id_5EFA( var_1, var_0, 0 );
}

_id_846A( var_0 )
{
    self endon( "asm_reset" );
    self._id_1075._id_2DA1 = var_0;

    if ( !isdefined( self._id_1075._id_5657 ) )
    {
        var_1 = animscripts\shg_asm\asm_interface::_id_104B();
        var_2 = _id_40A4( self._id_0F48, var_1, self._id_1075._id_2DA1 );
        childthread _id_A7B8( var_2 );
    }
    else
    {

    }
}

_id_4175( var_0, var_1 )
{
    if ( !isdefined( anim._id_9329 ) || !isdefined( anim._id_9329[var_0] ) )
    {

    }

    return anim._id_9329[var_0][var_1];
}

_id_416A( var_0, var_1, var_2, var_3 )
{
    [var_5, var_6] = animscripts\shg_asm\asm_interface::_id_104D( var_0 );
    [var_8, var_9] = animscripts\shg_asm\asm_interface::_id_104D( var_1 );
    [var_11, var_12] = animscripts\shg_asm\asm_interface::_id_104D( var_2 );
    [var_14, var_15] = animscripts\shg_asm\asm_interface::_id_104D( var_3 );
    var_16 = 1;

    if ( isdefined( var_5 ) && isdefined( var_8 ) && var_5 != var_8 )
    {
        var_16++;

        if ( isdefined( var_11 ) && isdefined( var_14 ) && var_8 != var_11 && var_8 != var_14 )
            var_16++;
    }

    if ( isdefined( var_6 ) && isdefined( var_9 ) && var_6 != var_9 )
    {
        var_16++;

        if ( isdefined( var_12 ) && isdefined( var_15 ) && var_9 != var_12 && var_9 != var_15 )
            var_16++;
    }

    return var_16;
}

_id_40A4( var_0, var_1, var_2, var_3 )
{
    var_4 = var_1 + "->" + var_2;

    if ( isdefined( anim._id_0EDA[self._id_0F48]._id_1E20[var_4] ) )
        return anim._id_0EDA[self._id_0F48]._id_1E20[var_4];

    var_5 = anim._id_9329[var_0].size;

    if ( var_1 == var_2 )
        return [ _id_4175( var_0, var_2 ) ];

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    var_6 = _id_4175( var_0, var_1 );
    var_7 = [];
    var_8 = [];
    var_9 = [];
    var_10 = [];
    var_10[var_6.name] = var_6;
    var_7[var_6.name] = 0;

    for ( var_11 = 0; var_10.size > 0; var_11++ )
    {
        var_12 = undefined;
        var_13 = var_5;

        foreach ( var_15 in var_10 )
        {
            var_16 = var_7[var_15.name];

            if ( var_16 < var_13 )
            {
                var_12 = var_15;
                var_13 = var_16;
            }
        }

        if ( var_12.name == var_2 )
            break;

        var_10[var_12.name] = undefined;
        var_9[var_12.name] = var_12.name;
        var_18 = var_12._id_9C80.size;

        for ( var_19 = 0; var_19 < var_18; var_19++ )
        {
            var_20 = var_12._id_9C80[var_19];
            var_21 = var_20["to"];

            if ( isdefined( var_9[var_21] ) )
                continue;

            if ( !var_3 && var_21 != var_2 && var_20["table"]._id_552A )
                continue;

            var_22 = _id_416A( var_20["from"], var_21, var_1, var_2 );
            var_23 = var_20["alias"];

            if ( animscripts\shg_asm\asm_interface::_id_1059( var_23 ) )
                var_22 = var_22 * 0.75;

            var_24 = var_7[var_12.name] + var_22;

            if ( !isdefined( var_10[var_21] ) )
                var_10[var_21] = var_20["table"];
            else if ( var_24 >= var_7[var_21] )
                continue;

            var_7[var_21] = var_24;
            var_8[var_21] = var_12;
        }
    }

    var_25 = [];

    for ( var_26 = _id_4175( var_0, var_2 ); isdefined( var_26 ) && isdefined( var_8[var_26.name] ); var_26 = var_8[var_26.name] )
        var_25[var_25.size] = var_26;

    anim._id_0EDA[var_0]._id_1E20[var_4] = var_25;
    return var_25;
}

_id_2136()
{
    var_0 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( issubstr( var_0, "_twitch" ) || issubstr( var_0, "_reload" ) || var_0 != "cover_stand_blindfire" && var_0 != "cover_crouch_blindfire" && issubstr( var_0, "_blindfire" ) || var_0 != "cover_stand_peek" && var_0 != "cover_crouch_peek" && issubstr( var_0, "_peek" ) )
    {
        animscripts\shg_asm\asm_interface::_id_1055();
        return 1;
    }

    var_1 = animscripts\shg_asm\asm_interface::_id_104C();

    if ( isdefined( var_1 ) && issubstr( var_1, "casual" ) )
    {
        animscripts\shg_asm\asm_interface::_id_1055();
        return 1;
    }

    return 0;
}

_id_A7B8( var_0 )
{
    self._id_1075._id_5657 = 1;

    for ( var_1 = var_0.size - 1; var_1 >= 0; var_1-- )
    {
        var_2 = var_0[var_1].name;

        if ( _id_5559( var_2 ) )
            continue;

        self notify( "asm_request_state_internal", var_2 );
        self waittill( "asm_state_enter", var_3 );
        var_4 = _id_4175( self._id_0F48, var_3 );

        if ( var_4._id_552A )
        {
            animscripts\shg_asm\asm_interface::_id_1080( var_3 );
            continue;
        }

        waittillframeend;
    }

    self._id_1075._id_5657 = undefined;
}

_id_3B76( var_0 )
{
    if ( common_scripts\utility::_id_562E( self._id_0AB2._id_3DDC ) )
        animscripts\shg_asm\blackboard::_id_177C( "foot_left", animscripts\shg_asm\asm_interface::_id_102A( var_0 ) );
}

_id_5EFA( var_0, var_1, var_2 )
{
    self._id_1075._id_932A = thisthread;
    self endon( "asm_reset" );

    if ( !isdefined( self ) )
        return;

    var_3 = _id_4175( self._id_0F48, var_0 );

    if ( !isdefined( var_3 ) )
        return;

    if ( var_3._id_0BBC.size == 0 )
        return;

    if ( _id_5559( var_0 ) )
    {
        _id_A8A3( var_3.name );
        return;
    }

    var_4 = undefined;

    if ( isdefined( self._id_1075._id_0E2A[var_0] ) )
        var_4 = self._id_1075._id_0E2A[var_0];
    else
    {
        var_5 = animscripts\shg_asm\asm_interface::_id_1044( var_0, var_3._id_0BBC );
        animscripts\shg_asm\asm_interface::_id_102F( var_0 );

        if ( var_5 == "#END" )
            return;

        var_4 = _id_40A0( self._id_0F48, var_5 );
    }

    self._id_1075._id_76CA = self._id_1075._id_2916;
    self._id_1075._id_2916 = var_0;
    self._id_1075._id_76B8 = self._id_1075._id_28EB;
    self._id_1075._id_28EB = var_4;
    self._id_1075._id_66AF = undefined;

    if ( !var_3._id_552A )
        _id_A0C6();

    var_6 = animscripts\shg_asm\asm_interface::_id_1051();
    self notify( "asm_state_enter", self._id_1075._id_2916 );
    self notify( "asm_state_transition", self._id_1075._id_2916 );

    if ( isdefined( self._id_1075._id_76CA ) && !animscripts\shg_asm\asm_interface::_id_1059( self._id_1075._id_76CA ) )
        self notify( "asm_state_exit", self._id_1075._id_76CA );

    if ( isdefined( var_4 ) )
    {
        var_7 = animscripts\shg_asm\blackboard::_id_1772( "anim_rate" );
        self _meth_813D( var_6, var_1, 0, anim._id_0E25 );

        if ( var_3._id_552A )
            self _meth_810D( "anim_notetrack", var_4, 1, var_1, var_7 );
        else
            self _meth_810B( "anim_notetrack", var_4, 1, var_1, var_7 );

        _id_3B76( var_4 );
    }

    if ( var_3._id_552A )
    {
        self._id_1075._id_66AF = var_3._id_9C80[0]["to"];
        var_1 = var_3._id_9C80[0]["blendTime"];
        self._id_1075._id_0E8D = 1;
        self._id_1075._id_0E8C = undefined;
        _id_A65F();
        self._id_1075._id_932A = undefined;
        thread _id_5EFA( var_3._id_9C80[0]["to"], var_1 );
        return;
    }

    _id_A8A3( var_3.name );
}

_id_67F6( var_0, var_1 )
{
    self endon( "asm_end_transition" );
    self endon( "asm_state_exit" );
    self endon( "asm_state_enter" );
    self endon( "death" );
    var_2 = _func_065( var_0 );
    wait( var_2 - var_1 );
    var_3 = self _meth_814A( var_0 );
    var_4 = _func_083( var_0, var_3, 1 );

    if ( length( var_4 ) > 0.1 )
        return 0;

    var_5 = _func_084( var_0, var_3, 1 );

    if ( var_5 > 1 )
        return 0;

    self notify( "anim_notetrack", "finish" );
}

_id_A65F( var_0 )
{
    self endon( "asm_end_transition" );

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    for (;;)
    {
        self waittill( "anim_notetrack", var_1 );

        switch ( var_1 )
        {
            case "code_move":
            case "interrupt":
                self._id_1075._id_0E8D = 0;

                if ( var_0 )
                    return;

                break;
            case "finish":
            case "end":
                self._id_1075._id_0E8D = 0;
                return;
        }
    }
}

_id_A8A3( var_0 )
{
    self endon( "asm_reset" );
    self waittill( "asm_request_state_internal", var_1 );
    self._id_1075._id_932A = undefined;
    thread _id_9C6A( var_0, var_1 );
}

_id_9C6A( var_0, var_1 )
{
    self._id_1075._id_932A = thisthread;
    self endon( "asm_reset" );

    if ( !isdefined( var_0 ) || var_0 == var_1 )
    {
        self._id_1075._id_932A = undefined;
        thread _id_5EFA( var_1, 0.2 );
        return;
    }

    var_2 = _id_4175( self._id_0F48, var_0 );
    var_3 = undefined;

    for ( var_4 = 0; var_4 < var_2._id_9C80.size; var_4++ )
    {
        if ( var_2._id_9C80[var_4]["to"] == var_1 )
        {
            var_3 = var_2._id_9C80[var_4];
            break;
        }
    }

    if ( !isdefined( var_3 ) )
        return;

    var_5 = var_3["alias"];
    var_6 = var_3["blendTime"];

    if ( !animscripts\shg_asm\asm_interface::_id_1059( var_5 ) )
    {
        var_7 = "edge:" + var_0 + "->" + var_1;
        var_5 = animscripts\shg_asm\asm_interface::_id_1044( var_7, var_5 );
        animscripts\shg_asm\asm_interface::_id_102F( var_7 );
        var_8 = _id_40A0( self._id_0F48, var_5 );

        if ( !animscripts\shg_asm\asm_interface::_id_1059( var_8 ) )
        {
            var_9 = animscripts\shg_asm\blackboard::_id_1772( "anim_rate" );
            var_10 = animscripts\shg_asm\asm_interface::_id_1051();
            self _meth_813D( var_10, var_6, 0, anim._id_0E25 );
            self _meth_810B( "anim_notetrack", var_8, 1, var_6, var_9 );
            _id_3B76( var_8 );
            self._id_1075._id_76CA = self._id_1075._id_2916;
            self._id_1075._id_2916 = var_7;
            self._id_1075._id_76B8 = self._id_1075._id_28EB;
            self._id_1075._id_28EB = var_8;
            self._id_1075._id_66AF = var_1;
            self notify( "asm_state_transition", self._id_1075._id_66AF );
            self notify( "asm_state_exit", self._id_1075._id_76CA );
            self._id_1075._id_0E8D = 1;
            self._id_1075._id_0E8C = undefined;
            childthread _id_67F6( var_8, var_6 );
            _id_A65F();
        }
    }

    waittillframeend;

    if ( !_func_279( self ) )
    {
        self._id_1075._id_932A = undefined;
        thread _id_5EFA( var_1, var_6 );
    }
}

_id_40A0( var_0, var_1, var_2 )
{
    var_3 = anim._id_0BB8[var_0][var_1];

    if ( isdefined( var_3 ) )
    {
        if ( animscripts\shg_asm\blackboard::_id_1777() )
        {
            var_4 = animscripts\shg_asm\blackboard::_id_1772( "preferred_anim_alias" );

            if ( var_4 != "none" )
                var_2 = var_4;
        }

        if ( !isdefined( var_2 ) || !isdefined( var_3[var_2] ) )
            var_2 = _id_4080();

        if ( !isdefined( var_2 ) || !isdefined( var_3[var_2] ) )
            var_2 = "default";

        if ( isdefined( var_3[var_2] ) )
            return var_3[var_2];
    }

    return undefined;
}

_id_4080()
{
    var_0 = animscripts\shg_asm\soldier\common\shared::_id_43D3( self._id_01D0 );

    switch ( var_0 )
    {
        case "rocketlauncher":
            return "rpg";
        case "smg":
            return "smg";
        case "mg":
            return "mg";
        case "gas":
            return "juggernaut";
        case "pistol_m712":
        case "pistol":
            return "pistol";
        case "spread":
        case "sniper":
        case "rifle_kar98":
        case "rifle":
        case "none":
            return undefined;
    }

    return undefined;
}

_id_678F()
{
    for (;;)
    {
        self waittill( "anim_notetrack", var_0 );
        thread _id_4A2B( var_0 );
    }
}

_id_4A2B( var_0 )
{
    var_1 = getsubstr( var_0, 0, 3 );

    switch ( var_1 )
    {
        case "sn_":
        case "sp_":
        case "vo_":
        case "ps_":
            var_2 = 1;

            if ( self._id_015D == "death" )
                var_2 = 0;

            _id_0363::_id_8D52( var_1, var_0, self, undefined, undefined, undefined, var_2 );
            break;
        default:
            break;
    }

    switch ( var_0 )
    {
        case "footstep_right_small":
        case "footstep_left_small":
        case "footstep_left_large":
        case "footstep_right_large":
            if ( self._id_0AB2._id_3DDD )
                animscripts\notetracks::_id_67B1( var_0 );

            break;
        case "fs_bk_r_lg":
        case "fs_bk_l_lg":
        case "fs_fr_r_lg":
        case "fs_fr_l_lg":
        case "fs_bk_r_sm":
        case "fs_bk_l_sm":
        case "fs_fr_r_sm":
        case "fs_fr_l_sm":
        case "footstep_back_right_large":
        case "footstep_back_left_large":
        case "footstep_front_right_large":
        case "footstep_front_left_large":
        case "footstep_back_right_small":
        case "footstep_back_left_small":
        case "footstep_front_right_small":
        case "footstep_front_left_small":
            animscripts\notetracks::_id_4ABA( var_0 );
            break;
        case "anim_pose = \"stand\"":
        case "anim_pose = 'stand'":
            self._id_0794._id_7587 = "stand";
            self._id_1075._id_0E8C = self._id_1075._id_2916;
            break;
        case "anim_pose = 'crouch'":
        case "anim_pose = \"crouch\"":
            self._id_0794._id_7587 = "crouch";
            self._id_1075._id_0E8C = self._id_1075._id_2916;
            break;
        case "anim_pose = 'prone'":
        case "anim_pose = \"prone\"":
            self._id_0794._id_7587 = "prone";
            self._id_1075._id_0E8C = self._id_1075._id_2916;
            break;
        case "anim_movement = \"stop\"":
        case "anim_movement = 'stop'":
            self._id_0794._id_64B0 = "stop";
            self._id_1075._id_0E8C = self._id_1075._id_2916;
            break;
        case "anim_movement = 'walk'":
        case "anim_movement = \"walk\"":
            self._id_0794._id_64B0 = "walk";
            self._id_1075._id_0E8C = self._id_1075._id_2916;
            break;
        case "anim_movement = 'run'":
        case "anim_movement = \"run\"":
            self._id_0794._id_64B0 = "run";
            self._id_1075._id_0E8C = self._id_1075._id_2916;
            break;
        case "stop_aim":
        case "start_aim":
            self notify( "soldier_aim_controller_tick" );
            break;
        default:
            break;
    }
}

_id_A0C6()
{
    var_0 = animscripts\shg_asm\asm_interface::_id_104B();
    [var_2, var_3] = animscripts\shg_asm\asm_interface::_id_104D( var_0 );

    if ( isdefined( var_2 ) )
        self._id_0794._id_7587 = var_2;
    else
    {

    }

    if ( isdefined( var_3 ) )
        self._id_0794._id_64B0 = var_3;
    else
    {

    }
}

_id_5559( var_0 )
{
    if ( !isdefined( self._id_1075._id_2916 ) )
        return 0;

    if ( self._id_1075._id_2916 != var_0 )
        return 0;

    return 1;
}
