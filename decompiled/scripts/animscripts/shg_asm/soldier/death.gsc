// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

#using_animtree("generic_human");

main()
{
    self endon( "killanimscript" );

    if ( self._id_0794._id_6718 == 1 )
    {
        _id_0085();
        return;
    }

    self _meth_83FF();
    _id_0293::_id_7499( "pain" );

    if ( animscripts\shg_asm\blackboard::_id_1772( "is_in_dying_anim" ) )
    {
        childthread _id_30A5();
        animscripts\shg_asm\asm_interface::_id_107A( "end" );

        if ( !self _meth_81E0() )
            self _meth_8028();

        _id_0085();
        return;
    }

    _id_02A8::_id_7210();

    if ( !self._id_0076 )
        _id_672A();

    _id_0293::_id_7499( "death" );

    if ( self _meth_81E0() )
    {
        self _meth_81D3();
        animscripts\shg_asm\soldier\common\shared::_id_348F();
        _id_0085();
        return;
    }

    if ( self._id_3E25 || self._id_0066 == "MOD_CRUSH" )
    {
        _id_30DE();
        _id_0085();
        return;
    }

    if ( isdefined( self._id_2A9B ) )
    {
        var_0 = self._id_2A9B;
        var_1 = self _meth_83F2();

        if ( isdefined( var_1 ) )
            self _meth_818D( "animcustom_no_code_rot" );
        else
            self _meth_818D( "gravity" );

        self _meth_810A( "anim_notetrack", var_0, %body, 1, 0.1 );
        childthread _id_30A5();
        animscripts\shg_asm\asm_interface::_id_107A( "end" );
        _id_0085();
        return;
    }

    if ( _id_9E07() )
    {
        _id_0085();
        return;
    }

    animscripts\shg_asm\blackboard::_id_177A( 0, "check_state_cache", [] );

    if ( self._id_0066 == "MOD_RIFLE_BULLET" || self._id_0066 == "MOD_PISTOL_BULLET" || self._id_0066 == "MOD_HEAD_SHOT" )
        childthread animscripts\shg_asm\soldier\common\shared::_id_4CA5( self._id_0065, self._id_0063 );

    var_2 = animscripts\shg_asm\asm_interface::_id_104A();
    var_2 = animscripts\shg_asm\asm_interface::_id_1077( var_2, [ "_lean", "_aim" ] );

    if ( animscripts\shg_asm\soldier\common\shared::_id_559F() || animscripts\shg_asm\soldier\common\shared::_id_557F() )
        var_2 = "exposed";

    var_3 = undefined;
    var_4 = 0;
    var_5 = 0;
    var_6 = animscripts\shg_asm\soldier\common\shared::_id_43D3( self._id_006C );

    if ( _func_17B( self._id_0066 ) || var_6 == "spread" || ( var_6 == "mg" || var_6 == "turret" ) && isdefined( self._id_0065 ) && self._id_0065 != "armor" )
    {
        var_7 = var_2;

        if ( var_7 == "casual_stand" || var_7 == "walk_forward" )
            var_7 = "exposed";
        else if ( self._id_0794._id_64B0 == "run" )
            var_7 = "run_forward";

        var_8 = var_7 + "_death";
        var_9 = self._id_006D;

        if ( animscripts\shg_asm\soldier\common\shared::_id_5555( var_7 ) )
            var_9 = _func_0DD( var_9 + animscripts\shg_asm\soldier\common\shared::_id_4062( var_7 )[1] );

        var_10 = animscripts\shg_asm\soldier\common\shared::_id_427E( var_9 );
        var_11 = _func_17B( self._id_0066 ) && self._id_006A >= 165;

        if ( var_11 )
            var_3 = var_8 + "_blowback_large_" + var_10;

        if ( var_11 && !animscripts\shg_asm\soldier\common\shared::_id_2140( var_3 ) || !var_11 )
        {
            var_12 = "_upper";

            switch ( self._id_0065 )
            {
                case "left_foot":
                case "left_leg_lower":
                case "left_leg_upper":
                case "right_foot":
                case "right_leg_lower":
                case "right_leg_upper":
                case "torso_lower":
                    var_12 = "_lower";
            }

            var_3 = var_8 + "_blowback" + var_12 + "_" + var_10;

            if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_3 ) )
                var_3 = var_8 + "_blowback" + "_" + var_10;
        }

        if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_3 ) && !common_scripts\utility::_id_562E( self._id_6737 ) )
        {
            _id_30DE();
            _id_0085();
            return;
        }

        var_13 = 0;

        switch ( var_10 )
        {
            case "front":
                var_13 = 180;
                break;
            case "left":
                var_13 = -90;
                break;
            case "right":
                var_13 = 90;
                break;
        }

        var_5 = var_9 - var_13;
        var_4 = 1;
    }

    var_14 = 0;

    if ( isdefined( self._id_0066 ) && self._id_0066 == "MOD_MELEE" && ( issubstr( self._id_006C, "bayonet" ) || var_6 == "knife" ) )
    {
        var_14 = 1;
        var_4 = 1;
    }

    if ( !var_4 && !common_scripts\utility::_id_562E( self._id_6737 ) && animscripts\shg_asm\soldier\common\shared::_id_5636() )
    {
        _id_30DE();
        _id_0085();
        return;
    }

    if ( animscripts\shg_asm\soldier\common\shared::_id_55A2() )
    {
        if ( var_2 == "dying_crawl" )
            var_3 = "dying_crawl_death";
        else
            var_3 = "dying_back_death";
    }
    else if ( isdefined( self._id_0066 ) && animscripts\shg_asm\soldier\common\shared::_id_553F( self._id_0066 ) || var_2 == "burn_walk" )
    {
        if ( var_2 == "burn_walk" )
            var_3 = "burn_walk_death";
        else
            var_3 = "exposed_burn_death";
    }
    else if ( self._id_013A == "turret/_turret_ai" )
    {
        if ( self._id_0794._id_7587 == "crouch" )
            var_2 = "turret_crouch";
        else
            var_2 = "turret_stand";
    }
    else if ( var_2 == "run_forward" )
    {
        if ( length( self._id_01C9 ) < 80 )
            var_2 = "exposed";
    }

    if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_3 ) )
    {
        var_15 = animscripts\shg_asm\soldier\common\shared::_id_427E( self._id_006D );
        var_16 = animscripts\shg_asm\soldier\common\shared::_id_427F( self._id_0065 );
        var_17 = var_2 + "_death";

        if ( var_14 )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_2 ) )
                var_17 = var_2 + "_death_bayonet";
            else if ( self._id_0794._id_64B0 != "stop" || issubstr( var_2, "melee" ) )
                var_17 = "exposed_death_bayonet";
        }

        var_3 = var_17 + "_" + var_16 + "_" + var_15;

        if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_3 ) )
            var_3 = var_17 + "_" + var_16;

        if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_3 ) )
        {
            var_18 = animscripts\shg_asm\soldier\common\shared::_id_9471( var_16 );
            var_3 = var_17 + "_" + var_18;
        }

        if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_3 ) )
            var_3 = var_17 + "_" + var_15;

        if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_3 ) )
            var_3 = var_17;
    }

    if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_3 ) )
    {
        var_19 = animscripts\shg_asm\soldier\common\shared::_id_42CC();

        if ( self._id_0794._id_64B0 != "stop" && !animscripts\shg_asm\soldier\common\shared::_id_559F() && var_19 != "walk" )
            var_3 = "run_forward_death";
        else
        {
            var_20 = animscripts\shg_asm\soldier\common\shared::_id_4142();
            var_3 = var_20 + "_death";
        }
    }

    if ( animscripts\shg_asm\soldier\common\shared::_id_557F() && var_3 == "exposed_death_equipment" )
    {
        self._id_0055 = 1;

        if ( isdefined( self._id_0063 ) && isdefined( self._id_0063.team ) && self._id_0063.team == self.team )
            var_3 = "exposed_death";
        else
            childthread _id_02B5::_id_3CFE( 15 );
    }

    if ( issubstr( var_3, "run_forward_death" ) )
    {
        var_21 = 0;

        switch ( var_2 )
        {
            case "run_combat_backward":
                var_21 = 180;
                break;
            case "run_combat_left":
                var_21 = -90;
                break;
            case "run_combat_right":
                var_21 = 90;
                break;
        }

        if ( _func_0AE( var_21 ) > 0 )
            self _meth_81C2( self.origin, self.angles + ( 0, var_21, 0 ), 10, 1 );
    }

    animscripts\shg_asm\asm_interface::_id_1043( var_3 );
    animscripts\shg_asm\asm_interface::_id_107D( var_3 );

    if ( !var_14 )
        self _meth_81D3();

    _id_6A8A( var_5 );
    childthread _id_30A5();
    level animscripts\shg_asm\blackboard::_id_1771( "num_deaths_until_crawling_pain" );
    animscripts\shg_asm\asm_interface::_id_107A( "end" );
    _id_0085();
}

_id_30A5()
{
    for (;;)
    {
        self waittill( "anim_notetrack", var_0 );

        switch ( var_0 )
        {
            case "gun drop":
            case "dropgun":
                animscripts\shg_asm\soldier\common\shared::_id_348F();
                break;
            case "disable_aim_assist":
                self _meth_81D3();
                break;
            case "start_ragdoll_impact":
            case "start_ragdoll":
                if ( !common_scripts\utility::_id_562E( self._id_6737 ) )
                {
                    self _meth_81D3();
                    animscripts\shg_asm\soldier\common\shared::_id_348F();
                    self _meth_8028();

                    if ( isdefined( self._id_0063 ) )
                    {
                        var_1 = self._id_0066;

                        if ( _func_17B( self._id_0066 ) )
                            var_1 = "MOD_UNKNOWN";

                        self _meth_805A( self._id_0063.origin, self._id_0063, undefined, var_1 );
                        break;
                    }
                    else if ( self._id_015D == "melee" )
                    {
                        var_2 = animscripts\shg_asm\soldier\melee::_id_4213();

                        if ( isdefined( var_2 ) )
                        {
                            self _meth_805A( var_2.origin, var_2 );
                            break;
                        }
                    }

                    self _meth_805A();
                }

                break;
            case "fire_spray":
                var_3 = animscripts\shg_asm\soldier\common\shared::_id_40E7();

                if ( var_3 > 0 )
                {
                    if ( animscripts\shg_asm\soldier\common\shared::_id_55FE() )
                    {
                        var_4 = self _meth_81B3();
                        var_5 = self _meth_81B4();
                        var_6 = var_4 + anglestoforward( var_5 ) * 512;

                        if ( !_func_07F( var_4, var_6, 0, self ) )
                            break;
                    }

                    self _meth_81E7();
                }

                break;
            case "burst_fire_on":
                animscripts\notetracks::_id_6797( "anim_notetrack", var_0 );
                break;
            case "burst_fire_off":
                animscripts\notetracks::_id_6796( "anim_notetrack", var_0 );
                break;
            case "dismember_head":
                animscripts\notetracks::_id_679B();
                break;
            case "dismember_left_arm":
                animscripts\notetracks::_id_679D();
                break;
            case "dismember_right_arm":
                animscripts\notetracks::_id_67A1();
                break;
            case "dismember_left_leg":
                animscripts\notetracks::_id_679F();
                break;
            case "dismember_right_leg":
                animscripts\notetracks::_id_67A3();
                break;
            case "dismember_novfx_head":
                animscripts\notetracks::_id_679C();
                break;
            case "dismember_novfx_left_arm":
                animscripts\notetracks::_id_679E();
                break;
            case "dismember_novfx_right_arm":
                animscripts\notetracks::_id_67A2();
                break;
            case "dismember_novfx_left_leg":
                animscripts\notetracks::_id_67A0();
                break;
            case "dismember_novfx_right_leg":
                animscripts\notetracks::_id_67A4();
                break;
            case "notetrack_blood_fx_head_small":
                _id_676C( self );
                break;
            case "notetrack_blood_fx_head_medium":
                _id_676B( self );
                break;
            case "notetrack_blood_fx_head_large":
                _id_676A( self );
                break;
            case "notetrack_spit_fx_head":
                _id_6788( self );
                break;
            case "notetrack_blood_fx_chest_large":
                _id_6769( self );
                break;
            case "notetrack_blood_fx_rightfoot":
                _id_676D( self );
                break;
            case "notetrack_blood_fx_chest_drip":
                _id_6768( self );
                break;
            case "notetrack_muzzle_fx_pistol":
                _id_6782( self );
                break;
            case "fire":
                animscripts\shg_asm\soldier\common\aim_and_fire::_id_30E5();
                break;
        }
    }
}

_id_0085()
{
    if ( _id_0324::_id_2EE2() )
    {
        if ( !self _meth_81E0() && ( !isdefined( self._id_6737 ) || self._id_6737 == 0 ) )
            self _meth_8028();
    }

    _id_0293::_id_9400();
    self _meth_813D( %s2_head_add, 0.3 );
    self _meth_813D( %scripted_talking, 0.2 );
    self _meth_813D( %scripted_talking_no_sgx, 0.2 );
    animscripts\shg_asm\asm_interface::_id_103B();

    if ( self _meth_81E0() )
        self _meth_83CC( self._id_7EDC, 0 );
}

_id_30DE()
{
    self _meth_81D3();
    animscripts\shg_asm\soldier\common\shared::_id_348F();
    var_0 = undefined;
    var_1 = undefined;

    if ( self._id_0066 == "MOD_UNKNOWN" )
    {
        var_0 = -0.1 * self._id_0138;
        var_0 = ( var_0[0], var_0[1], _func_0AF( var_0[2], 0.3 ) );
        var_1 = 8000;
    }
    else
    {
        var_0 = self._id_0064;
        var_1 = clamp( self._id_006A, 100, 1000 ) * 10;
    }

    var_0 = var_0 * var_1;

    if ( isdefined( self._id_78D4 ) )
        var_0 = var_0 * self._id_78D4;

    var_2 = self._id_0065;

    if ( var_2 == "none" )
        var_2 = "torso_upper";

    self _meth_8029( var_2, var_0 );
}

_id_6A8A( var_0 )
{
    self._id_01B8 = 180;
    self _meth_818D( "gravity" );
    self _meth_818E( "face angle", self.angles[1] + var_0 );
}

_id_9E07()
{
    var_0 = self._id_0139;

    if ( !isdefined( var_0 ) )
        return 0;

    if ( _func_17B( self._id_0066 ) )
        return 0;

    if ( !animscripts\shg_asm\soldier\common\shared::_id_5537( var_0 ) )
        return 0;

    var_1 = animscripts\shg_asm\asm_interface::_id_104B();
    var_2 = "exposed_death_rooftop";

    if ( !animscripts\shg_asm\soldier\common\shared::_id_5615( var_1 ) )
    {
        if ( !animscripts\shg_asm\soldier\common\shared::_id_552F( var_1 ) )
            return 0;

        var_2 = "exposed_death_balcony";
    }
    else if ( var_0._id_8122 == 2 )
        var_2 = "exposed_death_balcony";

    var_3 = _func_0AE( _func_0DD( self.angles[1] - var_0.angles[1] ) );

    if ( var_3 > 45 )
        return 0;

    var_4 = distancesquared( self.origin, var_0.origin );

    if ( var_4 > 576 )
        return 0;

    animscripts\shg_asm\asm_interface::_id_1043( var_2 );
    animscripts\shg_asm\asm_interface::_id_107D( var_2 );
    self _meth_81C2( var_0.origin, var_0.angles, 24 );
    self _meth_818D( "noclip" );
    self _meth_818E( "face angle", self.angles[1] );
    childthread _id_30A5();
    animscripts\shg_asm\asm_interface::_id_1080( var_2 );
    return 1;
}

_id_672A()
{
    var_0 = 0;
    var_1 = 0;

    if ( self._id_0066 == "MOD_MELEE" )
        var_1 = 1;

    if ( _id_02A8::_id_29D0( "head", "helmet" ) )
        var_0 = 1;

    if ( var_1 || !var_0 )
    {
        if ( !self._id_0076 )
            animscripts\face::_id_8078( "pain_small" );
    }

    if ( var_1 )
        animscripts\face::_id_8078( "death" );
    else if ( var_0 )
        animscripts\face::_id_8078( "death" );
    else
        animscripts\face::_id_8078( "death" );
}

_id_676C( var_0 )
{
    _func_147( level._effect["blood_small"], var_0, "J_head" );
}

_id_676B( var_0 )
{
    _func_147( level._effect["blood_medium"], var_0, "J_head" );
    _func_147( level._effect["blood_drip"], var_0, "J_head" );
}

_id_676A( var_0 )
{
    _func_147( level._effect["blood_large"], var_0, "J_head" );
    _func_147( level._effect["blood_drip"], var_0, "J_head" );
}

_id_6769( var_0 )
{
    _func_147( level._effect["blood_large"], var_0, "J_Spine4" );
    _func_147( level._effect["blood_drip"], var_0, "J_Spine4" );
}

_id_6768( var_0 )
{
    _func_147( level._effect["blood_drip"], var_0, "J_Spine4" );
}

_id_6788( var_0 )
{
    _func_147( level._effect["mouth_spit"], var_0, "J_head" );
}

_id_676D( var_0 )
{
    _func_147( level._effect["blood_small"], var_0, "J_Ball_RI" );
    _func_147( level._effect["blood_drip"], var_0, "J_Ball_RI" );
}

_id_6782( var_0 )
{
    _func_147( level._effect["pistol_flash"], var_0, "TAG_SILENCER" );
}
