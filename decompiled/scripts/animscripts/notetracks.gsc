// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_6784( var_0 )
{
    if ( isdefined( self ) && _func_344( var_0 ) )
        self playsound( var_0 );
    else
    {

    }
}

_id_4ABA( var_0, var_1 )
{
    switch ( var_0 )
    {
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
            var_2 = undefined;

            if ( isdefined( self._id_00B5 ) )
            {
                var_2 = self._id_00B5;
                self._id_5BA4 = var_2;
            }
            else if ( isdefined( self._id_5BA4 ) )
                var_2 = self._id_5BA4;
            else
                var_2 = "dirt";

            if ( var_2 != "dirt" && var_2 != "concrete" && var_2 != "wood" && var_2 != "metal" )
                var_2 = "dirt";

            if ( var_2 == "concrete" )
                var_2 = "cement";

            var_3 = self._id_649C;

            if ( !isdefined( var_3 ) )
                var_3 = "run";

            var_4 = self _meth_83D2() || isdefined( self._id_2607 );

            if ( var_4 )
                self playsound( "dogstep_plr_" + var_3 + "_" + var_2 );
            else
                self playsound( "dogstep_" + var_3 + "_" + var_2 );

            if ( !_id_0290::_id_0AAE() )
            {
                if ( !isdefined( self._id_167C ) || self._id_167C )
                {
                    if ( issubstr( var_0, "front_left" ) || issubstr( var_0, "fr_l" ) )
                    {
                        var_5 = "anml_dog_mvmt_accent";
                        var_6 = "anml_dog_mvmt_vest";

                        if ( var_4 )
                        {
                            if ( !isdefined( self._id_33F1 ) || self._id_33F1 == "walk" )
                                var_7 = "_plr";
                            else
                                var_7 = "_run_plr";
                        }
                        else if ( var_3 == "walk" )
                            var_7 = "_npc";
                        else
                            var_7 = "_run_npc";

                        self playsound( var_5 + var_7 );
                        self playsound( var_6 + var_7 );
                    }
                }
            }

            return 1;
    }

    return 0;
}

_id_4ABB( var_0 )
{
    if ( _id_4ABA( var_0 ) )
        return 1;

    if ( var_0 == "sound_dogstep_run_default" )
    {
        _id_6784( "dogstep_run_default" );
        return 1;
    }

    var_1 = getsubstr( var_0, 0, 5 );

    if ( var_1 != "sound" )
        return 0;

    var_2 = "anml" + getsubstr( var_0, 5 );

    if ( _func_344( var_2 ) )
    {
        if ( isalive( self ) )
            thread _id_0321::_id_71AD( var_2, "tag_eye" );
        else
            thread common_scripts\utility::_id_71A9( var_2, self geteye() );
    }

    return 1;
}

_id_4899()
{
    return isdefined( self._id_81D3 );
}

_id_763E()
{
    waittillframeend;

    if ( !isdefined( level._id_80C5 ) )
        return;

    var_0[0] = "playrumble_";
    var_0[1] = "playrumbleloop_";
    var_0[2] = "stoprumble_";

    foreach ( var_17, var_2 in level._id_80C5 )
    {
        foreach ( var_16, var_4 in var_2 )
        {
            if ( !_func_0C0( var_4 ) )
                var_4 = [ var_4 ];

            foreach ( var_6 in var_4 )
            {
                foreach ( var_14, var_8 in var_0 )
                {
                    var_9 = _func_2C7( var_6, var_8, 1 );

                    foreach ( var_11 in var_9 )
                    {
                        var_12 = _id_430B( var_8, var_11["name"] );

                        if ( isdefined( var_12 ) )
                            _func_142( var_12 );
                    }
                }
            }
        }
    }
}

_id_430B( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = undefined;
    var_1 = _func_117( var_1 );

    if ( var_0 == "playrumble_" )
        var_2 = 11;
    else if ( var_0 == "playrumbleloop_" )
        var_2 = 15;
    else if ( var_0 == "stoprumble_" )
        var_2 = 11;

    if ( _func_2C6( var_1, var_0 ) )
        var_3 = getsubstr( var_1, var_2, 999 );

    return var_3;
}

_id_7BF0()
{
    anim._id_67D0["anim_pose = \"stand\""] = ::_id_67CC;
    anim._id_67D0["anim_pose = \"crouch\""] = ::_id_67CA;
    anim._id_67D0["anim_pose = \"prone\""] = ::_id_67CB;
    anim._id_67D0["anim_pose = \"crawl\""] = ::_id_67C9;
    anim._id_67D0["anim_pose = \"back\""] = ::_id_67C8;
    anim._id_67D0["anim_pose = 'stand'"] = ::_id_67CC;
    anim._id_67D0["anim_pose = 'crouch'"] = ::_id_67CA;
    anim._id_67D0["anim_pose = 'prone'"] = ::_id_67CB;
    anim._id_67D0["anim_pose = 'crawl'"] = ::_id_67C9;
    anim._id_67D0["anim_pose = 'back'"] = ::_id_67C8;
    anim._id_67D0["anim_movement = \"stop\""] = ::_id_67C0;
    anim._id_67D0["anim_movement = \"walk\""] = ::_id_67C1;
    anim._id_67D0["anim_movement = \"run\""] = ::_id_67BF;
    anim._id_67D0["anim_movement = 'stop'"] = ::_id_67C0;
    anim._id_67D0["anim_movement = 'walk'"] = ::_id_67C1;
    anim._id_67D0["anim_movement = 'run'"] = ::_id_67BF;
    anim._id_67D0["anim_aiming = 1"] = ::_id_6790;
    anim._id_67D0["anim_aiming = 0"] = ::_id_6791;
    anim._id_67D0["anim_alertness = causal"] = ::_id_6792;
    anim._id_67D0["anim_alertness = alert"] = ::_id_6791;
    anim._id_67D0["anim_alertness = aiming"] = ::_id_6790;
    anim._id_67D0["gunhand = (gunhand)_left"] = ::_id_67B6;
    anim._id_67D0["anim_gunhand = \"left\""] = ::_id_67B6;
    anim._id_67D0["gunhand = (gunhand)_right"] = ::_id_67B6;
    anim._id_67D0["anim_gunhand = \"right\""] = ::_id_67B6;
    anim._id_67D0["anim_gunhand = \"none\""] = ::_id_67B6;
    anim._id_67D0["gun_up"] = ::_id_67BA;
    anim._id_67D0["gun drop"] = ::_id_67B5;
    anim._id_67D0["dropgun"] = ::_id_67B5;
    anim._id_67D0["no_gun"] = ::_id_67B7;
    anim._id_67D0["nogun"] = ::_id_67B7;
    anim._id_67D0["gun_2_chest"] = ::_id_67B9;
    anim._id_67D0["gun_2_back"] = ::_id_67B8;
    anim._id_67D0["pistol_pickup"] = ::_id_67C3;
    anim._id_67D0["pistol_putaway"] = ::_id_67C4;
    anim._id_67D0["drop clip"] = ::_id_67A5;
    anim._id_67D0["refill clip"] = ::_id_67CD;
    anim._id_67D0["reload done"] = ::_id_67CD;
    anim._id_67D0["load_shell"] = ::_id_67BD;
    anim._id_67D0["pistol_rechamber"] = ::_id_67C5;
    anim._id_67D0["gravity on"] = ::_id_67B4;
    anim._id_67D0["gravity off"] = ::_id_67B4;
    anim._id_67D0["footstep_right_large"] = ::_id_67B1;
    anim._id_67D0["footstep_right_small"] = ::_id_67B1;
    anim._id_67D0["footstep_left_large"] = ::_id_67B1;
    anim._id_67D0["footstep_left_small"] = ::_id_67B1;
    anim._id_67D0["footscrape"] = ::_id_67B0;
    anim._id_67D0["land"] = ::_id_67BB;
    anim._id_67D0["bodyfall large"] = ::_id_6795;
    anim._id_67D0["bodyfall small"] = ::_id_6795;
    anim._id_67D0["pain_small"] = ::_id_67C2;
    anim._id_67D0["pain_large"] = ::_id_67C2;
    anim._id_67D0["meleeattack_eft"] = ::_id_67BE;
    anim._id_67D0["code_move"] = ::_id_6798;
    anim._id_67D0["face_enemy"] = ::_id_67A8;
    anim._id_67D0["laser_on"] = ::_id_67BC;
    anim._id_67D0["laser_off"] = ::_id_67BC;
    anim._id_67D0["start_ragdoll"] = ::_id_67DE;
    anim._id_67D0["start_physicsbones"] = ::_id_67D9;
    anim._id_67D0["stop_physicsbones"] = ::_id_67E1;
    anim._id_67D0["start_physicsbones_phys_mode_default"] = ::_id_67DB;
    anim._id_67D0["start_physicsbones_phys_mode_drag"] = ::_id_67DC;
    anim._id_67D0["start_physicsbones_phys_mode_jiggle"] = ::_id_67DD;
    anim._id_67D0["start_physicsbones_phys_mode_custom"] = ::_id_67DA;
    anim._id_67D0["unlink"] = ::_id_67E6;
    anim._id_67D0["fire"] = ::_id_67AE;
    anim._id_67D0["fire_spray"] = ::_id_67AF;
    anim._id_67D0["burst_fire_on"] = ::_id_6797;
    anim._id_67D0["burst_fire_off"] = ::_id_6796;
    anim._id_67D0["bloodpool"] = animscripts\shared::_id_70C6;
    anim._id_67D0["space_jet_top"] = ::_id_67D7;
    anim._id_67D0["space_jet_top_1"] = ::_id_67D7;
    anim._id_67D0["space_jet_top_2"] = ::_id_67D7;
    anim._id_67D0["space_jet_bottom"] = ::_id_67D7;
    anim._id_67D0["space_jet_bottom_1"] = ::_id_67D7;
    anim._id_67D0["space_jet_bottom_2"] = ::_id_67D7;
    anim._id_67D0["space_jet_left"] = ::_id_67D7;
    anim._id_67D0["space_jet_left_1"] = ::_id_67D7;
    anim._id_67D0["space_jet_left_2"] = ::_id_67D7;
    anim._id_67D0["space_jet_right"] = ::_id_67D7;
    anim._id_67D0["space_jet_right_1"] = ::_id_67D7;
    anim._id_67D0["space_jet_right_2"] = ::_id_67D7;
    anim._id_67D0["space_jet_front"] = ::_id_67D7;
    anim._id_67D0["space_jet_front_1"] = ::_id_67D7;
    anim._id_67D0["space_jet_front_2"] = ::_id_67D7;
    anim._id_67D0["space_jet_back"] = ::_id_67D7;
    anim._id_67D0["space_jet_back_1"] = ::_id_67D7;
    anim._id_67D0["space_jet_back_2"] = ::_id_67D7;
    anim._id_67D0["space_jet_back_3"] = ::_id_67D7;
    anim._id_67D0["space_jet_back_4"] = ::_id_67D7;
    anim._id_67D0["space_jet_random"] = ::_id_67D7;
    anim._id_67D0["qte_start"] = ::_id_7817;
    anim._id_67D0["qte_fail"] = ::_id_7816;
    anim._id_67D0["turretFullAnimationControlEnable"] = ::_id_67E5;
    anim._id_67D0["turretFullAnimationControlDisable"] = ::_id_67E4;
    anim._id_67D0["dismember_head"] = ::_id_679B;
    anim._id_67D0["dismember_left_arm"] = ::_id_679D;
    anim._id_67D0["dismember_right_arm"] = ::_id_67A1;
    anim._id_67D0["dismember_left_leg"] = ::_id_679F;
    anim._id_67D0["dismember_right_leg"] = ::_id_67A3;
    anim._id_67D0["dismember_novfx_head"] = ::_id_679C;
    anim._id_67D0["dismember_novfx_left_arm"] = ::_id_679E;
    anim._id_67D0["dismember_novfx_right_arm"] = ::_id_67A2;
    anim._id_67D0["dismember_novfx_left_leg"] = ::_id_67A0;
    anim._id_67D0["dismember_novfx_right_leg"] = ::_id_67A4;
    anim._id_67D4["fov_"] = ::_id_67B2;
    anim._id_67D4["timescale_"] = ::_id_67E3;
    anim._id_67D4["earthquake_"] = ::_id_67A7;
    anim._id_67D4["fadetoblack_"] = ::_id_67AA;
    anim._id_67D4["fadefromblack_"] = ::_id_67A9;
    anim._id_67D4["fadetoblackcontrols"] = ::_id_67AB;
    anim._id_67D4["playrumble_"] = ::_id_67C6;
    anim._id_67D4["playrumbleloop_"] = ::_id_67C7;
    anim._id_67D4["stoprumble_"] = ::_id_67E2;
    anim._id_67D0["stopallrumbles"] = ::_id_67DF;
    anim._id_67D4["setmodel_"] = ::_id_67D6;
    anim._id_67D4["attachmodeltotag"] = ::_id_6793;
    anim._id_67D4["detachmodelfromtag"] = ::_id_679A;
    anim._id_67D4["dropmodelfromtag"] = ::_id_67A6;
    anim._id_67D4["delayedlaunchmodelfromtag"] = ::_id_6799;

    if ( isdefined( level._id_0686 ) )
    {
        var_0 = getarraykeys( level._id_0686 );

        foreach ( var_2 in var_0 )
            anim._id_67D0[var_2] = ::_id_297E;
    }
}

_id_67AE( var_0, var_1 )
{
    if ( isdefined( anim._id_3BC7 ) && isdefined( anim._id_3BC7[self._id_015D] ) )
        thread [[ anim._id_3BC7[self._id_015D] ]]();
    else
        thread [[ ::_id_8B23 ]]();
}

_id_6797( var_0, var_1 )
{
    thread _id_1DBE( var_0, var_1 );
}

_id_6796( var_0, var_1 )
{
    self notify( "kill_BurstFire_internal_looping" );
}

_id_1DBE( var_0, var_1 )
{
    self notify( "kill_BurstFire_internal_looping" );
    self endon( "kill_BurstFire_internal_looping" );
    var_2 = self.origin;

    for (;;)
    {
        if ( !isdefined( self ) )
            return;

        _id_67AE( var_0, var_1 );
        waitframe();
    }
}

_id_67BC( var_0, var_1 )
{

}

_id_67E0( var_0, var_1 )
{

}

_id_A025()
{
    wait 0.1;

    if ( isdefined( self ) )
        self _meth_8057();
}

_id_67DE( var_0, var_1 )
{
    if ( isdefined( self._id_6737 ) && self._id_6737 )
        return;

    if ( isdefined( self._id_78D6 ) )
        return;

    if ( !isdefined( self._id_323C ) )
        thread _id_A025();

    self _meth_8028();
}

_id_67D9( var_0, var_1 )
{
    self _meth_8583();
}

_id_67DB( var_0, var_1 )
{
    self _meth_8583( "phys_mode_default" );
}

_id_67DC( var_0, var_1 )
{
    self _meth_8583( "phys_mode_drag" );
}

_id_67DD( var_0, var_1 )
{
    self _meth_8583( "phys_mode_jiggle" );
}

_id_67DA( var_0, var_1 )
{
    self _meth_8583( "phys_mode_custom" );
}

_id_67E1( var_0, var_1 )
{
    self _meth_8584();
}

_id_67E6( var_0, var_1 )
{
    self _meth_8057();
}

_id_67C0( var_0, var_1 )
{
    if ( isdefined( self._id_0794 ) )
        self._id_0794._id_64B0 = "stop";
}

_id_67C1( var_0, var_1 )
{
    if ( isdefined( self._id_0794 ) )
        self._id_0794._id_64B0 = "walk";
}

_id_67BF( var_0, var_1 )
{
    if ( isdefined( self._id_0794 ) )
        self._id_0794._id_64B0 = "run";
}

_id_6790( var_0, var_1 )
{

}

_id_6792( var_0, var_1 )
{

}

_id_6791( var_0, var_1 )
{

}

_id_940F()
{
    if ( isdefined( self._id_0794 ) )
        self._id_0794._id_6ABA = undefined;
}

_id_8709( var_0 )
{
    if ( isdefined( self._id_0794 ) )
    {
        self._id_0794._id_7587 = var_0;

        if ( isdefined( self._id_0794._id_6ABA ) )
            _id_940F();
    }

    self notify( "entered_pose" + var_0 );
}

_id_67CC( var_0, var_1 )
{
    _id_8709( "stand" );
}

_id_67CA( var_0, var_1 )
{
    _id_8709( "crouch" );
}

#using_animtree("generic_human");

_id_67CB( var_0, var_1 )
{
    if ( !_func_0C3( self ) )
        return;

    self _meth_81FA( -45, 45, %prone_legs_down, %exposed_aiming, %prone_legs_up );
    _id_8709( "prone" );

    if ( isdefined( self._id_0794._id_4814 ) )
        self._id_0794._id_777A = 1;
    else
        self._id_0794._id_777A = undefined;
}

_id_67C9( var_0, var_1 )
{
    if ( !_func_0C3( self ) )
        return;

    self _meth_81FA( -45, 45, %prone_legs_down, %exposed_aiming, %prone_legs_up );
    _id_8709( "prone" );
    self._id_0794._id_777A = undefined;
}

_id_67C8( var_0, var_1 )
{
    if ( !_func_0C3( self ) )
        return;

    _id_8709( "crouch" );
    self._id_0794._id_6ABA = 1;
    self._id_0794._id_64B0 = "stop";
    self _meth_81FA( -90, 90, %prone_legs_down, %exposed_aiming, %prone_legs_up );
}

_id_67B6( var_0, var_1 )
{
    if ( issubstr( var_0, "left" ) )
    {
        animscripts\shared::_id_7008( self._id_01D0, "left" );
        self notify( "weapon_switch_done" );
    }
    else if ( issubstr( var_0, "right" ) )
    {
        animscripts\shared::_id_7008( self._id_01D0, "right" );
        self notify( "weapon_switch_done" );
    }
    else if ( issubstr( var_0, "none" ) )
        animscripts\shared::_id_7008( self._id_01D0, "none" );
}

_id_67BA( var_0, var_1 )
{
    if ( _func_0C1( self ) )
        return;

    level.player _meth_8325();
    level.player _meth_8323();
}

_id_67B5( var_0, var_1 )
{
    if ( _func_0C1( self ) )
        animscripts\shared::_id_3490();
    else
        _id_02AF::_id_3410();

    self._id_5C10 = self._id_01D0;
}

_id_67B7( var_0, var_1 )
{
    if ( isdefined( self._id_01D0 ) )
    {
        _id_0321::_id_48D9();
        self._id_5C10 = self._id_01D0;
    }
}

_id_7817( var_0, var_1 )
{
    level notify( "qte_start" );
}

_id_7816( var_0, var_1 )
{
    level notify( "qte_fail" );
}

_id_679B( var_0, var_1 )
{
    var_2 = _id_02BE::_id_4155( "head", var_1 );
    _id_02BE::_id_30A8( "head", var_2 );
}

_id_679C( var_0, var_1 )
{
    _id_02BE::_id_30A8( "head", undefined, 0 );
}

_id_679D( var_0, var_1 )
{
    var_2 = _id_02BE::_id_4155( "left_arm", var_1 );
    _id_02BE::_id_30A8( "left_arm", var_2 );
}

_id_679E( var_0, var_1 )
{
    _id_02BE::_id_30A8( "left_arm", undefined, 0 );
}

_id_67A1( var_0, var_1 )
{
    var_2 = _id_02BE::_id_4155( "right_arm", var_1 );
    _id_02BE::_id_30A8( "right_arm", var_2 );
}

_id_67A2( var_0, var_1 )
{
    _id_02BE::_id_30A8( "right_arm", undefined, 0 );
}

_id_679F( var_0, var_1 )
{
    var_2 = _id_02BE::_id_4155( "left_leg", var_1 );
    _id_02BE::_id_30A8( "left_leg", var_2 );
}

_id_67A0( var_0, var_1 )
{
    _id_02BE::_id_30A8( "left_leg", undefined, 0 );
}

_id_67A3( var_0, var_1 )
{
    var_2 = _id_02BE::_id_4155( "right_leg", var_1 );
    _id_02BE::_id_30A8( "right_leg", var_2 );
}

_id_67A4( var_0, var_1 )
{
    _id_02BE::_id_30A8( "right_leg", undefined, 0 );
}

_id_67E5( var_0, var_1 )
{
    self _meth_8604();
}

_id_67E4( var_0, var_1 )
{
    self _meth_8605();
}

_id_67B9( var_0, var_1 )
{
    animscripts\shared::_id_7008( self._id_01D0, "chest" );
}

_id_67B8( var_0, var_1 )
{
    animscripts\shared::_id_7008( self._id_01D0, "back" );
    self._id_01D0 = self.primaryweapon;
    self._id_1D83 = _func_1A3( self._id_01D0 );
}

_id_67C3( var_0, var_1 )
{
    animscripts\shared::_id_7008( self._id_8C3C, "right" );
    self._id_1D83 = _func_1A3( self._id_01D0 );
    self notify( "weapon_switch_done" );
}

_id_67C4( var_0, var_1 )
{
    animscripts\shared::_id_7008( self._id_01D0, "none" );
    self._id_01D0 = self.primaryweapon;
    self._id_1D83 = _func_1A3( self._id_01D0 );
}

_id_67A5( var_0, var_1 )
{
    thread animscripts\shared::_id_4ABC( var_1 );
}

_id_67CD( var_0, var_1 )
{

}

_id_67BD( var_0, var_1 )
{
    _id_6784( "weap_reload_shotgun_loop_npc" );
}

_id_67C5( var_0, var_1 )
{
    _id_6784( "weap_reload_pistol_chamber_npc" );
}

_id_67B4( var_0, var_1 )
{
    if ( _func_0C1( self ) )
    {
        if ( issubstr( var_0, "on" ) )
            self _meth_818D( "gravity" );
        else if ( issubstr( var_0, "off" ) )
            self _meth_818D( "nogravity" );
    }
    else
    {

    }
}

_id_67B1( var_0, var_1 )
{
    var_2 = issubstr( var_0, "left" );
    var_3 = issubstr( var_0, "large" );

    if ( isdefined( self._id_058D ) )
        animscripts\shg_asm\blackboard::_id_177C( "foot_left", var_2 );

    _id_749C( var_2, var_3 );
}

_id_424C()
{
    var_0 = "run";

    if ( isdefined( self._id_9130 ) )
        var_0 = "sprint";

    if ( isdefined( self._id_0794 ) )
    {
        if ( isdefined( self._id_0794._id_64B0 ) )
        {
            if ( self._id_0794._id_64B0 == "walk" )
                var_0 = "walk";
        }

        if ( isdefined( self._id_0794._id_7587 ) )
        {
            if ( self._id_0794._id_7587 == "prone" )
                var_0 = "prone";
        }
    }

    return var_0;
}

_id_67D7( var_0, var_1 )
{
    thread _id_67D8( var_0, var_1 );
}

_id_67D8( var_0, var_1 )
{
    self endon( "death" );
    var_2 = [];
    var_3 = undefined;

    switch ( var_0 )
    {
        case "space_jet_bottom":
            var_2 = [ "tag_jet_bottom_1", "tag_jet_bottom_2" ];
            break;
        case "space_jet_bottom_1":
            var_2 = [ "tag_jet_bottom_1" ];
            break;
        case "space_jet_bottom_2":
            var_2 = [ "tag_jet_bottom_2" ];
            break;
        case "space_jet_top":
            var_2 = [ "tag_jet_top_1", "tag_jet_top_2" ];
            break;
        case "space_jet_top_1":
            var_2 = [ "tag_jet_top_1" ];
            break;
        case "space_jet_top_2":
            var_2 = [ "tag_jet_top_2" ];
            break;
        case "space_jet_left":
            var_2 = [ "tag_jet_le_1", "tag_jet_le_2" ];
            break;
        case "space_jet_left_1":
            var_2 = [ "tag_jet_le_1" ];
            break;
        case "space_jet_left_2":
            var_2 = [ "tag_jet_le_2" ];
            break;
        case "space_jet_right":
            var_2 = [ "tag_jet_ri_1", "tag_jet_ri_2" ];
            break;
        case "space_jet_right_1":
            var_2 = [ "tag_jet_ri_1" ];
            break;
        case "space_jet_right_2":
            var_2 = [ "tag_jet_ri_2" ];
            break;
        case "space_jet_front":
            var_2 = [ "tag_jet_front_1", "tag_jet_front_2" ];
            break;
        case "space_jet_front_1":
            var_2 = [ "tag_jet_front_1" ];
            break;
        case "space_jet_front_2":
            var_2 = [ "tag_jet_front_2" ];
            break;
        case "space_jet_back":
            var_2 = [ "tag_jet_back_1", "tag_jet_back_2", "tag_jet_back_3", "tag_jet_back_4" ];
            break;
        case "space_jet_back_1":
            var_2 = [ "tag_jet_back_1" ];
            break;
        case "space_jet_back_2":
            var_2 = [ "tag_jet_back_2" ];
            break;
        case "space_jet_back_3":
            var_2 = [ "tag_jet_back_3" ];
            break;
        case "space_jet_back_4":
            var_2 = [ "tag_jet_back_4" ];
            break;
        case "space_jet_random":
            var_2 = [ "tag_jet_bottom_1", "tag_jet_bottom_2", "tag_jet_top_1", "tag_jet_top_2", "tag_jet_le_1", "tag_jet_le_2", "tag_jet_ri_1", "tag_jet_ri_2" ];
            break;
    }

    if ( common_scripts\utility::_id_3F6F( "space_jet_small" ) && isdefined( var_2 ) )
    {
        if ( isdefined( var_2 ) )
        {
            if ( var_0 == "space_jet_random" )
            {
                for ( var_4 = 0; var_4 < 6; var_4++ )
                {
                    var_5 = randomint( 8 );
                    var_6 = var_2[var_5];

                    if ( self _meth_8445( var_6 ) > -1 )
                    {
                        if ( !isdefined( self._id_1359 ) )
                            self._id_1359 = 0;

                        self._id_1359++;

                        if ( self._id_1359 > 5 )
                            self._id_1359 = 0;

                        if ( self._id_1359 == 1 )
                            self playsound( "space_npc_jetpack_boost_ss" );

                        _func_147( level._effect["space_jet_small"], self, var_6 );
                    }

                    wait( _func_0A5( 0.1, 0.3 ) );
                }
            }
            else
            {
                foreach ( var_6 in var_2 )
                {
                    if ( isdefined( var_6 ) && self _meth_8445( var_6 ) > -1 )
                    {
                        if ( !isdefined( self._id_1359 ) )
                            self._id_1359 = 0;

                        self._id_1359++;

                        if ( self._id_1359 > 5 )
                            self._id_1359 = 0;

                        if ( self._id_1359 == 1 )
                            self playsound( "space_npc_jetpack_boost_ss" );

                        _func_147( level._effect["space_jet_small"], self, var_6 );
                        wait 0.1;
                    }
                }
            }
        }
    }
}

_id_297E( var_0, var_1 )
{
    if ( isdefined( self._id_00B5 ) )
        var_2 = self._id_00B5;
    else
        var_2 = "dirt";

    var_3 = undefined;

    if ( isdefined( level._id_0686[var_0][var_2] ) )
        var_3 = level._id_0686[var_0][var_2];
    else if ( isdefined( level._id_0686[var_0]["all"] ) )
        var_3 = level._id_0686[var_0]["all"];

    if ( !isdefined( var_3 ) )
        return;

    if ( _func_0C1( self ) && isdefined( var_3.fx ) )
        _func_147( var_3.fx, self, var_3._id_95A6 );

    if ( !isdefined( var_3._id_8F3A ) && !isdefined( var_3._id_8F3C ) )
        return;

    var_4 = "" + var_3._id_8F3A + var_2 + var_3._id_8F3C;

    if ( !_func_344( var_4 ) )
        var_4 = "" + var_3._id_8F3A + "default" + var_3._id_8F3C;

    _id_6784( var_4 );
}

_id_67B0( var_0, var_1 )
{
    if ( isdefined( self._id_00B5 ) )
        var_2 = self._id_00B5;
    else
        var_2 = "default";

    self _meth_8075( "scrape", var_2 );
}

_id_67BB( var_0, var_1 )
{
    if ( isdefined( self._id_00B5 ) )
        var_2 = self._id_00B5;
    else
        var_2 = "default";

    self _meth_8075( "land", var_2 );
}

_id_6798( var_0, var_1 )
{
    return "code_move";
}

_id_67A8( var_0, var_1 )
{
    if ( self._id_015D != "reactions" )
        self _meth_818E( "face enemy" );
    else if ( isdefined( self._id_0088 ) && distancesquared( self._id_0088.origin, self._id_7AAA ) < 4096 )
        self _meth_818E( "face enemy" );
    else
        self _meth_818E( "face point", self._id_7AAA );
}

_id_6795( var_0, var_1 )
{
    var_2 = "_small";

    if ( issubstr( var_0, "large" ) )
        var_2 = "_large";

    if ( isdefined( self._id_00B5 ) )
        var_3 = self._id_00B5;
    else
        var_3 = "default";

    var_4 = "bodyfall_" + var_3 + var_2;

    if ( !_func_344( var_4 ) )
        var_4 = "bodyfall_default" + var_2;

    _id_6784( var_4 );
}

_id_67C2( var_0, var_1 )
{
    var_2 = "_small";

    if ( issubstr( var_0, "large" ) )
        var_2 = "";

    animscripts\face::_id_8078( "pain" + var_2 );
}

_id_67BE( var_0, var_1 )
{
    animscripts\face::_id_8078( "meleeattack" );
}

_id_4AEC()
{
    self endon( "detached" );
    self waittill( "death" );

    if ( isdefined( self._id_7EBA ) )
        self._id_7EBA delete();
}

_id_67CE()
{
    self._id_7EBA = spawn( "script_model", self.origin );

    if ( issubstr( _func_117( self._id_01D0 ), "panzerfaust" ) )
        self._id_7EBA setmodel( "weapon_panzerfaust3_missle" );
    else if ( issubstr( _func_117( self._id_01D0 ), "panzerschreck" ) )
        self._id_7EBA setmodel( "npc_ger_panzerschreck_rocket_base" );
    else
        self._id_7EBA setmodel( "projectile_rpg7" );

    self._id_7EBA _meth_8055( self, "tag_inhand", ( 0, 0, 0 ), ( 0, 0, 0 ) );
    thread _id_4AEC();
}

_id_67CF()
{
    self notify( "detached" );

    if ( isdefined( self._id_7EBA ) )
        self._id_7EBA delete();

    if ( isdefined( self._id_0794 ) )
        self._id_0794._id_7EBC = 1;

    if ( _func_0C1( self ) && !isalive( self ) )
        return;

    if ( self _meth_8445( _func_041( self._id_01D0 ), "tag_rocket" ) > -1 )
        self _meth_8053( "tag_rocket" );
}

_id_6793( var_0, var_1 )
{
    [var_3, var_4] = _id_421A( "attachmodeltotag", var_0 );

    if ( !isdefined( var_3 ) )
        return;

    if ( isdefined( var_4 ) )
    {
        if ( self _meth_8445( var_4 ) == -1 )
            return;

        if ( _id_55BA( var_3, var_4 ) )
            return;
        else
            self attach( var_3, var_4 );
    }
    else
        self attach( var_3 );

    thread _id_6794( var_0, var_1, var_3, var_4 );
}

_id_6794( var_0, var_1, var_2, var_3 )
{
    if ( _func_0C1( self ) )
    {
        for (;;)
        {
            if ( !isdefined( self ) )
                return;

            if ( !isalive( self ) || !self _meth_8196() )
            {
                if ( 1 )
                {
                    var_4 = 500.0;
                    _id_A6E0( var_2, var_3, var_4 );
                }
                else
                    _id_801F( var_2, var_3 );

                return;
            }

            waitframe();
        }
    }
    else
    {

    }
}

_id_801F( var_0, var_1 )
{
    if ( isdefined( var_1 ) && _id_55BA( var_0, var_1 ) )
    {
        self detach( var_0, var_1 );
        return 1;
    }
    else if ( !isdefined( var_1 ) && _id_55BA( var_0, undefined ) )
    {
        self detach( var_0 );
        return 1;
    }

    return 0;
}

_id_55BA( var_0, var_1 )
{
    var_2 = self getattachsize();

    for ( var_3 = 0; var_3 < var_2; var_3++ )
    {
        var_4 = self getattachtagname( var_3 );
        var_5 = self getattachmodelname( var_3 );

        if ( isdefined( var_5 ) && var_5 == var_0 )
        {
            if ( !isdefined( var_1 ) && ( !isdefined( var_4 ) || var_4 == "TAG_ORIGIN" ) )
                return 1;

            if ( isdefined( var_4 ) && isdefined( var_1 ) && var_4 == var_1 )
                return 1;
        }
    }

    return 0;
}

_id_679A( var_0, var_1 )
{
    [var_3, var_4] = _id_421A( "deachmodelfromtag", var_0 );

    if ( !isdefined( var_3 ) )
        return;

    if ( isdefined( var_4 ) )
    {
        if ( self _meth_8445( var_4 ) == -1 )
            return;

        _id_801F( var_3, var_4 );
    }
    else
        _id_801F( var_3 );
}

_id_6799( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = undefined;
    [var_5, var_6] = _id_421A( "launchmodelfromtag", var_0 );

    if ( !isdefined( var_5 ) )
        return;

    if ( isdefined( var_6 ) )
    {
        if ( self _meth_8445( var_6 ) == -1 )
            return;
    }

    var_7 = 500.0;
    _id_A6E0( var_5, var_6, var_7 );
}

_id_A6E0( var_0, var_1, var_2 )
{
    var_3 = undefined;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;

    if ( isdefined( var_1 ) )
    {
        var_3 = self gettagorigin( var_1 );
        var_4 = self _meth_8181( var_1 );
    }
    else
    {
        var_3 = self.origin;
        var_4 = self.angles;
    }

    waitframe();

    if ( !isdefined( self ) )
        return;

    if ( isdefined( var_1 ) )
    {
        var_5 = self gettagorigin( var_1 );
        var_6 = self _meth_8181( var_1 );
    }
    else
    {
        var_5 = self.origin;
        var_6 = self.angles;
    }

    var_7 = var_3 - var_5;
    _id_6FA0( var_0, var_1, var_5, var_6, var_7, var_2 );
}

_id_6FA0( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( _id_801F( var_0, var_1 ) )
    {
        var_6 = vectornormalize( var_4 ) * var_5;
        var_7 = spawn( "script_model", var_2 );
        var_7 setmodel( var_0 );
        var_7.angles = var_3;
        var_8 = var_7 _meth_8090();
        var_7 _meth_82C5( var_8, var_6 );
    }
}

_id_67A6( var_0, var_1 )
{
    var_2 = undefined;
    var_3 = undefined;
    [var_5, var_6] = _id_421A( "dropmodelfromtag", var_0 );

    if ( !isdefined( var_5 ) )
        return;

    if ( isdefined( var_6 ) )
    {
        if ( self _meth_8445( var_6 ) == -1 )
            return;

        var_2 = self gettagorigin( var_6 );
        var_3 = self _meth_8181( var_6 );
    }
    else
    {
        var_2 = self.origin;
        var_3 = self.angles;
    }

    var_7 = ( 0, 0, -1 );
    var_8 = 5;
    _id_6FA0( var_5, var_6, var_2, var_3, var_7, var_8 );
}

_id_421A( var_0, var_1 )
{
    var_2 = strtok( var_1, "'" );
    var_3 = var_2[1];
    var_4 = var_2[3];
    return [ var_3, var_4 ];
}

_id_763D()
{
    waittillframeend;

    if ( !isdefined( level._id_80C5 ) )
        return;

    var_0[0] = "attachmodeltotag";

    foreach ( var_19, var_2 in level._id_80C5 )
    {
        foreach ( var_18, var_4 in var_2 )
        {
            if ( !_func_0C0( var_4 ) )
                var_4 = [ var_4 ];

            foreach ( var_6 in var_4 )
            {
                foreach ( var_16, var_8 in var_0 )
                {
                    var_9 = _func_2C7( var_6, var_8, 1 );

                    foreach ( var_11 in var_9 )
                    {
                        [var_13, var_14] = _id_421A( var_8, var_11["name"] );

                        if ( isdefined( var_13 ) )
                            precachemodel( var_13 );
                    }
                }
            }
        }
    }
}

_id_67D6( var_0, var_1 )
{
    var_2 = common_scripts\utility::_id_9462( var_0, "_" );

    if ( !isdefined( var_2 ) || var_2 == -1 )
        return;

    var_3 = getsubstr( var_0, var_2 + 1, 99999 );

    if ( !isdefined( var_3 ) )
        return;

    self setmodel( var_3 );
}

_id_67E3( var_0, var_1 )
{
    var_2 = strtok( var_0, "_;" );
    var_3 = var_2[1];
    var_4 = var_2[2];
    var_5 = var_2[3];

    if ( !isdefined( var_3 ) )
        return;

    var_6 = _func_0AD( var_3 );

    if ( isdefined( var_5 ) )
    {
        if ( _id_0321::_id_561B( var_5 ) )
        {
            var_5 = _func_0AD( var_5 );

            if ( isdefined( var_4 ) && var_4 == "frames" )
                var_5 = var_5 / 30.0;
        }
        else
            return;

        _func_0A1( _func_007(), var_6, var_5 );
    }
    else
        _func_008( var_6 );
}

_id_67C6( var_0, var_1 )
{
    var_2 = _id_430B( "playrumble_", var_0 );

    if ( isdefined( self ) )
        level.player _meth_809F( var_2 );
}

_id_67C7( var_0, var_1 )
{
    var_2 = _id_430B( "playrumbleloop_", var_0 );

    if ( isdefined( self ) )
        level.player _meth_80A0( var_2 );
}

_id_67E2( var_0, var_1 )
{
    var_2 = _id_430B( "stoprumble_", var_0 );

    if ( isdefined( self ) )
        level.player _meth_80A1( var_2 );
}

_id_67DF( var_0, var_1 )
{
    _func_1BD();
}

_id_67AB( var_0, var_1 )
{
    thread _id_67AC( var_0, var_1 );
}

_id_67AA( var_0, var_1 )
{
    thread _id_67AD( var_0, var_1, 1 );
}

_id_67A9( var_0, var_1 )
{
    thread _id_67AD( var_0, var_1, 0 );
}

_id_67AC( var_0, var_1 )
{
    var_2 = strtok( var_0, "_;" );
    var_3 = var_2[1];
    var_4 = var_2[2];
    var_5 = var_2[3];
    var_6 = var_2[4];

    if ( !isdefined( var_2[3] ) )
        return;

    var_3 = _func_0AD( var_3 );
    var_4 = _func_0AD( var_4 );
    var_5 = _func_0AD( var_5 );

    if ( isdefined( var_6 ) && var_6 == "frames" )
        var_3 = var_3 / 30.0;

    if ( isdefined( var_6 ) && var_6 == "frames" )
        var_4 = var_4 / 30.0;

    if ( isdefined( var_6 ) && var_6 == "frames" )
        var_5 = var_5 / 30.0;

    _id_30B4( var_3 );
    wait( var_4 );
    _id_30B5( var_5 );
}

_id_67AD( var_0, var_1, var_2 )
{
    var_3 = strtok( var_0, "_;" );
    var_4 = var_3[1];
    var_5 = var_3[2];

    if ( !isdefined( var_4 ) )
        return;

    var_6 = _func_0AD( var_4 );

    if ( isdefined( var_5 ) && var_5 == "frames" )
        var_6 = var_6 / 30.0;

    if ( var_2 )
        _id_30B4( var_6 );
    else
        _id_30B5( var_6 );
}

_id_30B4( var_0 )
{
    level.player notify( "do_fade_from_black" );
    level.player notify( "do_fade_to_black" );
    level.player endon( "do_fade_to_black" );

    if ( !isdefined( level.player._id_6772 ) )
    {
        level.player._id_6772 = _func_19B( level.player );
        level.player._id_6772 setshader( "black", 1280, 720 );
        level.player._id_6772._id_00C6 = "fullscreen";
        level.player._id_6772._id_01CA = "fullscreen";
    }

    if ( var_0 > 0 )
    {
        level.player._id_6772.alpha = 0.0;
        level.player._id_6772 fadeovertime( var_0 );
    }

    level.player._id_6772.alpha = 1.0;
    wait( var_0 );
}

_id_30B5( var_0 )
{
    level.player notify( "do_fade_from_black" );
    level.player notify( "do_fade_to_black" );
    level.player endon( "do_fade_from_black" );

    if ( !isdefined( level.player._id_6772 ) )
    {
        level.player._id_6772 = _func_19B( level.player );
        level.player._id_6772 setshader( "black", 1280, 720 );
        level.player._id_6772._id_00C6 = "fullscreen";
        level.player._id_6772._id_01CA = "fullscreen";
    }

    if ( var_0 > 0 )
    {
        level.player._id_6772.alpha = 1.0;
        level.player._id_6772 fadeovertime( var_0 );
    }

    level.player._id_6772.alpha = 0.0;
    wait( var_0 );
    level.player._id_6772 destroy();
}

_id_67B2( var_0, var_1 )
{
    var_2 = strtok( var_0, "_;" );
    var_3 = var_2[1];
    var_4 = var_2[2];
    var_5 = var_2[3];

    if ( !isdefined( var_3 ) )
        return;

    if ( var_3 == "reset" )
        var_3 = 65;
    else if ( var_3 == "vehicle" )
    {
        if ( !isdefined( level._id_67D3 ) )
            return;

        var_3 = level._id_67D3;
    }
    else if ( var_3 == "start" )
        return;
    else if ( var_3 == "end" )
        return;
    else if ( _id_0321::_id_561B( var_3 ) )
        var_3 = int( var_3 );
    else
        return;

    if ( isdefined( var_5 ) )
    {
        if ( _id_0321::_id_561B( var_5 ) )
        {
            var_5 = _func_0AD( var_5 );

            if ( isdefined( var_4 ) && var_4 == "mayaframes" )
                var_5 = var_5 / 30.0;
        }
        else if ( isdefined( var_5 ) )
            return;
    }
    else
        var_5 = 0.5;

    var_6 = level._id_0122 && ( common_scripts\utility::_id_562E( self.forcefovnotetrack ) && var_3 != 65 || common_scripts\utility::_id_562E( self.forcefovnotetrackalways ) );
    level.player _meth_8035( var_3, var_5, var_6 );
}

_id_67A7( var_0, var_1 )
{
    var_2 = strtok( var_0, "_;" );
    var_3 = var_2[1];
    var_4 = var_2[2];
    var_5 = var_2[3];

    if ( !isdefined( var_3 ) || !isdefined( var_4 ) || !isdefined( var_5 ) )
        return;

    _func_17F( var_3, var_4, level.player.origin, var_5 );
}

_id_0EC0( var_0, var_1 )
{
    var_2 = _func_2C7( var_0, var_1, 1 );

    if ( var_2.size > 0 )
        return 1;

    return 0;
}

_id_45B8( var_0 )
{
    foreach ( var_3, var_2 in anim._id_67D4 )
    {
        var_3 = _func_117( var_3 );

        if ( _func_2C6( var_0, var_3 ) )
            return anim._id_67D4[var_3];
    }

    var_4 = anim._id_67D0[var_0];
    return var_4;
}

_id_4AD9( var_0, var_1, var_2, var_3, var_4 )
{
    if ( _func_0C1( self ) && self.type == "dog" )
    {
        if ( _id_4ABB( var_0 ) )
            return;
    }

    if ( !isdefined( var_4 ) || !var_4 )
    {
        var_5 = getsubstr( var_0, 0, 3 );

        if ( var_5 == "ps_" )
        {
            var_6 = getsubstr( var_0, 3 );
            _id_6784( var_6 );
        }
    }

    var_7 = _id_45B8( var_0 );

    if ( isdefined( var_7 ) )
        return [[ var_7 ]]( var_0, var_1 );

    switch ( var_0 )
    {
        case "undefined":
        case "end":
            return var_0;
        case "finish":
            if ( _func_0C1( self ) )
                self _meth_813C();

            return var_0;
        case "finish early":
            if ( isdefined( self._id_0088 ) )
                return var_0;

            break;
        case "swish small":
            thread common_scripts\utility::_id_71A9( "melee_swing_small", self gettagorigin( "TAG_WEAPON_RIGHT" ) );
            break;
        case "swish large":
            thread common_scripts\utility::_id_71A9( "melee_swing_large", self gettagorigin( "TAG_WEAPON_RIGHT" ) );
            break;
        case "torso_mvmnt":
            thread common_scripts\utility::_id_71A9( "foly_mvmnt_cloth_npc", self.origin );
            break;
        case "rechamber":
            if ( animscripts\shg_asm\soldier\common\shared::_id_5608() )
                _id_6784( "weap_reload_shotgun_pump_npc" );

            if ( isdefined( self._id_0794 ) )
                self._id_0794._id_6650 = 0;

            break;
        case "no death":
            if ( isdefined( self._id_0794 ) )
                self._id_0794._id_6718 = 1;

            break;
        case "no pain":
            self._id_0016 = 0;
            break;
        case "allow pain":
            self._id_0016 = 1;
            break;
        case "allowdeath = true":
            self._id_0013 = 1;
            break;
        case "allowdeath = false":
            self._id_0013 = 0;
            break;
        case "anim_melee = \"right\"":
        case "anim_melee = right":
            if ( isdefined( self._id_0794 ) )
                self._id_0794._id_60F9 = "right";

            break;
        case "anim_melee = \"left\"":
        case "anim_melee = left":
            if ( isdefined( self._id_0794 ) )
                self._id_0794._id_60F9 = "left";

            break;
        case "swap taghelmet to tagleft":
            if ( isdefined( self.hatmodel ) )
            {
                if ( isdefined( self._id_4CAC ) )
                {
                    self detach( self._id_4CAC, "TAG_HELMETSIDE" );
                    self._id_4CAC = undefined;
                }

                self detach( self.hatmodel, "" );
                self attach( self.hatmodel, "TAG_WEAPON_LEFT" );
                self.hatmodel = undefined;
            }

            break;
        case "stop anim":
            _id_0321::_id_0E86();
            return var_0;
        case "break glass":
            level notify( "glass_break", self );
            break;
        case "break_glass":
            level notify( "glass_break", self );
            break;
        case "attach clip left":
            if ( animscripts\shg_asm\soldier\common\shared::_id_55FE() )
                _id_67CE();

            break;
        case "detach clip left":
            if ( animscripts\shg_asm\soldier\common\shared::_id_55FE() )
                _id_67CF();

            break;
        case "headtrack_on":
            _id_0290::_id_0AD2( 1 );
            break;
        case "headtrack_off":
            _id_0290::_id_0AD2( 0 );
            break;
        default:
            if ( isdefined( var_2 ) )
                return [[ var_2 ]]( var_0, var_3 );

            break;
    }
}

_id_322B( var_0, var_1, var_2 )
{
    for (;;)
    {
        self waittill( var_0, var_3 );

        if ( !isdefined( var_3 ) )
            var_3 = "undefined";

        var_4 = [[ var_1 ]]( var_3 );

        if ( isdefined( var_4 ) && var_4 )
            continue;

        var_5 = _id_4AD9( var_3, var_0 );

        if ( isdefined( var_5 ) )
            return var_5;
    }
}

_id_322C( var_0, var_1 )
{
    for (;;)
    {
        self waittill( var_0, var_2 );

        if ( !isdefined( var_2 ) )
            var_2 = "undefined";

        var_3 = _id_4AD9( var_2, var_0 );
        [[ var_1 ]]( var_2 );

        if ( isdefined( var_3 ) )
            return var_3;
    }
}

_id_3229( var_0, var_1, var_2, var_3 )
{
    animscripts\shared::_id_3222( var_0, var_2, var_3 );
}

_id_3223( var_0, var_1, var_2, var_3 )
{
    _id_3225( animscripts\shared::_id_3222, var_0, var_1, var_2, var_3 );
}

_id_3224( var_0, var_1, var_2, var_3 )
{
    _id_3225( ::_id_322B, var_0, var_1, var_2, var_3 );
}

_id_3225( var_0, var_1, var_2, var_3, var_4 )
{
    if ( isdefined( var_2 ) )
        self endon( var_2 );

    self endon( "killanimscript" );

    if ( !isdefined( var_4 ) )
        var_4 = "undefined";

    for (;;)
    {
        var_5 = gettime();
        var_6 = [[ var_0 ]]( var_1, var_3, var_4 );
        var_7 = gettime() - var_5;

        if ( var_7 < 0.05 )
        {
            var_5 = gettime();
            var_6 = [[ var_0 ]]( var_1, var_3, var_4 );
            var_7 = gettime() - var_5;

            if ( var_7 < 0.05 )
                wait( 0.05 - var_7 );
        }
    }
}

_id_322D( var_0, var_1, var_2, var_3 )
{
    var_4 = spawnstruct();
    var_4 thread _id_3227( var_1 );
    _id_322A( ::_id_3229, var_0, var_2, var_3, var_4 );
}

_id_3226( var_0, var_1, var_2, var_3 )
{
    var_4 = spawnstruct();
    var_4 thread _id_3227( var_0 );
    _id_322A( ::_id_3223, var_1, var_2, var_3, var_4 );
}

_id_3228( var_0, var_1, var_2, var_3 )
{
    var_4 = spawnstruct();
    var_4 thread _id_3227( var_0 );
    _id_322A( ::_id_3224, var_1, var_2, var_3, var_4 );
}

_id_322A( var_0, var_1, var_2, var_3, var_4 )
{
    var_4 endon( "stop_notetracks" );
    [[ var_0 ]]( var_1, undefined, var_2, var_3 );
}

_id_3227( var_0 )
{
    wait( var_0 );
    self notify( "stop_notetracks" );
}

_id_749C( var_0, var_1 )
{
    if ( isdefined( self._id_74A0 ) )
        self thread [[ self._id_74A0 ]]( var_0, var_1 );
    else
    {
        if ( !_func_0C1( self ) )
        {
            _id_6784( "step_run_default" );
            return;
        }

        var_2 = _id_424C();
        var_3 = undefined;

        if ( !isdefined( self._id_00B5 ) )
        {
            if ( !isdefined( self._id_5BA4 ) )
            {
                self _meth_8075( var_2, "default" );
                return;
            }

            var_3 = self._id_5BA4;
        }
        else
        {
            var_3 = self._id_00B5;
            self._id_5BA4 = self._id_00B5;
        }

        var_4 = "J_Ball_RI";
        var_5 = 180;

        if ( var_0 )
        {
            var_4 = "J_Ball_LE";
            var_5 = 0;
        }

        var_6 = self gettagorigin( var_4 );
        var_7 = self _meth_8181( var_4 );
        var_8 = self.angles;
        var_9 = bullettrace( var_6 + ( 0, 0, 16 ), var_6 + ( 0, 0, -16 ), 0 );

        if ( var_9["fraction"] < 1 && var_9["fraction"] > 0 && var_9["surfacetype"] != "none" )
        {
            var_3 = var_9["surfacetype"];
            var_6 = var_9["position"];
            var_8 = vectortoangles( var_9["normal"] );
            var_8 = var_8 + ( 90, 0, 0 );
            var_8 = ( var_8[0], var_7[1] + var_5, var_8[2] );
        }

        self _meth_8075( var_2, var_3 );

        if ( var_1 )
        {
            if ( ![[ anim._id_6C19 ]]( var_4, var_3, var_6, var_8 ) )
            {
                _id_749E( var_4, var_3, var_6, var_8 );
                return;
            }

            return;
        }

        if ( ![[ anim._id_6C1B ]]( var_4, var_3, var_6, var_8 ) )
            _id_749D( var_4, var_3, var_6, var_8 );
    }
}

_id_749D( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( anim._id_6C1A[var_1] ) )
        return 0;

    if ( !isdefined( var_2 ) )
        var_2 = self gettagorigin( var_0 );

    if ( !isdefined( var_3 ) )
        var_3 = self.angles;

    var_4 = anglestoforward( var_3 );
    var_5 = var_4 * -1;
    var_6 = anglestoup( var_3 );
    playfx( level._effect["step_" + var_1], var_2, var_6, var_5 );
    return 1;
}

_id_749E( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( anim._id_6C1C[var_1] ) )
        return 0;

    if ( !isdefined( var_2 ) )
        var_2 = self gettagorigin( var_0 );

    if ( !isdefined( var_3 ) )
        var_3 = self.angles;

    var_4 = anglestoforward( var_3 );
    var_5 = var_4 * -1;
    var_6 = anglestoup( var_3 );
    playfx( level._effect["step_small_" + var_1], var_2, var_6, var_5 );
    return 1;
}

_id_8B23()
{
    waittillframeend;

    if ( _id_0290::_id_0AAE() )
    {
        var_0 = _id_0290::_id_0AA4();

        if ( isdefined( self ) && gettime() > var_0 )
            _id_0290::_id_0A80( self._id_8B16 );

        {

        }
    }
}

_id_3BD0()
{

}

_id_67AF( var_0, var_1 )
{
    if ( _id_0290::_id_0AAE() )
        _id_0290::_id_0A80();
}
