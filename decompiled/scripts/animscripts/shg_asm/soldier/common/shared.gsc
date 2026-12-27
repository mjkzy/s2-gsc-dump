// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_1069()
{
    _func_13F( "ui_sp_downedally" );
    precachestring( &"add_camp_vendor_icon" );
    precachestring( &"remove_camp_vendor_icon" );
}

_id_4062( var_0, var_1 )
{
    switch ( var_0 )
    {
        case "corner_stand_left":
            if ( _id_55B8( var_1 ) || _id_55FE( var_1 ) )
                return ( 0, 0, 0 );
        case "corner_stand_left_lean":
        case "corner_crouch_left_lean":
        case "corner_crouch_left":
            return ( 0, 90, 0 );
        case "corner_stand_right":
            if ( _id_55B8( var_1 ) || _id_55FE( var_1 ) )
                return ( 0, 0, 0 );
        case "corner_stand_right_lean":
        case "corner_crouch_right_lean":
        case "corner_crouch_right":
            return ( 0, -90, 0 );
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
            return ( 0, 0, 0 );
        default:
    }

    return ( 0, 0, 0 );
}

_id_40D1( var_0, var_1, var_2 )
{
    if ( !_id_552F( var_0 ) && !_id_557F() )
        var_0 = var_1 + "_idle";
    else
        var_0 = var_1;

    var_3 = _func_0AE( var_2 );
    var_4 = [ 45, 90, 135, 180 ];
    var_5 = 181;
    var_6 = undefined;

    for ( var_7 = 0; var_7 < var_4.size; var_7++ )
    {
        var_8 = var_4[var_7];
        var_9 = _func_0AE( var_8 - var_3 );

        if ( !isdefined( var_5 ) || var_9 < var_5 )
        {
            var_5 = var_9;
            var_6 = var_8;
        }
    }

    var_10 = "r";

    if ( var_2 > 0 )
        var_10 = "l";

    var_11 = var_0 + "_track_" + var_6 + var_10;
    return var_11;
}

_id_552E()
{
    var_0 = animscripts\shg_asm\blackboard::_id_1772( "aim_on_target_threshold" );

    if ( _id_55D9() || _id_559E() )
        var_0 = 0.86;

    if ( self._id_0B67._id_0B62 >= var_0 )
        return 1;

    return 0;
}

_id_2EE1( var_0 )
{
    var_1 = var_0 * 1000;
    return gettime() - self._id_0B67._id_0B64 < var_1;
}

_id_432F()
{
    return _func_07F( self geteye(), self._id_0088 geteye(), 0, self, self._id_0088, 0 );
}

_id_432E()
{
    return _id_0A71( "get_sight_trace_to_enemy_eye", 300, [ ::_id_432F ] );
}

_id_562A( var_0 )
{
    if ( !isdefined( self._id_0088 ) || !_func_0C3( self._id_0088 ) || !isalive( self._id_0088 ) )
        return 0;

    if ( !isdefined( var_0 ) )
        var_0 = 8;

    if ( self _meth_81BA( self._id_0088, var_0 ) )
        return 1;

    var_1 = gettime() - self _meth_81BC( self._id_0088 );

    if ( var_1 < var_0 * 1000 )
    {
        var_2 = self _meth_81BD( self._id_0088 );

        if ( self.team == "axis" && distancesquared( var_2, self.origin ) < 262144 )
            return 1;

        var_3 = _id_4159();

        if ( var_3 < 128 )
            return 1;

        var_4 = _id_432E();

        if ( var_4 )
            return 1;
    }

    return 0;
}

_id_432C( var_0, var_1 )
{
    var_2 = vectornormalize( var_0.origin - var_1.origin );
    var_3 = anglestoforward( var_0.angles );
    var_4 = _func_0E9( var_2, var_3 );
    var_5 = vectordot( var_3, var_4 );

    if ( var_5 < 0.0 )
        return "left";

    if ( var_5 > 0.0 )
        return "right";

    return "none";
}

_id_427F( var_0 )
{
    switch ( var_0 )
    {
        case "none":
            return "none";
        case "neck":
        case "head":
        case "helmet":
            return "head";
        case "torso_upper":
            return "torso_upper";
        case "torso_lower":
            return "torso_lower";
        case "right_hand":
        case "right_arm_lower":
        case "right_arm_upper":
            return "right_arm";
        case "left_hand":
        case "left_arm_lower":
        case "left_arm_upper":
            return "left_arm";
        case "right_foot":
        case "right_leg_lower":
        case "right_leg_upper":
            return "right_leg";
        case "left_foot":
        case "left_leg_lower":
        case "left_leg_upper":
            return "left_leg";
        case "soft":
        case "armor":
        case "shield":
        case "gun":
            return "equipment";
        default:
    }
}

_id_4143()
{
    return 256;
}

_id_42CC( var_0 )
{
    if ( self._id_0F48 == "dog" )
    {
        if ( !isdefined( var_0 ) )
            return "run";

        return var_0;
    }

    if ( isdefined( self.grenade ) )
        return "run";

    var_1 = animscripts\shg_asm\blackboard::_id_1772( "preferred_move_mode" );

    if ( isdefined( var_0 ) && var_1 == "none" )
        return var_0;

    return var_1;
}

_id_42CB()
{
    return animscripts\shg_asm\blackboard::_id_1772( "preferred_anim_alias" );
}

_id_8561( var_0 )
{
    animscripts\shg_asm\blackboard::_id_177C( "preferred_anim_alias", var_0 );
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();
    var_2 = animscripts\shg_asm\asm_interface::_id_1046( var_1 );

    if ( isdefined( var_2 ) && self _meth_8526( var_2 ) && isdefined( self._id_1075._id_28EB ) && self._id_1075._id_28EB != var_2 && !common_scripts\utility::_id_562E( self._id_1075._id_5657 ) )
    {
        var_3 = animscripts\shg_asm\blackboard::_id_1772( "anim_rate" );
        var_4 = 0.2;
        self _meth_813D( animscripts\shg_asm\asm_interface::_id_1051(), var_4, 0, anim._id_0E25 );
        self _meth_810B( "anim_notetrack", var_2, 1, var_4, var_3 );
        self._id_1075._id_28EB = var_2;
    }
}

_id_4233( var_0 )
{
    var_1 = 15;
    var_2 = _id_55F1();

    if ( self.type == "dog" || self.type == "civilian" )
        return "run_forward";

    if ( animscripts\shg_asm\soldier\move::_id_55A4() )
        return "smoke_walk";

    if ( self _meth_81CD() )
        return "burn_walk";

    var_3 = self _meth_865F( 48 );

    if ( var_3 == "up" )
        return "stairs_up";
    else if ( var_3 == "down" )
        return "stairs_down";

    var_4 = _id_42CC( "run" );

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    if ( !var_2 )
    {
        var_5 = 0;

        if ( var_0 && self._id_0794._id_64B0 != "run" && !isdefined( self.grenade ) )
            var_5 = 1;

        if ( var_5 || _id_8B4F() )
        {
            var_6 = _id_4373( var_4 );
            return var_6;
        }
    }

    switch ( var_4 )
    {
        case "run":
            var_7 = "run_forward";
            var_8 = "sprint_forward";

            if ( var_2 )
                return var_7;

            if ( !animscripts\shg_asm\blackboard::_id_1772( "sprint_enabled" ) )
                return var_7;

            var_9 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( var_9 != var_7 && var_9 != var_8 )
                return var_7;

            if ( var_9 == var_7 )
            {
                var_10 = animscripts\shg_asm\asm_interface::_id_1048();

                if ( !isdefined( var_10 ) || self _meth_814B( var_10 ) < 1 )
                    return var_7;
            }

            var_11 = self _meth_8578();

            if ( var_11 > animscripts\shg_asm\blackboard::_id_1772( "sprint_min_distance" ) )
                return var_8;

            return var_7;
        case "walk":
            return "walk_forward";
        default:
    }
}

_id_43B6( var_0 )
{
    var_1 = "_start_";
    var_2 = [ var_0 + var_1 + 1, var_0 + var_1 + 2, var_0 + var_1 + 3, var_0 + var_1 + 4, var_0 + var_1 + 6, var_0 + var_1 + 7, var_0 + var_1 + 8, var_0 + var_1 + 9 ];
    var_3 = [];
    var_4 = _id_5550( var_0 ) && isdefined( self._id_0139 ) && self._id_0139.type == "Cover Multi";

    for ( var_5 = 0; var_5 < var_2.size; var_5++ )
    {
        var_6 = var_2[var_5];

        if ( var_4 && var_6 == var_0 + var_1 + 8 )
            continue;

        if ( animscripts\shg_asm\asm_interface::_id_1076( var_6 ) )
            var_3[var_3.size] = var_6;
    }

    return var_3;
}

_id_42C6( var_0 )
{
    var_1 = _id_55F1();

    if ( self.type == "dog" || self.type == "civilian" || var_1 )
    {
        if ( self.type != "dog" && _id_0290::_id_0AA6() == "walk" )
            return _id_43B6( "walk_exposed" );
        else
            return _id_43B6( "exposed" );
    }

    if ( issubstr( var_0, "casual" ) )
        var_0 = "exposed";
    else if ( animscripts\shg_asm\asm_interface::_id_105C( var_0 ) )
        var_0 = _id_4142();

    var_2 = animscripts\shg_asm\asm_interface::_id_1077( var_0 );
    var_3 = _id_42CC();

    if ( var_3 == "walk" )
    {
        var_4 = "walk_" + var_2;
        var_5 = _id_43B6( var_4 );

        if ( var_5.size > 0 )
            return var_5;
    }

    var_6 = _id_43B6( var_2 );

    if ( var_6.size == 0 )
    {
        var_7 = _id_4142();
        var_6 = _id_43B6( var_7 );
    }

    return var_6;
}

_id_40B4( var_0, var_1 )
{
    var_2 = "_stop_";
    var_3 = undefined;

    if ( !isdefined( var_0 ) )
    {
        if ( self _meth_81C9( "stand" ) && self._id_0794._id_7587 == "stand" )
            var_3 = "exposed";
        else if ( self _meth_81C9( "crouch" ) && self._id_0794._id_7587 == "crouch" )
            var_3 = "exposed_crouch";
        else if ( self _meth_81C9( "prone" ) && self._id_0794._id_7587 == "prone" )
            var_3 = "prone";
        else if ( self _meth_81C9( "stand" ) )
            var_3 = "exposed";
        else if ( self _meth_81C9( "crouch" ) )
            var_3 = "exposed_crouch";
        else if ( self _meth_81C9( "prone" ) )
            var_3 = "prone";
    }
    else
        var_3 = _id_4249( var_0 );

    var_4 = var_3 + var_2;

    if ( !isdefined( var_1 ) )
    {
        var_1 = _id_42CC();

        if ( var_1 == "none" )
        {
            var_5 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( issubstr( var_5, "walk" ) )
                var_1 = "walk";
        }
    }

    if ( var_1 == "walk" )
    {
        var_6 = "walk_" + var_4;

        if ( animscripts\shg_asm\asm_interface::_id_1076( var_6 + 2 ) )
            return var_6;
    }

    return var_4;
}

_id_4248( var_0 )
{
    if ( isdefined( var_0 ) && var_0 )
        var_1 = self._id_0139;
    else
        var_1 = self._id_010D;

    if ( !isdefined( var_1 ) )
        return undefined;

    return _id_4249( var_1 );
}

_id_4249( var_0 )
{
    if ( !isdefined( var_0.type ) || isdefined( var_0.classname ) && var_0.classname == "script_origin" || _id_557F() )
        return "exposed";

    var_1 = var_0 _meth_8039( "stand" ) && self _meth_81C9( "stand" );
    var_2 = var_0 _meth_8039( "crouch" ) && self _meth_81C9( "crouch" );
    var_3 = var_0 _meth_8039( "prone" ) && self _meth_81C9( "prone" );
    var_4 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( _id_5616( var_4 ) )
    {
        var_1 = 0;
        var_2 = 1;
        var_3 = 0;
    }

    if ( !var_1 && !var_2 && !var_3 )
        var_1 = 1;

    if ( var_1 && var_2 )
    {
        if ( self._id_0794._id_7587 == "stand" )
            var_2 = 0;

        if ( self._id_0794._id_7587 == "crouch" )
            var_1 = 0;

        if ( _id_553B() )
            var_2 = 1;
    }

    switch ( var_0.type )
    {
        case "Exposed Crouch":
        case "Scripted":
        case "End":
        case "Begin":
        case "Ambush":
        case "Guard":
        case "Path":
        case "Exposed":
            if ( var_2 )
                return "exposed_crouch";

            return "exposed";
        case "Cover Left Crouch":
        case "Cover Left":
            if ( var_2 )
            {
                if ( _id_55B8() || _id_55FE() )
                    return "cover_crouch";

                return "corner_crouch_left";
            }

            return "corner_stand_left";
        case "Cover Right Crouch":
        case "Cover Right":
            if ( var_2 )
            {
                if ( _id_55B8() || _id_55FE() )
                    return "cover_crouch";

                return "corner_crouch_right";
            }

            return "corner_stand_right";
        case "Cover Crouch Window":
        case "Conceal Crouch":
        case "Cover Crouch":
            return "cover_crouch";
        case "Conceal Stand":
        case "Cover Stand":
            return "cover_stand";
        case "Cover Multi":
            var_5 = animscripts\shg_asm\soldier\cover_multi::_id_8394( var_0, self._id_0088 );
            return var_5;
        case "Conceal Prone":
        case "Cover Prone":
            if ( _id_55FE() )
                return "exposed_crouch";

            return "prone";
        case "Turret":
            return "exposed";
    }

    return "exposed";
}

_id_559D()
{
    var_0 = _id_412B();
    return isdefined( var_0 );
}

_id_559F()
{
    var_0 = _id_412B();

    if ( !isdefined( var_0 ) )
        return 0;

    if ( _id_5548( var_0 ) )
        return 1;

    return 0;
}

_id_559E()
{
    var_0 = _id_412B();

    if ( !isdefined( var_0 ) )
        return 0;

    if ( _id_5546( var_0 ) )
        return 1;

    return 0;
}

_id_412B()
{
    var_0 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( _id_5545( var_0 ) )
        return var_0;

    if ( animscripts\shg_asm\asm_interface::_id_1056( var_0 ) )
    {
        var_1 = animscripts\shg_asm\asm_interface::_id_104C();

        if ( _id_5545( var_1 ) && isdefined( self._id_1075._id_0E8C ) )
            return var_1;

        var_2 = animscripts\shg_asm\asm_interface::_id_104F();

        if ( _id_5545( var_2 ) && isdefined( self._id_1075._id_0E8C ) )
            return var_2;
    }

    return undefined;
}

_id_5548( var_0 )
{
    switch ( var_0 )
    {
        case "walk_combat_right_start":
        case "walk_combat_left_start":
        case "walk_combat_backward_start":
        case "walk_combat_forward_start":
        case "walk_combat_right_stop":
        case "walk_combat_left_stop":
        case "walk_combat_backward_stop":
        case "walk_combat_forward_stop":
        case "walk_combat_right":
        case "walk_combat_left":
        case "walk_combat_backward":
        case "walk_combat_forward":
            return 1;
    }

    return 0;
}

_id_5549( var_0 )
{
    switch ( var_0 )
    {
        case "walk_combat_right_stop":
        case "walk_combat_left_stop":
        case "walk_combat_backward_stop":
        case "walk_combat_forward_stop":
            return 1;
    }

    return 0;
}

_id_5547( var_0 )
{
    switch ( var_0 )
    {
        case "walk_combat_right_start":
        case "walk_combat_left_start":
        case "walk_combat_backward_start":
        case "walk_combat_forward_start":
            return 1;
    }

    return 0;
}

_id_5546( var_0 )
{
    switch ( var_0 )
    {
        case "run_combat_right":
        case "run_combat_left":
        case "run_combat_backward":
        case "run_combat_forward":
            return 1;
    }

    return 0;
}

_id_5545( var_0 )
{
    return _id_5548( var_0 ) || _id_5546( var_0 );
}

_id_55A2()
{
    var_0 = animscripts\shg_asm\asm_interface::_id_104B();

    switch ( var_0 )
    {
        case "dying_stand_2_back":
        case "dying_back_reload":
        case "dying_back_twitch":
        case "dying_back_aim":
        case "dying_back_fire":
        case "dying_crawl":
        case "dying_crawl_back":
            return 1;
    }

    return 0;
}

_id_43DF( var_0 )
{
    var_1 = _id_43D3( self._id_01D0 );

    if ( !isdefined( anim._id_A9B9[var_1][var_0] ) )
        return undefined;

    return anim._id_A9B9[var_1][var_0];
}

_id_428A()
{
    return _id_43DF( 8 );
}

_id_4289()
{
    return _id_43DF( 9 );
}

_id_8B4F()
{
    if ( isdefined( self.grenade ) )
    {
        if ( isdefined( self._id_0088 ) )
        {
            var_0 = distance( self.origin, self.grenade.origin );
            var_1 = _id_4159();

            if ( var_0 < var_1 )
                return 0;
        }
        else
            return 0;
    }

    if ( self._id_00B6 )
        return 0;

    if ( self._id_01D0 == "none" )
        return 0;

    if ( animscripts\shg_asm\blackboard::_id_1772( "force_combat_walk" ) )
        return 1;

    if ( animscripts\shg_asm\blackboard::_id_1772( "force_combat_run" ) )
        return 1;

    var_2 = _id_416D();

    if ( !isdefined( var_2 ) )
        return 0;

    if ( !animscripts\shg_asm\blackboard::_id_1772( "combat_move_enabled" ) )
        return 0;

    var_3 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( _id_5555( var_3 ) )
        return 0;

    if ( common_scripts\utility::_id_562E( self._id_324D ) )
        return 0;

    if ( isdefined( self._id_010D ) && isdefined( var_2 ) && !self _meth_81F1() )
    {
        var_4 = vectortoangles( var_2.origin - self._id_010D.origin );

        if ( _func_0AE( var_4[1] - self._id_010D.angles[1] ) > 90 )
        {
            var_5 = _id_4284();

            if ( var_5 < 256 )
                return 1;
        }
    }

    var_1 = _id_4159();

    if ( var_1 > 256 && _id_561F() && !_id_560C() )
        return 0;

    if ( isdefined( self._id_010D ) )
    {
        var_6 = _id_4249( self._id_010D );

        if ( _id_5555( var_6 ) && self _meth_81F1() || self._id_0794._id_64B0 == "run" )
        {
            var_7 = 150;

            if ( _id_5545( var_3 ) && self._id_0794._id_64B0 == "run" )
                var_7 = 192;

            if ( !_id_559D() )
                var_7 = var_7 * 1.25;

            var_5 = _id_4284();

            if ( var_5 > 0 && var_5 < var_7 )
                return 0;
        }
    }
    else if ( self._id_0794._id_64B0 != "run" && !common_scripts\utility::_id_562E( self._id_293D ) )
    {
        var_5 = _id_4284();

        if ( var_5 > 0 && var_5 < 150 )
            return 1;
    }

    if ( self._id_0794._id_64B0 == "stop" && _id_5555( var_3 ) )
        return 0;

    if ( self._id_0794._id_64B0 == "run" )
    {
        if ( self _meth_8578() < 64 )
            return 0;

        var_8 = vectortoangles( self._id_00F1 );
        var_9 = _func_0DD( var_8[1] - self.angles[1] );

        if ( _func_0AE( var_9 ) > 90 )
            return 0;
    }

    if ( self _meth_8190() )
    {
        var_8 = vectortoangles( self._id_00F1 );
        var_10 = vectortoangles( var_2.origin - self.origin );
        var_9 = _func_0DD( var_8[1] - var_10[1] );

        if ( _func_0AE( var_9 ) > 60 )
            return 0;
    }

    var_11 = _id_43DF( 1 );

    if ( var_11 == 0 )
        return 0;

    if ( _id_559D() )
    {
        var_5 = _id_4284();

        if ( var_5 > 0 && var_5 < 64 )
            return 0;

        var_11 = var_11 * 1.25;
    }
    else
    {
        if ( var_1 < self._id_0102 )
            return 0;

        if ( var_1 < self._id_011D )
            return 0;
    }

    if ( var_1 > var_11 )
        return 0;

    if ( _id_563E() && var_1 < _id_432D() )
        return 0;

    if ( _func_0C3( var_2 ) && !self _meth_81BA( var_2, 0.2 ) )
        return 0;

    return 1;
}

_id_40E9()
{
    return _id_43DF( 6 );
}

_id_428E()
{
    return _id_43DF( 3 );
}

_id_428F()
{
    return _id_43DF( 7 );
}

_id_428D()
{
    return _id_43DF( 4 );
}

_id_A9AA()
{
    return _id_43DF( 5 );
}

_id_4215()
{
    return _id_43DF( 10 );
}

_id_4214()
{
    return _id_43DF( 11 );
}

_id_407B()
{
    return _id_43DF( 12 );
}

_id_A9AC()
{
    if ( !_id_4B4C() )
        return 0;

    var_0 = _id_40E7();

    if ( var_0 <= 0 )
        return 1;

    return 0;
}

_id_A9B3()
{
    if ( self._id_01D0 == "none" )
        return 0;

    var_0 = _id_40E7();

    if ( var_0 <= 0 )
        return 0;

    return 1;
}

_id_8B71()
{
    if ( self._id_01D0 == "none" )
        return 0;

    var_0 = _id_428D();
    var_1 = _id_43D5( self._id_01D0 );
    var_2 = _id_40E7();

    if ( var_2 <= var_0 * var_1 )
        return 1;

    return 0;
}

_id_8424()
{
    if ( self._id_0098 )
        return 0;

    if ( self._id_0057 == "no_cover" )
        return 0;

    var_0 = self._id_010D;
    var_1 = self _meth_81EE();
    var_2 = self _meth_81A6();

    if ( isdefined( var_1 ) && ( !isdefined( var_2 ) || self _meth_815B( var_1.origin ) ) )
    {
        if ( !isdefined( var_0 ) || var_0 != var_1 )
        {
            var_3 = self._id_00DE;
            self._id_00DE = 0;

            if ( self _meth_81F0( var_1 ) )
                return 1;

            self._id_00DE = var_3;
        }
    }

    return 0;
}

_id_8B5B()
{
    if ( level._id_0A17[self.team] > 0 && level._id_0A17[self.team] < level._id_0A18 )
    {
        if ( gettime() - level._id_5B6D[self.team] > 4000 )
            return 0;

        var_0 = level._id_5B6A[self.team];

        if ( var_0 == self )
            return 0;

        var_1 = isdefined( var_0 ) && distancesquared( self.origin, var_0.origin ) < 65536;

        if ( ( var_1 || distancesquared( self.origin, level._id_5B6C[self.team] ) < 65536 ) && ( !isdefined( self._id_0088 ) || distancesquared( self._id_0088.origin, level._id_5B6B[self.team] ) < 262144 ) )
            return 1;
    }

    return 0;
}

_id_2138()
{
    if ( !isdefined( level._id_5B6D[self.team] ) )
        return 0;

    if ( _id_8B5B() )
        return 1;

    if ( gettime() - level._id_5B6D[self.team] < level._id_0A19 )
        return 0;

    if ( !_func_0C3( self._id_0088 ) )
        return 0;

    if ( level._id_0A17[self.team] )
        level._id_0A17[self.team] = 0;

    var_0 = isdefined( self._id_0A14 ) && self._id_0A14;

    if ( !var_0 )
    {
        var_1 = 0;
        var_2 = 0;
        var_3 = self _meth_81A6();
        var_4 = _func_0CB( self.team, self._id_0088.team );

        for ( var_5 = 0; var_5 < var_4.size; var_5++ )
        {
            var_6 = var_4[var_5];

            if ( !isdefined( var_3 ) || self _meth_815B( var_6.origin ) )
            {
                if ( var_6.team == self.team )
                {
                    var_1++;
                    continue;
                }

                if ( var_6.team == self._id_0088.team )
                    var_2++;
            }
        }

        if ( var_1 < var_2 )
            return 0;
    }

    return 1;
}

_id_2137()
{
    return _id_0A71( "check_advance_on_enemy_conditions", 900, [ ::_id_2138 ] );
}

_id_7AA3( var_0, var_1 )
{
    if ( !isdefined( self._id_0088 ) )
        return 0;

    if ( !self._id_0AB2._id_3611 )
        return 0;

    if ( self._id_0098 )
        return 0;

    if ( !animscripts\shg_asm\blackboard::_id_1772( "reacquire_move_to_enemy_enabled" ) )
        return 0;

    if ( self._id_0057 == "ambush" || self._id_0057 == "ambush_nodes_only" )
        return 0;

    var_2 = self _meth_81A6();

    if ( isdefined( var_2 ) && !self _meth_815B( self._id_0088.origin ) )
        return 0;

    if ( !isdefined( var_1 ) || !var_1 )
    {
        if ( !_id_2137() )
            return 0;
    }

    if ( !self _meth_81F3( var_0 ) )
        return 0;

    if ( !self _meth_81F5() )
        return 0;

    self._id_00DF = 0;
    self._id_00DE = 0;

    if ( level._id_0A17[self.team] == 0 )
    {
        level._id_5B6D[self.team] = gettime();
        level._id_5B6A[self.team] = self;
    }

    level._id_5B6C[self.team] = self.origin;
    level._id_5B6B[self.team] = self._id_0088.origin;
    level._id_0A17[self.team]++;
    return 1;
}

_id_981F( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = vectortoangles( var_1 - var_0 );
    var_8 = _func_0DD( var_2[1] - var_7[1] );
    var_9 = _func_0DD( var_2[0] - var_7[0] );

    if ( var_8 > var_3 && var_8 < var_4 && var_9 > var_5 && var_9 < var_6 )
        return 1;

    return 0;
}

_id_409B( var_0 )
{
    var_1 = 0;

    switch ( var_0 )
    {
        case 2:
            var_1 = 0;
            break;
        case 3:
            var_1 = -45;
            break;
        case 6:
            var_1 = -90;
            break;
        case 9:
            var_1 = -135;
            break;
        case 8:
            var_1 = 180;
            break;
        case 7:
            var_1 = 135;
            break;
        case 4:
            var_1 = 90;
            break;
        case 1:
            var_1 = 45;
            break;
        default:
    }

    return var_1;
}

_id_2201( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = [ 1, 2, 3, 4, 6, 7, 8, 9 ];
    var_7 = 60;
    var_8 = self.origin;
    var_9 = vectornormalize( var_1 - var_8 );

    for ( var_10 = 0; var_10 < var_6.size; var_10++ )
    {
        var_11 = var_6[var_10];
        var_12 = var_0 + var_11;

        if ( !animscripts\shg_asm\asm_interface::_id_1076( var_12 ) )
            continue;

        if ( !animscripts\shg_asm\blackboard::_id_1772( "foot_left" ) && animscripts\shg_asm\asm_interface::_id_1076( var_12 + "_r" ) )
            var_12 = var_12 + "_r";

        var_13 = animscripts\shg_asm\asm_interface::_id_1046( var_12 );
        var_14 = _func_083( var_13, 0, 1 );
        var_15 = _func_212( var_13, 0, 1 );
        var_16 = _func_111( var_1, var_2, var_14, var_15, ( 0, 0, 0 ), ( 0, 0, 0 ) );
        var_17 = var_16["origin"];
        var_18 = vectornormalize( var_1 - var_17 );
        var_19 = vectordot( var_18, var_9 );

        if ( !isdefined( var_3 ) || var_19 > var_3 )
        {
            var_3 = var_19;
            var_4 = var_12;
            var_5 = var_17;
        }
    }

    return [ var_4, var_5 ];
}

_id_6AAD( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isdefined( var_3 ) )
        var_3 = "gravity";

    if ( !isdefined( var_4 ) )
        var_4 = 0;

    self _meth_818D( var_3 );
    _id_6C35( var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        var_5 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( var_5 != var_2 )
            animscripts\shg_asm\asm_interface::_id_107D( var_2 );
    }

    self._id_00DE = var_4;
}

_id_6A84( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "none";

    self _meth_818D( var_0, 0 );
    self _meth_818E( "face angle", self.angles[1] );
}

_id_41B2()
{
    var_0 = ( 0, 0, 80 );

    if ( self._id_0794._id_7587 == "crouch" )
        var_0 = ( 0, 0, 65 );
    else if ( self._id_0794._id_7587 == "prone" )
        var_0 = ( 0, 0, 50 );

    return var_0;
}

_id_216E( var_0 )
{
    var_1 = _id_41B2();
    var_2 = self _meth_819F( var_1, var_0, 1, "mid time 2", "mid time 3", "mid time 1", "mid time 4", "min time", "max time" );
    animscripts\shg_asm\blackboard::_id_177C( "grenade_throw_vec", var_2 );
    return isdefined( var_2 );
}

_id_216D()
{
    if ( self._id_00B2 <= 0 )
        return 0;

    if ( self._id_00B4 == "none" )
        return 0;

    if ( !animscripts\shg_asm\blackboard::_id_1772( "grenades_enabled" ) )
        return 0;

    if ( _id_5591() )
        return 0;

    var_0 = animscripts\shg_asm\blackboard::_id_1772( "dont_shoot" );

    if ( var_0 )
        return 0;

    if ( !_id_562A() )
        return 0;

    if ( isdefined( self._id_0088.grenade ) )
        return 0;

    if ( _func_2DE( self.origin, self._id_0088.origin, self ) )
        return 0;

    var_1 = _id_4243();

    if ( isdefined( var_1 ) )
    {
        var_2 = level animscripts\shg_asm\blackboard::_id_1772( var_1 );

        if ( gettime() < var_2 )
            return 0;
    }

    if ( !self _meth_81CE( self._id_0088, self._id_0088.origin ) )
        return 0;

    var_3 = _id_4159();

    if ( var_3 < 512 )
        return 0;

    var_4 = _id_41B2();
    var_5 = self _meth_81CF( var_4, 0, "mid time 2", "mid time 3", "mid time 1", "mid time 4", "min time", "max time" );
    animscripts\shg_asm\blackboard::_id_177C( "grenade_throw_vec", var_5 );
    return isdefined( var_5 );
}

_id_30F2( var_0, var_1 )
{
    var_2 = "anim_notetrack";

    if ( isdefined( var_1 ) )
        var_3 = _func_041( var_1 );
    else
        var_3 = _func_041( self._id_00B4 );

    var_4 = self._id_015D == "grenade_return_throw";
    var_5 = 0;
    var_6 = 0;

    for (;;)
    {
        self waittill( var_2, var_7 );

        if ( var_0 != animscripts\shg_asm\asm_interface::_id_104B() )
            return 0;

        if ( var_7 == "grenade_left" || var_7 == "grenade_right" )
        {
            var_5 = 1;

            if ( var_4 )
            {
                var_8 = self _meth_8188();

                if ( !isdefined( var_8 ) )
                {
                    self notify( "grenade_return_throw_end" );
                    return 0;
                }

                _id_6C36( var_8 );
            }
            else
            {
                self attach( var_3, "TAG_INHAND" );
                thread _id_2E3B();
            }
        }

        if ( var_7 == "grenade_throw" )
        {
            var_6 = 1;

            if ( isdefined( var_1 ) )
                self _meth_85F3( var_1 );
            else
                self _meth_81D2();

            if ( !var_4 )
                self detach( var_3, "TAG_INHAND" );

            self notify( "grenade_thrown" );
        }

        if ( var_7 == "end" )
            break;
    }

    return var_6;
}

_id_2E3B()
{
    self endon( "grenade_fire" );
    self waittill( "killanimscript" );

    if ( _func_279( self ) )
        return;

    var_0 = _func_041( self._id_00B4 );
    var_1 = self detach( var_0, "TAG_INHAND", 0 );

    if ( var_1 && !self._id_0068 )
    {
        var_2 = self gettagorigin( "TAG_INHAND" );
        var_3 = _func_082( var_2, 8 );
        waitframe();

        if ( _func_279( self ) )
            return;

        if ( self._id_015D == "pain" || self._id_015D == "death" )
            self _meth_8040( var_2, var_3, 1.5, 0 );
    }
}

_id_6C36( var_0 )
{
    var_1 = vectortoangles( var_0 );
    self _meth_818D( "gravity" );
    self _meth_818E( "face angle", var_1[1] );
}

_id_4243()
{
    var_0 = undefined;

    if ( isdefined( self.team ) )
    {
        if ( self.team == "axis" )
            var_0 = "next_grenade_throw_by_axis";

        if ( self.team == "allies" )
            var_0 = "next_grenade_throw_by_allies";
    }

    return var_0;
}

_id_A0B8()
{
    var_0 = _id_4243();

    if ( !isdefined( var_0 ) )
        return;

    level animscripts\shg_asm\blackboard::_id_177C( var_0, gettime() + 24000 );
}

_id_30F1( var_0, var_1, var_2, var_3, var_4 )
{
    if ( isalive( self ) && animscripts\shg_asm\asm_interface::_id_1076( var_0 ) )
    {
        _id_A0B8();

        if ( !isdefined( var_4 ) || !var_4 )
        {
            if ( randomint( 100 ) >= 40 )
                return 0;
        }

        var_5 = isdefined( var_1 ) && self._id_015D != "combat";

        if ( var_5 )
            animscripts\shg_asm\asm_interface::_id_1041( var_0, [ ::_id_6AAD, var_1, var_2, undefined, "gravity", 1 ] );
        else
            animscripts\shg_asm\asm_interface::_id_103D( var_0, [ ::_id_6A84, "gravity" ] );

        _id_02A8::_id_2A58( self._id_00B4, self.team == "allies", 0 );
        animscripts\shg_asm\asm_interface::_id_106A( var_0 );
        animscripts\shg_asm\asm_interface::_id_107D( var_0 );
        self._id_0159 = 0;
        var_6 = self._id_00DE;

        if ( isdefined( self._id_010D ) && distancesquared( self.origin, self._id_010D.origin ) < 3600 )
            self._id_00DE = 1;

        var_7 = animscripts\shg_asm\blackboard::_id_1772( "grenade_throw_vec" );

        if ( !var_5 )
            _id_6C36( var_7 );

        var_8 = _id_30F2( var_0, var_3 );
        self._id_0159 = 1;
        self._id_00DE = var_6;
        return var_8;
    }

    return 0;
}

_id_30E6()
{
    if ( self._id_0098 )
        return 0;

    if ( self._id_00DE || self._id_00DF )
        return 0;

    if ( !isdefined( self._id_010D ) )
        return 0;

    if ( !self _meth_815D( self._id_010D ) )
        return 0;

    var_0 = self _meth_81EB();

    if ( !isdefined( var_0 ) )
        return 0;

    if ( self _meth_81F0( var_0 ) && self._id_010D == var_0 )
    {
        waitframe();
        return 1;
    }

    return 0;
}

_id_6A8F( var_0, var_1 )
{
    self _meth_818D( "none" );
    _id_0293::_id_7499( "cover" );
    _id_6C35( var_0, var_1 );

    if ( !_id_55CC() )
        thread _id_5C9E( var_0, var_1, 0.2, 0 );
}

_id_6C35( var_0, var_1 )
{
    self _meth_818E( "face angle", var_0.angles[1] + _id_4062( var_1 )[1] );
}

_id_6A94( var_0, var_1, var_2 )
{
    _id_7B7F();
    self _meth_818D( "none" );
    self _meth_818E( "face angle", self.angles[1] );

    if ( isdefined( var_2 ) )
        self._id_00DE = var_2;

    _id_02A8::_id_2A56( "act_reload", self.team == "allies" );
}

_id_6A82( var_0, var_1, var_2 )
{
    _id_6A8F( var_0, var_1 );

    if ( isdefined( var_2 ) && var_2 )
        self _meth_818E( "face enemy" );

    animscripts\shg_asm\blackboard::_id_177C( "next_blindfire_time", gettime() + 24000 );

    for (;;)
    {
        animscripts\shg_asm\asm_interface::_id_107A( "fire" );
        var_3 = self _meth_81B3();
        var_4 = self _meth_81B4();
        animscripts\shg_asm\blackboard::_id_177C( "custom_shoot_at_pos", var_3 + anglestoforward( var_4 ) );
        animscripts\shg_asm\blackboard::_id_177C( "custom_shoot_at_precise", 1 );
        _id_309B();
        animscripts\shg_asm\soldier\common\aim_and_fire::_id_30E5();
        animscripts\shg_asm\blackboard::_id_177C( "custom_shoot_at_pos", "none" );
        animscripts\shg_asm\blackboard::_id_177C( "custom_shoot_at_precise", 0 );
    }
}

_id_0B63( var_0 )
{
    var_1 = self.angles;

    for ( var_2 = 0; var_2 < 10; var_2++ )
    {
        var_1 = _func_10A( var_1, var_0, 0.1 );
        self _meth_818E( "face angle 3d", var_1 );
        waitframe();
    }

    self _meth_818E( "face angle 3d", var_0 );
}

_id_3101( var_0 )
{
    if ( self._id_0794._id_64B0 != "stop" && self._id_015D == "move" )
    {
        var_1 = "run_forward_whizby";

        if ( animscripts\shg_asm\asm_interface::_id_1057( var_1 ) )
        {
            var_2 = isplayer( animscripts\shg_asm\blackboard::_id_1772( "whizby_shooter" ) ) && self.team == "allies";
            animscripts\shg_asm\asm_interface::_id_1041( var_1, [ animscripts\shg_asm\soldier\whizby::_id_6A9A, var_2 ] );
            animscripts\shg_asm\asm_interface::_id_106A( var_1 );
            animscripts\shg_asm\asm_interface::_id_1080( var_1 );
            animscripts\shg_asm\common\move_common::_id_6AB0();
        }

        return;
    }

    animscripts\shg_asm\blackboard::_id_177C( "whizby_shooter", var_0 );
    animscripts\shg_asm\soldier\whizby::_id_7636();
    self _meth_8195( animscripts\shg_asm\soldier\whizby::main, animscripts\shg_asm\soldier\whizby::_id_0085, "whizby" );
}

_id_5591()
{
    if ( !isdefined( self._id_640D ) )
        return 0;

    if ( gettime() - self._id_640D > 100 )
        return 0;

    return 1;
}

_id_AA1E()
{
    for (;;)
    {
        self waittill( "bulletwhizby", var_0 );

        if ( _id_55A5() )
            continue;

        if ( _id_5591() )
            continue;

        var_1 = self.team == var_0.team && isplayer( var_0 );
        var_2 = var_0._id_01D0;

        if ( isplayer( var_0 ) )
            var_2 = var_0 getcurrentweapon();

        var_3 = var_0 _id_55B8( var_2 ) || var_0 _id_55FE( var_2 ) || var_0 _id_560E( var_2 );

        if ( _id_559D() )
            continue;

        var_4 = animscripts\shg_asm\asm_interface::_id_104C();

        if ( isdefined( var_4 ) && _id_5545( var_4 ) )
            continue;

        var_5 = _id_42CC();

        if ( !var_1 && !var_3 && var_5 == "walk" )
            continue;

        if ( !self._id_0159 )
            continue;

        if ( isdefined( self.grenade ) )
            continue;

        if ( self._id_0191 > 15 && self._id_0794._id_64B0 != "stop" )
            continue;

        if ( !var_3 && self._id_0098 && isdefined( self._id_010D ) && !self _meth_815E() )
            continue;

        if ( !animscripts\shg_asm\blackboard::_id_1772( "whizby_enabled" ) )
            continue;

        var_6 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( issubstr( var_6, "blindfire" ) )
            continue;

        var_7 = self _meth_8578();

        if ( var_7 > 0 && var_7 < 150 )
            continue;

        var_8 = 65;
        var_9 = self._id_010D;
        var_10 = undefined;

        if ( isdefined( var_9 ) )
            var_10 = _id_4249( var_9 );

        if ( isdefined( var_9 ) && !_id_5615( var_10 ) && !var_3 && self _meth_815E() )
        {
            if ( self.team == "allies" )
                var_8 = 30;
            else
                var_8 = 0;
        }
        else if ( var_1 || var_3 )
            var_8 = 80;
        else if ( !isdefined( var_0.team ) || self.team == var_0.team )
            var_8 = 40;

        if ( var_1 && self._id_0794._id_64B0 == "stop" )
        {
            var_11 = animscripts\shg_asm\blackboard::_id_1772( "next_reaction_time_to_player" );

            if ( gettime() < var_11 )
                continue;
        }
        else
        {
            var_12 = animscripts\shg_asm\blackboard::_id_1772( "next_reaction_time" );

            if ( gettime() < var_12 )
                continue;
        }

        if ( var_8 > 0 && randomint( 100 ) < var_8 )
        {
            if ( !var_1 && !var_3 )
            {
                if ( _func_211( self.origin, var_0.origin ) < 65536 )
                    continue;

                if ( self _meth_81B9( var_0 ) )
                    continue;

                if ( isdefined( self._id_0088 ) && _func_211( self.origin, self._id_0088.origin ) < 262144 )
                    continue;
            }

            _id_3101( var_0 );
        }
    }
}

_id_555B()
{
    return self._id_015D == "pain" || self._id_015D == "death" || self._id_015D == "init";
}

_id_427E( var_0, var_1 )
{
    var_2 = _id_4135( var_0, var_1 );

    switch ( var_2 )
    {
        case "front":
            return "back";
        case "back":
            return "front";
        case "left":
            return "right";
        case "right":
            return "left";
    }

    return "front";
}

_id_4135( var_0, var_1 )
{
    var_2 = _func_0AE( var_0 );

    if ( common_scripts\utility::_id_562E( var_1 ) )
    {
        if ( var_2 < 90 )
            return "front";

        return "back";
    }

    if ( var_2 < 45 )
        return "front";
    else if ( var_2 < 135 )
    {
        if ( var_0 > 0 )
            return "left";
        else
            return "right";
    }

    return "back";
}

_id_2140( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    var_1 = animscripts\shg_asm\blackboard::_id_1772( "check_state_cache" );

    if ( isdefined( var_1[var_0] ) )
        return var_1[var_0];

    var_2 = 1;

    if ( !animscripts\shg_asm\asm_interface::_id_1076( var_0 ) )
        var_2 = 0;
    else if ( self._id_0794._id_64B0 != "stop" && var_0 != "burn_walk_death" && var_0 != "exposed_burn_death" && !animscripts\shg_asm\asm_interface::_id_1057( var_0 ) )
        var_2 = 0;

    var_1[var_0] = var_2;
    animscripts\shg_asm\blackboard::_id_177C( "check_state_cache", var_1 );
    return var_2;
}

_id_9471( var_0 )
{
    if ( issubstr( var_0, "leg" ) )
        return "leg";

    if ( issubstr( var_0, "arm" ) )
        return "arm";

    if ( issubstr( var_0, "torso" ) )
        return "torso";

    return var_0;
}

_id_348F()
{
    if ( animscripts\shg_asm\blackboard::_id_1772( "did_drop_gun" ) )
        return;

    if ( self._id_01D0 == "none" )
        return;

    if ( !self._id_0082 )
    {
        animscripts\shared::_id_2E3F();
        return;
    }

    var_0 = "right";

    if ( isdefined( self.anim_gunhand ) )
        var_0 = self.anim_gunhand;

    animscripts\shg_asm\blackboard::_id_177C( "did_drop_gun", 1 );

    if ( animscripts\shared::_id_0B58( self._id_01D0 ) )
    {
        self _meth_81BE( self._id_01D0, var_0, 1 );
        animscripts\shared::_id_2E47( self._id_01D0 );
        animscripts\shared::_id_2E3F();
    }

    self._id_01D0 = "none";
}

_id_0922()
{
    self waittill( "weapon_dropped", var_0 );

    if ( isdefined( var_0 ) )
        _id_02CA::_id_0936( var_0 );
}

_id_55CC()
{
    if ( isdefined( self _meth_83F3() ) )
        return 1;

    return 0;
}

_id_5C92( var_0, var_1 )
{
    var_2 = 0.05;
    var_3 = 0;

    while ( var_3 <= var_1 )
    {
        wait( var_2 );
        var_3 = var_3 + var_2;
        var_4 = _func_0AF( var_3 / var_1, 1 );
        var_5 = _func_10A( self.origin, var_0, var_4 );
        self _meth_81C2( var_5, self.angles, 24, 1 );
    }
}

_id_5C7A( var_0, var_1 )
{
    var_2 = 0.05;
    var_3 = 0;

    while ( var_3 <= var_1 )
    {
        wait( var_2 );
        var_3 = var_3 + var_2;
        var_4 = _func_0AF( var_3 / var_1, 1 );
        var_5 = _func_10B( self.angles, var_0, var_4 );
        var_5 = ( self.angles[0], var_5[1], self.angles[2] );
        self _meth_81C2( self.origin, var_5, 24, 1 );
    }
}

_id_5C9E( var_0, var_1, var_2, var_3 )
{
    self notify( "stop_anim_script_lerp" );
    self endon( "stop_anim_script_lerp" );
    self endon( "asm_state_exit" );
    self endon( "death" );

    if ( isdefined( var_3 ) && var_3 > 0 )
        wait( var_3 );

    var_4 = self.origin;
    var_5 = self.angles;
    var_6 = self _meth_83F3();
    var_7 = var_0.origin;
    var_8 = var_0.angles + _id_4062( var_1 );

    if ( isdefined( var_6 ) )
    {
        var_4 = var_6 _id_0321::_id_AA8C( var_4 );
        var_5 = var_5 - var_6.angles;
    }

    self _meth_818D( "none" );
    var_9 = 0.05;
    var_10 = 0;

    while ( var_10 <= var_2 )
    {
        wait( var_9 );
        var_10 = var_10 + var_9;
        var_11 = 1;

        if ( var_2 > 0 )
            var_11 = _func_0AF( var_10 / var_2, 1 );

        if ( isdefined( var_6 ) )
        {
            var_12 = var_6 _meth_81AB( var_4 );
            var_13 = var_5 + var_6.angles;
            var_14 = var_0.origin;
            var_15 = var_0.angles + _id_4062( var_1 );
            var_16 = _func_10A( var_12, var_14, var_11 );
            var_17 = _func_10B( var_13, var_15, var_11 );
        }
        else
        {
            var_16 = _func_10A( var_4, var_7, var_11 );
            var_17 = _func_10B( var_5, var_8, var_11 );
        }

        var_17 = ( self.angles[0], var_17[1], self.angles[2] );
        self _meth_81C2( var_16, var_17, 24, 1 );

        if ( var_11 >= 1 )
            break;
    }
}

_id_5C7B( var_0, var_1, var_2, var_3 )
{
    self notify( "stop_anim_script_lerp" );
    self endon( "stop_anim_script_lerp" );

    if ( isdefined( var_2 ) && var_2 > 0 )
        wait( var_2 );

    if ( !isdefined( var_3 ) )
        var_3 = self;

    self _meth_818D( "none" );
    var_4 = 0.05;
    var_5 = 0;

    while ( var_5 <= var_1 )
    {
        wait( var_4 );
        var_5 = var_5 + var_4;

        if ( !isdefined( var_0 ) )
            break;

        var_6 = undefined;

        if ( _func_296( var_0 ) )
            var_6 = var_0;
        else
        {
            if ( !isdefined( var_0 ) )
                break;

            if ( !isalive( var_0 ) )
                break;

            var_6 = var_0.origin;

            if ( _func_0C3( var_6 ) )
                var_6 = self _meth_81BD( var_0 );
        }

        var_7 = _func_0AF( var_5 / var_1, 1 );
        var_8 = var_3.origin;
        var_9 = vectortoangles( var_6 - var_8 );
        var_10 = _func_10A( self.origin, var_8, var_7 );
        var_11 = _func_10B( self.angles, var_9, var_7 );
        var_11 = ( self.angles[0], var_11[1], self.angles[2] );
        self _meth_81C2( var_10, var_11, 24, 1 );

        if ( var_7 >= 1 )
            break;
    }
}

_id_5C7C( var_0, var_1, var_2 )
{
    self endon( "death" );

    if ( !isdefined( var_0 ) )
        return;

    var_3 = self.origin;
    var_4 = self.angles;
    var_5 = self _meth_83F3();

    if ( isdefined( var_5 ) )
    {
        var_1 = var_5 _id_0321::_id_AA8C( var_1 );
        var_2 = var_2 - var_5.angles;
        var_3 = var_5 _id_0321::_id_AA8C( var_3 );
        var_4 = var_4 - var_5.angles;
    }

    var_6 = animscripts\shg_asm\asm_interface::_id_1045( var_0 );
    var_7 = self _meth_814A( var_0 );
    var_8 = _func_083( var_0, var_7, var_6 );
    var_9 = length( var_8 );
    var_10 = 1;

    if ( var_9 > 0 )
        var_10 = length( var_1 - var_3 ) / var_9;

    var_8 = var_10 * var_8;
    var_11 = _func_212( var_0, var_7, var_6 );
    var_12 = _func_111( var_1, var_2, var_8, var_11, ( 0, 0, 0 ), ( 0, 0, 0 ) );
    var_13 = _func_2C7( var_0, "anim_movement", 1 );
    var_14 = var_6;

    if ( var_13.size > 0 )
        var_14 = var_13[0]["time"];

    var_15 = _func_065( var_0 );
    var_16 = ( var_14 - var_7 ) * var_15;
    var_17 = 0.05;
    var_18 = var_3;

    for ( var_19 = 0; var_19 <= var_15; var_19 = var_19 + var_17 )
    {
        var_20 = animscripts\shg_asm\asm_interface::_id_1048();

        if ( !isdefined( var_20 ) )
            return;

        if ( var_20 != var_0 )
            return;

        var_21 = _func_0AF( var_19 / var_15, 1 );
        var_8 = var_10 * _func_083( var_0, var_7, var_21 );
        var_11 = _func_212( var_0, var_7, var_21 );
        var_22 = _func_111( var_12["origin"], var_12["angles"], ( 0, 0, 0 ), ( 0, 0, 0 ), var_8, var_11 );
        var_23 = _func_111( var_3, var_4, ( 0, 0, 0 ), ( 0, 0, 0 ), var_8, var_11 );

        if ( isdefined( var_5 ) )
        {
            var_22["origin"] = var_5 _meth_81AB( var_22["origin"] );
            var_22["angles"] = var_22["angles"] + var_5.angles;
            var_23["origin"] = var_5 _meth_81AB( var_23["origin"] );
            var_23["angles"] = var_23["angles"] + var_5.angles;
        }

        var_24 = _func_0AF( var_19 / var_16, 1.0 );
        var_25 = _func_10A( var_23["origin"], var_22["origin"], var_24 );
        var_26 = _func_10B( var_23["angles"], var_22["angles"], _func_0AF( var_24 * 4, 1 ) );
        var_26 = ( self.angles[0], var_26[1], self.angles[2] );
        self _meth_81C2( var_25, var_26, 24, 1 );
        var_18 = var_25;
        wait( var_17 );
    }
}

_id_5C7F( var_0, var_1, var_2, var_3 )
{
    var_4 = animscripts\shg_asm\asm_interface::_id_1046( var_0 );
    _id_5C80( var_4, var_1, var_2, var_3 );
}

_id_5C80( var_0, var_1, var_2, var_3 )
{
    var_4 = var_2.origin;

    if ( !common_scripts\utility::_id_562E( var_3 ) )
        var_4 = self _meth_8137( var_2.origin, 1 );

    if ( !isdefined( var_4 ) )
        var_4 = var_2.origin;

    var_5 = _id_40B3( var_2, var_1 );
    _id_5C7C( var_0, var_4, var_5 );
}

_id_4CA5( var_0, var_1 )
{
    if ( self _meth_8445( "J_Helmet" ) == -1 )
        return;

    var_2 = self gettagorigin( "J_Helmet" ) - self.origin;
    thread _id_4CA6( var_0, var_1, self._id_0064, 2000, 4000, 30000, 60000, 1 );
}

_id_4CA1()
{
    if ( self _meth_8445( "J_Helmet" ) == -1 )
        return;

    var_0 = self gettagorigin( "J_Helmet" ) - self.origin;
    thread _id_4CA6( "helmet", undefined, var_0, 0, 10, 0, 10, 0 );
}

_id_402B( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = spawn( "script_model", self gettagorigin( var_3 ) );
    var_5 setmodel( var_0 );
    var_5.angles = self _meth_8181( var_3 );

    if ( var_5 _meth_8445( var_3 ) != -1 )
        _id_02FA::_id_9890( var_5, var_3, self, var_3 );
    else if ( _func_115( var_3, "_RI" ) )
    {
        var_6 = _func_337( var_3, "_RI" );
        var_6 = var_6 + "_LE";

        if ( var_5 _meth_8445( var_6 ) != -1 )
            _id_02FA::_id_9890( var_5, var_6, self, var_3 );
    }

    if ( !isdefined( var_4 ) )
        var_4 = 300;

    var_7 = var_4;
    var_8 = var_4 + 1.0;
    var_9 = ( var_1 * var_4 )[2];
    var_10 = ( var_1 * var_4 )[2] + 1.0;
    var_5 thread _id_4CA3( var_1, var_7, var_8, var_9, var_10, var_2 );
}

_id_4CA6( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    if ( !isdefined( self ) )
        return;

    if ( !isdefined( var_0 ) )
        return;

    if ( var_0 != "helmet" )
        return;

    if ( _id_0321::_id_5590() || isdefined( self.classname ) && issubstr( self.classname, "hero" ) )
        return;

    if ( _func_0C1( self ) )
    {
        if ( !animscripts\shg_asm\blackboard::_id_1772( "did_pop_helmet" ) )
            animscripts\shg_asm\blackboard::_id_177C( "did_pop_helmet", 1 );
        else
            return;
    }

    if ( isdefined( self.hatmodel ) )
        var_9 = self.hatmodel;
    else
        return;

    if ( !isdefined( var_8 ) )
        var_8 = "J_Helmet";

    var_10 = spawn( "script_model", self gettagorigin( var_8 ) + ( 0, 0, 10 ) );
    var_10 setmodel( var_9 );
    var_10.angles = self _meth_8181( var_8 );

    if ( !issubstr( var_9, "helmet" ) )
    {
        var_5 = var_5 / 100;
        var_6 = var_6 / 100;
    }

    var_10 thread _id_4CA3( var_2, var_3, var_4, var_5, var_6, var_7 );
    self _meth_8050( "J_Helmet" );
    var_11 = undefined;

    if ( isdefined( var_1 ) )
    {
        var_12 = var_1.team;

        if ( isdefined( var_12 ) )
        {
            if ( isplayer( var_1 ) )
            {
                if ( self.team == "allies" )
                    var_11 = "player_shoot_ally";
                else if ( self.team == "axis" )
                    var_11 = "player_shoot_axis";
            }
            else if ( var_12 == "allies" && self.team == "axis" )
                var_11 = "ally_shoot_axis";
            else if ( var_12 == "axis" && self.team == "allies" )
                var_11 = "axis_shoot_ally";
        }

        _id_0363::_id_8D74( "helmet_headshot_audio", var_11, var_9 );
    }

    waitframe();

    if ( !isdefined( self ) )
        return;
}

_id_4CA3( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = undefined;
    var_7 = self;
    var_8 = var_0;
    var_8 = var_8 * _func_0A5( var_1, var_2 );
    var_9 = var_8[0];
    var_10 = var_8[1];
    var_11 = _func_0A5( var_3, var_4 );

    if ( !isdefined( var_5 ) && var_5 )
        var_6 = var_7.origin + ( _func_0A5( -1, 1 ), _func_0A5( -1, 1 ), -10 ) * 5;
    else
        var_6 = var_7 _meth_8090();

    var_7 _meth_82C5( var_6, ( var_9, var_10, var_11 ) );
    wait 30;

    for (;;)
    {
        if ( !isdefined( var_7 ) )
            return;

        if ( distancesquared( var_7.origin, level.player.origin ) > 262144 )
            break;

        wait 15;
    }

    var_7 delete();
}

_id_5558()
{
    var_0 = animscripts\shg_asm\asm_interface::_id_104B();
    return _id_5615( var_0 );
}

_id_5615( var_0 )
{
    return issubstr( var_0, "exposed" ) || issubstr( var_0, "casual" );
}

_id_5617( var_0 )
{
    return _func_2C6( var_0, "turret" );
}

_id_5616( var_0 )
{
    return issubstr( var_0, "shuffle" );
}

_id_2134()
{
    var_0 = animscripts\shg_asm\blackboard::_id_1772( "force_suppressive_fire" );

    if ( var_0 )
    {
        _id_309B();
        return 1;
    }

    var_1 = _id_40E7();

    if ( var_1 > 0 )
        return 0;

    if ( !isdefined( self._id_0088 ) )
        return 0;

    if ( _id_563E() )
        return 0;

    if ( self.team != "allies" )
    {
        if ( !isplayer( self._id_0088 ) )
            return 0;

        if ( self._id_0088 common_scripts\utility::_id_3794( "player_is_invulnerable" ) )
            return 0;
    }

    var_2 = _id_4159();

    if ( self _meth_81B9( self._id_0088 ) && var_2 < _id_432D() )
        return 0;

    if ( !self _meth_81B9( self._id_0088 ) && var_2 > 256 )
        return 0;

    var_3 = animscripts\shg_asm\blackboard::_id_1772( "next_cheat_ammo_time" );

    if ( gettime() < var_3 )
        return 0;

    _id_309B();
    return 1;
}

_id_309B()
{
    if ( !animscripts\shg_asm\blackboard::_id_1772( "cheat_ammo_enabled" ) )
        return 0;

    _id_7B7F();
    animscripts\shg_asm\blackboard::_id_177C( "next_cheat_ammo_time", gettime() + 6000 );
}

_id_4B2B()
{
    if ( animscripts\shg_asm\blackboard::_id_1776( "custom_shoot_at_pos" ) )
    {
        var_0 = animscripts\shg_asm\blackboard::_id_1772( "custom_shoot_at_pos" );

        if ( _func_296( var_0 ) )
            return 1;
    }

    return 0;
}

_id_9A8C()
{
    if ( animscripts\shg_asm\blackboard::_id_1776( "custom_shoot_at_pos" ) )
    {
        var_0 = animscripts\shg_asm\blackboard::_id_1772( "custom_shoot_at_pos" );

        if ( _func_296( var_0 ) && animscripts\shg_asm\blackboard::_id_1772( "custom_shoot_at_shot" ) )
            return 1;
    }

    return 0;
}

_id_1F2A( var_0 )
{
    if ( !isdefined( self._id_0088 ) )
        return 0;

    var_1 = animscripts\shg_asm\blackboard::_id_1772( "force_suppressive_fire" );

    if ( var_1 )
        return 1;

    if ( !isdefined( self._id_0088._id_010D ) && !isplayer( self._id_0088 ) )
        return 0;

    var_2 = animscripts\shg_asm\blackboard::_id_1772( "is_shooting_through_smoke" );

    if ( var_2 )
        return 1;

    if ( self _meth_81B8() )
        return 0;

    if ( gettime() - self _meth_81BC( self._id_0088 ) > var_0 * 1000 )
        return 0;

    return 1;
}

_id_4363( var_0, var_1 )
{
    var_2 = "exposed";

    if ( _func_0C1( var_0 ) )
    {
        if ( var_0.type == "dog" )
            var_2 = "prone";
        else if ( isdefined( var_1 ) && var_0 _meth_815E() )
            var_2 = var_0 _id_4248( 0 );
        else if ( var_0._id_0794._id_7587 == "crouch" )
            var_2 = "exposed_crouch";
        else if ( var_0._id_0794._id_7587 == "prone" )
            var_2 = "prone";
    }
    else if ( isplayer( var_0 ) )
    {
        var_3 = var_0 _meth_8178();

        if ( var_3 == "crouch" )
            var_2 = "exposed_crouch";
        else if ( var_3 == "prone" )
            var_2 = "prone";
    }

    var_4 = ( 0, 0, 0 );

    switch ( var_2 )
    {
        case "corner_stand_left":
            var_4 = ( -32, 7, 63 );
            break;
        case "corner_crouch_left":
            var_4 = ( -26, 0.4, 36 );
            break;
        case "corner_stand_right":
            var_4 = ( 36, 8.3, 63 );
            break;
        case "corner_crouch_right":
            var_4 = ( 43.5, 11, 36 );
            break;
        case "cover_crouch":
            var_4 = ( 3.5, -12.5, 45 );
            break;
        case "cover_stand":
            var_4 = ( -3.7, -22, 63 );
            break;
        case "exposed_crouch":
            var_4 = ( 0, 0, 44 );
            break;
        case "exposed":
            var_4 = ( 0, 0, 62 );
            break;
        case "prone":
            var_4 = ( 0, 0, 30 );
            break;
    }

    return var_4;
}

_id_859B( var_0 )
{
    var_1 = self._id_0088;
    var_2 = undefined;

    if ( _func_0C1( var_1 ) && var_1 _meth_815E() )
        var_2 = var_1._id_010D;
    else
        var_2 = var_1;

    var_3 = self _meth_81BD( var_1 );
    var_4 = anglestoright( var_2.angles );
    var_5 = anglestoforward( var_2.angles );
    var_6 = _id_4363( var_1, var_2 );
    var_7 = var_2.origin;
    var_8 = 0;

    if ( animscripts\shg_asm\blackboard::_id_1772( "is_shooting_through_smoke" ) )
    {
        var_9 = animscripts\shg_asm\blackboard::_id_1772( "last_enemy_pos_before_smoke" );

        if ( isdefined( var_9 ) )
        {
            var_7 = var_9;
            var_8 = 1;
        }
    }

    var_3 = var_7 + ( var_4 * var_6[0] + var_5 * var_6[1] + ( 0, 0, var_6[2] ) );
    var_10 = animscripts\shg_asm\blackboard::_id_1772( "force_suppressive_fire" );

    if ( var_10 )
        var_8 = 1;

    if ( !var_8 || var_0 )
    {
        var_11 = animscripts\shg_asm\soldier\common\aim_and_fire::_id_4327();

        if ( _func_07F( var_11, var_3, 1, self, var_1, 0 ) )
            var_8 = 1;
    }

    if ( var_8 )
        animscripts\shg_asm\blackboard::_id_177C( "custom_shoot_at_pos", var_3 );

    return var_8;
}

_id_55F1( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = animscripts\shg_asm\blackboard::_id_1772( "preferred_anim_alias" );

    switch ( var_0 )
    {
        case "unarmed_walk":
        case "casual_unarmed":
        case "search":
        case "patrol":
            return 1;
    }

    return 0;
}

_id_432D()
{
    return max( self._id_008D, 256 );
}

_id_8B84( var_0 )
{
    if ( !isdefined( self._id_8C3C ) )
        return 0;

    if ( animscripts\shg_asm\blackboard::_id_1772( "force_use_sidearm" ) )
        return 1;

    if ( self._id_015D != "combat" )
        return 0;

    if ( !_id_4B4C() )
        return 0;

    if ( !animscripts\shg_asm\blackboard::_id_1772( "side_arm_enabled" ) )
        return 0;

    if ( _id_55A5() )
        return 0;

    var_1 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( !_id_5615( var_1 ) )
        return 0;

    if ( !_id_562A() )
        return 0;

    if ( !self _meth_81BA( self._id_0088, 5 ) )
        return 0;

    var_2 = _id_4159();
    var_3 = _id_432D();

    if ( common_scripts\utility::_id_562E( var_0 ) )
        var_3 = var_3 * 1.25;

    if ( var_2 > var_3 )
        return 0;

    var_4 = 0.1;
    var_5 = _id_40E7();
    var_6 = _id_43D5( self._id_01D0 );

    if ( self._id_01D0 == self.primaryweapon && var_6 > 1 && var_5 > var_6 * var_4 )
        return 0;

    return 1;
}

_id_3100( var_0 )
{
    if ( self._id_01D0 != var_0 || self._id_0794._id_A9E5["left"] != self._id_01D0 )
    {
        self._id_002F = 0;
        self._id_0159 = 0;
        var_1 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( var_1 != "exposed_stow" )
        {
            var_2 = "exposed_weapon_stow";
            animscripts\shg_asm\asm_interface::_id_103D( var_2, [ ::_id_6A99 ] );
            animscripts\shg_asm\asm_interface::_id_106A( var_2 );
            animscripts\shg_asm\asm_interface::_id_1080( var_2 );
        }

        animscripts\shared::_id_7008( var_0, "right" );
        _id_7B7F();
        animscripts\shg_asm\asm_init::_id_1074( 0 );
        var_3 = "exposed_weapon_equip";
        animscripts\shg_asm\asm_interface::_id_103D( var_3, [ ::_id_6A99 ] );
        animscripts\shg_asm\asm_interface::_id_106A( var_3 );
        animscripts\shg_asm\asm_interface::_id_1080( var_3 );
        self._id_0159 = 1;
        return 1;
    }

    return 0;
}

_id_30F0()
{
    return _id_3100( self._id_8C3C );
}

_id_30EF()
{
    return _id_3100( self.primaryweapon );
}

_id_563E()
{
    return self._id_01D0 == self._id_8C3C;
}

_id_4335()
{
    return 10000;
}

_id_553B()
{
    if ( gettime() < animscripts\shg_asm\blackboard::_id_1772( "last_player_ads_aim_blocked_time" ) + 1000 )
        return 1;

    return 0;
}

_id_4384()
{
    return 500;
}

_id_4339()
{
    return 75625;
}

_id_4334()
{
    return 30625;
}

_id_4338()
{
    return 57600;
}

_id_4337()
{
    return 16000;
}

_id_4333()
{
    return 0.1;
}

_id_4336( var_0 )
{
    var_1 = undefined;
    var_2 = -1;
    var_3 = [];

    if ( !isdefined( self._id_0088 ) )
        return [ 0, undefined ];

    foreach ( var_5 in level._id_08C7 )
    {
        if ( isdefined( var_5 ) && isdefined( var_5._id_378F ) )
        {
            var_6 = var_5._id_378F;
            var_7 = _id_4339();
            var_8 = 3000;

            if ( isdefined( var_0 ) && var_0 )
                var_8 = 5000;

            var_9 = _id_4159();

            if ( var_9 > var_8 )
                return [ 0, undefined ];

            var_10 = vectornormalize( anglestoforward( self _meth_81B4() ) );
            [var_12, var_13, var_14] = _id_02FA::_id_4107( var_6.origin, animscripts\shg_asm\soldier\common\aim_and_fire::_id_4327(), animscripts\shg_asm\soldier\common\aim_and_fire::_id_4326( 1 ) );

            if ( var_13 > var_7 )
                continue;

            var_15 = self _meth_81BA( self._id_0088, 2 );

            if ( !var_15 )
            {

            }
            else
            {
                var_16 = vectornormalize( var_6.origin - self._id_0088.origin );
                var_17 = vectornormalize( var_6.origin - self.origin );

                if ( vectordot( var_16, var_17 ) < 0 )
                    var_3[var_3.size] = var_5;
            }
        }
    }

    if ( var_3.size == 0 )
        return [ 0, undefined ];
    else
    {
        for ( var_19 = 0; var_19 < var_3.size; var_19++ )
        {
            var_20 = var_3[var_19];

            if ( var_20._id_23D1 - gettime() > var_2 )
            {
                var_2 = var_20._id_23D1 - gettime();
                var_1 = var_20;
            }
        }

        return [ 1, var_1 ];
    }
}

_id_7269()
{
    var_0 = _func_0CB( "axis" );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        if ( isdefined( var_0[var_1] ) && !_func_279( var_0[var_1] ) )
        {
            var_0[var_1]._id_A866 = var_0[var_1] _meth_81D4();
            var_0[var_1]._id_A867 = 0;
        }
    }

    for (;;)
    {
        level waittill( "smoke_grenade_popped" );
        _id_30E9();
    }
}

_id_30E9()
{
    while ( level._id_08C7.size > 0 )
    {
        var_0 = _func_0CB( "axis" );

        for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        {
            if ( !isalive( var_0[var_1] ) || _func_279( var_0[var_1] ) )
                continue;

            var_2 = 0;

            foreach ( var_4 in level._id_08C7 )
            {
                if ( isdefined( var_4 ) && isdefined( var_4._id_378F ) )
                {
                    var_5 = var_4._id_378F;
                    var_6 = _id_4334();
                    [var_8, var_9, var_10] = _id_02FA::_id_4107( var_5.origin, var_0[var_1].origin, level.player.origin );

                    if ( var_9 <= var_6 )
                        var_2 = 1;
                    else
                        var_2 = 0;
                }
            }

            if ( var_2 && !common_scripts\utility::_id_562E( var_0[var_1]._id_A867 ) )
            {
                var_0[var_1]._id_A866 = var_0[var_1] _meth_81D4();
                var_0[var_1] _meth_81D3();
            }
            else if ( !var_2 && common_scripts\utility::_id_562E( var_0[var_1]._id_A867 ) )
            {
                if ( common_scripts\utility::_id_562E( var_0[var_1]._id_A866 ) )
                    var_0[var_1] _meth_81B0();
            }

            var_0[var_1]._id_A867 = var_2;
        }

        wait 0.3;
    }

    var_0 = _func_0CB( "axis" );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
    {
        if ( isdefined( var_0[var_1] ) && !_func_279( var_0[var_1] ) )
        {
            if ( common_scripts\utility::_id_562E( var_0[var_1]._id_A866 ) )
            {
                var_0[var_1] _meth_81B0();
                continue;
            }

            var_0[var_1] _meth_81D3();
        }
    }
}

_id_8F04()
{
    var_0 = animscripts\shg_asm\blackboard::_id_1772( "is_shooting_through_smoke" );
    [var_2, var_3] = _id_4336();
    animscripts\shg_asm\blackboard::_id_177C( "is_shooting_through_smoke", var_2 );
    animscripts\shg_asm\blackboard::_id_177C( "smoke_ent_shooting_through", var_3 );

    if ( var_2 && !var_0 )
        animscripts\shg_asm\blackboard::_id_177C( "last_enemy_pos_before_smoke", self._id_0088.origin );
}

_id_6A99()
{
    self _meth_818D( "none", 0 );
    self _meth_818E( "face current" );
    animscripts\shg_asm\asm_init::_id_1074( 0 );
}

_id_5659( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        var_0 = self._id_01D0;

    var_2 = _id_43D3( var_0 );
    return var_2 == var_1;
}

_id_4B4C()
{
    return self._id_01D0 != "none";
}

_id_557F( var_0 )
{
    return _id_5659( var_0, "gas" );
}

_id_55FA( var_0 )
{
    return _id_5659( var_0, "rifle" ) || _id_5659( var_0, "rifle_kar98" );
}

_id_560C( var_0 )
{
    return _id_5659( var_0, "smg" );
}

_id_55D9( var_0 )
{
    return _id_5659( var_0, "pistol" ) || _id_5659( var_0, "pistol_m712" );
}

_id_55B8( var_0 )
{
    return _id_5659( var_0, "mg" );
}

_id_560E( var_0 )
{
    return _id_5659( var_0, "sniper" );
}

_id_55FE( var_0 )
{
    return _id_5659( var_0, "rocketlauncher" );
}

_id_5608( var_0 )
{
    return _id_5659( var_0, "spread" );
}

_id_8B50()
{
    if ( !_id_4B4C() )
        return 0;

    if ( !isdefined( self._id_0088 ) )
        return 0;

    if ( self._id_0098 )
        return 0;

    if ( !animscripts\shg_asm\blackboard::_id_1772( "constant_reacquire_move_to_enemy_enabled" ) )
        return 0;

    if ( !animscripts\shg_asm\blackboard::_id_1772( "reacquire_move_to_enemy_enabled" ) )
        return 0;

    if ( isdefined( self._id_010D ) && _id_5570( distance( self._id_010D.origin, self._id_0088.origin ) ) )
        return 0;

    if ( self _meth_81B9( self._id_0088 ) && _id_5570() )
        return 0;

    return 1;
}

_id_2594()
{
    if ( !self _meth_81F3( 1 ) )
        return 0;

    if ( !self _meth_81F5() )
        return 0;

    return 1;
}

_id_5555( var_0 )
{
    if ( issubstr( var_0, "cover" ) )
        return 1;

    if ( issubstr( var_0, "corner" ) )
        return 1;

    return 0;
}

_id_5550( var_0 )
{
    if ( issubstr( var_0, "corner" ) )
        return 1;

    return 0;
}

_id_8B66()
{
    if ( isdefined( self._id_0088 ) && _id_4159() < 192 )
        return 0;

    var_0 = self _meth_81A6();

    if ( isdefined( var_0 ) && !self _meth_815B( self.origin ) )
    {
        var_1 = self _meth_81A8();
        var_2 = animscripts\shg_asm\blackboard::_id_1772( "ignore_volume_change_time_ms" );

        if ( gettime() - var_1 > var_2 )
            return 1;
    }

    return 0;
}

_id_4142()
{
    if ( self._id_0794._id_7587 == "crouch" )
        return "exposed_crouch";
    else if ( self._id_0794._id_7587 == "prone" )
        return "prone";

    return "exposed";
}

_id_436E( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_286( var_0 ) + "_#tag:" + var_1 + "_#time:" + var_2;

    if ( isdefined( var_3 ) )
        var_4 = var_4 + "_#base:" + _func_286( var_3 );

    return var_4;
}

_id_436D( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_1 ) )
        var_1 = self.origin;

    if ( !isdefined( var_2 ) )
        var_2 = self.angles;

    if ( !isdefined( var_3 ) )
        var_3 = [ "TAG_WEAPON_RIGHT" ];

    if ( !_func_0C0( var_3 ) )
        var_3 = [ var_3 ];

    if ( !isdefined( var_4 ) )
        var_4 = 1;

    if ( !isdefined( anim._id_0EDA[self._id_0F48]._id_2854 ) )
    {
        var_6 = spawn( "script_model", ( 0, 0, 0 ) );
        var_7 = self _meth_83BE();
        var_6 setmodel( var_7 );
        var_6 attach( self.headmodel, "", 1 );
        var_6 _meth_810F( self._id_0E8E );
        var_6 _meth_805C();
        var_6 _meth_82C2();
        anim._id_0EDA[self._id_0F48]._id_2854 = var_6;
        anim._id_0EDA[self._id_0F48]._id_26F8 = [];
    }

    var_8 = [];
    var_9 = [];

    for ( var_10 = 0; var_10 < var_3.size; var_10++ )
    {
        var_11 = var_3[var_10];
        var_12 = _id_436E( var_0, var_11, var_4, var_5 );

        if ( isdefined( anim._id_0EDA[self._id_0F48]._id_26F8[var_12] ) )
        {
            var_8[var_11] = anim._id_0EDA[self._id_0F48]._id_26F8[var_12];
            continue;
        }

        var_9[var_9.size] = var_11;
    }

    if ( var_9.size > 0 )
    {
        var_13 = animscripts\shg_asm\asm_interface::_id_1051();

        if ( self _meth_8526( var_0 ) && var_4 > 0.99 )
            var_4 = 0.99;

        var_6 = anim._id_0EDA[self._id_0F48]._id_2854;
        var_14 = _func_083( var_0, 0, var_4 );
        var_15 = _func_212( var_0, 0, var_4 );
        var_6.origin = var_14;
        var_6.angles = var_15;
        var_6 _meth_813D( var_13, 0, 0 );

        if ( isdefined( var_5 ) )
            var_6 _meth_8146( var_5, 1, var_4, 0, 0 );

        var_6 _meth_8146( var_0, 1, 0, 0, 0 );
        var_6 _meth_8111( var_0, var_4 );

        for ( var_10 = 0; var_10 < var_9.size; var_10++ )
        {
            var_11 = var_9[var_10];
            var_16 = spawnstruct();
            var_16.origin = var_6 gettagorigin( var_11, 0 );
            var_16.angles = var_6 _meth_8181( var_11, 1 );
            var_8[var_11] = var_16;
            var_12 = _id_436E( var_0, var_11, var_4, var_5 );
            anim._id_0EDA[self._id_0F48]._id_26F8[var_12] = var_16;
        }
    }

    var_17 = [];

    foreach ( var_20, var_16 in var_8 )
    {
        var_19 = _func_111( var_1, var_2, ( 0, 0, 0 ), ( 0, 0, 0 ), var_16.origin, var_16.angles );
        var_16 = spawnstruct();
        var_16.origin = var_19["origin"];
        var_16.angles = var_19["angles"];
        var_17[var_20] = var_16;

        if ( var_8.size == 1 )
            return var_16;
    }

    return var_17;
}

_id_2200( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    var_7 = 40;
    var_8 = var_7 * 0.05;
    var_9 = undefined;
    var_10 = undefined;
    var_11 = undefined;
    var_12 = undefined;
    var_13 = undefined;
    var_14 = undefined;
    var_15 = var_1 - var_2;
    var_15 = ( var_15[0], var_15[1], 0 );
    var_16 = vectornormalize( var_15 );

    for ( var_17 = 0; var_17 < var_0.size; var_17++ )
    {
        var_18 = var_0[var_17];

        if ( !animscripts\shg_asm\asm_interface::_id_1076( var_18 ) )
            continue;

        var_19 = animscripts\shg_asm\asm_interface::_id_1046( var_18 );
        var_20 = _func_083( var_19, 0, 1 );
        var_21 = _func_212( var_19, 0, 1 );
        var_22 = _func_111( var_2, var_3, ( 0, 0, 0 ), ( 0, 0, 0 ), var_20, var_21 );
        var_23 = var_22["origin"];
        var_24 = var_22["angles"];
        var_25 = -1;

        if ( common_scripts\utility::_id_562E( var_4 ) )
        {
            var_26 = anglestoforward( var_24 );
            var_25 = vectordot( var_26, var_5 );
        }
        else
        {
            var_27 = vectornormalize( var_23 - var_2 );
            var_25 = vectordot( var_27, var_16 );
        }

        var_28 = 0;
        var_29 = var_1;

        if ( _id_5615( var_18 ) )
        {
            var_29 = var_2 + vectornormalize( var_23 - var_2 ) * 20;

            if ( !_func_2DE( var_2, var_29 ) )
            {
                var_25 = var_25 * 0.5;
                var_28 = 1;
            }
        }

        if ( !isdefined( var_13 ) || var_25 > var_13 )
        {
            if ( common_scripts\utility::_id_562E( var_6 ) && !animscripts\shg_asm\asm_interface::_id_102B( var_19 ) )
            {
                if ( !isdefined( var_10 ) || var_25 > var_10 )
                {
                    var_9 = var_18;
                    var_10 = var_25;
                    var_11 = var_23;
                }

                continue;
            }

            var_12 = var_18;
            var_14 = var_23;
            var_13 = var_25;
        }
    }

    if ( isdefined( var_10 ) && ( !isdefined( var_13 ) || var_10 - var_13 > 0.7 ) )
    {
        var_12 = var_9;
        var_14 = var_11;
        var_13 = var_10;
    }

    return var_12;
}

_id_21FF( var_0, var_1, var_2, var_3 )
{
    var_4 = 40;
    var_5 = var_4 * 0.05;
    var_6 = undefined;
    var_7 = undefined;
    var_8 = undefined;
    var_9 = undefined;
    var_10 = undefined;

    if ( isdefined( var_3 ) )
        var_10 = _func_0A7( var_3 );

    var_1 = ( 0, var_1[1], 0 );
    var_2 = ( 0, var_2[1], 0 );
    var_11 = undefined;

    if ( isdefined( self.origin ) )
        var_11 = self.origin;

    for ( var_12 = 0; var_12 < var_0.size; var_12++ )
    {
        var_13 = var_0[var_12];

        if ( !animscripts\shg_asm\asm_interface::_id_1076( var_13 ) )
            continue;

        var_14 = animscripts\shg_asm\asm_interface::_id_1046( var_13 );
        var_15 = _func_212( var_14, 0, 1 );
        var_16 = var_2 + var_15;
        var_17 = var_1 - var_16;
        var_18 = _func_0AE( _func_0DD( var_17[1] ) );
        var_19 = 1 - var_18 / 180;
        var_20 = var_11;

        if ( isdefined( var_10 ) && var_19 < var_10 )
            continue;

        if ( !isdefined( var_7 ) || var_19 > var_7 )
        {
            var_6 = var_13;
            var_7 = var_19;
        }
    }

    if ( !isdefined( var_3 ) )
    {

    }

    return var_6;
}

_id_554B( var_0 )
{
    switch ( var_0.type )
    {
        case "Conceal Prone":
        case "Conceal Stand":
        case "Conceal Crouch":
            return 1;
    }

    return 0;
}

_id_411A( var_0 )
{
    var_1 = "_combat_forward";

    if ( var_0 > -45 && var_0 < 45 )
        var_1 = "_combat_forward";
    else if ( var_0 < -45 && var_0 > -135 )
        var_1 = "_combat_right";
    else if ( var_0 > 45 && var_0 < 135 )
        var_1 = "_combat_left";
    else
        var_1 = "_combat_backward";

    return var_1;
}

_id_4119( var_0 )
{
    switch ( var_0 )
    {
        case "run_combat_forward":
        case "walk_combat_forward_start":
        case "walk_combat_forward_stop":
        case "walk_combat_forward":
            return 0;
        case "run_combat_backward":
        case "walk_combat_backward_start":
        case "walk_combat_backward_stop":
        case "walk_combat_backward":
            return 180;
        case "run_combat_left":
        case "walk_combat_left_start":
        case "walk_combat_left_stop":
        case "walk_combat_left":
            return 90;
        case "run_combat_right":
        case "walk_combat_right_start":
        case "walk_combat_right_stop":
        case "walk_combat_right":
            return -90;
    }

    return 0;
}

_id_4373( var_0 )
{
    var_1 = "walk";
    var_2 = _id_4284();
    var_3 = animscripts\shg_asm\blackboard::_id_1772( "force_combat_run" );
    var_4 = _id_416D();

    if ( !isdefined( var_4 ) || self _meth_8190() )
    {
        if ( var_3 )
            return "run_combat_forward";

        return "walk_combat_forward";
    }

    var_5 = animscripts\shg_asm\asm_interface::_id_104B();
    var_6 = undefined;

    if ( _id_5545( var_5 ) )
        var_6 = -1 * self _meth_818F();
    else
    {
        var_7 = vectortoangles( self._id_00F1 );
        var_8 = vectortoangles( var_4.origin - self.origin );
        var_6 = _func_0DD( var_8[1] - var_7[1] );
    }

    var_9 = _id_411A( var_6 );
    var_10 = _id_4159();
    var_11 = _id_43DF( 2 );

    if ( isdefined( self._id_0088 ) )
    {
        var_12 = 128;

        if ( _id_5546( var_5 ) )
            var_12 = 64;

        var_13 = animscripts\shg_asm\blackboard::_id_1772( "force_combat_walk" );

        if ( self._id_0794._id_64B0 != "stop" && var_0 != "walk" && !var_13 && self _meth_8578() > var_12 && ( var_11 > 0 && var_10 > var_11 || var_3 ) )
        {
            if ( !_id_5548( var_5 ) || issubstr( var_5, var_9 ) )
                var_1 = "run";
        }
    }

    return var_1 + var_9;
}

_id_8B5D( var_0 )
{
    if ( isdefined( self.grenade ) )
        return 1;

    var_1 = self _meth_81A0();

    if ( isdefined( var_1 ) && !self _meth_815D( var_1 ) )
        return 1;

    if ( isdefined( self._id_0088 ) )
    {
        if ( _id_562A() )
            return 1;

        var_2 = _id_4159();

        if ( var_2 < 384 )
            return 1;
    }

    return 0;
}

_id_5427( var_0 )
{
    var_1 = animscripts\shg_asm\asm_interface::_id_1079( "interrupt", "end" );

    if ( var_1 == "interrupt" && _id_8B5D( var_0 ) )
        animscripts\shg_asm\asm_interface::_id_1055();
}

_id_A650( var_0 )
{
    childthread _id_5427( var_0 );
    animscripts\shg_asm\asm_interface::_id_1080( var_0 );
}

_id_40E7()
{
    if ( _id_559D() )
        return _id_43D5( self._id_01D0 );

    return self._id_1D80;
}

_id_7B7F()
{
    self._id_1D80 = _id_43D5( self._id_01D0 );
}

_id_84AA( var_0 )
{
    var_1 = undefined;

    if ( _id_55FA() )
        var_1 = "frantic";

    if ( _id_560C() || _id_55D9() )
        var_1 = "smg_frantic";

    if ( !isdefined( var_1 ) )
        return;

    var_2 = _id_42CB();

    if ( var_2 != "none" && !issubstr( var_2, "frantic" ) )
        return;

    if ( !isdefined( var_0 ) )
        var_0 = 1;

    if ( var_0 )
        _id_8561( var_1 );
    else
        _id_8561( "none" );
}

_id_5581()
{
    var_0 = _id_42CB();
    return var_0 == "frantic" || var_0 == "smg_frantic";
}

_id_5600()
{
    if ( !isdefined( self._id_0088 ) )
        return 0;

    if ( self._id_00D2 )
        return 0;

    var_0 = _id_4159();

    if ( var_0 < 384 && _func_0C1( self._id_0088 ) && self._id_0088._id_0F48 == "soldier" )
    {
        if ( self._id_0088 _id_557F() )
            return 1;

        if ( self._id_0088 _id_55B8() )
            return 1;

        if ( self._id_0088 _id_5608() )
            return 1;
    }

    return 0;
}

_id_561F()
{
    var_0 = 0.5;

    if ( self._id_00D2 )
        return 0;

    if ( !isdefined( self._id_0088 ) )
        return 0;

    if ( !self _meth_81CB() )
        return 0;

    if ( self._id_0198 < var_0 )
        return 0;

    if ( _id_5600() )
        return 1;

    return 1;
}

_id_415A()
{
    var_0 = _id_416D();
    return distance( self.origin, var_0.origin );
}

_id_4159()
{
    return _id_0A71( "get_dist_to_enemy", 0, [ ::_id_415A ] );
}

_id_4285()
{
    return self _meth_8576();
}

_id_4284()
{
    return _id_0A71( "get_path_dist_to_goal", 0, [ ::_id_4285 ] );
}

_id_5537( var_0 )
{
    if ( isdefined( var_0._id_8122 ) && var_0._id_8122 > 0 )
        return 1;

    return 0;
}

_id_55D2( var_0 )
{
    if ( issubstr( var_0, "_pain" ) )
        return 1;

    return 0;
}

_id_4073( var_0, var_1 )
{
    var_2 = -45;
    var_3 = 45;
    var_4 = -45;
    var_5 = 45;

    switch ( var_0 )
    {
        case "corner_stand_left_lean":
        case "corner_crouch_left_lean":
            var_2 = -45;
            var_3 = 5;
            break;
        case "corner_stand_right_lean":
        case "corner_crouch_right_lean":
            var_2 = -5;
            var_3 = 45;
            break;
        case "exposed":
        case "exposed_crouch":
            if ( _id_557F( var_1 ) )
            {
                var_2 = -60;
                var_3 = 60;
                break;
            }

            var_2 = -45;
            var_3 = 45;
            break;
        case "cover_stand_aim":
        case "cover_crouch_aim":
            if ( _id_55B8( var_1 ) )
            {
                var_2 = -20;
                var_3 = 20;
                break;
            }

            var_2 = -45;
            var_3 = 45;
            break;
        case "dying_back_twitch":
        case "dying_back_aim":
        case "dying_back_fire":
        case "dying_crawl_back":
            var_2 = -45;
            var_3 = 45;
            break;
        case "walk_combat_right":
        case "walk_combat_left":
        case "walk_combat_backward":
        case "walk_combat_forward":
            var_2 = -60;
            var_3 = 60;
            break;
        case "run_combat_right":
        case "run_combat_left":
        case "run_combat_backward":
        case "run_combat_forward":
            var_2 = -45;
            var_3 = 45;
            break;
    }

    switch ( var_0 )
    {
        case "exposed":
            if ( _id_557F( var_1 ) )
            {
                var_5 = 60;
                var_4 = -60;
                break;
            }

            break;
        case "walk_combat_right":
        case "walk_combat_left":
        case "walk_combat_backward":
        case "walk_combat_forward":
            if ( _id_557F( var_1 ) )
            {
                var_5 = 60;
                var_4 = -60;
                break;
            }

            break;
        case "cover_crouch_aim":
            if ( _id_55FE( var_1 ) )
            {
                var_4 = -45;
                break;
            }

            var_4 = -30;
            break;
        case "prone":
            var_5 = 30;
            var_4 = -10;
            break;
    }

    return [ var_2, var_3, var_4, var_5 ];
}

_id_40F2()
{
    if ( isdefined( self._id_0139 ) && self _meth_815D( self._id_0139 ) )
        return self._id_0139;

    if ( isdefined( self._id_010D ) )
    {
        if ( self _meth_815D( self._id_010D ) )
            return self._id_010D;

        if ( self._id_00DE || self._id_00DF )
        {
            if ( distancesquared( self.origin, self._id_010D.origin ) < 16384 )
                return self._id_010D;
        }
    }

    return undefined;
}

_id_40B3( var_0, var_1 )
{
    var_2 = self.angles;

    if ( _id_5615( var_1 ) && isdefined( self._id_0088 ) && ( !self._id_0098 || self _meth_81BA( self._id_0088, 4 ) ) )
        var_2 = vectortoangles( self._id_0088.origin - self.origin );
    else if ( isdefined( var_0.angles ) )
        var_2 = var_0.angles + _id_4062( var_1 );

    return var_2;
}

_id_0A70( var_0, var_1 )
{
    if ( isdefined( self._id_0A6F[var_0] ) && gettime() - self._id_0A6F[var_0].time <= var_1 )
        return self._id_0A6F[var_0].value;
}

_id_0A72( var_0, var_1 )
{
    if ( !isdefined( self._id_0A6F[var_0] ) )
        self._id_0A6F[var_0] = spawnstruct();

    self._id_0A6F[var_0].time = gettime();
    self._id_0A6F[var_0].value = var_1;
}

_id_0A71( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_0A70( var_0, var_1 );

    if ( isdefined( var_4 ) )
        return var_4;

    if ( common_scripts\utility::_id_562E( var_3 ) )
        var_4 = common_scripts\utility::_id_248D( var_2 );
    else
        var_4 = common_scripts\utility::_id_8134( var_2 );

    _id_0A72( var_0, var_4 );
    return var_4;
}

_id_552F( var_0 )
{
    switch ( var_0 )
    {
        case "cover_stand_aim_step_right":
        case "cover_stand_aim_step_left":
        case "cover_crouch_aim_step_right":
        case "cover_crouch_aim_step_left":
        case "exposed_to_corner_crouch_right_lean_9":
        case "exposed_to_corner_crouch_right_lean_8":
        case "exposed_to_corner_crouch_right_lean_7":
        case "exposed_to_corner_crouch_left_lean_9":
        case "exposed_to_corner_crouch_left_lean_8":
        case "exposed_to_corner_crouch_left_lean_7":
        case "exposed_to_cover_stand_aim_9":
        case "exposed_to_cover_stand_aim_8":
        case "exposed_to_cover_stand_aim_7":
        case "exposed_to_cover_crouch_aim_9":
        case "exposed_to_cover_crouch_aim_8":
        case "exposed_to_cover_crouch_aim_7":
        case "corner_crouch_right_lean_to_exposed_9":
        case "corner_crouch_right_lean_to_exposed_8":
        case "corner_crouch_right_lean_to_exposed_7":
        case "corner_crouch_left_lean_to_exposed_9":
        case "corner_crouch_left_lean_to_exposed_8":
        case "corner_crouch_left_lean_to_exposed_7":
        case "cover_stand_aim_to_exposed_9":
        case "cover_stand_aim_to_exposed_8":
        case "cover_stand_aim_to_exposed_7":
        case "cover_crouch_aim_to_exposed_9":
        case "cover_crouch_aim_to_exposed_8":
        case "cover_crouch_aim_to_exposed_7":
        case "corner_crouch_left_b_to_a":
        case "corner_crouch_left_a_to_b":
        case "corner_crouch_right_b_to_a":
        case "corner_crouch_right_a_to_b":
        case "corner_stand_left_b_to_a":
        case "corner_stand_left_a_to_b":
        case "corner_stand_right_b_to_a":
        case "corner_stand_right_a_to_b":
        case "exposed_crouch_track_180r":
        case "exposed_crouch_track_180l":
        case "exposed_crouch_track_135r":
        case "exposed_crouch_track_135l":
        case "exposed_crouch_track_90r":
        case "exposed_crouch_track_90l":
        case "exposed_crouch_track_45r":
        case "exposed_crouch_track_45l":
        case "exposed_track_180r":
        case "exposed_track_180l":
        case "exposed_track_135r":
        case "exposed_track_135l":
        case "exposed_track_90r":
        case "exposed_track_90l":
        case "exposed_track_45r":
        case "exposed_track_45l":
        case "dying_back_twitch":
        case "dying_back_aim":
        case "dying_back_fire":
        case "dying_crawl_back":
        case "run_combat_right":
        case "run_combat_left":
        case "run_combat_backward":
        case "run_combat_forward":
        case "walk_combat_right_start":
        case "walk_combat_left_start":
        case "walk_combat_backward_start":
        case "walk_combat_forward_start":
        case "walk_combat_right_stop":
        case "walk_combat_left_stop":
        case "walk_combat_backward_stop":
        case "walk_combat_forward_stop":
        case "walk_combat_right":
        case "walk_combat_left":
        case "walk_combat_backward":
        case "walk_combat_forward":
        case "exposed":
        case "prone":
        case "cover_stand_aim":
        case "cover_crouch_aim":
        case "exposed_crouch":
        case "corner_stand_right_lean":
        case "corner_crouch_right_lean":
        case "corner_stand_left_lean":
        case "corner_crouch_left_lean":
            return 1;
    }

    return 0;
}

_id_40AB( var_0, var_1, var_2 )
{
    var_3 = vectortoangles( var_1 - var_0.origin );
    var_4 = _func_0DD( var_3[0] - var_0.angles[0] );
    var_5 = _func_0DD( var_3[1] - var_0.angles[1] );
    var_6 = var_0.origin - var_2;
    var_6 = _func_113( ( 0, 0, 1 ), var_6, var_5 );
    var_6 = _func_113( ( 0, 0, 1 ), var_6, var_4 );
    var_0.origin = var_6 + var_2;
    return var_0;
}

_id_428C( var_0 )
{
    switch ( var_0 )
    {
        case "corner_stand_left_a":
        case "corner_stand_left_b":
        case "corner_crouch_left_b":
        case "corner_crouch_left_a":
        case "corner_stand_left_lean":
        case "corner_crouch_left_lean":
        case "corner_crouch_left":
        case "corner_stand_left":
            return "left";
        case "corner_stand_right_a":
        case "corner_stand_right_b":
        case "corner_crouch_right_b":
        case "corner_crouch_right_a":
        case "corner_stand_right_lean":
        case "corner_crouch_right_lean":
        case "corner_crouch_right":
        case "corner_stand_right":
            return "right";
        case "corner_crouch_right_to_exposed_8":
        case "corner_crouch_left_to_exposed_8":
        case "cover_crouch_to_exposed_8":
        case "cover_stand_to_exposed_8":
        case "cover_stand_aim":
        case "cover_stand":
        case "cover_crouch_aim":
        case "cover_crouch":
            return "over";
    }
}

_id_1F0C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    if ( !isdefined( var_2 ) )
        return 0;

    var_8 = _id_416D();

    if ( !isdefined( var_8 ) )
        return 0;

    var_9 = animscripts\shg_asm\soldier\common\aim_and_fire::_id_4326();
    var_10 = 100;

    if ( !self._id_0AB2._id_3604 )
    {
        var_11 = 1.25;
        var_3 = var_3 * var_11;
        var_4 = var_4 * var_11;
        var_5 = var_5 * var_11;
        var_6 = var_6 * var_11;
        var_12 = _id_981F( var_0.origin, var_9, var_0.angles, var_3, var_4, var_5, var_6 );
        return var_12;
    }

    if ( !isdefined( var_7 ) )
        var_7 = 0;

    var_14 = _id_436D( var_2, self.origin, self.angles, [ "J_Spine4", "TAG_WEAPON_RIGHT" ] );
    var_15 = var_14["J_Spine4"];
    var_16 = var_14["TAG_WEAPON_RIGHT"];

    if ( _id_5550( var_1 ) )
    {
        var_17 = _func_0CB( self.team );

        for ( var_18 = 0; var_18 < var_17.size; var_18++ )
        {
            var_19 = var_17[var_18];

            if ( var_19 == self )
                continue;

            var_20 = [ var_19, var_19._id_0B67._id_26F9 ];

            for ( var_21 = 0; var_21 < var_20.size; var_21++ )
            {
                var_22 = var_20[var_21];

                if ( !isdefined( var_22 ) )
                    continue;

                if ( _func_211( var_16.origin, var_22.origin ) < 576 )
                    return 0;
            }
        }
    }

    if ( !_id_981F( var_16.origin, var_9, var_16.angles, var_3, var_4, var_5, var_6 ) )
        return 0;

    var_16 = _id_40AB( var_16, var_9, var_15.origin );

    if ( _id_4B2B() )
    {
        var_23 = var_16.origin + vectornormalize( var_9 - var_16.origin ) * 40;
        var_9 = var_23;
    }

    var_24 = _func_07F( var_16.origin, var_9, var_7, self, var_8, 0 );

    if ( var_24 )
        self._id_0B67._id_26F9 = var_16;

    return var_24;
}

_id_5576( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( !self _meth_815D( var_0 ) )
        return 0;

    var_1 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( !_id_5615( var_1 ) )
        return 0;

    var_2 = _id_4249( var_0 );

    if ( !_id_5555( var_2 ) )
        return 0;

    if ( _id_55D6( var_0, "over" ) )
        return 0;

    if ( _func_0AE( _func_0DD( self.angles[1] - var_0.angles[1] ) ) < 30 )
        return 1;

    return 0;
}

_id_55D6( var_0, var_1 )
{
    if ( !isdefined( var_0._id_6F40 ) )
    {
        var_0._id_6F40 = [];
        var_2 = var_0 _meth_8037();

        for ( var_3 = 0; var_3 < var_2.size; var_3++ )
        {
            var_4 = var_2[var_3];
            var_0._id_6F40[var_4] = 1;
        }
    }

    return isdefined( var_0._id_6F40[var_1] );
}

_id_41DD()
{
    return 16;
}

_id_411F( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        return undefined;

    if ( !isdefined( var_1 ) )
        var_1 = _id_4249( var_0 );

    if ( !_id_5550( var_1 ) )
        return undefined;

    var_2 = distancesquared( self.origin, var_0.origin );

    if ( var_2 > 4096 || var_2 < _id_41DD() )
        return undefined;

    var_3 = undefined;

    switch ( var_1 )
    {
        case "corner_stand_left":
            var_3 = "corner_crouch_left";
            break;
        case "corner_stand_right":
            var_3 = "corner_crouch_right";
            break;
        case "corner_crouch_left":
            var_3 = "corner_stand_left";
            break;
        case "corner_crouch_right":
            var_3 = "corner_stand_right";
            break;
    }

    var_4 = [ var_1 + "_a_return", var_1 + "_b_return", var_3 + "_a_return", var_3 + "_b_return" ];

    for ( var_5 = 0; var_5 < var_4.size; var_5++ )
    {
        var_6 = var_4[var_5];
        var_7 = animscripts\shg_asm\asm_interface::_id_1046( var_6 );
        var_8 = _func_083( var_7 );
        var_9 = animscripts\shg_asm\asm_interface::_id_1045( var_7 );
        var_10 = _func_212( var_7, 0, var_9 );
        var_11 = _func_111( self.origin, self.angles, ( 0, 0, 0 ), ( 0, 0, 0 ), var_8, var_10 );
        var_12 = var_11["origin"];
        var_13 = distancesquared( var_0.origin, var_12 );

        if ( var_13 < 16 )
            return var_6;
    }

    return undefined;
}

_id_30A0( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        var_0 = self._id_010D;

    if ( !isdefined( var_0 ) )
        return 0;

    if ( !isdefined( var_1 ) )
        var_1 = _id_4249( var_0 );

    var_2 = _id_411F( var_0, var_1 );

    if ( isdefined( var_2 ) )
    {
        self._id_00DE = 1;
        self _meth_818D( "gravity" );
        self _meth_818E( "face angle", self.angles[1] );
        animscripts\shg_asm\asm_interface::_id_106A( var_2 );
        animscripts\shg_asm\asm_interface::_id_107D( var_2 );
        var_3 = animscripts\shg_asm\asm_interface::_id_1048();
        childthread _id_5C80( var_3, var_1, var_0 );
        animscripts\shg_asm\asm_interface::_id_1080( var_2 );
        var_4 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( var_4 != var_1 )
        {
            animscripts\shg_asm\asm_interface::_id_106A( var_1 );
            animscripts\shg_asm\asm_interface::_id_107D( var_1 );
        }

        return 1;
    }

    return 0;
}

_id_60DE()
{
    for (;;)
    {
        wait( self._id_0AB2._id_60DF );

        if ( _id_55A5() )
            continue;

        if ( animscripts\shg_asm\soldier\melee::_id_8B61() )
            animscripts\shg_asm\soldier\melee::_id_30D1();
    }
}

_id_5636()
{
    if ( self._id_013A != "pain" )
        return 0;

    var_0 = animscripts\shg_asm\asm_interface::_id_104E();

    if ( !isdefined( var_0 ) )
        return 0;

    var_1 = _func_2C7( var_0 );

    if ( var_1.size == 0 )
        return 0;

    var_2 = undefined;
    var_3 = 1;

    if ( var_1.size > 0 )
    {
        for ( var_4 = 0; var_4 < var_1.size; var_4++ )
        {
            var_5 = var_1[var_4];

            if ( var_5["name"] == "cannot_interrupt" )
            {
                var_2 = var_5["time"];
                continue;
            }

            if ( var_5["name"] == "can_interrupt" )
                var_3 = var_5["time"];
        }
    }

    if ( !isdefined( var_2 ) )
        return 0;

    var_6 = self _meth_814A( var_0 );

    if ( var_6 > var_2 && var_6 < var_3 )
        return 1;

    return 0;
}

_id_416D()
{
    if ( isdefined( self._id_0088 ) )
        return self._id_0088;

    var_0 = animscripts\shg_asm\blackboard::_id_1772( "aim_at_target" );
    return var_0;
}

_id_43D4( var_0 )
{
    var_1 = weaponclass( var_0 );

    if ( var_1 == "rifle" && issubstr( var_0, "kar98" ) )
        var_1 = "rifle_kar98";
    else if ( var_1 == "pistol" )
        var_1 = "pistol_m712";

    return var_1;
}

_id_43D3( var_0 )
{
    if ( !isdefined( level._id_0A6F ) )
        return weaponclass( var_0 );

    return level _id_0A71( "get_weapon_class:" + var_0, 99999999, [ ::_id_43D4, var_0 ], 0 );
}

_id_43D5( var_0 )
{
    if ( !isdefined( level._id_0A6F ) )
        return _func_1A3( var_0 );

    return level _id_0A71( "get_weapon_clip_size:" + var_0, 99999999, [ ::_func_1A3, var_0 ], 1 );
}

_id_8515( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 1;

    if ( var_1 )
    {
        self notify( "headlook_command", "headtrack_on" );
        self._id_4BD6._id_4BE8 = var_0;
        self._id_4BD6._id_9A73 = var_2;
    }
    else if ( isdefined( self._id_4BD6._id_4BE8 ) && ( !isdefined( var_2 ) || isdefined( self._id_4BD6._id_9A73 ) && self._id_4BD6._id_9A73 == var_2 ) )
        self._id_4BD6._id_4BE8 = undefined;
}

_id_8516( var_0, var_1 )
{
    if ( isdefined( self._id_8242 ) && self._id_8242 )
        return;

    _id_8515( level.player, var_0, var_1 );
}

_id_2CAD( var_0, var_1 )
{
    wait( var_1 );
}

_id_1F28( var_0 )
{
    if ( isdefined( self._id_0088 ) && var_0 == self._id_0088 )
        return self _meth_81B8();

    var_1 = var_0 animscripts\shg_asm\soldier\common\aim_and_fire::_id_4326( 0 );
    return self _meth_81B7( var_1 );
}

_id_557A()
{
    return self._id_0B67._id_557A;
}

_id_84D2( var_0 )
{
    self._id_0AB2._id_3604 = 1;
    self._id_0AB2._id_3629 = 1;
    self._id_0AB2._id_3611 = 1;
    self._id_0024 = 1;
    self._id_0AB2._id_3DDC = 1;
    self._id_0AB2._id_3DDD = 1;
    self._id_0AB2._id_0B61 = 0.15;
    self._id_0AB2._id_8B14 = 0.05;
    self._id_0AB2._id_26FE = 0.1;
    self._id_0AB2._id_3978 = 0.1;
    self._id_0AB2._id_64B3 = 0.1;
    self._id_0AB2._id_60DF = 0.1;
    self._id_0AB2._id_0FCB = 0.1;
    self._id_0AB2._id_3E75 = 0.1;
    self._id_0AB2._id_0855 = 0.1;
    self._id_0AB2._id_146B = 0.1;
}

_id_851B( var_0 )
{
    self._id_0AB2._id_3604 = 0;
    self._id_0AB2._id_3629 = 0;
    self._id_0AB2._id_3611 = 0;
    self._id_0024 = 0;
    self._id_0AB2._id_3DDC = 0;
    self._id_0AB2._id_3DDD = 0;
    self._id_0AB2._id_0B61 = 0.3;
    self._id_0AB2._id_8B14 = 0.2;
    self._id_0AB2._id_26FE = 1;
    self._id_0AB2._id_3978 = 1;
    self._id_0AB2._id_64B3 = 0.2;
    self._id_0AB2._id_60DF = 0.25;
    self._id_0AB2._id_0FCB = 0.25;
    self._id_0AB2._id_3E75 = 0.25;
    self._id_0AB2._id_0855 = 0.25;
    self._id_0AB2._id_146B = 0.25;
}

_id_1F17( var_0 )
{
    switch ( var_0 )
    {
        case "cover_stand_aim":
        case "cover_stand":
        case "cover_crouch_aim":
        case "cover_crouch":
        case "corner_crouch_right_lean":
        case "corner_crouch_right":
        case "corner_crouch_left_lean":
        case "corner_crouch_left":
            return 1;
    }

    return 0;
}

_id_21A4()
{
    var_0 = "";

    for (;;)
    {
        if ( !isdefined( self._id_9EDD ) )
            break;
        else
            waitframe();
    }

    var_1 = animscripts\shg_asm\asm_interface::_id_104F();

    if ( isdefined( var_1 ) && _func_2C6( var_1, "turret" ) && _func_115( var_1, "pain" ) && !isdefined( self.grenade ) && !_id_55A5() )
    {
        var_2 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( var_2 == "turret_crouch" )
            var_0 = "turret_crouch_unequip";
        else if ( var_2 == "turret_stand" )
            var_0 = "turret_stand_unequip";

        if ( var_0 != "" )
        {
            animscripts\shared::_id_7008( self._id_01D0, "back" );
            animscripts\shg_asm\asm_interface::_id_106A( var_0 );
            animscripts\shg_asm\asm_interface::_id_1080( var_0 );
            _id_30EF();
        }
    }
}

_id_5570( var_0 )
{
    if ( self._id_01D0 == "none" )
        return 1;

    if ( !isdefined( var_0 ) )
        var_0 = _id_4159();

    if ( var_0 < _func_088( self._id_01D0 ) )
        return 0;

    if ( var_0 > _func_089( self._id_01D0 ) )
        return 0;

    return 1;
}

_id_55A5()
{
    if ( self _meth_81CD() )
        return 1;

    var_0 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_0 == "burn_walk" )
        return 1;

    if ( isdefined( self._id_0183 ) || animscripts\shg_asm\blackboard::_id_1772( "force_smoke_behavior" ) )
        return 1;

    return 0;
}

_id_553F( var_0 )
{
    if ( var_0 == "MOD_BURNED_OVER_TIME" )
        return 1;

    if ( var_0 == "MOD_BURNED" )
        return 1;

    return 0;
}

_id_7B42( var_0 )
{
    _id_21A4();
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();
    var_2 = _id_40F2();
    var_3 = undefined;

    if ( isdefined( var_2 ) )
        var_3 = _id_4249( var_2 );

    if ( _id_5616( var_1 ) )
    {
        var_4 = "cover_crouch";

        if ( isdefined( var_3 ) && var_3 == "cover_stand" )
            var_4 = var_3;

        animscripts\shg_asm\soldier\move::_id_30E7( var_4 );
    }
    else if ( var_1 == "exposed_stow" )
        _id_30EF();
    else if ( _id_563E() && !_id_8B84() )
        _id_30EF();
    else if ( self._id_0794._id_64B0 != "stop" )
    {
        var_5 = animscripts\shg_asm\blackboard::_id_1772( "arrivals_enabled" );

        if ( !var_5 || distance( self.origin, self._id_00AD ) < 4.0 )
            animscripts\shg_asm\soldier\cover_arrival::_id_2F0D();
        else
            animscripts\shg_asm\soldier\cover_arrival::_id_3976();
    }

    if ( var_0 )
    {
        var_1 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( _id_5555( var_1 ) )
            animscripts\shg_asm\soldier\combat::_id_30A3( var_1, var_2 );
    }
}

_id_3B9E( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1;

    if ( isalive( self ) && !self._id_0068 && var_0 )
        self _meth_805A( self.origin, self._id_0063, undefined, "MOD_BURNED_OVER_TIME" );
}

_id_4076( var_0 )
{
    var_1 = _func_2C7( var_0 );
    var_2 = [];

    for ( var_3 = 0; var_3 < var_1.size; var_3++ )
    {
        var_4 = var_1[var_3];

        if ( var_4["name"] == "start_aim" )
        {
            var_2["start_aim"] = var_4["time"];
            continue;
        }

        if ( var_4["name"] == "stop_aim" )
            var_2["stop_aim"] = var_4["time"];
    }

    return var_2;
}

_id_4075( var_0 )
{
    var_1 = _func_286( var_0 );
    return level _id_0A71( "get_aim_notetrack_times:" + var_1, 99999999, [ ::_id_4076, var_0 ], 0 );
}

_id_2191()
{
    var_0 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( animscripts\shg_asm\asm_interface::_id_105C( var_0 ) )
    {
        var_1 = animscripts\shg_asm\asm_interface::_id_1050();

        if ( isdefined( var_1 ) )
        {
            animscripts\shg_asm\asm_interface::_id_1043( var_1 );
            animscripts\shg_asm\asm_interface::_id_107D( var_1 );

            if ( _id_552F( var_1 ) )
                self._id_0B67._id_0B64 = gettime();
        }
    }
}
