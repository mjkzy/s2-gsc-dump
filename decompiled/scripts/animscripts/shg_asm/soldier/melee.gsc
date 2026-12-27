// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_4216( var_0, var_1 )
{
    if ( var_0.type == "dog" )
    {
        var_2 = var_0 animscripts\shg_asm\asm_interface::_id_1068( [ "melee_dog_attack" ] );
        var_2 = var_1 animscripts\shg_asm\asm_interface::_id_1068( [ "melee_dog_defend" ], var_2 );
        return [ "melee_dog_attack", "melee_dog_defend" ];
    }

    var_3 = 0;

    if ( var_0._id_018C == "none" && var_1._id_018C == "none" )
    {
        var_4 = _func_0CB( var_1.team );
        var_5 = 0;

        foreach ( var_7 in var_4 )
        {
            if ( var_7 == var_1 )
                continue;

            if ( distancesquared( var_7.origin, var_1.origin ) > 65536 )
                continue;

            if ( !var_7 _meth_81BA( var_0, 1 ) )
                continue;

            var_5++;
        }

        if ( var_5 < 2 )
            var_3 = var_1 _id_2141( var_0 );
    }

    if ( var_3 )
    {
        if ( var_0.team == "axis" )
        {
            var_2 = var_0 animscripts\shg_asm\asm_interface::_id_1068( [ "melee_ai_wrestle_attack", "melee_ai_wrestle_attack_death" ] );
            var_2 = var_1 animscripts\shg_asm\asm_interface::_id_1068( [ "melee_ai_wrestle_defend", "melee_ai_wrestle_defend_survive" ], var_2 );
            return [ "melee_ai_wrestle_attack", "melee_ai_wrestle_defend" ];
        }

        if ( var_0.team == "allies" )
        {
            var_2 = var_0 animscripts\shg_asm\asm_interface::_id_1068( [ "melee_ally_ai_wrestle_attack", "melee_ally_ai_wrestle_attack_survive" ] );
            var_2 = var_1 animscripts\shg_asm\asm_interface::_id_1068( [ "melee_ally_ai_wrestle_defend", "melee_ally_ai_wrestle_defend_death" ], var_2 );
            return [ "melee_ally_ai_wrestle_attack", "melee_ally_ai_wrestle_defend" ];
        }
    }

    var_2 = var_0 animscripts\shg_asm\asm_interface::_id_1068( [ "melee_ai_attack" ] );
    var_2 = var_1 animscripts\shg_asm\asm_interface::_id_1068( [ "melee_ai_defend" ], var_2 );
    return [ "melee_ai_attack", "melee_ai_defend" ];
}

_id_116D()
{
    self endon( "killanimscript" );
    self endon( "stop_melee" );
    animscripts\shg_asm\blackboard::_id_177A( 0, "prop_ent", undefined );

    if ( !isdefined( self._id_0088 ) )
        return;

    var_0 = "run_forward";
    var_1 = _id_4213();
    self._id_6A46 = self._id_014B;
    self._id_6A27 = self._id_0016;
    _id_02A8::_id_2A56( "act_melee", self.team == "allies" );

    if ( isplayer( var_1 ) )
    {
        self _meth_86A1( 0 );

        if ( animscripts\shg_asm\soldier\common\shared::_id_4159() >= 96 )
        {
            animscripts\shg_asm\asm_interface::_id_106F( 1.4 );
            var_2 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( self._id_0794._id_64B0 == "stop" )
            {
                animscripts\shg_asm\common\move_common::_id_30B0( 0, self._id_0088.origin );
                animscripts\shg_asm\asm_interface::_id_107A( "code_move" );
            }
            else if ( var_2 != var_0 )
                animscripts\shg_asm\asm_interface::_id_1043( var_0 );

            _id_6A90( var_1 );
            var_3 = animscripts\shg_asm\soldier\common\shared::_id_4215();
            var_4 = 0;

            for (;;)
            {
                if ( !_id_8B64( var_3, var_1, 1 ) )
                    break;

                if ( animscripts\shg_asm\soldier\common\shared::_id_4159() < 96 )
                    break;

                if ( var_4 >= 4 )
                    break;

                waitframe();
                var_4 = var_4 + 0.05;
            }
        }

        var_2 = animscripts\shg_asm\asm_interface::_id_104B();

        if ( var_2 == "prone" )
        {
            var_5 = "exposed_crouch_idle";
            animscripts\shg_asm\asm_interface::_id_106A( var_5 );
            animscripts\shg_asm\asm_interface::_id_107D( var_5 );
            var_2 = animscripts\shg_asm\asm_interface::_id_104B();
        }

        if ( var_2 != var_0 )
            animscripts\shg_asm\asm_interface::_id_1043( var_0 );

        _id_6A90( var_1 );
        animscripts\shg_asm\asm_interface::_id_106E();

        if ( _id_8B64( 96, var_1, 1 ) )
        {
            var_6 = "melee_player_loop";
            animscripts\shg_asm\asm_interface::_id_106A( var_6 );
            animscripts\shg_asm\asm_interface::_id_107D( var_6 );
            _id_6A90( var_1 );
            childthread _id_1161( var_1 );
            animscripts\shg_asm\asm_interface::_id_107A( "stop" );

            for (;;)
            {
                if ( !_id_8B64( 96, var_1, 1 ) )
                    break;

                _id_6A90( var_1 );
                waitframe();
            }
        }

        animscripts\shg_asm\blackboard::_id_177C( "next_melee_player_time", gettime() + 6000 );
        animscripts\shg_asm\asm_interface::_id_106A( "exposed" );
        animscripts\shg_asm\asm_interface::_id_107D( "exposed" );
    }
    else if ( _func_0C1( var_1 ) )
    {
        if ( animscripts\shg_asm\soldier\common\shared::_id_4159() >= 64 )
        {
            animscripts\shg_asm\asm_interface::_id_106F( 1.4 );
            var_2 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( self._id_0794._id_64B0 == "stop" && self.type != "dog" )
            {
                animscripts\shg_asm\common\move_common::_id_30B0( 0, self._id_0088.origin );
                animscripts\shg_asm\asm_interface::_id_107A( "code_move" );
            }
            else if ( var_2 != var_0 )
                animscripts\shg_asm\asm_interface::_id_1043( var_0 );

            _id_6A90( var_1 );
            var_4 = 0;

            for (;;)
            {
                if ( !_id_8B63( 96, var_1, 1 ) )
                    break;

                if ( animscripts\shg_asm\soldier\common\shared::_id_4159() < 64 )
                    break;

                if ( var_4 >= 2 )
                    break;

                _id_6A90( var_1 );
                waitframe();
                var_4 = var_4 + 0.05;
            }
        }

        animscripts\shg_asm\asm_interface::_id_106E();

        if ( _id_8B63( 64, var_1, 1 ) )
        {
            var_1._id_6A46 = var_1._id_014B;
            var_1._id_6A27 = var_1._id_0016;
            var_1._id_014B = 0;
            var_1._id_0016 = 0;
            self._id_014B = 0;
            self._id_0016 = 0;
            var_1 _meth_8195( ::_id_2C2A, ::_id_2C0E, "melee" );
            var_1 endon( "killanimscript" );
            _id_6A90( var_1 );
            var_6 = "exposed_idle";

            if ( self.type == "dog" )
                var_6 = "exposed";

            if ( animscripts\shg_asm\asm_interface::_id_104B() != var_6 )
                animscripts\shg_asm\asm_interface::_id_1043( var_6 );

            waitframe();
            var_7 = var_1 animscripts\shg_asm\blackboard::_id_1772( "melee_state" );

            if ( var_1 animscripts\shg_asm\asm_interface::_id_104B() != var_7 )
                var_1 animscripts\shg_asm\asm_interface::_id_107D( var_7 );

            _id_6A90( var_1 );
            thread _id_2BF4( var_1 );
            var_6 = animscripts\shg_asm\blackboard::_id_1772( "melee_state" );
            animscripts\shg_asm\asm_interface::_id_106A( var_6 );
            animscripts\shg_asm\asm_interface::_id_107D( var_6 );
            childthread _id_1161( var_1 );
            animscripts\shg_asm\asm_interface::_id_1081( var_6, "melee_interrupt" );
        }
    }
    else
    {

    }
}

_id_2BF4( var_0 )
{
    var_0 waittill( "killanimscript" );

    if ( !isalive( var_0 ) && isdefined( var_0._id_0063 ) && var_0._id_0063 != self )
        self notify( "melee_interrupt" );
}

_id_116B()
{
    _id_0940( self, self._id_0088 );

    if ( _func_0C1( self._id_0088 ) )
    {
        [var_1, var_2] = _id_4216( self, self._id_0088 );
        animscripts\shg_asm\blackboard::_id_177C( "melee_state", var_1 );
        self._id_0088 animscripts\shg_asm\blackboard::_id_177C( "melee_state", var_2 );
    }
}

_id_1166()
{
    self _meth_8057();
    self _meth_86A1( 1 );
    self._id_014B = self._id_6A46;
    self._id_0016 = self._id_6A27;
    self _meth_818D( "gravity" );
    self _meth_818E( "face angle", self.angles[1] );
    animscripts\shg_asm\asm_interface::_id_106E();
    var_0 = _id_4213();
    _id_7C9B( self );
    self._id_002F = 0;
    var_1 = animscripts\shg_asm\blackboard::_id_1772( "melee_state" );

    if ( !isalive( self ) && var_1 == "melee_ai_wrestle_attack" )
        self._id_2A9B = animscripts\shg_asm\asm_interface::_id_1046( "melee_ai_wrestle_attack_death" );
    else if ( var_1 == "melee_ally_ai_wrestle_attack" )
    {
        if ( isalive( self ) )
        {
            var_2 = animscripts\shg_asm\asm_interface::_id_104B();

            if ( var_2 == var_1 && !animscripts\shg_asm\asm_interface::_id_105D( "survive", 1 ) )
            {
                var_2 = animscripts\shg_asm\asm_interface::_id_104B();
                var_3 = "exposed_idle";

                if ( animscripts\shg_asm\asm_interface::_id_105D( "anim_pose", 1 ) )
                    var_3 = "melee_ally_ai_wrestle_attack_survive";

                if ( var_2 != var_3 )
                    animscripts\shg_asm\asm_interface::_id_1043( var_3, 0.5 );
            }
        }
        else
            self._id_3E25 = 1;
    }
    else if ( !isalive( var_0 ) && isdefined( var_0._id_0063 ) && var_0._id_0063 != self )
    {
        var_2 = animscripts\shg_asm\asm_interface::_id_104B();
        var_3 = "exposed_idle";

        if ( var_2 != var_3 )
            animscripts\shg_asm\asm_interface::_id_1043( var_3, 0.5 );
    }

    var_4 = animscripts\shg_asm\blackboard::_id_1772( "prop_ent" );

    if ( isdefined( var_4 ) )
        _id_7782( var_4 );

    animscripts\shg_asm\blackboard::_id_177C( "melee_state", "none" );
    animscripts\shg_asm\asm_interface::_id_103B();
}

_id_2C2A()
{
    self endon( "killanimscript" );
    var_0 = _id_4213();

    if ( !isdefined( var_0 ) )
        return;

    var_0 endon( "killanimscript" );
    animscripts\shg_asm\blackboard::_id_177A( 0, "prop_ent", undefined );
    self _meth_818D( "gravity" );
    self _meth_818E( "face point", var_0.origin );
    var_1 = animscripts\shg_asm\asm_interface::_id_104B();
    var_2 = "exposed_idle";

    if ( var_1 != var_2 )
    {
        animscripts\shg_asm\asm_interface::_id_1043( var_2, 0.5 );
        animscripts\shg_asm\asm_interface::_id_107D( var_2 );
    }

    waitframe();
    self _meth_818E( "face current" );
    var_2 = animscripts\shg_asm\blackboard::_id_1772( "melee_state" );
    animscripts\shg_asm\asm_interface::_id_106A( var_2 );
    animscripts\shg_asm\asm_interface::_id_107D( var_2 );
    self._id_3E25 = 1;

    if ( !self._id_0068 )
        self.health = 10;

    childthread _id_2BF9();
    animscripts\shg_asm\asm_interface::_id_1080( var_2 );
    self _meth_8028();
    self _meth_805A( var_0.origin, var_0 );
}

_id_2C0E()
{
    self._id_014B = self._id_6A46;
    self._id_0016 = self._id_6A27;
    var_0 = animscripts\shg_asm\blackboard::_id_1772( "melee_state" );

    if ( self._id_015D != "scripted" )
    {
        if ( isalive( self ) )
        {
            if ( var_0 == "melee_ai_wrestle_defend" || var_0 == "melee_dog_defend" || var_0 == "melee_ai_defend" )
            {
                if ( !self _meth_81E0() && !animscripts\shg_asm\blackboard::_id_1772( "is_in_dying_anim" ) )
                {
                    self._id_3E25 = 0;

                    if ( animscripts\shg_asm\asm_interface::_id_105D( "anim_pose", 1 ) && var_0 == "melee_ai_wrestle_defend" )
                        animscripts\shg_asm\asm_interface::_id_1043( "melee_ai_wrestle_defend_survive", 0.5 );
                    else
                        animscripts\shg_asm\asm_interface::_id_1043( "exposed_idle", 0.5 );
                }
                else
                    self _meth_805A();
            }
            else if ( var_0 == "melee_ally_ai_wrestle_defend" )
            {
                if ( !self _meth_81E0() && !animscripts\shg_asm\blackboard::_id_1772( "is_in_dying_anim" ) )
                {
                    if ( self._id_01D0 == "none" )
                        animscripts\shared::_id_7008( self._id_8C3C, "right" );

                    animscripts\shg_asm\asm_interface::_id_1043( "exposed_idle", 0.5 );
                }
                else
                    self _meth_805A();
            }
            else
            {

            }
        }
        else if ( var_0 == "melee_ally_ai_wrestle_defend" )
        {
            self._id_3E25 = 0;

            if ( !animscripts\shg_asm\blackboard::_id_1772( "is_in_dying_anim" ) && animscripts\shg_asm\asm_interface::_id_105D( "anim_pose", 1 ) )
                self._id_2A9B = animscripts\shg_asm\asm_interface::_id_1046( "melee_ally_ai_wrestle_defend_death" );
        }
    }

    var_1 = animscripts\shg_asm\blackboard::_id_1772( "prop_ent" );

    if ( isdefined( var_1 ) )
        _id_7782( var_1 );

    animscripts\shg_asm\blackboard::_id_177C( "melee_state", "none" );
    animscripts\shg_asm\asm_interface::_id_103B();
}

_id_2BF9()
{
    childthread _id_2545();
    animscripts\shg_asm\soldier\death::_id_30A5();
}

_id_2545()
{
    var_0 = undefined;

    for (;;)
    {
        self waittill( "anim_notetrack", var_1 );

        switch ( var_1 )
        {
            case "prop_spawn = 'npc_usa_combat_knife'":
            case "prop_spawn = 'npc_usa_m1911_base'":
            case "prop_spawn = 'npc_ger_frag_base'":
            case "prop_spawn = 'npc_ger_luger_base'":
            case "prop_spawn = 'npc_ger_combat_knife'":
            case "prop_spawn = 'npc_usa_shovel'":
                var_2 = _id_42D1( var_1 );
                var_3 = undefined;

                switch ( var_2 )
                {
                    case "npc_ger_luger_base":
                        var_3 = "luger_sp";
                        break;
                    case "npc_usa_m1911_base":
                        var_3 = "m1911_sp";
                        break;
                }

                if ( isdefined( var_3 ) )
                {
                    var_0 = spawn( "weapon_" + var_3, self.origin );
                    var_0 _meth_80B3();
                }
                else
                {
                    var_0 = spawn( "script_model", self.origin );
                    var_0 setmodel( var_2 );
                }

                var_0 _meth_8055( self, "TAG_INHAND", ( 0, 0, 0 ), ( 0, 0, 0 ) );
                animscripts\shg_asm\blackboard::_id_177C( "prop_ent", var_0 );
                break;
            case "prop_drop":
                if ( isdefined( var_0 ) )
                    _id_7782( var_0 );

                break;
            case "prop_delete":
                var_0 delete();
                animscripts\shg_asm\blackboard::_id_177C( "prop_ent", undefined );
                break;
            case "notetrack_muzzle_fx_pistol":
                _func_147( common_scripts\utility::_id_44F5( "pistol_flash" ), var_0, "TAG_FLASH" );
                break;
            default:
        }
    }
}

_id_6A90( var_0 )
{
    self _meth_818D( "gravity" );

    if ( isdefined( var_0 ) )
        self _meth_818E( "face point", var_0.origin );
    else
        self _meth_818E( "face angle", self.angles[1] );
}

_id_1161( var_0 )
{
    childthread _id_2545();

    for (;;)
    {
        self waittill( "anim_notetrack", var_1 );

        switch ( var_1 )
        {
            case "fire":
                animscripts\shg_asm\soldier\common\aim_and_fire::_id_30E5();
                break;
            case "melee":
                if ( _func_0C1( var_0 ) )
                    var_0 animscripts\shg_asm\blackboard::_id_177C( "is_in_dying_anim", 1 );
                else
                    self _meth_81E9();

                break;
            case "sync":
                self _meth_8056( var_0, "tag_sync", 1, 1 );
                self._id_019F = var_0;
                var_0._id_019F = self;
                break;
            case "unsync":
                self _meth_8057();
                self._id_019F = undefined;
                var_0._id_019F = undefined;
                self _meth_818D( "gravity" );
                self _meth_818E( "face angle", self.angles[1] );
                break;
            case "notetrack_blood_fx_head_small":
                animscripts\shg_asm\soldier\death::_id_676C( self );
                break;
            case "notetrack_blood_fx_head_medium":
                animscripts\shg_asm\soldier\death::_id_676B( self );
                break;
            case "notetrack_blood_fx_head_large":
                animscripts\shg_asm\soldier\death::_id_676A( self );
                break;
            case "notetrack_blood_fx_rightfoot":
                animscripts\shg_asm\soldier\death::_id_676D( self );
                break;
            case "notetrack_blood_fx_chest_large":
                animscripts\shg_asm\soldier\death::_id_6769( self );
                break;
            case "notetrack_blood_fx_chest_drip":
                animscripts\shg_asm\soldier\death::_id_6768( self );
                break;
            case "notetrack_spit_fx_head":
                animscripts\shg_asm\soldier\death::_id_6788( self );
                break;
            case "notetrack_muzzle_fx_pistol":
                animscripts\shg_asm\soldier\death::_id_6782( self );
                break;
        }
    }
}

_id_42D1( var_0 )
{
    var_1 = _func_36D( var_0, "prop_spawn = '" );
    var_1 = _func_2FF( var_1, "'" );
    return var_1;
}

_id_8B62( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        return 0;

    if ( !isdefined( self._id_0088 ) )
        return 0;

    if ( var_1 != self._id_0088 )
        return 0;

    if ( !isalive( var_1 ) )
        return 0;

    if ( self._id_018C != "none" )
        return 0;

    if ( self _meth_81CD() )
        return 0;

    var_3 = animscripts\shg_asm\soldier\common\shared::_id_4159();

    if ( self.type != "dog" )
    {
        if ( !self._id_002F && self._id_015D != "melee" && var_3 > self._id_0102 )
            return 0;
    }

    if ( var_3 > var_0 )
        return 0;

    if ( isdefined( var_2 ) && var_2 && self.type != "dog" )
    {
        if ( !_id_55F3() )
            return 0;
    }

    return 1;
}

_id_55F3()
{
    var_0 = animscripts\shg_asm\soldier\common\shared::_id_4159();

    if ( var_0 < 48 )
        return 1;

    var_1 = _func_0AE( self._id_0088.origin[2] - self.origin[2] );

    if ( var_1 > 60 )
        return 0;

    if ( !_id_0321::_id_561A( self.origin, self._id_0088.origin ) )
    {
        if ( isplayer( self._id_0088 ) )
            return self _meth_81BF( self._id_0088.origin );

        return 0;
    }

    return 1;
}

_id_8B64( var_0, var_1, var_2 )
{
    var_3 = animscripts\shg_asm\blackboard::_id_1772( "next_melee_player_time" );

    if ( gettime() < var_3 )
        return 0;

    if ( !_id_8B62( var_0, var_1, var_2 ) )
        return 0;

    return 1;
}

_id_8B63( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        return 0;

    if ( var_1.type != "human" )
        return 0;

    if ( var_1._id_018C != "none" )
        return 0;

    if ( var_1._id_015D == "pain" )
        return 0;

    if ( var_1._id_015D == "death" )
        return 0;

    if ( var_1 _meth_8196() )
        return 0;

    if ( var_1._id_0068 || var_1._id_0069 > 0.9 )
        return 0;

    if ( var_1 _meth_81CD() )
        return 0;

    if ( !_id_8B62( var_0, var_1, var_2 ) )
        return 0;

    return 1;
}

_id_8400()
{
    self._id_002F = _id_1F26();

    if ( self._id_002F )
        self._id_0088._id_60F7 = self;
    else if ( isdefined( self._id_0088 ) && isdefined( self._id_0088._id_60F7 ) && self._id_0088._id_60F7 == self )
        self._id_0088._id_60F7 = undefined;
}

_id_1F26()
{
    var_0 = self._id_0088;

    if ( !isdefined( var_0 ) || !isalive( var_0 ) )
        return 0;

    if ( self._id_01D0 == "none" )
        return 0;

    if ( animscripts\shg_asm\soldier\common\shared::_id_563E() )
        return 0;

    if ( var_0 _id_0323::_id_4917() )
        return 0;

    if ( isdefined( var_0._id_60F7 ) && var_0._id_60F7 != self && var_0._id_60F7._id_002F )
        return 0;

    if ( _id_5572( var_0 ) )
        return 0;

    if ( _id_5572( self ) )
        return 0;

    if ( _func_0C1( var_0 ) )
        return _id_8B63( 96, var_0 );

    if ( isplayer( var_0 ) )
    {
        var_1 = animscripts\shg_asm\soldier\common\shared::_id_4215();

        if ( !_id_8B64( var_1, var_0 ) )
            return 0;

        if ( !self._id_002F )
        {
            var_2 = self _meth_857C( self.origin, var_0.origin );

            if ( var_2 > var_1 * 1.05 )
                return 0;
        }

        return 1;
    }

    return 0;
}

_id_8B61()
{
    _id_8400();

    if ( !self._id_002F )
        return 0;

    if ( !_id_55F3() )
        return 0;

    return 1;
}

_id_30D1()
{
    _id_116B();
    _id_60D8();
    _id_02A8::_id_2A56( "act_pairedmelee", self.team == "allies" );
    self _meth_8195( ::_id_116D, ::_id_1166, "melee" );
    waitframe();
}

_id_0940( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        return;

    var_2 = [];
    var_2["attacker"] = var_0;
    var_2["defender"] = var_1;
    level._id_60D2[level._id_60D2.size] = var_2;
}

_id_7C9B( var_0 )
{
    var_1 = [];

    foreach ( var_3 in level._id_60D2 )
    {
        if ( var_3["attacker"] == var_0 )
        {
            var_3["attacker"]._id_019F = undefined;
            var_3["defender"]._id_019F = undefined;
            continue;
        }

        var_1[var_1.size] = var_3;
    }

    level._id_60D2 = var_1;
}

_id_5572( var_0 )
{
    foreach ( var_2 in level._id_60D2 )
    {
        var_3 = var_2["attacker"];
        var_4 = var_2["defender"];

        if ( isdefined( var_3 ) && var_3 == var_0 )
            return 1;

        if ( isdefined( var_4 ) && var_4 == var_0 )
            return 1;
    }

    return 0;
}

_id_4213()
{
    foreach ( var_1 in level._id_60D2 )
    {
        if ( var_1["attacker"] == self )
            return var_1["defender"];

        if ( var_1["defender"] == self )
            return var_1["attacker"];
    }

    return undefined;
}

_id_7782( var_0 )
{
    if ( common_scripts\utility::_id_562E( var_0._id_556B ) )
        return;

    var_0 _meth_8057();
    var_1 = var_0 _meth_8090();

    if ( issubstr( var_0.classname, "weapon" ) )
    {
        var_0 _meth_8273( var_1, ( 0, 0, -1 ) );
        var_0 makeusable();
    }
    else
        var_0 _meth_82C5( var_1, ( 0, 0, -1 ) );

    var_0._id_556B = 1;
}

_id_2141( var_0 )
{
    var_1 = 32;
    var_2 = self.origin + ( var_0.origin - self.origin ) * 0.5;
    var_2 = _func_2E1( var_2, self );

    for ( var_3 = 0; var_3 < 180; var_3 = var_3 + 45 )
    {
        var_4 = anglestoforward( self.angles + ( 0, var_3, 0 ) ) * var_1;
        var_5 = var_2 + var_4;
        var_6 = var_2 - var_4;

        if ( _func_2DE( var_2, var_5, self ) || !_func_2DC( var_2, var_5, self ) )
            continue;

        if ( _func_2DE( var_2, var_6, self ) || !_func_2DC( var_2, var_6, self ) )
            continue;

        return 0;
    }

    return 1;
}

_id_60D8()
{
    if ( !isdefined( self._id_0794._id_66C5 ) )
        self._id_0794._id_66C5 = 0;

    if ( isdefined( self._id_0088 ) && isplayer( self._id_0088 ) || randomint( 3 ) == 0 )
    {
        if ( gettime() > self._id_0794._id_66C5 )
        {
            animscripts\face::_id_8078( "meleecharge" );
            self._id_0794._id_66C5 = gettime() + 8000;
        }
    }
}
