// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    if ( animscripts\shg_asm\asm_interface::_id_105A() )
        return;

    self endon( "killanimscript" );
    animscripts\shg_asm\asm_interface::_id_1078();
    _id_6A83();
    _id_319E();
    self waittill( "killanimscript" );
}

_id_319E()
{
    var_0 = gettime();
    var_1 = 1;
    var_2 = gettime();

    for (;;)
    {
        if ( !var_1 )
            waitframe();
        else
            var_1 = 0;

        var_3 = gettime() == var_2;

        if ( _id_8B42() )
        {
            self._id_0159 = 0;
            self _meth_8195( ::_id_3143 );
            self._id_0159 = 1;
            continue;
        }

        if ( _id_8B67() )
        {
            if ( isdefined( self._id_0088 ) && _func_0C1( self._id_0088 ) && !self._id_0088._id_0068 )
            {
                if ( !animscripts\shg_asm\soldier\melee::_id_5572( self._id_0088 ) )
                    animscripts\shg_asm\soldier\melee::_id_30D1();
            }
            else
            {
                self._id_0159 = 0;
                var_4 = "attack";

                if ( self._id_0794._id_64B0 != "stop" )
                    var_4 = "run_attack";

                childthread _id_30A9();
                animscripts\shg_asm\asm_interface::_id_106A( var_4 );
                animscripts\shg_asm\asm_interface::_id_1080( var_4 );
                self._id_0159 = 1;
            }

            continue;
        }

        if ( animscripts\shg_asm\asm_interface::_id_104B() != "bark" )
        {
            if ( self._id_0794._id_64B0 != "stop" && animscripts\shg_asm\asm_interface::_id_104B() != "exposed" )
            {
                var_4 = "exposed_stop_2";
                animscripts\shg_asm\asm_interface::_id_103D( var_4, [ ::_id_6A97 ] );
                animscripts\shg_asm\asm_interface::_id_106A( var_4 );
                animscripts\shg_asm\asm_interface::_id_107D( "exposed" );
            }

            var_4 = "bark";
            animscripts\shg_asm\asm_interface::_id_106A( var_4 );
            animscripts\shg_asm\asm_interface::_id_107D( var_4 );
        }
    }
}

_id_3143()
{
    self _meth_818D( "zonly_physics" );
    self _meth_818E( "face current" );
    level.player notify( "dog_attack" );
    level.player._id_3633 = 0;
    var_0 = vectordot( vectornormalize( anglestoforward( level.player.angles ) ), vectornormalize( level.player.origin - self.origin ) );
    var_1 = vectornormalize( self.origin - level.player.origin );
    var_2 = "s2_dog_qte_start";
    var_3 = "s2_dog_qte_fail";
    var_4 = "s2_dog_qte_success";
    var_5 = vectortoangles( var_1 );

    if ( var_0 > 0 )
    {
        var_2 = "s2_dog_qte_behind_start";
        var_3 = "s2_dog_qte_behind_fail";
        var_4 = "s2_dog_qte_behind_success";
    }

    level.player._id_3197 = _id_0321::_id_8F82( "player_world_body", level.player.origin, var_5 );
    level.player._id_3197 _id_0293::_id_0E06( level.player._id_3197, var_2 );
    level.player._id_3197 _meth_805C();
    level.player._id_31A8 = level.player.origin;
    childthread _id_A0C3();
    level.player _id_02FA::_id_898C( undefined, undefined, 0, 0, 0, 0, 0 );
    var_6 = 0.3;
    level.player _meth_807B( level.player._id_3197, "tag_player", var_6 );
    wait( var_6 );

    if ( level.player _meth_8128() && var_0 <= 0 )
        level.player _meth_848D();

    if ( !isalive( self ) )
    {
        level.player _meth_8057();
        level.player _id_0331::_id_4877();
        level.player._id_3197 delete();
        level.player _id_02FA::_id_898A();
        return;
    }

    level.player._id_5B3F = self;
    var_7 = level.player common_scripts\utility::_id_8FFC();
    var_7.angles = var_5;
    level.player._id_3197 _meth_805B();
    self._id_6A29 = self._id_0EC4;
    self._id_0EC4 = "dog";
    level.player._id_3197._id_3190 = self;

    if ( level._id_0122 )
        level.player _meth_8035( 65, 1.0, 1 );

    thread _id_9272( 0.5 );
    var_8 = var_7 _id_02A6::_id_77F9( level.player._id_3197, [ self ], var_2, undefined, undefined, var_3, "x", 2, self, "nose_JNT", 1, undefined, 1 );

    if ( var_8 == 0 && !level.player _meth_8563() )
    {
        level common_scripts\utility::_id_A715( "custom_qte_complete_return_fail", "qte_dog_bite", "qte_dog_killplayer" );
        level.player._id_3633 = 1;
        level.player _meth_805A( level.player.origin, self );
        self _meth_8162();
    }
    else
    {
        if ( isalive( self ) )
        {
            self._id_31B4 = _id_0321::_id_4417( var_4 );
            self _meth_8195( ::_id_31B3 );
        }

        var_7 _id_0293::_id_0E6E( [ level.player._id_3197 ], var_4 );
        level.player._id_3197 _meth_805C();
        level.player _meth_8057();
        level.player thread _id_8B00( level.player._id_31A8, 0.2 );
        level.player._id_3633 = 1;
        level.player._id_3197 delete();
        level.player _meth_848C();
        level.player _id_02FA::_id_898A();
        var_7 delete();

        if ( isalive( self ) )
        {
            self._id_0794._id_64B0 = "stop";
            animscripts\shg_asm\asm_interface::_id_1043( "exposed" );
        }

        level.player._id_5B3F = undefined;

        if ( level._id_0122 )
            level.player _meth_8035( 65, 1.0, 0 );
    }

    level.player notify( "dog_struggle_end" );
    self._id_0EC4 = self._id_6A29;
}

_id_9272( var_0 )
{
    wait( var_0 );
    level notify( "qte_start" );
}

_id_31B3()
{
    self _meth_818D( "gravity" );
    self _meth_818E( "face angle", self.angles[1] );
    var_0 = _func_065( self._id_31B4 );
    self _meth_8144( self._id_31B4, animscripts\shg_asm\asm_interface::_id_1051(), 1, 0.1, 1 );
    wait( var_0 - 0.05 );
}

_id_3142()
{

}

_id_8B67()
{
    if ( !isdefined( self._id_0088 ) || !isalive( self._id_0088 ) )
        return 0;

    if ( isplayer( self._id_0088 ) && isdefined( level.player._id_3197 ) )
        return 0;

    if ( gettime() > animscripts\shg_asm\blackboard::_id_1772( "dog_time_since_last_normal_attack" ) || !isplayer( self._id_0088 ) )
    {
        _id_8534( gettime() + animscripts\shg_asm\blackboard::_id_1772( "dog_time_between_normal_attacks_ms" ) );
        return 1;
    }

    return 0;
}

_id_8B42()
{
    if ( !isdefined( self._id_0088 ) )
        return 0;

    if ( !isalive( self._id_0088 ) )
        return 0;

    if ( !isplayer( self._id_0088 ) )
        return 0;

    if ( isdefined( self._id_0088 _meth_83F2() ) || isdefined( self._id_0088 _meth_85E3() ) || self._id_0088 _meth_82E4() )
        return 0;

    if ( gettime() <= level.player._id_5B3E )
        return 0;

    if ( self._id_0088 _meth_8178() != "stand" )
        return 0;

    if ( _func_0AE( self.origin[2] - self._id_0088.origin[2] ) > 30.0 )
        return 0;

    if ( !self _meth_81C0( self.origin, self._id_0088.origin ) )
        return 0;

    var_0 = vectornormalize( anglestoforward( self._id_0088.angles ) );
    var_1 = vectornormalize( self._id_0088.origin - self.origin );
    var_2 = vectordot( var_0, var_1 );

    if ( var_2 > 0 )
    {
        if ( self _meth_81C0( self.origin, self._id_0088.origin + var_0 * 65 ) )
        {
            _id_8533( gettime() + animscripts\shg_asm\blackboard::_id_1772( "dog_time_between_bite_mash_attacks_ms" ) );
            return 1;
        }
        else
            return 0;
    }
    else
    {
        _id_8533( gettime() + animscripts\shg_asm\blackboard::_id_1772( "dog_time_between_bite_mash_attacks_ms" ) );
        return 1;
    }
}

_id_8533( var_0 )
{
    level.player._id_5B3E = var_0;
}

_id_8534( var_0 )
{
    animscripts\shg_asm\blackboard::_id_177C( "dog_time_since_last_normal_attack", var_0 );
}

_id_30A9()
{
    for (;;)
    {
        self waittill( "anim_notetrack", var_0 );

        switch ( var_0 )
        {
            case "impact":
                _id_319A();
                break;
            case "can_move":
                self._id_0159 = 1;
                break;
        }
    }
}

_id_A0C3()
{
    self endon( "death" );
    level.player endon( "death" );
    level.player endon( "dog_struggle_end" );

    for (;;)
    {
        if ( !isdefined( level.player._id_3197 ) )
            return;

        var_0 = ( 0, 0, 20 );
        var_1 = _func_082( level.player geteye(), 16.0 );

        if ( isdefined( var_1 ) )
        {
            var_2 = _func_081( level.player._id_31A8 + var_0, var_1 + var_0, self );

            if ( distancesquared( var_2, var_1 + var_0 ) > 0.0001 )
            {
                var_3 = var_2 - var_1;
                var_3 = ( var_3[0], var_3[1], 0 );
                level.player._id_31A8 = level.player._id_3197.origin + var_3;
            }
            else if ( _func_0AE( level.player._id_31A8[2] - var_1[2] ) < 30 )
                level.player._id_31A8 = var_1;
        }

        waitframe();
    }
}

_id_8B00( var_0, var_1 )
{
    self endon( "shift_position" );
    self endon( "death" );

    if ( _func_2A2( var_1 ) && var_1 > 0 )
    {
        if ( isdefined( self._id_8B00 ) )
        {
            self._id_8B00 = var_0;
            return;
        }

        self._id_8B00 = var_0;
        var_2 = gettime();
        var_3 = var_1 * 1000.0;
        var_4 = var_2 + var_3;
        var_5 = common_scripts\utility::_id_8FFC();
        var_5.origin = self.origin;
        var_6 = var_5.origin;

        if ( isplayer( self ) )
            self _meth_8077( var_5 );
        else
            self _meth_8055( var_5 );

        while ( gettime() <= int( var_4 ) )
        {
            var_5.origin = _func_10A( var_6, self._id_8B00, ( gettime() - var_2 ) / var_3 );
            waitframe();
        }

        if ( isdefined( self ) && isdefined( self _meth_83F2() ) && self _meth_83F2() == var_5 )
            self _meth_8057();

        var_5 delete();
    }

    if ( isdefined( self ) )
    {
        if ( isplayer( self ) )
            self setorigin( self._id_8B00 );
        else
            self.origin = self._id_8B00;

        self._id_8B00 = undefined;
    }

    level.player _id_0331::_id_4877();
    self notify( "shift_position" );
}

_id_319A()
{
    if ( _id_2173() )
    {
        if ( isplayer( self._id_0088 ) )
            self._id_0088 _meth_8059( _func_0D5( level.player._id_489A._id_319B * animscripts\shg_asm\blackboard::_id_1772( "dog_damage_per_bite_player" ) * ( 1 / getdvarfloat( "356" ) ) ), self.origin, self, self, "MOD_MELEE_DOG" );
        else
            self._id_0088 _meth_8059( animscripts\shg_asm\blackboard::_id_1772( "dog_damage_per_bite_non_player" ), self.origin, self, self, "MOD_MELEE_DOG" );
    }
}

_id_2173()
{
    if ( isdefined( self._id_0088 ) && _func_211( self.origin, self._id_0088.origin ) < 4900 )
    {
        var_0 = 65536;
        var_1 = _func_335( self.origin, self._id_0088.origin, var_0 );

        if ( !var_1["is_matching_hit_found"] )
            return 1;
    }

    return 0;
}

_id_0085()
{
    animscripts\shg_asm\asm_interface::_id_103B();
}

_id_6A83()
{
    self _meth_818D( "zonly_physics" );
    self _meth_818E( "face enemy" );
}

_id_6A97()
{
    self _meth_818D( "zonly_physics" );
    self _meth_818E( "face current" );
}
