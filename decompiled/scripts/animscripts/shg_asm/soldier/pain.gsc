// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );

    if ( animscripts\shg_asm\blackboard::_id_1772( "in_smoke_behavior" ) )
        animscripts\shg_asm\soldier\move::_id_3BA9();

    animscripts\shg_asm\blackboard::_id_177A( 0, "check_state_cache", [] );
    animscripts\shg_asm\blackboard::_id_177A( 0, "grenade_drop", undefined );

    if ( !isdefined( self._id_66F5 ) )
        animscripts\face::_id_8078( "pain" );

    _id_0293::_id_7499( "pain" );
    var_0 = animscripts\shg_asm\soldier\common\shared::_id_427F( self._id_0065 );
    var_1 = animscripts\shg_asm\asm_interface::_id_104A();

    if ( var_1 == "casual_stand" )
        var_1 = "exposed";
    else if ( var_1 == "casual_crouch" )
        var_1 = "exposed_crouch";
    else if ( animscripts\shg_asm\soldier\common\shared::_id_559F() )
        var_1 = "exposed";
    else if ( self._id_018C != "none" )
        var_1 = "exposed";
    else if ( self._id_013A == "turret/_turret_ai" )
    {
        if ( self._id_0794._id_7587 == "crouch" )
            var_1 = "turret_crouch";
        else
            var_1 = "turret_stand";
    }
    else if ( self._id_0794._id_64B0 != "stop" )
    {
        var_1 = "run_forward";

        if ( length( self._id_01C9 ) < 80 )
            var_1 = "exposed";

        var_2 = self _meth_8578();

        if ( var_2 > 0 && var_2 < 128 )
            var_1 = "exposed";

        var_3 = animscripts\shg_asm\soldier\common\shared::_id_42CC();

        if ( var_3 == "walk" )
            var_1 = "exposed";
    }
    else
        var_1 = animscripts\shg_asm\asm_interface::_id_1077( var_1, [ "_lean", "_aim" ] );

    if ( _id_2174( var_0, var_1, self._id_0066 ) )
    {
        _id_0321::_id_2F19();
        _id_30C1( var_1 );

        if ( _id_1F12() )
        {
            var_4 = "dying_back_grenade_death";
            animscripts\shg_asm\asm_interface::_id_106A( var_4 );
            animscripts\shg_asm\asm_interface::_id_107D( var_4 );
            thread _id_30BB();
            animscripts\shg_asm\asm_interface::_id_1080( var_4 );
            return;
        }

        self _meth_805A( self.origin, self._id_0063 );
        return;
    }

    var_5 = undefined;
    var_6 = var_1 + "_pain";
    var_7 = animscripts\shg_asm\soldier\common\shared::_id_427E( self._id_006D );

    if ( isdefined( self._id_0066 ) && animscripts\shg_asm\soldier\common\shared::_id_553F( self._id_0066 ) )
        var_5 = "exposed_burn";
    else if ( ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_6 ) || animscripts\shg_asm\soldier\common\shared::_id_5617( var_6 ) ) && self._id_0794._id_7587 == "stand" && isdefined( self._id_0063 ) )
    {
        var_8 = vectortoangles( self._id_0063.origin - self.origin );
        var_9 = _func_0AE( _func_0DD( var_8[1] - self.angles[1] ) );

        if ( var_9 > 60 )
        {
            if ( animscripts\shg_asm\soldier\common\shared::_id_5615( var_6 ) )
                var_6 = "exposed_idle_pain";
            else if ( animscripts\shg_asm\soldier\common\shared::_id_5617( var_6 ) && ( !isdefined( self._id_0098 ) || !self._id_0098 ) )
            {
                if ( isdefined( self._id_9EDD ) && self._id_9EDD _meth_869C() )
                {
                    var_6 = "exposed_idle_pain";
                    animscripts\turret\_turret_ai::_id_9EDE();
                }
            }
        }
    }

    if ( !isdefined( var_5 ) )
    {
        var_5 = var_6 + "_" + var_0 + "_" + var_7;

        if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_5 ) )
            var_5 = var_6 + "_" + var_0;

        if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_5 ) )
        {
            var_10 = animscripts\shg_asm\soldier\common\shared::_id_9471( var_0 );
            var_5 = var_6 + "_" + var_10;
        }

        if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_5 ) )
            var_5 = var_6 + "_" + var_7;

        if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_5 ) )
            var_5 = var_6;

        if ( !animscripts\shg_asm\soldier\common\shared::_id_2140( var_5 ) )
        {
            var_11 = animscripts\shg_asm\soldier\common\shared::_id_4142();
            var_5 = var_11 + "_pain";
        }
    }

    var_1 = animscripts\shg_asm\asm_interface::_id_104B();

    if ( var_1 != var_5 )
    {
        var_12 = undefined;

        if ( animscripts\shg_asm\soldier\common\shared::_id_5636() )
            var_12 = 1;

        if ( var_5 == "exposed_burn" )
            animscripts\shg_asm\asm_interface::_id_103F( var_5, [ animscripts\shg_asm\soldier\common\shared::_id_3B9E, 1 ], 1 );

        if ( issubstr( var_5, "run_forward_pain" ) )
        {
            var_13 = 0;

            switch ( var_1 )
            {
                case "run_combat_backward":
                    var_13 = 180;
                    break;
                case "run_combat_left":
                    var_13 = -90;
                    break;
                case "run_combat_right":
                    var_13 = 90;
                    break;
            }

            if ( _func_0AE( var_13 ) > 0 )
                self _meth_81C2( self.origin, self.angles + ( 0, var_13, 0 ), 10, 1 );
        }

        animscripts\shg_asm\asm_interface::_id_1043( var_5 );
        animscripts\shg_asm\asm_interface::_id_107D( var_5 );
        _id_6A91();
        var_14 = animscripts\shg_asm\soldier\combat::_id_4185();

        if ( isdefined( var_14 ) )
        {
            if ( !animscripts\shg_asm\soldier\common\shared::_id_5615( var_5 ) )
            {
                var_15 = animscripts\shg_asm\soldier\common\shared::_id_4249( var_14 );
                var_16 = var_14.angles[1] + animscripts\shg_asm\soldier\common\shared::_id_4062( var_15 )[1];
                self _meth_818E( "face angle", var_16 );

                if ( !animscripts\shg_asm\soldier\common\shared::_id_55B8() )
                {
                    if ( issubstr( var_5, "_lean_pain" ) || issubstr( var_5, "_aim_pain" ) )
                        childthread animscripts\shg_asm\soldier\common\shared::_id_5C7F( var_5, var_15, var_14 );
                }
            }
        }
    }

    animscripts\shg_asm\soldier\common\shared::_id_A650( var_5 );
}

_id_30BB()
{
    var_0 = undefined;

    for (;;)
    {
        self waittill( "anim_notetrack", var_1 );

        switch ( var_1 )
        {
            case "grenade_right":
            case "grenade_left":
                var_2 = _func_041( self._id_00B4 );
                var_0 = spawn( "script_model", self.origin );
                var_0 setmodel( var_2 );
                var_0 _meth_8055( self, "TAG_INHAND", ( 0, 0, 0 ), ( 0, 0, 0 ) );
                var_0._id_699A = _func_2E2( var_0.origin, ( 64, 64, 64 ), ( 0, 0, 0 ) );
                animscripts\shg_asm\blackboard::_id_177C( "grenade_drop", var_0 );
                self._id_3E25 = 1;
                break;
            case "grenade_fire":
                self _meth_8040( var_0.origin, var_0.origin, 0, 0 );
                _func_2E4( var_0._id_699A );
                var_0 delete();
                break;
            case "headtrack_on":
                if ( isdefined( self._id_0088 ) && isplayer( self._id_0088 ) )
                    animscripts\shg_asm\soldier\common\shared::_id_8516( 1, "last_stand_grenade_death" );

                break;
            case "finish":
            case "end":
                return;
        }
    }
}

_id_30C1( var_0 )
{
    self._id_55A2 = 1;
    level animscripts\shg_asm\blackboard::_id_177C( "next_crawling_pain_time", gettime() + 3000 );
    level animscripts\shg_asm\blackboard::_id_177C( "next_crawling_pain_time_from_leg_damage", gettime() + 3000 );
    thread _id_7D2F();
    self.health = 1;
    self._id_0016 = 0;
    self._id_00B3 = 0;
    var_1 = var_0 + "_to_dying_crawl";
    var_2 = "dying_stand_2_back";
    _id_6A91();
    _id_02A8::_id_2A56( "act_laststand", self.team == "allies" );
    var_3 = self._id_0794._id_7587 == "stand" && _func_0A3( 1 ) <= 0.3;
    var_4 = 1;

    if ( var_3 )
        var_5 = var_2;
    else
    {
        var_4 = -1;
        var_5 = var_1;
    }

    animscripts\shg_asm\asm_interface::_id_1043( var_5 );
    childthread _id_30D9();
    animscripts\shg_asm\asm_interface::_id_1080( var_5 );
    var_6 = _id_1F12();
    var_7 = "dying_crawl";
    var_8 = !var_3 && !var_6 && animscripts\shg_asm\asm_interface::_id_1057( var_7 );

    if ( var_8 )
    {
        thread animscripts\shared::_id_351A();
        animscripts\shg_asm\asm_interface::_id_107A( "end" );
        var_9 = _func_0A4( 0, 2 );
        var_10 = 0;

        while ( var_10 < var_9 )
        {
            if ( animscripts\shg_asm\asm_interface::_id_1057( var_7 ) )
            {
                animscripts\shg_asm\asm_interface::_id_107A( "end" );
                var_10++;
                continue;
            }

            break;
        }
    }

    if ( _id_373C( anglestoforward( self.angles ) * var_4 ) )
    {
        var_11 = "dying_crawl_back";
        var_12 = !var_6 && animscripts\shg_asm\asm_interface::_id_1057( var_11 );

        if ( var_12 )
        {
            animscripts\shg_asm\asm_interface::_id_106A( var_11 );
            var_4 = 1;
            _id_2B6B();

            while ( _id_8B5E() )
            {
                if ( animscripts\shg_asm\asm_interface::_id_1057( var_11 ) )
                {
                    animscripts\shg_asm\asm_interface::_id_107A( "end" );
                    continue;
                }

                break;
            }
        }
        else
        {
            var_13 = "dying_back_aim";
            var_0 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( var_13 != var_0 )
            {
                animscripts\shg_asm\asm_interface::_id_106A( var_13 );
                animscripts\shg_asm\asm_interface::_id_107D( var_13 );
            }
        }

        var_14 = _func_0A4( 4000, 20000 );

        if ( var_6 )
            var_14 = _func_0A4( 2000, 4000 );

        animscripts\shg_asm\blackboard::_id_177A( 0, "last_stand_desire_time_of_death", gettime() + var_14 );
        animscripts\shg_asm\soldier\common\shared::_id_7B7F();
        var_15 = 8000;
        var_16 = gettime() + var_15;

        while ( _id_8B7F( var_4 ) )
        {
            waitframe();

            if ( animscripts\shg_asm\soldier\common\shared::_id_40E7() <= 0 )
            {
                animscripts\shg_asm\soldier\common\shared::_id_7B7F();
                var_17 = "dying_back_reload";
                animscripts\shg_asm\asm_interface::_id_106A( var_17 );
                animscripts\shg_asm\asm_interface::_id_1080( var_17 );
                continue;
            }

            if ( gettime() > var_16 )
            {
                var_16 = gettime() + var_15;
                var_17 = "dying_back_twitch";
                animscripts\shg_asm\asm_interface::_id_106A( var_17 );
                animscripts\shg_asm\asm_interface::_id_1080( var_17 );
                continue;
            }
        }
    }
}

_id_7D2F()
{
    self endon( "death" );
    wait 1.0;

    if ( isdefined( level.player ) && distancesquared( self.origin, level.player.origin ) < 1048576 )
    {
        level animscripts\shg_asm\blackboard::_id_177C( "num_deaths_until_crawling_pain", _func_0A4( 10, 30 ) );
        level animscripts\shg_asm\blackboard::_id_177C( "next_crawling_pain_time", gettime() + _func_0A4( 15000, 60000 ) );
    }
    else
    {
        level animscripts\shg_asm\blackboard::_id_177C( "num_deaths_until_crawling_pain", _func_0A4( 5, 12 ) );
        level animscripts\shg_asm\blackboard::_id_177C( "next_crawling_pain_time", gettime() + _func_0A4( 5000, 25000 ) );
    }

    level animscripts\shg_asm\blackboard::_id_177C( "next_crawling_pain_time_from_leg_damage", gettime() + _func_0A4( 7000, 13000 ) );
}

_id_8B5E()
{
    if ( animscripts\shg_asm\blackboard::_id_1772( "last_stand_num_crawls" ) <= 0 )
        return 0;

    animscripts\shg_asm\blackboard::_id_1771( "last_stand_num_crawls" );
    return 1;
}

_id_2B6B()
{
    animscripts\shg_asm\blackboard::_id_177A( 0, "last_stand_num_crawls", _func_0A4( 1, 3 ) );
}

_id_30D9()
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
            case "fire":
                animscripts\shg_asm\soldier\common\aim_and_fire::_id_30E5();
                break;
            case "fire_spray":
                self _meth_81E7();
                break;
            case "pistol_pickup":
                animscripts\shared::_id_7008( self._id_8C3C, "right" );
                break;
        }
    }
}

_id_0B6F()
{
    var_0 = self._id_0088 _meth_8091();
    var_1 = self.angles;
    var_2 = vectortoangles( var_0 - self _meth_81B3() );
    var_3 = _func_0AE( _func_0DD( var_1[1] - var_2[1] ) );

    if ( var_3 > 35 )
    {
        if ( distancesquared( self geteye(), var_0 ) > 4096 || var_3 > 45 )
            return 0;
    }

    return _func_0AE( _func_0DD( var_1[0] - var_2[0] ) ) <= 30;
}

_id_373C( var_0 )
{
    if ( !isdefined( self._id_0088 ) )
        return 0;

    var_1 = self._id_0088 _meth_8091();
    var_2 = vectornormalize( var_1 - self geteye() );
    var_3 = vectordot( var_2, var_0 );
    return _func_0AE( var_3 ) > 0.5;
}

_id_8B7F( var_0 )
{
    if ( !_id_373C( anglestoforward( self.angles ) * var_0 ) )
        return 0;

    foreach ( var_2 in level.players )
    {
        if ( distancesquared( self.origin, var_2.origin ) > 722500 )
            return 0;
    }

    return gettime() < animscripts\shg_asm\blackboard::_id_1772( "last_stand_desire_time_of_death" );
}

_id_2174( var_0, var_1, var_2 )
{
    if ( self._id_0068 || self._id_0076 || common_scripts\utility::_id_562E( self._id_0794._id_2F8D ) )
        return 0;

    if ( self.team == "allies" )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_553F( var_2 ) )
        return 0;

    if ( var_1 == "burn_walk" || var_1 == "smoke_walk" )
        return 0;

    if ( animscripts\shg_asm\blackboard::_id_1772( "force_last_stand" ) == 1 )
        return 1;

    if ( var_1 != "exposed" )
        return 0;

    if ( self._id_01D0 == self._id_8C3C && self._id_01D0 != "none" )
        return 0;

    if ( self._id_018C != "none" )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_557F() || animscripts\shg_asm\soldier\common\shared::_id_55B8() )
        return 0;

    foreach ( var_4 in level.players )
    {
        var_5 = distancesquared( self.origin, var_4.origin );

        if ( var_5 < 30625 )
            return 0;

        if ( var_5 > 722500 )
            return 0;
    }

    var_7 = var_0 == "left_leg" || var_0 == "right_leg";
    var_8 = _func_0AF( 40, 0.4 * self.maxhealth );

    if ( var_7 && self.health < var_8 )
    {
        if ( gettime() < level animscripts\shg_asm\blackboard::_id_1772( "next_crawling_pain_time_from_leg_damage" ) )
            return 0;
    }
    else
    {
        if ( level animscripts\shg_asm\blackboard::_id_1772( "num_deaths_until_crawling_pain" ) > 0 )
            return 0;

        if ( gettime() < level animscripts\shg_asm\blackboard::_id_1772( "next_crawling_pain_time" ) )
            return 0;
    }

    return 1;
}

_id_0085()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    _id_0293::_id_9400();
    animscripts\shg_asm\soldier\common\shared::_id_8516( 0, "last_stand_grenade_death" );
    var_0 = animscripts\shg_asm\blackboard::_id_1772( "grenade_drop" );

    if ( isdefined( var_0 ) )
    {
        self _meth_8040( var_0.origin + ( 0, 0, 10 ), var_0.origin, 3, 0 );
        _func_2E4( var_0._id_699A );
        var_0 delete();
    }

    if ( isdefined( self._id_9EDD ) )
    {
        var_1 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( issubstr( var_1, "turret" ) && !animscripts\shg_asm\soldier\move::_id_55A4() )
        {
            if ( self._id_9EDD _meth_869C() )
                animscripts\turret\_turret_ai::_id_9EDE();
            else
            {
                var_2 = 0;

                if ( !isdefined( self.grenade ) )
                    var_2 = self _meth_8189( self._id_9EDD );
                else
                    animscripts\turret\_turret_ai::_id_9EDE();
            }
        }
        else
            animscripts\turret\_turret_ai::_id_9EDE();
    }

    if ( animscripts\shg_asm\soldier\common\shared::_id_55B8() )
    {
        var_3 = animscripts\shg_asm\asm_interface::_id_104F();

        if ( issubstr( var_3, "cover_stand_aim_pain" ) )
        {
            var_4 = "cover_stand_aim";
            animscripts\shg_asm\asm_interface::_id_1043( var_4 );
        }
        else if ( issubstr( var_3, "cover_crouch_aim_pain" ) )
        {
            var_4 = "cover_crouch_aim";
            animscripts\shg_asm\asm_interface::_id_1043( var_4 );
        }
    }

    animscripts\shg_asm\asm_interface::_id_103B();
}

_id_6A91()
{
    self _meth_818D( "gravity" );
    self _meth_818E( "face angle", self.angles[1] );
}

_id_1F12()
{
    if ( self.team == "axis" && isdefined( self._id_0088 ) && animscripts\shg_asm\soldier\common\shared::_id_4159() < 320 && self _meth_81CE( self._id_0088, self.origin, 224, 1 ) )
        return 1;

    return 0;
}
