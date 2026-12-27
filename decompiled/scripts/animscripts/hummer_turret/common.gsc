// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_4FA1( var_0, var_1 )
{
    self endon( "killanimscript" );
    self._id_66DD = 1;
    self._id_0082 = 0;
    self._id_0794._id_64B0 = "stop";
    self._id_0794._id_90C5 = var_1;
    self._id_0794._id_A25F = var_0;
    self._id_00CE = 1;

    if ( isdefined( self._id_6204 ) )
        self._id_00CE = self._id_6204;

    self._id_56BF = 0;
    self _meth_8192( self._id_7701 );
    self _meth_8140( self._id_7701, 1, 0.2, 1 );

    if ( isdefined( self._id_01D0 ) )
        animscripts\shared::_id_7008( self._id_01D0, "none" );

    self._id_45D8 = ::_id_9EF8;
    self notify( "guy_man_turret_stop" );
    var_0 notify( "stop_burst_fire_unmanned" );
    var_0._id_9F9F = "start";
    var_0._id_0B78 = self;
    var_0._id_3C1F = 0;
    var_0 _meth_806C( "sentry" );
    var_0 _meth_80F9( self );
    var_0 _meth_85A9( 0 );
    var_0 _meth_8033( 0 );
    _id_48EB();
    level thread _id_49FC( self, var_0 );
    level thread _id_49FB( self, var_0 );
    var_0 thread _id_9F66( self );
    var_0._id_318F = 0;
    thread _id_3BE2( var_0 );
    waitframe();

    if ( isalive( self ) )
        thread _id_48EF( var_0 );
}

_id_48EB()
{
    self._id_0016 = 0;
    _id_0321::_id_8684( 1 );
    self._id_6A22 = self.health;
    self.health = 200;
}

_id_48EC()
{
    self._id_0016 = 1;
    _id_0321::_id_8684( 0 );
    self.health = self._id_6A22;
}

_id_49FC( var_0, var_1 )
{
    var_0 endon( "death" );
    var_1 endon( "death" );
    var_0 endon( "dismount" );
    var_0 endon( "jumping_out" );

    for (;;)
    {
        var_2 = "flashbang";
        var_3 = var_0 common_scripts\utility::_id_A715( "damage", var_2 );
        var_4 = common_scripts\utility::random( var_0._id_9F8E );

        if ( var_3 == var_2 )
        {
            var_4 = var_0._id_9F84;
            var_0 animscripts\face::_id_8078( "flashbang" );
        }

        var_0 _id_3134( var_1, var_4, 0 );
        var_1 notify( "pain_done" );
    }
}

_id_9F4D()
{
    _id_9EE0();
    self waittill( "pain_done" );
    _id_9EDF();
}

_id_49FB( var_0, var_1 )
{
    var_0 endon( "dismount" );
    var_1 endon( "turret_cleanup" );
    var_0._id_2A9B = var_0._id_9F7D;
    var_0._id_6721 = 1;
    var_0._id_6737 = 1;
    var_0 waittill( "death" );
    level thread _id_9EF7( var_0, var_1 );
}

_id_9EF8()
{
    var_0 = self._id_7E7F._id_615C[0];

    if ( isalive( self ) )
    {
        self._id_66DD = undefined;
        self._id_0082 = 1;
        self._id_00CE = 0;
        self._id_0794._id_90C5 = "none";
        self._id_0794._id_A25F = undefined;
        self._id_2A9B = undefined;
        _id_48EC();
        self._id_56BF = undefined;
        self._id_9F9D = undefined;
        self._id_9F8E = undefined;
        self._id_45D8 = undefined;
        self _meth_818A();

        if ( isdefined( self._id_01D0 ) )
            animscripts\shared::_id_7008( self._id_01D0, "right" );
    }

    level thread _id_9EF7( self, var_0 );
}

_id_9EF7( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        return;

    var_1 notify( "kill_fireController" );
    var_1 notify( "turret_cleanup" );
    var_1 _meth_806C( "manual" );
    var_1 _meth_80FE();
    var_1 _meth_85A9( var_1._id_2B96 );

    if ( isdefined( var_0 ) )
    {
        var_0 _meth_813D( var_0._id_09C1, 0 );
        var_0 _meth_813D( var_0._id_09BB, 0 );
        var_0 _meth_813D( var_0._id_9F9E, 0 );
    }

    var_1._id_3BE9 = undefined;
    var_1._id_2447 = undefined;
    var_1._id_3BDD = undefined;
    var_1._id_9F9F = "free";
    var_1._id_0B78 = undefined;
    var_1._id_3C1F = undefined;

    if ( isdefined( var_1._id_90CE ) )
        level [[ var_1._id_90CE ]]( var_0, var_1 );
}

_id_9F66( var_0 )
{
    self endon( "turret_cleanup" );
    self endon( "death" );
    var_0 endon( "death" );
    var_0 endon( "detach" );
    var_1 = "tag_aim";
    var_2 = self _meth_8181( var_1 );
    _id_9F6B( "none" );

    for (;;)
    {
        var_3 = self _meth_8181( var_1 );
        var_4 = anglestoright( var_2 );
        var_5 = anglestoforward( var_3 );
        var_6 = vectordot( var_4, var_5 );

        if ( var_6 == 0 )
            _id_9F6B( "none" );
        else if ( var_6 > 0 )
            _id_9F6B( "right" );
        else
            _id_9F6B( "left" );

        var_2 = self _meth_8181( var_1 );
        waitframe();
    }
}

_id_9F6B( var_0 )
{
    if ( !isdefined( self._id_7EEE ) || self._id_7EEE != var_0 )
        self._id_7EEE = var_0;
}

_id_48EF( var_0 )
{
    self endon( "death" );
    var_0 endon( "death" );
    self endon( "dismount" );
    var_0 endon( "turret_cleanup" );
    var_1 = 0.3;
    var_2 = 0.3;

    for (;;)
    {
        var_0 waittill( "new_fireTarget" );
        waitframe();

        if ( !isdefined( var_0._id_3C1E ) || self._id_56BF )
            continue;

        var_3 = undefined;

        if ( !var_0 _id_9EE2( var_0._id_3C1E, var_0._id_2447 ) )
        {
            if ( var_0._id_7EEE == "right" )
                var_3 = self._id_09C0;
            else if ( var_0._id_7EEE == "left" )
                var_3 = self._id_09BF;

            if ( isdefined( var_3 ) )
            {
                self _meth_8147( self._id_09BB, 1, var_1, 1 );
                self _meth_813F( var_3, 1, 0, 1 );

                while ( isdefined( var_0._id_3C1E ) && !var_0 _id_9EE2( var_0._id_3C1E, var_0._id_2447 ) )
                {
                    if ( self._id_56BF )
                        break;

                    waitframe();
                }

                self _meth_813D( self._id_09BB, var_2 );
            }
        }
    }
}

_id_A37F( var_0, var_1, var_2, var_3 )
{
    var_0._id_A20A[self._id_A390] = 0;
    _id_0324::_id_48FA();
    _id_490C( var_0, var_1, var_2, var_3 );
}

_id_490D( var_0, var_1, var_2, var_3 )
{
    _id_490C( var_0, var_1, var_2, var_3 );
}

_id_490C( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );
    var_2 endon( "death" );
    self _meth_813C();
    self notify( "newanim" );
    self._id_3401 = undefined;
    self._id_66DD = 1;
    var_3 = self._id_6EAD;

    if ( !isdefined( var_3 ) )
        var_3 = self._id_6EAB;

    var_4 = _id_0324::_id_0E2D( var_0, var_1 );
    var_5 = var_0 gettagorigin( var_4._id_8C6E );
    var_6 = var_0 _meth_8181( var_4._id_8C6E );
    var_2 _meth_85A9( 0 );
    var_2 thread _id_9EEE( var_2._id_6EAD );
    self _meth_8139( "passenger2turret", var_5, var_6, var_3 );
    wait( _func_065( var_3 ) );
    self _meth_813C();
    var_2 _id_9EDF();
    self _meth_8189( var_2 );
}

_id_9EEE( var_0 )
{
    if ( isdefined( self._id_5055 ) )
    {
        self _meth_813D( self._id_5055, 0 );
        self._id_5055 = undefined;
    }

    self _meth_8107( "minigun_turret", var_0, 1, 0, 1 );
    self waittillmatch( "minigun_turret", "end" );
    self _meth_813D( var_0, 0 );
}

_id_9EEF( var_0 )
{
    self _meth_8140( var_0, 1, 0, 0 );
    self._id_5055 = var_0;
}

_id_3BE2( var_0 )
{
    self endon( "death" );
    var_0 endon( "death" );
    self endon( "dismount" );
    var_0 endon( "kill_fireController" );
    var_0 thread _id_9F60( self );
    waitframe();
    self thread [[ var_0._id_3BDD ]]( var_0 );
    var_1 = undefined;

    for (;;)
    {
        var_1 = var_0._id_3C1E;

        while ( var_0 _id_9805( var_1 ) )
        {
            if ( var_0 _id_9EE2( var_1, var_0._id_2447 ) )
                break;

            waitframe();
        }

        if ( var_0 _id_9805( var_1 ) && !self._id_00CA )
            var_0._id_318F = 1;

        while ( var_0 _id_9805( var_1 ) && !self._id_00CA && !self._id_56BF )
            waitframe();

        if ( var_0._id_318F || self._id_00CA )
            var_0._id_318F = 0;

        waitframe();
    }
}

_id_9805( var_0 )
{
    if ( isdefined( self._id_324C ) )
        return 0;

    if ( !isdefined( self._id_3C1E ) )
        return 0;

    if ( !_id_9F61( var_0 ) )
        return 0;

    if ( var_0 != self._id_3C1E )
        return 0;

    return 1;
}

_id_9F60( var_0 )
{
    var_0 endon( "death" );
    self endon( "death" );
    var_0 endon( "dismount" );
    self endon( "kill_fireController" );
    self._id_3C1E = undefined;
    var_1 = undefined;
    var_2 = undefined;

    for (;;)
    {
        var_1 = self _meth_8101( 0 );
        var_3 = 0;

        if ( _id_9F61( var_1 ) || !isdefined( var_1 ) )
        {
            if ( !isdefined( var_1 ) && isdefined( var_2 ) )
                var_3 = 1;
            else if ( isdefined( var_1 ) && !isdefined( var_2 ) )
                var_3 = 1;
            else if ( isdefined( var_1 ) && var_1 != var_2 )
                var_3 = 1;

            if ( var_3 )
            {
                self._id_3C1E = var_1;
                var_2 = var_1;
                self notify( "new_fireTarget" );
            }
        }

        waitframe();
    }
}

_id_9F61( var_0 )
{
    if ( !isdefined( var_0 ) )
        return 0;

    if ( isdefined( var_0._id_00CE ) && var_0._id_00CE )
        return 0;

    if ( issubstr( var_0._id_003B, "actor" ) && !isalive( var_0 ) )
        return 0;

    return 1;
}

_id_851C( var_0, var_1, var_2, var_3 )
{
    self endon( "turret_cleanup" );
    var_4 = self _meth_806D();

    if ( var_4 != "manual" )
        self _meth_806C( "manual" );

    if ( !isdefined( var_1 ) && !isdefined( var_2 ) )
    {
        var_1 = 1.5;
        var_2 = 3;
    }

    _id_2962();
    self _meth_80FD( var_0 );
    self waittill( "turret_on_target" );

    if ( isdefined( var_3 ) )
        self waittill( var_3 );
    else if ( isdefined( var_2 ) )
        wait( _func_0A5( var_1, var_2 ) );
    else
        wait( var_1 );

    _id_2962();
    self _meth_80FE( var_0 );

    if ( isdefined( var_4 ) )
        self _meth_806C( var_4 );
}

_id_32A9( var_0 )
{
    self notify( "doshoot_starting" );
    self _meth_8147( self._id_09C1, 1, 0.1 );
    self _meth_813F( self._id_09BD, 1, 0.1 );
    var_0._id_9F9F = "fire";
    var_0 thread _id_3BAD( self );
}

_id_3BAD( var_0 )
{
    var_0 endon( "death" );
    self endon( "death" );
    var_0 endon( "dismount" );
    self endon( "kill_fireController" );
    self endon( "stopfiring" );
    self endon( "custom_anim" );

    for (;;)
    {
        self _meth_80E1();
        wait( self._id_3BE9 );
    }
}

_id_3103( var_0 )
{
    var_0._id_9F9F = "aim";
    var_0 notify( "stopfiring" );
    thread _id_3104( var_0 );
}

_id_3104( var_0 )
{
    self notify( "doaim_idle_think" );
    self endon( "doaim_idle_think" );
    self endon( "custom_anim" );
    self endon( "doshoot_starting" );
    self endon( "death" );
    var_0 endon( "death" );
    var_1 = var_0._id_6DB3;
    var_2 = -1;

    for (;;)
    {
        if ( var_1 _meth_8283() < 1 && var_2 )
        {
            self _meth_8147( self._id_09C1, 1, 0.1 );
            self _meth_813F( self._id_09BE, 1, 0.1 );
            var_2 = 0;
        }
        else if ( var_1 _meth_8283() >= 1 && !var_2 )
        {
            self _meth_8147( self._id_09C1, 1, 0.1 );
            self _meth_813F( self._id_09BC, 1, 0.1 );
            var_2 = 1;
        }

        waitframe();
    }
}

_id_9F22( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_0 endon( "death" );
    self endon( "dismount" );
    self endon( "jumping_out" );
    var_3 = self._id_9F9D[var_1];
    _id_2962();
    var_4 = var_0 _id_7C20();
    _id_3134( var_0, var_3, var_2 );

    if ( var_4 )
        var_0 _id_7C21();
}

_id_7C20()
{
    var_0 = 0;

    if ( !isdefined( self._id_2F9C ) || !self._id_2F9C )
    {
        var_0 = 1;
        self._id_2F9C = 1;
    }

    return var_0;
}

_id_7C21()
{
    self._id_2F9C = 0;
}

_id_329F( var_0 )
{
    if ( isdefined( var_0._id_2F9C ) )
        return;

    self endon( "death" );
    var_0 endon( "death" );
    self endon( "dismount" );
    self endon( "jumping_out" );

    if ( isdefined( self.team ) )
        _id_02A8::_id_2A56( "act_reload", self.team == "allies" );

    if ( isdefined( self._id_9F94 ) )
        _id_3134( var_0, self._id_9F94, 1 );
    else
    {

    }
}

_id_3134( var_0, var_1, var_2 )
{
    self notify( "do_custom_anim" );
    self endon( "do_custom_anim" );
    self._id_56BF = 1;
    self._id_2977 = var_1;
    var_0._id_9F9F = "customanim";

    if ( var_0 _meth_80DE() > 0 )
        var_0 _meth_80DD();

    var_0 notify( "kill_fireController" );
    self notify( "custom_anim" );

    if ( isdefined( var_2 ) && var_2 )
        var_0 _id_9EE0();

    self _meth_8141( self._id_9F9E, 1, 0.2 );
    self _meth_8107( "special_anim", var_1, 1, 0, 1 );

    for (;;)
    {
        self waittill( "special_anim", var_3 );

        if ( var_3 == "end" )
            break;
    }

    self _meth_813D( self._id_9F9E, 0.2 );
    self _meth_8147( self._id_7701, 1 );
    self _meth_8147( self._id_09C1, 1 );

    if ( isdefined( var_2 ) && var_2 )
        var_0 _id_9EDF();

    self._id_2977 = undefined;
    self._id_56BF = 0;
    var_0 _meth_8175();
    thread _id_3BE2( var_0 );
}

_id_2962()
{
    self endon( "death" );

    if ( !isdefined( self._id_56BF ) )
        return;

    while ( self._id_56BF )
        waitframe();
}

_id_9EE0( var_0 )
{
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
    self._id_98E3 _meth_8055( self._id_6DB3 );
    self _meth_80FE();
    self _meth_80FD( self._id_98E3 );
    self waittill( "turret_on_target" );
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

_id_9EE2( var_0, var_1 )
{
    var_2 = _id_9F1B( var_0 );

    if ( var_2 <= var_1 )
        return 1;

    return 0;
}

_id_0849( var_0 )
{
    return _func_0AE( _func_0DD( var_0 ) );
}

_id_9F1B( var_0 )
{
    var_1 = _func_109( var_0.origin - self.origin );
    var_2 = self _meth_8181( "tag_flash" )[1];
    var_3 = _id_0849( var_2 - var_1 );
    return var_3;
}

_id_5C88( var_0 )
{
    var_1 = _id_0321::_id_2784( ::_id_178F, 20, 0 );
    var_1.time = var_0;
}

_id_178F( var_0, var_1, var_2 )
{
    var_3 = var_1 * ( 1 - var_0 ) + var_2 * var_0;
    self _meth_85A9( var_3 );
}
