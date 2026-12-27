// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_56EC()
{
    var_0 = self._id_9F77;

    if ( isdefined( var_0._id_09B9 ) )
        return self _meth_8526( var_0._id_09B9 );

    return 0;
}

_id_44DA()
{
    var_0 = self._id_9F77;

    if ( isdefined( var_0._id_09B9 ) )
        return _func_065( var_0._id_09B9 );

    return 0;
}

_id_5813()
{
    var_0 = self._id_9F77;

    if ( isdefined( var_0._id_3BAD ) )
        return self _meth_8526( var_0._id_3BAD );

    return 0;
}

_id_46F3()
{
    var_0 = self._id_9F77;

    if ( isdefined( var_0._id_3BAD ) )
        return _func_065( var_0._id_3BAD );

    return 0;
}

_id_318E()
{
    var_0 = self._id_9F77;

    if ( isdefined( var_0._id_09BA ) )
        self _meth_8146( var_0._id_09BA, 0, 0.05 );

    if ( isdefined( var_0._id_7C1E ) )
        self _meth_8146( var_0._id_7C1E, 0, 0.05 );

    if ( isdefined( var_0._id_09B9 ) )
        self _meth_8146( var_0._id_09B9, 1, 0.05 );
}

_id_31FD()
{
    var_0 = self._id_9F77;

    if ( isdefined( var_0._id_09BA ) )
        self _meth_8146( var_0._id_09BA, 1, 0.05 );

    if ( isdefined( var_0._id_09B9 ) )
        self _meth_8146( var_0._id_09B9, 0, 0.05 );

    if ( isdefined( var_0._id_7C1E ) )
        self _meth_8146( var_0._id_7C1E, 0, 0.05 );
}

#using_animtree("turret");

_id_32B9()
{
    var_0 = self._id_9F77;
    self _meth_813D( %turret_idle, 0.05 );
    self _meth_813D( %turret_reload, 0.05 );

    if ( isdefined( var_0._id_3BAD ) )
        self _meth_8146( var_0._id_3BAD, 1, 0.05 );
}

_id_32BA()
{
    var_0 = self._id_9F77;
    self _meth_813D( %turret_fire, 0.05 );
    self _meth_813D( %turret_reload, 0.05 );

    if ( isdefined( var_0._id_5042 ) )
        self _meth_8146( var_0._id_5042, 1, 0.05 );
}

_id_23D8()
{
    var_0 = self._id_9F77;
    self _meth_813D( %turret_fire, 0.05 );
    self _meth_813D( %turret_reload, 0.05 );
    self _meth_813D( %turret_idle, 0.05 );
}

_id_32A0( var_0 )
{
    var_1 = self._id_9F77;

    if ( isdefined( var_1._id_09BA ) )
        self _meth_8146( var_1._id_09BA, 0, 0.05 );

    if ( isdefined( var_1._id_09B9 ) )
        self _meth_8146( var_1._id_09B9, 0, 0.05 );

    if ( isdefined( var_1._id_7C1E ) )
    {
        if ( 0 )
        {
            var_0 thread _id_32BB();
            self _meth_8146( var_1._id_7C1E, 1, 0.05 );
            var_2 = _func_065( var_1._id_7C1E );
            wait( var_2 );
        }
        else
        {
            var_3 = undefined;

            if ( isdefined( var_0._id_9F77 ) )
                var_3 = var_0._id_9F77._id_7C1E;

            _id_3134( var_0, var_1._id_7C1E, 1, var_3 );
        }
    }
    else
        _id_3134( var_0, undefined, 1 );
}

_id_3134( var_0, var_1, var_2, var_3 )
{
    if ( var_0 _meth_80DE() > 0 )
        var_0 _meth_80DD();

    if ( isdefined( var_1 ) )
    {
        if ( isdefined( var_3 ) )
            var_0 _meth_8107( "special_anim", var_3, 1, 0.2, 1 );

        self _meth_8107( "special_anim", var_1, 1, 0.2, 1 );

        for (;;)
        {
            self waittill( "special_anim", var_4 );

            if ( var_4 == "end" )
                break;
        }

        self _meth_813D( var_1, 0.2 );
    }
    else
        wait 1;

    if ( isdefined( var_2 ) && var_2 )
        var_0 _id_9EDF();

    var_0 _meth_8175();
}

_id_9EE0( var_0 )
{
    self endon( "death" );

    if ( self _meth_806D() == "sentry" )
        return;

    if ( !isdefined( var_0 ) )
    {
        var_1 = self _meth_8181( "tag_flash" );
        var_0 = ( 0, var_1[1], var_1[2] );
    }

    self._id_6A61 = self _meth_806D();
    self _meth_806C( "manual" );
    var_2 = anglestoforward( var_0 );
    var_3 = var_2 * 96;
    var_4 = self gettagorigin( "tag_aim" ) + var_3;
    self._id_98E3 = spawn( "script_origin", var_4 );
    self._id_98E3._id_00CE = 1;

    if ( isdefined( self._id_6DB3 ) )
        self._id_98E3 _meth_8055( self._id_6DB3 );

    self _meth_80FE();
    self _meth_80FD( self._id_98E3 );
    thread _id_14F2();
    common_scripts\utility::waittill_notify_or_timeout( "turret_on_target", 2 );
}

_id_14F2()
{
    self endon( "death" );
    self endon( "turret_on_target" );
    self._id_98E3 endon( "death" );

    for (;;)
    {
        var_0 = anglestoforward( self _meth_8181( "tag_aim" ) );
        var_1 = anglestoforward( self._id_98E3.angles );

        if ( vectordot( var_0, var_1 ) > 0.98 )
        {
            self notify( "turret_on_target" );
            break;
        }

        waitframe();
    }
}

_id_9EDF()
{
    self _meth_80FE();

    if ( isdefined( self._id_98E3 ) )
    {
        self._id_98E3 _meth_8057();
        self._id_98E3 delete();
    }

    if ( isdefined( self._id_6A61 ) )
    {
        self _meth_806C( self._id_6A61 );
        self._id_6A61 = undefined;
    }
}

_id_32BB()
{
    var_0 = self._id_9F77;

    if ( isdefined( var_0._id_5042 ) )
        self _meth_8146( var_0._id_5042, 0, 0.05 );

    if ( isdefined( var_0._id_3BAD ) )
        self _meth_8146( var_0._id_3BAD, 0, 0.05 );

    if ( isdefined( var_0._id_7C1E ) )
        self _meth_8146( var_0._id_7C1E, 1, 0.05 );
}

_id_3BDB( var_0 )
{
    var_1 = 0.05;
    var_0._id_1DC1 = 0;
    var_2 = undefined;
    var_3 = undefined;

    if ( !isdefined( var_0._id_1DBF ) )
        var_0 _id_031C::_id_9EF9( 0 );

    for (;;)
    {
        var_4 = var_0 _meth_8101( 1 );
        var_5 = var_0.origin;

        if ( var_0 _meth_8445( "TAG_AIM" ) != -1 )
            var_5 = var_0 gettagorigin( "TAG_AIM" );

        var_6 = var_0 _meth_803F();
        var_7 = isdefined( var_4 ) && isdefined( var_5 );

        if ( ( !isdefined( var_0._id_8C7D ) || isdefined( var_0._id_8C7D ) && !var_0._id_8C7D ) && var_7 )
        {
            if ( distancesquared( var_5, var_4.origin + ( 0, 0, 32 ) ) < 22500 )
                var_8 = 35;
            else
                var_8 = 10;

            var_7 = common_scripts\utility::within_fov( var_5, var_6, var_4.origin + ( 0, 0, 32 ), _func_0A7( var_8 ) );
        }

        var_9 = var_0 _meth_80D7();
        var_10 = 0;

        if ( var_9 && var_0._id_1DBF )
        {
            if ( !isdefined( var_2 ) )
            {
                if ( isdefined( var_0._id_8132 ) && isdefined( var_0._id_8131 ) )
                    var_2 = _func_0A5( var_0._id_8132, var_0._id_8131 );
                else
                {
                    var_2 = var_0._id_1DC0[randomint( var_0._id_1DC0.size )];

                    if ( isdefined( var_0._id_1DB7 ) )
                        var_2 = var_2 * var_0._id_1DB7;
                }
            }

            if ( !isdefined( var_3 ) )
            {
                if ( isdefined( var_0._id_8154 ) && isdefined( var_0._id_8153 ) )
                    var_3 = _func_0A5( var_0._id_8154, var_0._id_8153 );
                else
                {
                    var_3 = var_0._id_1DC2[randomint( var_0._id_1DC2.size )];

                    if ( isdefined( var_0._id_1DBD ) )
                        var_3 = var_3 * var_0._id_1DBD;
                }
            }

            var_0._id_1DC1 = var_0._id_1DC1 + var_1;

            if ( var_0._id_1DC1 > var_2 )
            {
                var_7 = 0;
                var_10 = 1;
            }
        }

        if ( var_7 && !var_9 )
        {
            if ( var_0 _meth_806D() != "manual" )
            {
                var_0 _meth_80D5();
                var_0 notify( "turretAiStartFiring", var_0._id_1DBF, var_2 );
            }
        }
        else if ( !var_7 && var_9 )
        {
            var_0 _meth_80D6();

            if ( var_10 )
            {
                wait( var_3 );
                var_0._id_1DC1 = 0;
                var_2 = undefined;
                var_3 = undefined;
            }
        }

        wait( var_1 );
    }
}

_id_9BCB( var_0 )
{
    var_0._id_8B3B = 0;
    var_1 = 1000;

    for (;;)
    {
        var_0 waittill( "turret_fire" );
        var_0._id_8B3B++;

        if ( var_0._id_8B3B > var_1 )
            var_0._id_8B3B = 0;
    }
}

_id_0EB1( var_0 )
{
    var_1 = 0;
    var_2 = 0;
    var_3 = var_0._id_8B3B;
    var_4 = 0;
    _id_31FD();

    for (;;)
    {
        var_5 = _id_56EC();
        var_6 = var_1;
        var_7 = var_2;

        if ( isdefined( var_0._id_0D9C ) && var_0._id_0D9C >= 0 )
            var_2 = var_0._id_0D9C == 0;

        if ( var_5 )
            var_1 = var_0 _meth_80D7();
        else
        {
            var_8 = var_3;
            var_3 = var_0._id_8B3B;

            if ( var_3 != var_8 )
                var_4 = gettime();

            var_9 = max( _id_44DA() * 1000, _id_46F3() * 1000 );
            var_1 = var_4 > 0 && gettime() - var_4 <= var_9;
        }

        if ( var_1 != var_6 )
        {
            if ( var_1 )
            {
                _id_318E();
                var_0 _id_32B9();
            }
            else
            {
                _id_31FD();
                var_0 _id_32BA();
            }
        }

        if ( var_7 != var_2 )
        {
            if ( var_2 )
            {
                var_0 _meth_8158();
                _id_32A0( var_0 );
                var_0 _id_031A::_id_30E0();
                var_0 _meth_8175();
            }
            else
            {

            }
        }

        waitframe();
    }
}

_id_9417()
{
    var_0 = self;
    var_0 notify( "stopTurretAiScript" );
}

_id_1382( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    var_1 = self;
    var_1 endon( "death" );
    var_1 notify( "stopTurretAiScript" );
    var_1 endon( "stopTurretAiScript" );
    var_2 = _id_031C::_id_43A0( var_1.classname );

    if ( var_0 && !isdefined( var_2 ) )
        return;

    var_1 childthread _id_9F87( var_2 );
    childthread _id_3BDB( var_1 );
}

main()
{
    var_0 = self _meth_8193();
    self._id_9EDD = var_0;

    if ( var_0.model == "weapon_vrap_turret_manned" )
    {
        var_1 = var_0 _meth_83F2();
        var_1 notify( "animscriptshummer_turretdshk_stand::main()", self );
        return;
    }

    self endon( "killanimscript" );
    self endon( "death" );
    var_0 endon( "death" );
    var_0 notify( "stopTurretAiScript" );
    var_0 endon( "stopTurretAiScript" );
    self _meth_86A1( 0 );
    self._id_2D97 = "stand";
    self._id_0794._id_64B0 = "stop";
    var_2 = _id_031C::_id_43A0( var_0.classname, var_0 );
    _id_08EC( var_2 );
    var_0 childthread _id_9F87( var_2 );
    childthread _id_3BDB( var_0 );
    childthread _id_9BCB( var_0 );
    childthread _id_0EB1( var_0 );
    thread _id_8CF2( var_0 );

    if ( var_0 _meth_8445( "TAG_IK_LOC_LE_SP" ) != -1 )
        self _meth_8572( var_0, "TAG_IK_LOC_LE_SP" );

    if ( var_0 _meth_8445( "TAG_IK_LOC_RI_SP" ) != -1 )
        self _meth_8574( var_0, "TAG_IK_LOC_RI_SP" );

    thread _id_9410( var_0 );
}

_id_8CF2( var_0 )
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;

    while ( isdefined( self ) && isdefined( self _meth_8193() ) && isalive( self ) && isdefined( var_0 ) )
    {
        if ( isdefined( self.smoke_custom_behavior ) && self.smoke_custom_behavior )
        {
            wait 0.1;
            continue;
        }

        var_4 = gettime();
        var_5 = animscripts\shg_asm\blackboard::_id_1772( "is_shooting_through_smoke" );
        animscripts\shg_asm\soldier\common\shared::_id_8F04();
        var_6 = animscripts\shg_asm\blackboard::_id_1772( "is_shooting_through_smoke" );
        var_7 = animscripts\shg_asm\blackboard::_id_1772( "smoke_ent_shooting_through" );

        if ( !var_5 && var_6 )
        {
            if ( isdefined( var_7 ) && isdefined( var_7._id_378F ) && isdefined( self._id_0088 ) )
            {
                if ( isdefined( self._id_0088._id_010D ) )
                    var_8 = self._id_0088._id_010D;
                else
                    var_8 = self._id_0088;

                var_9 = animscripts\shg_asm\soldier\common\shared::_id_4363( self._id_0088, var_8 );
                var_10 = anglestoright( var_8.angles );
                var_11 = anglestoforward( var_8.angles );
                var_12 = animscripts\shg_asm\blackboard::_id_1772( "last_enemy_pos_before_smoke" ) + ( var_10 * var_9[0] + var_11 * var_9[1] + ( 0, 0, var_9[2] ) );
                var_13 = var_12 - var_7._id_378F.origin;
                var_1 = var_0 _meth_8602();
                var_3 = var_0 _meth_80FC();
                var_2 = var_0._id_1DBF;
                var_0 _id_031C::_id_9F07();
                var_0 _id_031C::_id_9F09( 1, 0.4, 2.5 );
                var_0 _meth_8105( var_1 * 5.0 );
                var_0 _meth_80FD( var_7._id_378F, var_13, 1 );
            }
        }

        if ( !var_6 && var_5 )
        {
            var_0 _id_031C::_id_9F09( 0 );

            if ( isdefined( var_1 ) )
                var_0 _meth_8105( var_1 );

            if ( isdefined( var_3 ) )
                var_0 _meth_80FD( var_3 );
            else
                var_0 _meth_80FE();

            if ( isdefined( var_2 ) )
            {
                if ( var_2 )
                    var_0 _id_031C::_id_9F07();
                else
                    var_0 _id_031C::_id_9F03();
            }
        }

        wait 0.1;
    }

    if ( isdefined( var_0 ) )
    {
        var_0 _id_031C::_id_9F09( 0 );

        if ( isdefined( var_1 ) )
            var_0 _meth_8105( var_1 );

        if ( isdefined( var_3 ) )
            var_0 _meth_80FD( var_3 );
        else
            var_0 _meth_80FE();

        if ( isdefined( var_2 ) )
        {
            if ( var_2 )
                var_0 _id_031C::_id_9F07();
            else
                var_0 _id_031C::_id_9F03();
        }
    }
}

_id_9410( var_0 )
{
    var_1 = self;
    var_1 endon( "death" );
    var_0 endon( "death" );
    var_1 common_scripts\utility::_id_A70A( "jumping_out" );
    var_1 _id_0085();
}

_id_0085()
{
    if ( isdefined( self ) )
    {
        if ( self _meth_81E0() )
            self _meth_805A();

        var_0 = self._id_9EDD;

        if ( isdefined( var_0 ) )
        {
            var_0._id_9F77 = undefined;
            var_0._id_9F9F = undefined;
            var_0 _id_23D8();
        }

        self _meth_8573();
        self _meth_8575();

        if ( isdefined( self _meth_8193() ) )
            self _meth_818A();

        if ( isdefined( var_0 ) && !animscripts\shg_asm\soldier\move::_id_55A4() && !isdefined( self.grenade ) && !isdefined( self._id_0088 ) && ( self._id_015D == "move" || self._id_015D == "combat" ) )
            _id_32CA( undefined, var_0 );

        if ( isdefined( var_0 ) && self._id_015D == "pain" )
        {

        }

        if ( self._id_015D != "pain" && self._id_015D != "death" )
            _id_9EDE();

        if ( isdefined( var_0 ) && self._id_015D == "death" )
        {
            if ( isdefined( var_0._id_34A4 ) )
            {
                var_0 _meth_85A9( var_0._id_34A4 );
                var_0._id_34A4 = undefined;
            }
        }

        self _meth_86A1( 1 );
    }
}

_id_9EDE()
{
    if ( self._id_0794._id_A9E5["right"] == "none" )
        _id_0321::_id_48D8();

    if ( isdefined( self._id_9EDD ) )
    {
        if ( isdefined( self._id_9EDD._id_34A4 ) )
        {
            self._id_9EDD _meth_85A9( self._id_9EDD._id_34A4 );
            self._id_9EDD._id_34A4 = undefined;
        }
    }

    self._id_00E0 = 0;
    self._id_9EDD = undefined;
    self._id_9F77 = undefined;
}

#using_animtree("generic_human");

_id_08EC( var_0 )
{
    if ( self._id_0794._id_A9E5["right"] != "none" )
        animscripts\shared::_id_7008( self._id_01D0, "back" );

    var_1 = spawnstruct();
    self._id_9F77 = var_1;
    var_2 = _func_2CB( #animtree, var_0._id_6837 );

    if ( isdefined( var_2 ) )
        var_1._id_013B = _func_2C3( _func_2C3( var_2 ) );

    var_1._id_09BA = _func_2CB( #animtree, var_0._id_682B );
    var_1._id_09B9 = _func_2CB( #animtree, var_0._id_6829 );

    if ( isdefined( self._id_7EDC ) )
        self _meth_813D( self._id_7EDC, 0.2 );

    if ( isdefined( self._id_9F77._id_013B ) )
    {
        self _meth_8192( self._id_9F77._id_013B );
        self _meth_8140( self._id_9F77._id_013B, 1, 0.2, 1 );
    }

    if ( isdefined( self._id_9F77._id_09BA ) )
        self _meth_8141( self._id_9F77._id_09BA );

    if ( isdefined( self._id_9F77._id_09B9 ) )
        self _meth_8141( self._id_9F77._id_09B9 );

    if ( isdefined( var_0._id_6838 ) && var_0._id_6838 != "" )
        self._id_9F77._id_7C1E = _func_2CB( #animtree, var_0._id_6838 );

    if ( isdefined( var_0._id_915E ) )
        self._id_0794._id_7587 = var_0._id_915E;

    if ( isdefined( var_0._id_6834 ) )
    {
        _id_0290::_id_0AB7( "turret_stand_pain", _func_2CB( #animtree, var_0._id_6834 ) );
        _id_0290::_id_0AB7( "turret_stand_pain_head", _func_2CB( #animtree, var_0._id_6834 ) );
        _id_0290::_id_0AB7( "turret_stand_pain_left_leg", _func_2CB( #animtree, var_0._id_6834 ) );
        _id_0290::_id_0AB7( "turret_stand_pain_right_leg", _func_2CB( #animtree, var_0._id_6834 ) );
    }
    else
    {
        _id_0290::_id_0A77( "turret_stand_pain" );
        _id_0290::_id_0A77( "turret_stand_pain_head" );
        _id_0290::_id_0A77( "turret_stand_pain_left_leg" );
        _id_0290::_id_0A77( "turret_stand_pain_right_leg" );
    }
}

_id_314A( var_0 )
{
    animscripts\shared::_id_7008( self._id_01D0, "back" );
    var_1 = undefined;
    var_2 = undefined;

    if ( self._id_013A == "turret/_turret_ai" || self._id_013A == "pain" )
        return;

    [var_1, var_2] = _id_43A9( "enter", var_0 );

    if ( !isdefined( var_1 ) )
    {
        var_1 = %s2_exposed_stow_to_turret_stand;

        if ( self._id_0794._id_7587 == "crouch" )
            var_1 = %s2_exposed_stow_to_turret_crouch;
    }

    self._id_00E0 = 1;
    self _meth_8139( "turret_notify", var_0 gettagorigin( "TAG_TURRET" ), var_0 _meth_8181( "TAG_TURRET" ), var_1 );
    thread _id_314B( var_0, var_2 );
    animscripts\shared::_id_3222( "turret_notify" );

    if ( isdefined( var_0 ) )
    {
        if ( isdefined( var_2 ) )
        {
            var_0 _meth_8605();
            var_0 _meth_813D( var_2, 0.0 );
        }
    }
    else
        _id_9EDE();

    self _meth_813D( var_1, 0.2 );
}

_id_314B( var_0, var_1 )
{
    var_0 endon( "death" );

    if ( isdefined( var_0 ) && isdefined( var_1 ) && !var_0 _meth_8525() )
        var_0 _id_0331::_id_10CC();

    if ( isdefined( var_1 ) )
    {
        var_0 _meth_813E( var_1, 1, 0.0, 1 );
        var_2 = 0.2;
        [var_4, var_5] = var_0 _id_031A::_id_40A7( var_1 );
        thread _id_031A::_id_7EE8( var_0, var_4, var_2 );
        wait( var_2 );
        var_0 _meth_8604();
        waitframe();
        [var_4, var_5] = var_0 _id_031A::_id_40A9( var_1 );

        if ( !isdefined( var_0._id_34A4 ) )
        {
            var_0._id_34A4 = var_0 _meth_85E7();
            var_0 _meth_85A9( var_4 );
        }

        var_0 thread _id_031A::_id_85BA( var_1 );
    }
    else
        var_0 _meth_85A9( 0, 0 );
}

_id_32CA( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = undefined;
    var_4 = undefined;

    if ( !isdefined( var_1 ) )
    {
        if ( isdefined( var_0 ) )
            var_1 = _func_306( var_0 );
        else
            var_1 = self _meth_8193();
    }

    [var_3, var_4] = _id_43A9( "exit", var_1 );

    if ( !isdefined( var_3 ) )
    {
        var_3 = %s2_turret_stand_to_exposed_stow;

        if ( self._id_0794._id_7587 == "crouch" )
            var_3 = %s2_turret_crouch_to_exposed_stow;
    }

    self _meth_813D( self._id_7EDC, 0.2 );
    self._id_00E0 = 1;
    self _meth_8139( "turret_notify", var_1 gettagorigin( "TAG_TURRET" ), var_1 _meth_8181( "TAG_TURRET" ), var_3 );
    _id_32CB( var_1, var_4 );
    self _meth_818D( "gravity", 1 );
    self _meth_818E( "face angle", self.angles[1] );
    animscripts\shared::_id_3222( "turret_notify" );

    if ( isdefined( self ) )
        self _meth_813D( var_3, 0.2 );

    if ( isdefined( var_1 ) && isdefined( var_4 ) )
    {
        var_1 _meth_8605();
        var_1 _meth_813D( var_4, 0.2 );
    }

    var_3 = %s2_smg_stow_to_exposed;

    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
        var_3 = %s2_lmg_stow_to_exposed;

    self _meth_8139( "turret_notify", self.origin, self.angles, var_3 );
    _id_0321::_id_48D8();
    animscripts\shared::_id_3222( "turret_notify" );
}

_id_32CB( var_0, var_1 )
{
    var_0 endon( "death" );

    if ( isdefined( var_1 ) )
    {
        var_0 _meth_8604();
        var_0 _meth_813E( var_1, 1, 0.2, 1 );
        var_0 thread _id_031A::_id_85BA( var_1 );
    }
    else
        var_0 _meth_85A9( var_0._id_3486 );
}

_id_314C( var_0 )
{
    self endon( "deleted" );
    self endon( "death" );
    var_1 = 0;
    _id_314A( var_0 );

    if ( isdefined( var_0._id_05F9 ) && var_0 _id_02AA::_id_55BC() )
    {
        self notify( "doEquipAnimAndUseTurret_endScript", 0 );
        _id_9EDE();
        return;
    }

    if ( isdefined( var_0 ) )
    {
        var_0 _meth_806C( "auto_ai" );
        var_1 = self _meth_8189( var_0 );

        if ( !common_scripts\utility::_id_562E( var_1 ) )
        {

        }
    }

    self notify( "doEquipAnimAndUseTurret_endScript", var_1 );
}

#using_animtree("turret");

_id_9F87( var_0 )
{
    self _meth_810F( #animtree );
    var_1 = spawnstruct();
    self._id_9F77 = var_1;

    if ( isdefined( var_0._id_9F2B ) && var_0._id_9F2B != "" )
    {
        self._id_9F77._id_5042 = _func_2CB( #animtree, var_0._id_9F2B );
        self _meth_8141( self._id_9F77._id_5042 );
    }

    if ( isdefined( var_0._id_9F13 ) && var_0._id_9F13 != "" )
    {
        self._id_9F77._id_3BAD = _func_2CB( #animtree, var_0._id_9F13 );
        self _meth_8141( self._id_9F77._id_3BAD );
    }

    if ( isdefined( var_0._id_9F4E ) && var_0._id_9F4E != "" )
        self._id_9F77._id_7C1E = _func_2CB( #animtree, var_0._id_9F4E );

    if ( isdefined( var_0._id_1DB5 ) && var_0._id_1DB5 )
        _id_031C::_id_9EF9( 1, var_0._id_1DB8, var_0._id_1DBA );
    else
        _id_031C::_id_9EF9( 0 );

    if ( isdefined( self._id_0BA3 ) )
        self _meth_8105( int( self._id_0BA3 ) );
}

_id_43A9( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = undefined;
    var_4 = undefined;
    var_4 = _id_031C::_id_43A0( var_1.classname, var_1 );

    switch ( var_0 )
    {
        case "enter":
            var_2 = _id_031A::_id_40A1( var_4._id_6827 );
            var_3 = _id_031A::_id_40A3( var_4._id_9F0B );
            break;
        case "idle":
            var_2 = _id_031A::_id_40A1( var_4._id_682B );
            var_3 = _id_031A::_id_40A3( var_4._id_9F2B );
            break;
        case "exit":
            var_2 = _id_031A::_id_40A1( var_4._id_6828 );
            var_3 = _id_031A::_id_40A3( var_4._id_9F10 );
            break;
        case "fire":
            var_2 = _id_031A::_id_40A1( var_4._id_6829 );
            var_3 = _id_031A::_id_40A3( var_4._id_9F13 );
            break;
        case "reload":
            var_2 = _id_031A::_id_40A1( var_4._id_6838 );
            var_3 = _id_031A::_id_40A3( var_4._id_9F4E );
    }

    return [ var_2, var_3 ];
}
