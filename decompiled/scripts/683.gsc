// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    level._effect["c4_light_blink"] = loadfx( "vfx/lights/light_c4_blink" );
    level._effect["claymore_laser"] = loadfx( "vfx/props/claymore_laser" );

    for ( var_0 = 0; var_0 < level.players.size; var_0++ )
        level.players[var_0] thread _id_A918();
}

_id_A918()
{
    level._id_1DF7 = 0;
    self endon( "death" );
    self._id_1DEF = [];
    self.throwinggrenade = 0;
    self._id_72AB = 0;
    thread _id_A8F1();
    thread _id_A8F4();
    thread _id_A8F3();
    thread _id_A8F8();
    thread _id_1707();
    thread _id_1702();

    for (;;)
    {
        self waittill( "grenade_pullback", var_0 );
        self.throwinggrenade = 1;

        if ( var_0 == "c4" )
        {
            _id_170C();
            continue;
        }

        if ( issubstr( var_0, "grenade_smoke_usa" ) )
        {
            _id_171B();
            continue;
        }

        if ( var_0 == "flash_grenade" )
        {
            _id_1710();
            continue;
        }

        _id_1711();
    }
}

_id_171B()
{
    var_0 = common_scripts\utility::_id_A717( "grenade_fire", "offhand_end" );

    if ( var_0[0] == "offhand_end" )
        return;

    var_1 = var_0[1];
    var_2 = var_0[2];

    if ( var_2 == "grenade_smoke_usa" )
    {
        if ( !isdefined( level._id_8CF3 ) )
            level._id_8CF3 = 0;

        if ( !isdefined( self._id_4860 ) )
            self._id_4860 = 0;

        self._id_4860++;
        _func_0F6( self.origin, "script_player_grenade_smoke_thrown: smoke_grenades_thrown %d, smoke_grenades_stock %d", self._id_4860, self getammocount( "grenade_smoke_usa" ) );
        var_1 thread _id_8CDF();
    }
}

_id_1710()
{
    self.throwinggrenade = 0;
    var_0 = gettime();
    self waittill( "grenade_fire", var_1, var_2 );

    if ( isdefined( var_1 ) )
    {
        var_3 = gettime();
        var_4 = var_3 - var_0;

        if ( var_4 >= 1250 )
        {
            var_1 waittill( "explode", var_5 );

            if ( _func_344( "null" ) )
                thread common_scripts\utility::_id_71A9( "null", var_5 );

            radiusdamage( var_5, 96, 300, 200, self, "MOD_UNKNOWN", "flash_grenade" );
        }
    }
}

_id_1707()
{
    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( var_1 == "semtex_grenade" )
        {
            thread _id_9B9B( var_0 );
            var_0 thread _id_83CC( self );
        }
    }
}

_id_9B9B( var_0 )
{
    self.throwinggrenade = 0;

    if ( !isdefined( level._id_99AE ) )
        level._id_99AE = 1;
    else
        level._id_99AE++;

    var_0 waittill( "death" );
    waittillframeend;
    level._id_99AE--;
}

_id_83CC( var_0 )
{
    self waittill( "missile_stuck", var_1 );

    if ( !isdefined( var_1 ) )
        return;

    if ( var_1._id_003B != "script_vehicle" )
        return;

    var_1._id_4B40 = 1;
    self waittill( "explode" );

    if ( !isdefined( var_1 ) || !isalive( var_1 ) )
        return;

    if ( var_1 _id_0323::_id_5587() || var_1 _id_032A::_id_1183( var_0 ) )
    {
        var_1._id_4B40 = undefined;
        return;
    }

    var_1 _meth_805A( var_1.origin, var_0 );
}

_id_1702()
{
    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( var_1 == "concussion_grenade" )
            thread _id_9B8E( var_0 );
    }
}

_id_9B8E( var_0 )
{
    self.throwinggrenade = 0;
    var_0 waittill( "death" );
    _id_0321::_id_8CB1( 0.1 );
    _id_0321::_id_8CB2( 0.25 );
    _id_0321::_id_8CB3( 1 );
    _id_0321::_id_8CB4( 0.25 );
    _id_0321::_id_8CAD();
    setdvar( "noflash", "1" );
    waitframe();
    setdvar( "noflash", "0" );
    wait 2.0;
    _id_0321::_id_8CAE();
}

_id_8CDF()
{
    level._id_8CF3++;
    wait 50;
    level._id_8CF3--;
}

_id_1711()
{
    self endon( "death" );
    self waittill( "grenade_fire", var_0, var_1 );

    if ( var_1 == "fraggrenade" || var_1 == "grenade_frag_usa" )
    {
        if ( !isdefined( self._id_485E ) )
            self._id_485E = 0;

        self._id_485E++;
        _func_0F6( self.origin, "script_player_grenade_frag_thrown: frag_grenades_thrown %d, frag_grenades_stock %d", self._id_485E, self getammocount( "grenade_frag_usa" ) );
    }
    else if ( var_1 == "ninebang_grenade" )
        self._id_999C = 1;

    self.throwinggrenade = 0;
}

_id_170C()
{
    self endon( "death" );
    common_scripts\utility::_id_A70A( "grenade_fire", "weapon_change" );
    self.throwinggrenade = 0;
}

_id_A8F1()
{
    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( var_1 == "c4" )
        {
            if ( !self._id_1DEF.size )
                thread _id_A8F2();

            self._id_1DEF[self._id_1DEF.size] = var_0;
            var_0._id_0117 = self;
            var_0 thread _id_1DF0();
            thread _id_1DF1( var_0 );
            var_0 thread _id_7205();
        }
    }
}

_id_1DF1( var_0 )
{
    var_0 waittill( "death" );
    self._id_1DEF = common_scripts\utility::_id_0F9B( self._id_1DEF, var_0 );
}

_id_A8F8()
{
    self endon( "spawned_player" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( var_1 == "claymore" || var_1 == "claymore_mp" )
        {
            var_0._id_0117 = self;
            var_0 thread _id_1DF0();
            var_0 thread _id_2334();
            var_0 thread _id_7206();
            var_0 thread _id_2335( self.team );
        }
    }
}

_id_2335( var_0 )
{
    self endon( "death" );
    wait 1;

    if ( isdefined( level._id_2337 ) )
    {
        self thread [[ level._id_2337 ]]( var_0 );
        return;
    }

    self _meth_8134( var_0, 1 );
    self._id_0022 = 2;
    self._id_01AA = -1000;
}

_id_2334()
{
    self endon( "death" );
    self waittill( "missile_stuck" );
    var_0 = 192;

    if ( isdefined( self._id_2E6A ) )
        var_0 = self._id_2E6A;

    var_1 = spawn( "trigger_radius", self.origin + ( 0, 0, 0 - var_0 ), 9, var_0, var_0 * 2 );
    thread _id_2D40( var_1 );

    if ( !isdefined( level._id_2336 ) )
        level._id_2336 = [];

    level._id_2336 = common_scripts\utility::_id_0F6F( level._id_2336, self );

    if ( !_id_0321::_id_5612() && level._id_2336.size > 15 )
        level._id_2336[0] delete();

    for (;;)
    {
        var_1 waittill( "trigger", var_2 );

        if ( isdefined( self._id_0117 ) && var_2 == self._id_0117 )
            continue;

        if ( isplayer( var_2 ) )
            continue;

        if ( var_2 _meth_81D7( self.origin, self ) > 0 )
        {
            self playsound( "claymore_activated_SP" );
            wait 0.4;

            if ( isdefined( self._id_0117 ) )
                self _meth_81D6( self._id_0117 );
            else
                self _meth_81D6( undefined );

            return;
        }
    }
}

_id_2D40( var_0 )
{
    self waittill( "death" );
    level._id_2336 = common_scripts\utility::_id_0F9B( level._id_2336, self );
    waitframe();

    if ( isdefined( var_0 ) )
        var_0 delete();
}

_id_A8F4()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "detonate" );
        var_0 = self getcurrentweapon();

        if ( var_0 == "c4" )
        {
            for ( var_1 = 0; var_1 < self._id_1DEF.size; var_1++ )
            {
                if ( isdefined( self._id_1DEF[var_1] ) )
                    self._id_1DEF[var_1] thread _id_A684( 0.1 );
            }

            self._id_1DEF = [];
        }
    }
}

_id_A8F3()
{
    self endon( "death" );
    self endon( "disconnect" );

    for (;;)
    {
        self waittill( "alt_detonate" );
        var_0 = self getcurrentweapon();

        if ( var_0 != "c4" )
        {
            var_1 = [];

            for ( var_2 = 0; var_2 < self._id_1DEF.size; var_2++ )
            {
                var_3 = self._id_1DEF[var_2];

                if ( isdefined( self._id_1DEF[var_2] ) )
                    var_3 thread _id_A684( 0.1 );
            }

            self._id_1DEF = var_1;
            self notify( "detonated" );
        }
    }
}

_id_A684( var_0 )
{
    self endon( "death" );
    wait( var_0 );
    self _meth_81D6();
}

_id_1DF0()
{
    self.health = 100;
    self _meth_82C3( 1 );
    self.maxhealth = 100000;
    self.health = self.maxhealth;
    var_0 = undefined;

    for (;;)
    {
        self waittill( "damage", var_1, var_0 );
        break;
    }

    self playsound( "claymore_activated_SP" );

    if ( level._id_1DF7 )
        wait( 0.1 + _func_0A3( 0.4 ) );
    else
        waitframe();

    if ( !isdefined( self ) )
        return;

    level._id_1DF7 = 1;
    thread _id_7D54();

    if ( isplayer( var_0 ) )
        self _meth_81D6( var_0 );
    else
        self _meth_81D6();
}

_id_7D54()
{
    waitframe();
    level._id_1DF7 = 0;
}

_id_8077( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < 60; var_2++ )
        waitframe();
}

_id_7205()
{
    self endon( "death" );
    self waittill( "missile_stuck" );
    _func_147( common_scripts\utility::_id_44F5( "c4_light_blink" ), self, "tag_fx" );
}

_id_7206()
{
    self endon( "death" );
    self waittill( "missile_stuck" );
    _func_147( common_scripts\utility::_id_44F5( "claymore_laser" ), self, "tag_fx" );
}

_id_23E2( var_0 )
{
    self waittill( "death" );
    var_0 delete();
}

_id_4486( var_0, var_1, var_2, var_3 )
{
    var_4 = [];

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    for ( var_5 = 0; var_5 < level.players.size; var_5++ )
    {
        if ( !isalive( level.players[var_5] ) || level.players[var_5].sessionstate != "playing" )
            continue;

        var_6 = level.players[var_5].origin + ( 0, 0, 32 );
        var_7 = distance( var_0, var_6 );

        if ( var_7 < var_1 && ( !var_2 || _id_A9C3( var_0, var_6, var_3, undefined ) ) )
        {
            var_8 = spawnstruct();
            var_8.isplayer = 1;
            var_8.isadestructable = 0;
            var_8.entity = level.players[var_5];
            var_8.damagecenter = var_6;
            var_4[var_4.size] = var_8;
        }
    }

    var_9 = getentarray( "grenade", "classname" );

    for ( var_5 = 0; var_5 < var_9.size; var_5++ )
    {
        var_10 = var_9[var_5].origin;
        var_7 = distance( var_0, var_10 );

        if ( var_7 < var_1 && ( !var_2 || _id_A9C3( var_0, var_10, var_3, var_9[var_5] ) ) )
        {
            var_8 = spawnstruct();
            var_8.isplayer = 0;
            var_8.isadestructable = 0;
            var_8.entity = var_9[var_5];
            var_8.damagecenter = var_10;
            var_4[var_4.size] = var_8;
        }
    }

    var_11 = getentarray( "destructable", "targetname" );

    for ( var_5 = 0; var_5 < var_11.size; var_5++ )
    {
        var_10 = var_11[var_5].origin;
        var_7 = distance( var_0, var_10 );

        if ( var_7 < var_1 && ( !var_2 || _id_A9C3( var_0, var_10, var_3, var_11[var_5] ) ) )
        {
            var_8 = spawnstruct();
            var_8.isplayer = 0;
            var_8.isadestructable = 1;
            var_8.entity = var_11[var_5];
            var_8.damagecenter = var_10;
            var_4[var_4.size] = var_8;
        }
    }

    return var_4;
}

_id_A9C3( var_0, var_1, var_2, var_3 )
{
    var_4 = undefined;
    var_5 = var_1 - var_0;

    if ( _func_0E5( var_5 ) < var_2 * var_2 )
        var_4 = var_1;

    var_6 = vectornormalize( var_5 );
    var_4 = var_0 + ( var_6[0] * var_2, var_6[1] * var_2, var_6[2] * var_2 );
    var_7 = bullettrace( var_4, var_1, 0, var_3 );

    if ( getdvarint( "scr_damage_debug" ) != 0 )
    {
        if ( var_7["fraction"] == 1 )
            thread _id_2B57( var_4, var_1, ( 1, 1, 1 ) );
        else
        {
            thread _id_2B57( var_4, var_7["position"], ( 1, 0.9, 0.8 ) );
            thread _id_2B57( var_7["position"], var_1, ( 1, 0.4, 0.3 ) );
        }
    }

    return var_7["fraction"] == 1;
}

_id_29C0( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( self.isplayer )
    {
        self._id_29D2 = var_5;
        self.entity thread [[ level.callbackplayerdamage ]]( var_0, var_1, var_2, 0, var_3, var_4, var_5, var_6, "none", 0 );
    }
    else
    {
        if ( self.isadestructable && ( var_4 == "artillery_mp" || var_4 == "claymore_mp" ) )
            return;

        self.entity notify( "damage", var_2, var_1 );
    }
}

_id_2B57( var_0, var_1, var_2 )
{
    for ( var_3 = 0; var_3 < 600; var_3++ )
        waitframe();
}

_id_6BCD( var_0, var_1, var_2, var_3 )
{
    self endon( "death" );

    switch ( var_1 )
    {
        case "concussion_grenade_mp":
            var_4 = 512;
            var_5 = 1 - distance( self.origin, var_0.origin ) / var_4;
            var_6 = 1 + 4 * var_5;
            waitframe();
            self _meth_8182( "concussion_grenade_mp", var_6 );
            break;
        default:
            break;
    }
}

_id_A8F2()
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "detonated" );
    level endon( "game_ended" );
    var_0 = 0;

    for (;;)
    {
        if ( self _meth_8341() )
        {
            var_0 = 0;

            while ( self _meth_8341() )
            {
                var_0 = var_0 + 0.05;
                waitframe();
            }

            if ( var_0 >= 0.5 )
                continue;

            var_0 = 0;

            while ( !self _meth_8341() && var_0 < 0.5 )
            {
                var_0 = var_0 + 0.05;
                waitframe();
            }

            if ( var_0 >= 0.5 )
                continue;

            if ( !self._id_1DEF.size )
                return;

            self notify( "alt_detonate" );
        }

        waitframe();
    }
}

_id_8CE2()
{
    self waittill( "explode", var_0 );
    wait 1;
    var_1 = spawn( "trigger_radius", var_0, 0, 128, 128 );
    var_1 thread _id_0319::_id_9DB7( var_1, ::_id_8556, ::_id_429C );
    wait 12;
    var_1 delete();
}

_id_8556( var_0 )
{
    if ( var_0 )
    {
        level _id_0321::_id_A566( "wb_grenade_testing_fog", 1.5 );
        self._id_72AB = 1;
    }
    else
    {
        level _id_0321::_id_A566( "", 2.5 );
        self._id_72AB = 0;
    }
}

_id_429C()
{
    return self._id_72AB;
}
