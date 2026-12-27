// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_41FC()
{
    var_0 = _id_028C::_id_4323();
    var_1 = [];
    var_1["trigger_multiple_anim_glass_break"] = ::_id_9D84;
    var_1["trigger_multiple_fx_fxzone"] = _id_028C::_id_9D7A;
    var_1["trigger_multiple_fx_fallingwatervolume"] = ::_id_9D74;
    var_1["trigger_multiple_light_visionset"] = ::_id_9D9D;
    var_1["trigger_multiple_light_sunflare"] = ::_id_9D9C;
    var_1["trigger_multiple_flag_set_area_cleared"] = ::_id_9D78;
    var_1["trigger_multiple_ent_flag_set_touching"] = ::_id_9D73;
    var_1["trigger_multiple_gameplay_boundary"] = ::_id_9D68;
    var_1["trigger_multiple_gameplay_boundary_fail"] = ::_id_9D69;
    var_1["trigger_multiple_gameplay_slide"] = ::_id_9DAE;
    var_1["trigger_multiple_gameplay_stance"] = ::_id_9DB3;
    var_1["trigger_multiple_gameplay_ignoreall"] = ::_id_9D89;
    var_1["trigger_multiple_gameplay_ignoreme"] = ::_id_9D8A;
    var_1["trigger_multiple_gameplay_pacifist"] = ::_id_9DA6;
    var_1["trigger_multiple_gameplay_cqb"] = ::_id_9D6A;
    var_1["trigger_multiple_gameplay_sneakwalk"] = ::_id_9DB0;
    var_1["trigger_multiple_gameplay_frantic"] = ::_id_9D7E;
    var_1["trigger_multiple_gameplay_smokebehavior"] = ::_id_9DAF;
    var_1["trigger_multiple_delete_linkchain"] = ::_id_9D6B;
    var_1["trigger_multiple_delete_touch"] = ::_id_9D6D;
    var_1["trigger_multiple_magic_grenade"] = ::_id_9D90;
    var_1["trigger_multiple_magic_bullet"] = ::_id_9D8F;
    var_1["trigger_multiple_missile_dud"] = common_scripts\utility::_id_A60A;

    if ( _id_0321::_id_55C4() )
    {
        var_1["trigger_multiple_autosave_default"] = _id_028C::_id_9D6F;
        var_1["trigger_multiple_autosave_now"] = _id_028C::_id_9D6F;
        var_1["trigger_multiple_spawn_once"] = _id_028C::_id_9D6F;
        var_1["trigger_multiple_spawn_flood"] = _id_028C::_id_9D6F;
        var_1["trigger_multiple_spawn_killspawner"] = _id_028C::_id_9D6F;
        var_1["trigger_multiple_spawn_once_flag_set"] = _id_028C::_id_9D6F;
    }
    else
    {
        var_1["trigger_multiple_autosave_default"] = _id_0299::_id_9D67;
        var_1["trigger_multiple_autosave_now"] = _id_0299::_id_9D66;
        var_1["trigger_multiple_spawn_once"] = _id_02FC::_id_9DB1;
        var_1["trigger_multiple_spawn_flood"] = _id_02FC::_id_9D7C;
        var_1["trigger_multiple_spawn_killspawner"] = _id_02FC::_id_9D8D;
        var_1["trigger_multiple_spawn_once_flag_set"] = _id_02FC::_id_9DB2;
    }

    var_1 = common_scripts\utility::_id_0F76( var_1, var_0 );
    return var_1;
}

_id_5258()
{
    level._id_1B5B = 0;
    var_0 = _id_41FC();
    var_1 = [];

    foreach ( var_5, var_3 in var_0 )
    {
        var_4 = getentarray( var_5, "classname" );
        common_scripts\utility::_id_0F8A( var_4, var_3 );
        var_1 = common_scripts\utility::_id_0F73( var_1, var_4 );
    }

    var_4 = [];
    var_6 = [ "trigger_multiple", "trigger_once", "trigger_radius", "trigger_disk", "trigger_hurt", "trigger_damage", "trigger_use" ];

    foreach ( var_8 in var_6 )
    {
        var_9 = getentarray( var_8, "code_classname" );
        var_4 = common_scripts\utility::_id_0F8C( var_4, var_9 );
    }

    var_11 = common_scripts\utility::_id_0F7D( var_4, var_1 );
    var_12 = [ "trigger_multiple_audio", "trigger_multiple_bcs", "trigger_use_breach", "trigger_multiple_breachIcon", "trigger_multiple_dyn_creaky_board", "trigger_multiple_dyn_dog_bark", "trigger_multiple_colors_friendly_respawn", "trigger_multiple_colors_friendly_stop_respawn", "trigger_multiple_colors_enemy_respawn", "trigger_multiple_colors_enemy_stop_respawn", "trigger_multiple_light_sunshadow", "trigger_multiple_boundary_mine", "trigger_multiple_gameplay_drag_ai", "trigger_multiple_overwatch_pinned_spot", "trigger_multiple_overwatch_threats_shoot", "trigger_multiple_overwatch_goal_spot", "trigger_multiple_difficultterrain_mud", "trigger_multiple_difficultterrain_water", "trigger_multiple_difficultterrain_foliage", "trigger_multiple_difficultterrain_snow" ];

    foreach ( var_14 in var_11 )
    {
        var_15 = 0;

        foreach ( var_8 in var_6 )
        {
            if ( var_14.classname == var_8 )
            {
                var_15 = 1;
                break;
            }
        }

        if ( !var_15 )
        {
            foreach ( var_8 in var_12 )
            {
                if ( var_14.classname == var_8 || issubstr( var_14.classname, var_8 ) )
                {
                    var_15 = 1;
                    break;
                }
            }
        }

        if ( var_15 )
            var_11 = common_scripts\utility::_id_0F93( var_11, var_14 );
    }

    if ( isdefined( var_11 ) && var_11.size > 0 )
    {
        foreach ( var_14 in var_11 )
        {

        }
    }

    for ( var_23 = 0; var_23 < var_4.size; var_23++ )
    {
        if ( isdefined( var_4[var_23]._id_81A1 ) )
            level thread _id_028C::_id_9DAC( var_4[var_23] );

        if ( isdefined( var_4[var_23]._id_819E ) )
            level thread _id_028C::_id_9DAB( var_4[var_23] );

        if ( isdefined( var_4[var_23]._id_82BE ) )
            var_4[var_23] thread _id_028C::_id_9D85();

        if ( isdefined( var_4[var_23]._id_818E ) )
            level thread _id_02FC::_id_3A17( var_4[var_23] );

        if ( isdefined( var_4[var_23]._id_81E6 ) )
            level thread _id_02FC::_id_9D8D( var_4[var_23] );

        if ( isdefined( var_4[var_23]._id_81E5 ) )
            level thread _id_032A::_id_5A22( var_4[var_23] );

        if ( isdefined( var_4[var_23]._id_8272 ) )
            var_4[var_23]._id_8186 = var_4[var_23]._id_8272;

        if ( isdefined( var_4[var_23]._id_8186 ) )
            level thread _id_02D2::_id_3938( var_4[var_23] );

        if ( isdefined( var_4[var_23]._id_811C ) || isdefined( var_4[var_23]._id_8114 ) || isdefined( var_4[var_23]._id_8116 ) || isdefined( var_4[var_23]._id_811A ) || isdefined( var_4[var_23]._id_8113 ) || isdefined( var_4[var_23]._id_8115 ) || isdefined( var_4[var_23]._id_8118 ) || isdefined( var_4[var_23]._id_8117 ) )
            var_4[var_23] thread _id_0359::_id_9D9B();
    }
}

_id_9D84( var_0 )
{
    var_1 = _func_1C9( var_0.target );

    if ( !isdefined( var_1 ) || var_1.size == 0 )
        return;

    for (;;)
    {
        level waittill( "glass_break", var_2 );

        if ( var_2 istouching( var_0 ) )
        {
            var_3 = var_2.origin;
            waitframe();
            var_4 = var_2.origin;
            var_5 = undefined;

            if ( var_3 != var_4 )
                var_5 = var_4 - var_3;

            if ( isdefined( var_5 ) )
            {
                foreach ( var_7 in var_1 )
                    _func_1CC( var_7, var_5 );

                break;
            }
            else
            {
                foreach ( var_7 in var_1 )
                    _func_1CC( var_7 );

                break;
            }
        }
    }

    var_0 delete();
}

_id_9D74( var_0 )
{
    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        if ( !isdefined( var_1 ) )
            continue;

        if ( !var_1 common_scripts\utility::_id_3798( "in_fallingwater_volume" ) )
            var_1 common_scripts\utility::_id_3799( "in_fallingwater_volume" );

        if ( distancesquared( var_1.origin, level.player.origin ) < 6250000 )
        {
            if ( !var_1 common_scripts\utility::_id_3794( "in_fallingwater_volume" ) )
            {
                var_1 common_scripts\utility::_id_379A( "in_fallingwater_volume" );
                var_1 thread _id_A611( var_0 );
            }
        }
    }
}

_id_A611( var_0 )
{
    self endon( "death" );
    var_1 = var_0 _meth_8216( 1, 1, 0 );
    var_2 = var_0 _meth_8216( -1, -1, 0 );
    var_3 = ( var_1[0] - var_2[0] ) * ( var_1[1] - var_2[1] );
    var_4 = 3;

    if ( isdefined( var_0._id_817A ) )
        var_4 = var_0._id_817A;

    var_5 = 1;

    if ( isdefined( var_0._id_81A6 ) )
        var_5 = var_0._id_81A6;

    var_6 = int( var_5 * ( var_3 / 50 ) );
    var_7 = "null";

    if ( isdefined( var_0._id_81BB ) )
        var_7 = var_0._id_81BB;

    var_8 = "null";

    if ( isdefined( var_0._id_8280 ) )
        var_8 = var_0._id_8280;

    for (;;)
    {
        if ( self istouching( var_0 ) )
        {
            if ( _func_0C1( self ) )
            {
                waitframe();

                if ( var_7 != "null" )
                {
                    var_9 = common_scripts\utility::_id_44F5( var_7 );

                    for ( var_10 = 0; var_10 < var_6; var_10++ )
                    {
                        var_11 = var_0 _meth_8216( _func_0A3( 2 ) - 1, _func_0A3( 2 ) - 1, 1 );
                        var_12 = ( var_11[0], var_11[1], self.origin[2] );

                        if ( _func_211( var_12, self.origin ) < 900 )
                        {
                            var_13 = bullettrace( var_11, var_12, 1, undefined, 0, 1 );

                            if ( isdefined( var_13["entity"] ) && var_13["entity"] == self )
                            {
                                var_11 = var_13["position"];
                                var_14 = vectortoangles( var_13["normal"] + ( 90, 0, 0 ) );
                                var_15 = anglestoforward( var_14 );
                                var_16 = anglestoup( var_14 );
                                playfx( var_9, var_11, var_16, var_15 );
                            }
                        }
                    }
                }
            }

            if ( isplayer( self ) )
            {
                waitframe();

                if ( !isdefined( level._id_35A5 ) )
                {
                    if ( var_8 != "null" )
                        _id_8FA4( var_8, ( 500, 0, 0 ), ( 180, 0, 0 ) );
                }
            }

            continue;
        }

        common_scripts\utility::_id_3796( "in_fallingwater_volume" );

        if ( var_8 != "null" )
            _id_93C9( var_8 );

        return;
    }
}

_id_8FA4( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = ( 0, 0, 0 );

    if ( !isdefined( var_2 ) )
        var_2 = ( 0, 0, 0 );

    var_3 = common_scripts\utility::_id_44F5( var_0 );
    level._id_35A5 = common_scripts\utility::_id_8FFC();
    level._id_35A5 _meth_809A( level.player, "tag_origin", var_1, var_2, 1 );
    level._id_35A4 = _func_147( var_3, level._id_35A5, "tag_origin" );
}

_id_93C9( var_0 )
{
    if ( isdefined( level._id_35A5 ) )
    {
        if ( isdefined( level._id_35A4 ) )
            _func_148( common_scripts\utility::_id_44F5( var_0 ), level._id_35A5, "tag_origin" );

        level._id_35A5 delete();
    }
}

_id_9D9D( var_0 )
{
    var_1 = 0;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = undefined;

    if ( isdefined( var_0._id_82E4 ) && isdefined( var_0._id_82E3 ) )
    {
        var_1 = 1;
        var_3 = _func_18E( var_0.target, "targetname" );

        if ( !isdefined( var_3 ) )
            var_3 = common_scripts\utility::_id_46B5( var_0.target, "targetname" );

        var_4 = _func_18E( var_3.target, "targetname" );

        if ( !isdefined( var_4 ) )
            var_4 = common_scripts\utility::_id_46B5( var_3.target, "targetname" );

        var_3 = var_3.origin;
        var_4 = var_4.origin;
        var_2 = distance( var_3, var_4 );
        var_0 _id_5284();
    }

    var_5 = -1;

    for (;;)
    {
        var_0 waittill( "trigger", var_6 );

        if ( isplayer( var_6 ) )
        {
            if ( var_1 )
            {
                var_7 = 0;

                while ( var_6 istouching( var_0 ) )
                {
                    var_7 = _id_0321::_id_42CF( var_3, var_4, var_6.origin, var_2 );
                    var_7 = clamp( var_7, 0, 1 );

                    if ( var_7 != var_5 )
                    {
                        var_5 = var_7;
                        var_6 _id_A568( var_0, var_7 );
                    }

                    waitframe();
                }

                if ( var_7 < 0.5 )
                    var_6 _id_0321::_id_A566( var_0._id_82E4, var_0.script_delay );
                else
                    var_6 _id_0321::_id_A566( var_0._id_82E3, var_0.script_delay );
            }
            else
                var_6 _id_0321::_id_A566( var_0._id_82E2, var_0.script_delay );
        }
    }
}

_id_5284()
{
    if ( !isdefined( self.script_delay ) )
        self.script_delay = 2;

    var_0 = _id_0321::_id_43CB( self._id_82E4 );
    var_1 = _id_0321::_id_43CB( self._id_82E3 );

    if ( !isdefined( var_0 ) || !isdefined( var_1 ) )
        return;

    var_2 = spawnstruct();
    self._id_A56F = var_2;
}

_id_A568( var_0, var_1 )
{
    _id_0321::_id_525C();

    if ( var_1 < 0.5 )
        self._id_A569._id_A563 = var_0._id_82E4;
    else
        self._id_A569._id_A563 = var_0._id_82E3;

    self._id_A569.time = 0;

    if ( var_0._id_82E4 == var_0._id_82E3 )
        return;

    self _meth_80B7( var_0._id_82E4, var_0._id_82E3, var_1 );
    var_2 = _id_0321::_id_43CB( var_0._id_82E4 );
    var_3 = _id_0321::_id_43CB( var_0._id_82E3 );
    var_4 = var_0._id_A56F;
    var_5 = spawnstruct();
    common_scripts\utility::_id_84A0( var_5, 0.05 );
}

_id_9D9C( var_0 )
{
    for (;;)
    {
        var_0 waittill( "trigger", var_1 );
        var_1 _id_0298::_id_94E7( var_0._id_82E2, var_0.script_delay );
        waitframe();
    }
}

_id_9D73( var_0 )
{
    var_1 = var_0 common_scripts\utility::_id_4395();

    for (;;)
    {
        var_0 waittill( "trigger", var_2 );
        var_0 common_scripts\utility::script_delay();

        if ( isdefined( var_2 ) )
            var_2 thread _id_5FC0( var_0, var_1 );
    }
}

_id_5FC0( var_0, var_1 )
{
    self notify( "manage_ent_flag_triggers_" + var_1 );
    self endon( "manage_ent_flag_triggers_" + var_1 );
    self endon( "death" );

    if ( !common_scripts\utility::_id_3798( var_1 ) )
        common_scripts\utility::_id_3799( var_1 );

    common_scripts\utility::_id_379A( var_1 );

    if ( !isdefined( self._id_7595 ) )
        self._id_7595 = [];

    if ( !isdefined( self._id_7595[var_1] ) )
        self._id_7595[var_1] = [];

    if ( !common_scripts\utility::_id_0F79( self._id_7595[var_1], var_0 ) )
        self._id_7595[var_1][self._id_7595[var_1].size] = var_0;

    for (;;)
    {
        var_2 = [];

        foreach ( var_4 in self._id_7595[var_1] )
        {
            if ( self istouching( var_4 ) )
                var_2[var_2.size] = var_4;
        }

        self._id_7595[var_1] = var_2;

        if ( self._id_7595[var_1].size == 0 )
        {
            common_scripts\utility::_id_3796( var_1 );
            return;
        }

        wait 0.25;
    }
}

_id_9D78( var_0 )
{
    var_0 endon( "death" );
    var_1 = var_0 common_scripts\utility::_id_4395();

    if ( !common_scripts\utility::_id_3C83( var_1 ) )
        common_scripts\utility::flag_init( var_1 );

    var_0 waittill( "trigger" );

    while ( var_0 _id_686B() < var_0._id_8141 )
        wait 1.0;

    wait 0.5;

    while ( var_0 _id_686B() > var_0._id_8142 )
        wait 1.0;

    common_scripts\utility::flag_set( var_1, var_0 );
}

_id_686B()
{
    var_0 = [];

    if ( isdefined( self._id_80FC ) )
        var_0 = _id_0321::_id_406B( self._id_80FC );
    else
        var_0 = _func_0CB( "bad_guys" );

    var_1 = 0;

    for ( var_2 = 0; var_2 < var_0.size; var_2++ )
    {
        if ( !isalive( var_0[var_2] ) )
            continue;

        if ( var_0[var_2] istouching( self ) )
            var_1++;
    }

    return var_1;
}

_id_9D68( var_0 )
{
    var_0 endon( "death" );

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );
        var_1 thread _id_A881( var_0 );
    }
}

_id_A881( var_0 )
{
    if ( !isdefined( level._id_291D ) )
        level._id_291D = [];

    if ( common_scripts\utility::_id_0F79( level._id_291D, var_0 ) )
        return;

    level._id_1B5B++;
    level._id_291D = common_scripts\utility::_id_0F6F( level._id_291D, var_0 );

    if ( level._id_1B5B == 1 )
    {
        var_1 = undefined;

        if ( isdefined( level._id_1B63 ) )
            var_1 = level._id_1B63;

        level._id_1B65 = 5;

        if ( isdefined( var_0.script_delay ) )
            level._id_1B65 = int( var_0.script_delay );

        level._id_1B66 = gettime() + level._id_1B65 * 1000;
        _id_029B::_id_1B60( var_1, level._id_1B65 * 1000 );
    }

    while ( isdefined( var_0 ) && level.player istouching( var_0 ) )
        waitframe();

    level._id_1B5B--;
    level._id_291D = common_scripts\utility::_id_0F98( var_0, level._id_291D );

    if ( level._id_1B5B == 0 )
    {
        _id_029B::_id_1B5C();
        _id_029B::_id_1B5D();
    }
}

_id_1B5A()
{
    for (;;)
    {
        if ( level._id_1B5B > 0 )
        {
            if ( level._id_1B65 != 0 && gettime() > level._id_1B66 )
            {
                if ( !isdefined( level._id_1B59 ) )
                {
                    _id_029B::_id_1B58();
                    level._id_1B59 = 1;
                }
            }
        }

        waitframe();
    }
}

_id_9D69( var_0 )
{
    var_0 endon( "death" );
    level endon( "missionfailed" );
    level.player endon( "death" );
    var_0 waittill( "trigger", var_1 );
    _id_029B::_id_1B5D();
    _id_029B::_id_1B5C();
    _id_02E3::_id_8455( &"BOUNDARY_WARNING_MISSION_FAIL" );
    level thread _id_0321::_id_6257();
}

_id_9DAE( var_0 )
{
    var_0 endon( "death" );

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );
        var_1 thread _id_8C9F( var_0 );
    }
}

_id_8C9F( var_0 )
{
    if ( isdefined( self._id_A2C8 ) )
        return;

    if ( _id_0321::_id_57D3() )
        return;

    if ( isdefined( self._id_739A ) )
        return;

    self endon( "death" );

    if ( _func_344( "SCN_cliffhanger_player_hillslide" ) )
        self playsound( "SCN_cliffhanger_player_hillslide" );

    var_1 = undefined;

    if ( isdefined( var_0.script_accel ) )
        var_1 = var_0.script_accel;

    self endon( "cancel_sliding" );
    _id_0321::_id_171A( undefined, var_1 );

    for (;;)
    {
        if ( !self istouching( var_0 ) )
            break;

        waitframe();
    }

    if ( isdefined( level._id_36A5 ) )
        wait( level._id_36A5 );

    _id_0321::_id_36EA();
}

_id_9DB3( var_0 )
{
    var_0 endon( "death" );
    var_1 = [];
    var_1["prone"] = 0;
    var_1["crouch"] = 0;
    var_1["stand"] = 0;

    if ( issubstr( _func_117( var_0._id_8298 ), "prone" ) )
        var_1["prone"] = 1;

    if ( issubstr( _func_117( var_0._id_8298 ), "crouch" ) )
        var_1["crouch"] = 1;

    if ( issubstr( _func_117( var_0._id_8298 ), "stand" ) )
        var_1["stand"] = 1;

    for (;;)
    {
        var_0 waittill( "trigger", var_2 );

        if ( _func_0C1( var_2 ) || isplayer( var_2 ) )
        {
            if ( !isdefined( var_2._id_3E12 ) || !common_scripts\utility::_id_0F78( var_1, var_2._id_3E12 ) )
            {
                var_2._id_3E12 = var_1;
                var_2 thread _id_9D7D( var_0 );
            }
        }
    }
}

#using_animtree("generic_human");

_id_9D7D( var_0 )
{
    self endon( "death" );
    self notify( "trigger_change_stance" );
    self endon( "trigger_change_stance" );

    if ( _func_0C1( self ) )
    {
        var_1 = [];

        if ( self._id_3E12["prone"] )
        {
            self _meth_813D( %combatrun, 0.6 );
            var_1 = common_scripts\utility::_id_0F6F( var_1, "prone" );
        }

        if ( self._id_3E12["crouch"] )
            var_1 = common_scripts\utility::_id_0F6F( var_1, "crouch" );

        if ( self._id_3E12["stand"] )
            var_1 = common_scripts\utility::_id_0F6F( var_1, "stand" );

        if ( var_1.size == 1 )
            self _meth_81C6( var_1[0] );

        if ( var_1.size == 2 )
            self _meth_81C6( var_1[0], var_1[1] );

        if ( var_1.size == 3 )
            self _meth_81C6( var_1[0], var_1[1], var_1[2] );
    }
    else if ( isplayer( self ) )
    {
        if ( self._id_3E12["prone"] )
            self _meth_8114( 1 );
        else
            self _meth_8114( 0 );

        if ( self._id_3E12["crouch"] )
            self _meth_8113( 1 );
        else
            self _meth_8113( 0 );

        if ( self._id_3E12["stand"] )
            self _meth_8112( 1 );
        else
            self _meth_8112( 0 );
    }

    while ( isdefined( var_0 ) && self istouching( var_0 ) )
        waitframe();

    if ( _func_0C1( self ) )
        self _meth_81C6( "prone", "crouch", "stand" );
    else if ( isplayer( self ) )
    {
        self _meth_8114( 1 );
        self _meth_8113( 1 );
        self _meth_8112( 1 );
    }

    self._id_3E12 = undefined;
}

_id_9D89( var_0 )
{
    level thread _id_9DB7( var_0, _id_0321::_id_84E2, _id_0321::_id_41D7, 1 );
}

_id_9D8A( var_0 )
{
    level thread _id_9DB7( var_0, _id_0321::_id_84E3, _id_0321::_id_41D8, 0 );
}

_id_9DA6( var_0 )
{
    level thread _id_9DB7( var_0, _id_0321::_id_8548, _id_0321::_id_427D, 1 );
}

_id_9DAF( var_0 )
{
    level thread _id_9DB7( var_0, ::_id_8589, ::_id_433A, 1 );
}

_id_9D6A( var_0 )
{
    level thread _id_9DB7( var_0, ::_id_8449, ::_id_4123, 1 );
}

_id_8449( var_0 )
{
    if ( var_0 )
    {
        _id_0321::_id_3612();
        self._id_A7F6 = 1;
    }
    else
    {
        _id_0321::_id_2F2B();
        self._id_A7F6 = 0;
    }
}

_id_4123()
{
    var_0 = _id_0290::_id_0AA6();
    return var_0 == "walk";
}

_id_9DB0( var_0 )
{
    level thread _id_9DB7( var_0, ::_id_858A, ::_id_433B, 1 );
}

_id_858A( var_0 )
{
    if ( var_0 )
        _id_0321::_id_3641();
    else
        _id_0321::_id_2F5A();
}

_id_433B()
{
    var_0 = _id_0290::_id_0AA5();
    return var_0 == "sneak" || var_0 == "smg_sneak";
}

_id_9D7E( var_0 )
{
    level thread _id_9DB7( var_0, ::_id_84A9, ::_id_41A1, 1 );
}

_id_84A9( var_0 )
{
    if ( var_0 )
        _id_0321::_id_3624();
    else
        _id_0321::_id_2F3B();
}

_id_41A1()
{
    var_0 = _id_0290::_id_0AA5();
    return var_0 == "frantic" || var_0 == "smg_frantic";
}

_id_8589( var_0 )
{
    if ( var_0 )
        _id_0321::_id_3640();
    else
        _id_0321::_id_2F59();
}

_id_433A()
{
    if ( _id_0290::_id_0AAE() && self.type != "dog" )
        return _id_0290::_id_0AAF();

    return 0;
}

_id_9DB7( var_0, var_1, var_2, var_3 )
{
    var_0 endon( "death" );

    for (;;)
    {
        var_0 waittill( "trigger", var_4 );

        if ( !isalive( var_4 ) )
            continue;

        if ( isdefined( var_3 ) && var_3 == 1 && !_func_0C1( var_4 ) )
            return;

        if ( var_4 [[ var_2 ]]() )
            continue;

        var_4 thread _id_9ABE( var_0, var_1 );
    }
}

_id_9ABE( var_0, var_1 )
{
    self endon( "death" );
    [[ var_1 ]]( 1 );

    while ( isdefined( var_0 ) && self istouching( var_0 ) )
        wait 0.5;

    [[ var_1 ]]( 0 );
}

_id_9D6B( var_0 )
{
    var_0 waittill( "trigger" );
    var_1 = var_0 _id_4312();
    common_scripts\utility::_id_0FB2( var_1, ::_id_2D14 );
    var_0 delete();
}

_id_4312()
{
    var_0 = [];

    if ( !isdefined( self.script_exploder ) )
        return var_0;

    var_1 = strtok( self.script_exploder, " " );

    for ( var_2 = 0; var_2 < var_1.size; var_2++ )
    {
        var_3 = _func_18E( var_1[var_2], "script_linkname" );

        if ( isdefined( var_3 ) )
            var_0[var_0.size] = var_3;
    }

    return var_0;
}

_id_2D14()
{
    var_0 = _id_4312();
    common_scripts\utility::_id_0FB2( var_0, ::_id_2D14 );
    self delete();
}

_id_9D6D( var_0 )
{
    var_0 endon( "death" );

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        if ( isdefined( var_1 ) )
            var_1 delete();
    }
}

_id_9D90( var_0 )
{
    var_0 endon( "death" );
    var_1 = var_0 _id_028C::_id_4397();

    if ( !isdefined( var_0._id_82B9 ) )
        var_0._id_82B9 = 2;

    if ( !isdefined( var_0.script_delay ) && !isdefined( var_0._id_8154 ) && !isdefined( var_0._id_8153 ) )
        var_0.script_delay = 3;

    for (;;)
    {
        var_0 waittill( "trigger", var_2 );
        var_3 = var_0.origin;

        if ( _func_0C1( var_2 ) || isplayer( var_2 ) )
            var_3 = var_2.origin + ( 0, 0, 30 );

        var_4 = common_scripts\utility::random( var_1 );

        if ( isdefined( var_4.target ) )
        {
            var_5 = var_4 _id_028C::_id_4397( 0 );

            if ( isdefined( var_5 ) && var_5.size > 0 )
                var_3 = common_scripts\utility::random( var_5 ).origin;
        }

        _func_070( var_0._id_0165, var_4.origin, var_3, var_0._id_82B9, 1 );
        var_0 common_scripts\utility::script_delay();
    }
}

_id_9D8F( var_0 )
{
    var_0 endon( "death" );
    var_1 = var_0 _id_028C::_id_4397();

    if ( !isdefined( var_0._id_8130 ) && !isdefined( var_0._id_8132 ) && !isdefined( var_0._id_8131 ) )
        var_0._id_8130 = 0.5;

    if ( !isdefined( var_0.script_delay ) && !isdefined( var_0._id_8154 ) && !isdefined( var_0._id_8153 ) )
        var_0.script_delay = 3;

    for (;;)
    {
        var_0 waittill( "trigger", var_2 );
        var_3 = var_0.origin;

        if ( _func_0C1( var_2 ) || isplayer( var_2 ) )
            var_3 = var_2.origin + ( _func_0A5( -60, 60 ), _func_0A5( -60, 60 ), _func_0A5( 20, 60 ) );

        var_4 = gettime() + 1;

        if ( isdefined( var_0._id_8130 ) )
            var_4 = var_4 + var_0._id_8130 * 1000;
        else if ( isdefined( var_0._id_8132 ) && isdefined( var_0._id_8131 ) )
            var_4 = var_4 + _func_0A5( var_0._id_8132, var_0._id_8131 ) * 1000;

        while ( gettime() < var_4 )
        {
            var_5 = common_scripts\utility::random( var_1 );

            if ( isdefined( var_5.target ) )
            {
                var_6 = var_5 _id_028C::_id_4397( 0 );

                if ( isdefined( var_6 ) && var_6.size > 0 )
                    var_3 = common_scripts\utility::random( var_6 ).origin;
            }

            _func_1B5( var_0._id_0165, var_5.origin, var_3 );
            wait 0.2;
        }

        var_0 common_scripts\utility::script_delay();
    }
}
