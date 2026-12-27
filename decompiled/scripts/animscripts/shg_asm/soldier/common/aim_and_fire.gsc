// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_4327()
{
    if ( isdefined( self._id_0088 ) && animscripts\shg_asm\soldier\common\shared::_id_4159() < 128 )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_557F() || animscripts\shg_asm\soldier\common\shared::_id_55B8() )
            return self gettagorigin( "TAG_WEAPON_RIGHT" );

        return self geteye();
    }

    return self _meth_81B3();
}

_id_4326( var_0 )
{
    if ( animscripts\shg_asm\soldier\common\shared::_id_4B2B() )
    {
        var_1 = animscripts\shg_asm\blackboard::_id_1772( "custom_shoot_at_pos" );
        return var_1;
    }

    var_2 = animscripts\shg_asm\soldier\common\shared::_id_416D();

    if ( isdefined( var_2 ) )
    {
        var_3 = undefined;

        if ( common_scripts\utility::_id_562E( var_0 ) && _func_0C3( var_2 ) )
            var_3 = self _meth_81BD( var_2 );

        if ( animscripts\shg_asm\soldier\common\shared::_id_43D3( self._id_01D0 ) == "gas" )
            var_3 = var_2.origin + ( 0, 0, 30 );
        else if ( !isdefined( var_2.classname ) )
            var_3 = var_2.origin;
        else
            var_3 = var_2 _meth_8091();

        if ( isplayer( self._id_0088 ) && !isdefined( self _meth_83F3() ) )
        {
            var_4 = 0.2;
            var_5 = level.player _meth_81AD();
            var_3 = var_3 + var_5 * var_4;
        }

        return var_3;
    }

    return undefined;
}

_id_4077( var_0, var_1, var_2 )
{
    var_3 = animscripts\shg_asm\asm_interface::_id_1046( var_2 );
    var_4 = undefined;

    if ( self._id_0AB2._id_3604 )
        var_4 = animscripts\shg_asm\soldier\common\shared::_id_436D( var_3, self.origin, self.angles, "TAG_WEAPON_RIGHT" );
    else
        var_4 = self;

    var_5 = vectortoangles( var_1 - var_0 );
    var_6 = _func_0DD( var_5[0] - var_4.angles[0] );
    var_7 = _func_0DD( var_5[1] - var_4.angles[1] );
    return [ -1 * var_6, -1 * var_7 ];
}

_id_4078( var_0, var_1 )
{
    var_2 = 0;

    if ( issubstr( var_0, "_track_" ) )
    {
        var_3 = animscripts\shg_asm\asm_interface::_id_1046( var_0 );
        var_4 = animscripts\shg_asm\asm_interface::_id_1049();

        if ( var_4 < 1 && var_4 > 0 )
            var_2 = _func_084( var_3, var_4, 1 );
    }

    return [ 0, var_2 ];
}

_id_40D8( var_0 )
{
    var_1 = animscripts\shg_asm\blackboard::_id_1772( "headtrack_current_poi" );

    if ( animscripts\shg_asm\soldier\common\shared::_id_559F() && isdefined( var_1 ) )
        return 0.4;

    return var_0;
}

_id_213A( var_0 )
{
    var_1 = animscripts\shg_asm\asm_interface::_id_1048();
    var_2 = animscripts\shg_asm\soldier\common\shared::_id_4075( var_1 );
    var_3 = var_2["start_aim"];
    var_4 = var_2["stop_aim"];
    var_5 = self _meth_814A( var_1 );

    if ( isdefined( var_4 ) && isdefined( var_3 ) )
    {
        if ( var_4 < var_3 )
        {
            if ( var_5 > var_4 && var_5 < var_3 )
                return 0;

            return 1;
        }
        else
        {
            if ( var_5 > var_3 && var_5 < var_4 )
                return 1;

            return 0;
        }
    }
    else if ( isdefined( var_4 ) )
    {
        if ( var_5 > var_4 )
            return 0;

        return 1;
    }
    else if ( isdefined( var_3 ) )
    {
        if ( var_5 > var_3 )
            return 1;

        return 0;
    }

    if ( isdefined( var_0 ) )
        return var_0;

    return 0;
}

_id_407C( var_0, var_1, var_2 )
{
    if ( isdefined( var_2 ) )
    {
        if ( animscripts\shg_asm\asm_interface::_id_1056( var_1 ) )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_552F( var_0 ) && animscripts\shg_asm\soldier\common\shared::_id_552F( var_2 ) )
            {
                if ( !_id_213A( 1 ) )
                    return undefined;

                if ( animscripts\shg_asm\asm_interface::_id_105F() )
                    return var_2;

                return var_0;
            }
            else if ( !animscripts\shg_asm\soldier\common\shared::_id_552F( var_0 ) && animscripts\shg_asm\soldier\common\shared::_id_552F( var_2 ) )
            {
                if ( _id_213A() )
                    return var_2;

                return undefined;
            }
            else if ( animscripts\shg_asm\soldier\common\shared::_id_552F( var_0 ) && !animscripts\shg_asm\soldier\common\shared::_id_552F( var_2 ) )
            {
                if ( _id_213A() )
                    return var_0;

                return undefined;
            }
        }
        else if ( !animscripts\shg_asm\soldier\common\shared::_id_552F( var_1 ) && animscripts\shg_asm\soldier\common\shared::_id_552F( var_2 ) )
        {
            if ( _id_213A() )
                return var_2;

            return undefined;
        }
        else if ( animscripts\shg_asm\soldier\common\shared::_id_552F( var_1 ) && !animscripts\shg_asm\soldier\common\shared::_id_552F( var_2 ) )
        {
            if ( _id_213A() )
                return var_1;

            return undefined;
        }
        else if ( animscripts\shg_asm\soldier\common\shared::_id_552F( var_1 ) && animscripts\shg_asm\soldier\common\shared::_id_552F( var_2 ) )
        {
            if ( !_id_213A( 1 ) )
                return undefined;

            if ( animscripts\shg_asm\soldier\common\shared::_id_5549( var_1 ) )
                return var_0;

            if ( animscripts\shg_asm\soldier\common\shared::_id_5547( var_1 ) )
                return var_2;

            if ( animscripts\shg_asm\asm_interface::_id_105F() )
                return var_2;

            if ( !animscripts\shg_asm\asm_interface::_id_105C( var_0 ) )
                return var_0;

            return undefined;
        }
    }

    if ( animscripts\shg_asm\soldier\common\shared::_id_552F( var_1 ) )
        return var_1;

    return undefined;
}

_id_8EFF( var_0 )
{
    if ( self._id_01D0 == "none" )
        return 0;

    if ( _id_4071( var_0 ) == "dying_back_aim" )
        return 1;

    switch ( self._id_015D )
    {
        case "whizby":
        case "death":
            return 0;
    }

    if ( issubstr( var_0, "twitch" ) )
        return 0;

    if ( animscripts\shg_asm\asm_interface::_id_105C( var_0 ) )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_4B2B() )
        return 1;

    if ( animscripts\shg_asm\soldier\common\shared::_id_5549( var_0 ) )
    {
        var_1 = animscripts\shg_asm\soldier\common\shared::_id_40F2();

        if ( isdefined( var_1 ) )
        {
            var_2 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_1 );

            if ( var_2 == "corner_stand_left" || var_2 == "corner_stand_right" )
                return 0;
        }
    }

    var_3 = animscripts\shg_asm\blackboard::_id_1772( "aim_at_target" );

    if ( isdefined( var_3 ) )
        return 1;

    if ( animscripts\shg_asm\soldier\common\shared::_id_562A( 2 ) )
        return 1;

    return 0;
}

#using_animtree("generic_human");

_id_83FB( var_0 )
{
    var_1 = undefined;
    var_2 = self._id_0B67._id_28EA;

    if ( !isdefined( var_2 ) )
        var_2 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( isdefined( var_2 ) )
    {
        var_3 = self._id_0B67._id_A9AD;

        if ( var_3 )
        {
            switch ( var_2 )
            {
                case "exposed_aim_twitch":
                case "exposed":
                    var_1 = %s2_exposed_aim_head_offset;
                    break;
                case "exposed_crouch_aim_twitch":
                case "exposed_crouch":
                    var_1 = %s2_exposed_crouch_aim_head_offset;
                    break;
                case "corner_stand_left_lean":
                    var_1 = %s2_corner_stand_left_lean_head_offset;
                    break;
                case "corner_stand_right_lean":
                    var_1 = %s2_corner_stand_right_lean_head_offset;
                    break;
                case "corner_crouch_left_lean":
                    var_1 = %s2_corner_crouch_left_lean_head_offset;
                    break;
                case "corner_crouch_right_lean":
                    var_1 = %s2_corner_crouch_right_lean_head_offset;
                    break;
                case "cover_crouch_aim":
                    var_1 = %s2_cover_crouch_aim_head_offset;
                    break;
                case "cover_stand_aim":
                    var_1 = %s2_cover_stand_aim_head_offset;
                    break;
                case "prone":
                    var_1 = %s2_prone_head_offset;
                    break;
            }
        }
    }

    if ( isdefined( var_1 ) && ( !isdefined( self._id_0B67._id_09B8 ) || self._id_0B67._id_09B8 != var_1 ) )
        self _meth_8146( var_1, 1, var_0, 1 );
    else if ( isdefined( self._id_0B67._id_09B8 ) && !isdefined( var_1 ) )
        self _meth_813D( self._id_0B67._id_09B8, var_0 );

    self._id_0B67._id_09B8 = var_1;
}

_id_8F02( var_0 )
{
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();
    var_2 = animscripts\shg_asm\asm_interface::_id_104C();
    var_3 = animscripts\shg_asm\asm_interface::_id_104F();
    var_4 = _id_407C( var_3, var_1, var_2 );

    if ( isdefined( var_4 ) )
        var_4 = _id_4071( var_4 );

    self._id_0B67._id_28EA = var_4;
    self._id_0B67._id_0B62 = 0;

    if ( isdefined( var_4 ) )
    {
        var_5 = _id_4327();
        var_6 = _id_4326();

        if ( isdefined( var_5 ) && isdefined( var_6 ) )
        {
            _id_8405( var_4 );
            _id_83F7();
            [var_8, var_9] = _id_4077( var_5, var_6, var_4 );
            [var_11, var_12] = _id_4078( var_4 );
            var_8 = _func_0DD( var_8 + var_11 );
            var_9 = _func_0DD( var_9 + var_12 );

            if ( _func_0AE( var_9 ) > 120 )
                return 0;

            var_0 = _id_40D8( var_0 );
            var_4 = animscripts\shg_asm\asm_interface::_id_1077( var_4, [ "_lean" ] );
            _id_8407( var_4, var_0 );
            var_13 = _id_407A( var_4 );
            _id_8571( var_13, var_0, var_9, var_8 );
            var_14 = vectornormalize( var_6 - var_5 );
            var_15 = anglestoforward( self _meth_81B4() );
            self._id_0B67._id_0B62 = max( vectordot( var_14, var_15 ), 0 );
            self._id_0B67._id_0B64 = gettime();
            return 1;
        }
    }

    return 0;
}

_id_8EFE( var_0 )
{
    self endon( "soldier_aim_controller_tick" );
    wait( var_0 );
}

_id_8EFD()
{
    self endon( "death" );

    for (;;)
    {
        var_0 = self._id_0AB2._id_0B61;
        _id_8EFE( var_0 );

        if ( !isdefined( self._id_0B67 ) )
            continue;

        var_1 = self._id_0B67._id_28EA;
        self._id_0B67._id_28EA = undefined;

        if ( !isalive( self ) || _func_279( self ) )
            return;

        var_2 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( _id_8EFF( var_2 ) && _id_8F02( var_0 ) )
        {
            if ( ( !isdefined( var_1 ) || !isdefined( self._id_0B67._id_0B66 ) ) && isdefined( self._id_0B67._id_28EA ) )
            {
                self notify( "start_aim" );
                var_3 = gettime();
                self._id_0B67._id_0B66 = var_3;
                var_4 = animscripts\shg_asm\soldier\common\shared::_id_407B();
                var_5 = _func_0A5( var_4[0], var_4[1] );

                if ( animscripts\shg_asm\soldier\common\shared::_id_5600() )
                    var_5 = var_5 + 1000;

                self._id_0B67._id_0B65 = var_3 + var_5;
            }

            _id_83FB( var_0 );
            continue;
        }

        var_6 = animscripts\shg_asm\blackboard::_id_1772( "headtrack_target_poi_endtime" );

        if ( isdefined( var_6 ) && gettime() - var_6 < 1000 )
            var_0 = _func_0A5( 0.4, 0.6 );
        else
            var_0 = 0.2;

        _id_239C( var_0 );
        self._id_0B67._id_0B66 = undefined;
        _id_83FB( var_0 );
    }
}

_id_8F06()
{
    self endon( "death" );

    while ( !_func_279( self ) )
    {
        var_0 = self._id_0B67._id_28EA;

        if ( isdefined( var_0 ) )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_5545( var_0 ) )
                var_0 = "walk_combat_forward";

            var_1 = _id_4328();

            if ( var_1 == "sniper" )
            {
                var_2 = _id_8F09();
                thread _id_8F08( level._effect[var_2._id_47D2], var_2._id_3F81 );
            }

            if ( _id_8F00() )
            {
                var_3 = _id_4256( var_1 );

                if ( var_1 == "sniper" )
                    _id_8F07( var_0, var_1, var_3 );
                else
                    _id_8F03( var_0, var_1, var_3 );
            }
        }

        wait( self._id_0AB2._id_8B14 );
    }
}

_id_407A( var_0 )
{
    if ( animscripts\shg_asm\soldier\common\shared::_id_5545( var_0 ) )
        return anim._id_0DE6;
    else if ( animscripts\shg_asm\soldier\common\shared::_id_55A2() )
        return anim._id_0DFB;

    return anim._id_0DE5;
}

_id_4071( var_0 )
{
    switch ( var_0 )
    {
        case "dying_back_twitch":
        case "dying_back_aim":
        case "dying_back_fire":
        case "dying_crawl_back":
            return "dying_back_aim";
    }

    return var_0;
}

_id_560A( var_0 )
{
    switch ( var_0 )
    {
        case "single":
        case "sniper":
            return 1;
    }

    return 0;
}

_id_418C( var_0, var_1 )
{
    var_2 = _func_067( var_0, "fire" );

    if ( var_2.size <= 1 )
        return var_1;

    var_3 = var_2[1] - var_2[0];
    var_4 = _func_065( var_0 );
    var_5 = var_3 * var_4;
    return var_5;
}

_id_4325( var_0, var_1, var_2 )
{
    if ( animscripts\shg_asm\soldier\common\shared::_id_55A2() )
    {
        var_3 = animscripts\shg_asm\asm_interface::_id_1046( "dying_back_fire" );
        return [ "single", var_3, 1 ];
    }

    var_0 = _func_2FF( var_0, "_aim" );
    var_4 = undefined;

    switch ( var_1 )
    {
        case "single":
        case "sniper":
            var_4 = "_fire_single";
            break;
        case "semiauto_burst":
        case "semiauto":
            var_5 = 9;

            if ( var_1 == "semiauto" )
                var_5 = 12;

            var_2 = _func_0AF( var_5, var_2 );

            for ( var_6 = 0; var_6 <= 3; var_6++ )
            {
                var_7 = var_2 + var_6;
                var_4 = "_fire_" + var_1 + "_" + var_7;
                var_3 = animscripts\shg_asm\asm_interface::_id_1046( var_0 + var_4 );

                if ( isdefined( var_3 ) )
                {
                    self._id_1D80 = self._id_1D80 + ( var_7 - var_2 );
                    return [ var_1, var_3, var_7 ];
                }
            }

            var_1 = "burst";
        case "burst":
        case "gas":
        default:
            var_4 = "_fire_burst";
    }

    var_3 = animscripts\shg_asm\asm_interface::_id_1046( var_0 + var_4 );
    return [ var_1, var_3, var_2 ];
}

_id_8407( var_0, var_1 )
{
    if ( isdefined( self._id_0B67._id_5C4B ) && !animscripts\shg_asm\soldier\common\shared::_id_55A2() )
    {
        if ( var_0 == self._id_0B67._id_5C4B )
            return;

        _id_239C( var_1 );
    }

    self._id_0B67._id_5C4B = var_0;
    var_2 = animscripts\shg_asm\asm_interface::_id_1046( var_0 + "_aim_2" );
    var_3 = animscripts\shg_asm\asm_interface::_id_1046( var_0 + "_aim_4" );
    var_4 = animscripts\shg_asm\asm_interface::_id_1046( var_0 + "_aim_6" );
    var_5 = animscripts\shg_asm\asm_interface::_id_1046( var_0 + "_aim_8" );
    self _meth_8147( var_2, 1, var_1, 1 );
    self _meth_8147( var_3, 1, var_1, 1 );
    self _meth_8147( var_4, 1, var_1, 1 );
    self _meth_8147( var_5, 1, var_1, 1 );
}

_id_239C( var_0 )
{
    if ( !isdefined( self._id_0B67._id_5C4B ) )
        return;

    for ( var_1 = 0; var_1 < self._id_0B67._id_7EDD.size; var_1++ )
        self _meth_813D( self._id_0B67._id_7EDD[var_1], var_0 );

    self._id_0B67._id_5C4B = undefined;
    self._id_0B67._id_7EDD = undefined;
}

_id_8571( var_0, var_1, var_2, var_3 )
{
    var_4 = var_0[0];
    var_5 = var_0[1];
    var_6 = var_0[2];
    var_7 = var_0[3];
    var_8 = 0;
    var_9 = 0;
    var_10 = 0;
    var_11 = 0;

    if ( !isdefined( var_1 ) )
        var_1 = 0.1;

    var_2 = clamp( var_2, self._id_00EA, self._id_0154 );
    var_3 = clamp( var_3, self._id_0080, self._id_01BA );

    if ( var_2 > 0 )
        var_10 = var_2 / self._id_0154;
    else if ( var_2 < 0 )
        var_9 = var_2 / self._id_00EA;

    if ( var_3 > 0 )
        var_11 = var_3 / self._id_01BA;
    else if ( var_3 < 0 )
        var_8 = var_3 / self._id_0080;

    self._id_0B67._id_7EDD = [ var_4, var_5, var_6, var_7 ];
    self _meth_8147( var_4, var_8, var_1, 1.0 );
    self _meth_8147( var_5, var_9, var_1, 1.0 );
    self _meth_8147( var_6, var_10, var_1, 1.0 );
    self _meth_8147( var_7, var_11, var_1, 1.0 );
}

_id_27B8()
{
    var_0 = _func_197( level.player, 5000, 800 );
    wait 4.0;
    _func_199( var_0 );
}

_id_30E5()
{
    var_0 = animscripts\shg_asm\soldier\common\shared::_id_40E7();

    if ( var_0 > 0 )
    {
        var_1 = undefined;

        if ( animscripts\shg_asm\blackboard::_id_1776( "custom_shoot_at_pos" ) && isdefined( animscripts\shg_asm\blackboard::_id_1772( "custom_shoot_at_pos" ) ) )
            var_1 = animscripts\shg_asm\blackboard::_id_1772( "custom_shoot_at_pos" );

        var_2 = 0;

        if ( animscripts\shg_asm\blackboard::_id_1776( "custom_shoot_at_precise" ) && isdefined( animscripts\shg_asm\blackboard::_id_1772( "custom_shoot_at_precise" ) ) )
            var_2 = animscripts\shg_asm\blackboard::_id_1772( "custom_shoot_at_precise" );

        if ( isdefined( var_1 ) && _func_296( var_1 ) )
        {
            var_3 = animscripts\shg_asm\blackboard::_id_1772( "is_shooting_through_smoke" );

            if ( var_3 )
                var_1 = _func_01B( self _meth_81B3(), var_1, 4 );

            self _meth_81E7( 1, var_1, var_3, var_2 );
            animscripts\shg_asm\blackboard::_id_177C( "custom_shoot_at_shot", 1 );
        }
        else
            self _meth_81E7();

        if ( animscripts\shg_asm\blackboard::_id_1772( "clip_ammo_enabled" ) )
            self._id_1D80 = var_0 - 1;

        var_4 = self._id_0B67._id_5B4C;
        self._id_0B67._id_5B4C = gettime();
        self notify( "shooting" );

        if ( animscripts\shg_asm\blackboard::_id_1776( "bullets_fired_counter" ) )
            animscripts\shg_asm\blackboard::_id_1774( "bullets_fired_counter" );

        if ( animscripts\shg_asm\soldier\common\shared::_id_55FE() )
        {
            if ( isdefined( self._id_0088 ) )
            {
                if ( isplayer( self._id_0088 ) && var_4 <= 0 )
                    thread _id_27B8();

                if ( isdefined( self._id_0088.team ) )
                {
                    self._id_0088 _id_02A8::_id_2A56( "react_rpg", self._id_0088.team == "allies" );
                    return;
                }

                return;
            }

            return;
        }
    }
    else
    {

    }
}

_id_557B( var_0 )
{
    var_1 = var_0;
    var_2 = 1;

    for (;;)
    {
        var_3 = self _meth_814B( var_1 );

        if ( var_3 == 0 )
        {
            var_2 = 0;
            break;
        }

        var_1 = _func_2C3( var_1 );

        if ( !isdefined( var_1 ) || var_1 == %root )
            break;
    }

    return var_2;
}

_id_1F27( var_0 )
{
    if ( !isdefined( self._id_01D0 ) || self._id_01D0 == "none" )
        return 0;

    if ( self._id_015D == "pain" && !animscripts\shg_asm\soldier\common\shared::_id_55A2() )
        return 0;

    if ( self._id_015D == "death" )
        return 0;

    if ( !isdefined( self._id_1075 ) )
        return 0;

    if ( !isdefined( self._id_0B67._id_0B66 ) )
        return 0;

    if ( gettime() < self._id_0B67._id_0B65 )
        return 0;

    var_1 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( !animscripts\shg_asm\soldier\common\shared::_id_552F( var_1 ) )
        return 0;

    if ( !animscripts\shg_asm\soldier\common\shared::_id_552E() )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_559D() && animscripts\shg_asm\soldier\common\shared::_id_55FE() )
        return 0;

    if ( !var_0 && animscripts\shg_asm\soldier\common\shared::_id_A9AC() && !animscripts\shg_asm\soldier\common\shared::_id_559D() )
        return 0;

    if ( common_scripts\utility::_id_562E( animscripts\shg_asm\blackboard::_id_1772( "dont_shoot" ) ) )
        return 0;

    var_1 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( !animscripts\shg_asm\soldier\common\shared::_id_5555( var_1 ) && ( animscripts\shg_asm\soldier\common\shared::_id_55B8() || animscripts\shg_asm\soldier\common\shared::_id_560C() ) )
    {
        var_2 = animscripts\shg_asm\blackboard::_id_1772( "is_shooting_through_smoke" );
        var_3 = animscripts\shg_asm\blackboard::_id_1772( "smoke_ent_shooting_through" );

        if ( var_2 && isdefined( var_3 ) )
        {
            if ( var_3._id_23D1 - gettime() < animscripts\shg_asm\soldier\common\shared::_id_4384() )
                return 0;
        }
    }

    if ( !animscripts\shg_asm\soldier\common\shared::_id_4B2B() && isdefined( self._id_0088 ) && !self _meth_81B8() )
        return 0;

    return 1;
}

_id_8F00()
{
    if ( !_id_1F27( 0 ) )
        return 0;

    if ( self._id_00B6 )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_4B2B() )
        return 1;

    if ( isdefined( self._id_0088 ) && ( !_func_0C1( self._id_0088 ) || isalive( self._id_0088 ) ) && ( self._id_000E == "combat" || self._id_000E == "alert" ) && self _meth_81B8() )
        return 1;

    return 0;
}

_id_8F03( var_0, var_1, var_2 )
{
    _id_8B19( var_0, var_1, var_2 );
    waitframe();
    return 1;
}

_id_8F07( var_0, var_1, var_2 )
{
    var_3 = _id_8F09();

    if ( var_3._id_2CC0 > 0 && _func_0A5( 0, 1 ) <= var_3._id_2CC0 )
    {
        if ( var_3._id_2CE7 > 0 && var_3._id_2CE7 < var_3._id_2CE6 )
            wait( _func_0A5( var_3._id_2CE7, var_3._id_2CE6 ) );
        else if ( var_3._id_2CE7 > 0 )
            wait( var_3._id_2CE7 );
    }

    if ( !_id_8F00() )
    {
        waitframe();
        return 0;
    }

    _id_8B19( var_0, var_1, var_2 );
    waitframe();
    return 1;
}

_id_8F08( var_0, var_1 )
{
    self endon( "death" );

    if ( !isdefined( var_0 ) )
        return;

    if ( !isdefined( self._id_8F08 ) )
        self._id_8F08 = [];

    wait 0.25;
    var_2 = anglestoforward( self.angles );
    var_3 = anglestoforward( level.player getplayerangles() );

    if ( vectordot( var_2, var_3 ) < 0 && !common_scripts\utility::_id_562E( self._id_8F08[var_0] ) )
    {
        self._id_8F08[var_0] = 1;

        if ( self _meth_8445( var_1 ) > -1 )
            _func_147( var_0, self, var_1 );
        else
        {

        }

        while ( isdefined( self ) && isalive( self ) && animscripts\shg_asm\soldier\common\shared::_id_552F( animscripts\shg_asm\asm_interface::_id_104B() ) )
            waitframe();

        wait 0.5;

        if ( isdefined( self ) )
        {
            if ( self _meth_8445( var_1 ) > -1 )
                _func_149( var_0, self, var_1 );

            self._id_8F08[var_0] = undefined;
        }
    }
}

_id_8F09()
{
    if ( !isdefined( level._id_8EBD ) || !isdefined( level._id_8EBD["default"] ) )
        _id_0290::_id_0ADC( "default" );

    if ( isdefined( self._id_8EBD ) && isdefined( level._id_8EBD[self._id_8EBD] ) )
        return level._id_8EBD[self._id_8EBD];

    if ( isdefined( self.classname ) && isdefined( level._id_8EBD[self.classname] ) )
        return level._id_8EBD[self.classname];

    return level._id_8EBD["default"];
}

_id_8B12( var_0 )
{
    self endon( "stop_shoot_end_watcher" );

    for (;;)
    {
        if ( !_id_1F27( 1 ) )
            break;

        if ( self _meth_814B( var_0 ) == 0 )
            break;

        if ( self _meth_814B( anim._id_3BCD ) == 0 )
            break;

        waitframe();
    }

    self notify( "end_shoot_weapon_internal" );
}

_id_8B19( var_0, var_1, var_2 )
{
    self _meth_81EA();
    self._id_0B67._id_557A = 1;
    _id_8B1A( var_0, var_1, var_2 );
    self._id_0B67._id_557A = 0;
    self notify( "end_shoot_weapon_internal" );
    self _meth_813D( anim._id_3BCD, 0.2 );
}

_id_8B1A( var_0, var_1, var_2 )
{
    self notify( "end_shoot_weapon_internal" );
    self endon( "end_shoot_weapon_internal" );

    if ( var_2 == 0 )
        return 0;

    if ( !isdefined( var_0 ) || !animscripts\shg_asm\soldier\common\shared::_id_552F( var_0 ) )
        return 0;

    [var_1, var_4, var_2] = _id_4325( var_0, var_1, var_2 );

    if ( !isdefined( var_4 ) )
        return 0;

    if ( _func_0C0( var_4 ) )
        var_4 = var_4[randomint( var_4.size )];

    if ( !isdefined( var_4 ) )
        return 0;

    var_5 = 0.1;
    var_6 = 8;
    var_7 = _func_065( var_4 );
    var_8 = 0;
    var_9 = "fire_anim_notetrack";
    self._id_0B67._id_5B24 = var_4;
    var_10 = _func_1A2( self._id_01D0 );
    var_11 = animscripts\shg_asm\soldier\common\shared::_id_43D3( self._id_01D0 );

    if ( var_11 == "gas" )
        var_10 = 0.05;

    var_12 = var_1 == "semiauto" || var_1 == "semiauto_burst";
    var_13 = 1;

    if ( var_12 )
    {
        var_14 = _id_418C( var_4, var_10 );
        var_13 = var_14 / var_10;
    }

    self _meth_813D( anim._id_3BCD, 0.2 );
    self _meth_8147( anim._id_3BCD, 1.0, 0.2, 1 );
    self _meth_810E( var_9, var_4, 1, 0, var_13 );
    childthread _id_8B12( var_4 );

    while ( var_8 < var_2 && _id_1F27( 1 ) )
    {
        var_15 = var_10;

        if ( animscripts\shg_asm\blackboard::_id_1772( "is_shooting_through_smoke" ) )
            var_15 = var_10 + _func_0A5( 0.4, 0.8 );

        if ( _id_560A( var_1 ) || var_12 )
        {
            self waittillmatch( var_9, "fire" );
            _id_30E5();
            var_8++;
            continue;
        }

        _id_30E5();
        var_8++;
        wait( var_15 );
    }

    self notify( "stop_shoot_end_watcher" );
    var_16 = _id_42EB();

    if ( _id_560A( var_1 ) )
    {
        var_17 = self _meth_814A( var_4 );

        if ( var_17 == 0 )
        {
            waitframe();
            var_17 = self _meth_814A( var_4 );
        }

        if ( var_17 > 0 && var_17 < 1 )
        {
            for (;;)
            {
                self waittill( var_9, var_18 );

                if ( var_18 == "stop anim" || var_18 == "end" || var_18 == "finish" )
                    break;
            }
        }

        wait( var_16 );
    }
    else if ( var_12 )
    {
        var_19 = 1 - self _meth_814A( var_4 );
        var_13 = var_19 * var_7 / var_16;
        self _meth_83CC( var_4, var_13 );
        wait( var_16 );
        self _meth_813D( var_4, 0.2 );
    }
    else if ( var_1 == "burst" || var_12 )
    {
        self _meth_813D( var_4, 0.2 );
        wait( var_16 );
    }

    return 1;
}

_id_42EB()
{
    var_0 = animscripts\shg_asm\soldier\common\shared::_id_40E9();
    var_1 = _func_0A5( var_0[0], var_0[1] );
    var_1 = var_1 / 1000;
    return var_1;
}

_id_8405( var_0 )
{
    if ( isdefined( self._id_010D ) )
        self _meth_816F( self._id_010D );
    else
        self _meth_816F();

    [var_2, var_3, var_4, var_5] = animscripts\shg_asm\soldier\common\shared::_id_4073( var_0 );
    self._id_00EA = var_2;
    self._id_0154 = var_3;
    self._id_0080 = var_4;
    self._id_01BA = var_5;
}

_id_83F7()
{
    var_0 = self._id_15F2;
    var_1 = 1;

    if ( self._id_0794._id_64B0 == "walk" )
        var_1 = animscripts\shg_asm\blackboard::_id_1772( "accuracy_walk_multiplier" );
    else if ( self._id_0794._id_64B0 == "run" )
        var_1 = animscripts\shg_asm\blackboard::_id_1772( "accuracy_run_multiplier" );

    if ( isdefined( self._id_0088 ) )
    {
        var_2 = animscripts\shg_asm\soldier\common\shared::_id_4159();

        if ( self.team == "allies" && var_2 > 128 )
            var_1 = var_1 * 0.5;

        if ( var_2 < 256 && _func_0C1( self._id_0088 ) && self._id_0088 animscripts\shg_asm\soldier\common\shared::_id_55A2() )
            var_1 = var_1 * 5;
    }

    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
    {
        var_3 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( var_3 != "cover_crouch_aim" && var_3 != "cover_stand_aim" && var_3 != "prone" )
            var_1 = var_1 * 0.75;
    }

    if ( animscripts\shg_asm\blackboard::_id_1772( "is_shooting_through_smoke" ) )
        var_1 = var_1 * animscripts\shg_asm\soldier\common\shared::_id_4333();

    var_1 = var_1 * self._id_0B67._id_0857;
    self._id_0006 = var_0 * var_1;
}

_id_4328()
{
    if ( !isdefined( self._id_01D0 ) )
        return undefined;

    if ( isdefined( self._id_8B18 ) )
        return self._id_8B18;

    var_0 = undefined;
    var_1 = animscripts\shg_asm\soldier\common\shared::_id_43D3( self._id_01D0 );

    switch ( var_1 )
    {
        case "mg":
        case "gas":
            var_0 = "burst";
            break;
        case "pistol_m712":
        case "smg":
            var_0 = "semiauto_burst";
            break;
        case "rifle":
            var_0 = "semiauto";
            break;
        case "sniper":
            var_0 = "sniper";
            break;
        case "spread":
        case "rocketlauncher":
        case "pistol":
        case "rifle_kar98":
        default:
            var_0 = "single";
    }

    if ( var_0 == "semiauto" || var_0 == "semiauto_burst" )
    {
        var_2 = animscripts\shg_asm\asm_interface::_id_104C();

        if ( isdefined( var_2 ) )
        {
            [var_4, var_5] = animscripts\shg_asm\asm_interface::_id_104D( var_2 );

            if ( isdefined( var_4 ) && self._id_0794._id_7587 != var_4 )
                var_0 = "burst";
            else if ( isdefined( var_5 ) && self._id_0794._id_64B0 != var_5 )
                var_0 = "burst";
        }
    }

    return var_0;
}

_id_4256( var_0 )
{
    var_1 = undefined;

    if ( var_0 == "single" || var_0 == "sniper" )
        var_1 = 1;
    else
    {
        var_2 = animscripts\shg_asm\soldier\common\shared::_id_43D5( self._id_01D0 );
        var_3 = animscripts\shg_asm\soldier\common\shared::_id_428F();
        var_4 = int( var_3[0] * var_2 );
        var_5 = int( max( 1, var_3[1] * var_2 ) );
        var_6 = animscripts\shg_asm\soldier\common\shared::_id_40E7();
        var_1 = _func_0AF( var_6, max( _func_0A4( var_4, var_5 ), 1 ) );
    }

    return var_1;
}
