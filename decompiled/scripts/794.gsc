// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_527B()
{
    _func_0C8( "4329", "1" );
    _id_5279();
    level waittill( "load_finished" );
    _id_875A();
    thread _id_89BE();
    _id_0321::_id_0930( "WEAPON_TURRET_TAP_RELOAD", &"WEAPON_TURRET_TAP_RELOAD", _id_02D9::_id_4CFF );
    level.player thread _id_02FA::_id_635B();
    level._effect["flak38_explosion"] = loadfx( "vfx/explosion/rocket_explosion_default" );
}

_id_9460( var_0 )
{
    var_1 = [];

    if ( isdefined( var_0 ) && _func_0C0( var_0 ) )
    {
        foreach ( var_3 in var_0 )
        {
            if ( _func_031( var_3 ) )
                var_1[var_1.size] = _func_0AD( var_3 );
        }
    }
    else
    {

    }

    return var_1;
}

_id_5279()
{
    level._id_9F93 = [];
    level._id_9F92 = [];

    if ( _func_1B2( "turret/turret_properties.csv" ) )
    {
        var_0 = 2;

        for (;;)
        {
            var_1 = _func_1AE( "turret/turret_properties.csv", var_0, 0 );

            if ( !isdefined( var_1 ) || var_1 == "" )
                break;

            var_2 = spawnstruct();
            var_2._id_231A = var_1;
            var_2._id_6837 = _func_1AE( "turret/turret_properties.csv", var_0, 1 );
            var_2._id_682B = _func_1AE( "turret/turret_properties.csv", var_0, 2 );
            var_2._id_6829 = _func_1AE( "turret/turret_properties.csv", var_0, 3 );
            var_2._id_9F2B = _func_1AE( "turret/turret_properties.csv", var_0, 4 );
            var_2._id_9F13 = _func_1AE( "turret/turret_properties.csv", var_0, 5 );
            var_3 = _func_1AE( "turret/turret_properties.csv", var_0, 6 );
            var_2._id_1DB5 = int( var_3 ) > 0;

            if ( var_2._id_1DB5 )
            {
                var_4 = _func_1AE( "turret/turret_properties.csv", var_0, 7 );
                var_5 = _func_1AE( "turret/turret_properties.csv", var_0, 8 );
                var_6 = strtok( var_4, " " );
                var_7 = strtok( var_5, " " );
                var_2._id_1DB8 = _id_9460( var_6 );
                var_2._id_1DBA = _id_9460( var_7 );
            }

            var_2._id_6827 = _func_1AE( "turret/turret_properties.csv", var_0, 9 );
            var_2._id_6828 = _func_1AE( "turret/turret_properties.csv", var_0, 10 );
            var_2._id_9F0B = _func_1AE( "turret/turret_properties.csv", var_0, 11 );
            var_2._id_9F10 = _func_1AE( "turret/turret_properties.csv", var_0, 12 );
            var_2._id_6838 = _func_1AE( "turret/turret_properties.csv", var_0, 13 );
            var_2._id_9F4E = _func_1AE( "turret/turret_properties.csv", var_0, 14 );
            var_8 = _func_1AE( "turret/turret_properties.csv", var_0, 15 );

            if ( var_8 == "" )
                var_2._id_9F40 = undefined;
            else
            {
                var_8 = _func_337( var_8, "(" );
                var_8 = _func_337( var_8, ")" );
                var_9 = strtok( var_8, "," );
                var_2._id_9F40 = ( _func_0AD( var_9[0] ), _func_0AD( var_9[1] ), _func_0AD( var_9[2] ) );
            }

            var_10 = spawnstruct();
            var_10._id_7302 = _func_1AE( "turret/turret_properties.csv", var_0, 16 );
            var_10._id_72A6 = _func_1AE( "turret/turret_properties.csv", var_0, 17 );
            var_10._id_7275 = _func_1AE( "turret/turret_properties.csv", var_0, 18 );
            var_10._id_7277 = _func_1AE( "turret/turret_properties.csv", var_0, 19 );
            var_10._id_9F2B = _func_1AE( "turret/turret_properties.csv", var_0, 20 );
            var_10._id_9F13 = _func_1AE( "turret/turret_properties.csv", var_0, 21 );
            var_10._id_9F14 = _func_1AE( "turret/turret_properties.csv", var_0, 22 );
            var_10._id_726C = _func_1AE( "turret/turret_properties.csv", var_0, 23 );
            var_10._id_7270 = _func_1AE( "turret/turret_properties.csv", var_0, 24 );
            var_10._id_9F0B = _func_1AE( "turret/turret_properties.csv", var_0, 25 );
            var_10._id_9F10 = _func_1AE( "turret/turret_properties.csv", var_0, 26 );
            var_11 = _func_1AE( "turret/turret_properties.csv", var_0, 27 );

            if ( var_11 != "" )
                var_10._id_646B = var_11;

            var_10._id_72FC = _func_1AE( "turret/turret_properties.csv", var_0, 28 );
            var_10._id_72FE = _func_1AE( "turret/turret_properties.csv", var_0, 29 );
            var_10._id_72FD = _func_1AE( "turret/turret_properties.csv", var_0, 30 );
            var_10._id_9F42 = _func_1AE( "turret/turret_properties.csv", var_0, 31 );
            var_10._id_9F44 = _func_1AE( "turret/turret_properties.csv", var_0, 32 );
            var_10._id_9F43 = _func_1AE( "turret/turret_properties.csv", var_0, 33 );
            var_10._id_730E = _func_1AE( "turret/turret_properties.csv", var_0, 34 );
            var_10._id_9F4E = _func_1AE( "turret/turret_properties.csv", var_0, 35 );
            var_10._id_3A0D = _func_1AE( "turret/turret_properties.csv", var_0, 36 );
            var_10._id_3A0E = _func_1AE( "turret/turret_properties.csv", var_0, 37 );
            var_2._id_3926 = _func_1AE( "turret/turret_properties.csv", var_0, 38 );
            var_10._id_0B68 = _func_1AE( "turret/turret_properties.csv", var_0, 39 );
            var_10._id_0B6A = _func_1AE( "turret/turret_properties.csv", var_0, 40 );
            var_10._id_0B5D = _func_1AE( "turret/turret_properties.csv", var_0, 41 );
            var_10._id_0B69 = _func_1AE( "turret/turret_properties.csv", var_0, 42 );
            var_10._id_0B6B = _func_1AE( "turret/turret_properties.csv", var_0, 43 );
            var_10._id_A4B2 = _func_1AE( "turret/turret_properties.csv", var_0, 44 );
            var_10._id_5FD1 = _func_1AE( "turret/turret_properties.csv", var_0, 45 );
            var_10._id_5FD2 = _func_1AE( "turret/turret_properties.csv", var_0, 46 );
            var_10._id_60AB = _func_1AE( "turret/turret_properties.csv", var_0, 47 );
            var_2._id_0D9C = int( _func_1AE( "turret/turret_properties.csv", var_0, 48 ) );
            var_10._id_721E = int( _func_1AE( "turret/turret_properties.csv", var_0, 49 ) );
            var_10._id_721F = int( _func_1AE( "turret/turret_properties.csv", var_0, 50 ) );
            var_10._id_721D = int( _func_1AE( "turret/turret_properties.csv", var_0, 51 ) );
            var_2._id_6834 = _func_1AE( "turret/turret_properties.csv", var_0, 52 );

            if ( var_2._id_3926 == "" )
                var_2._id_3926 = undefined;

            if ( var_10._id_0B68 == "" )
                var_10._id_0B68 = undefined;

            if ( var_10._id_0B6A == "" )
                var_10._id_0B6A = undefined;

            if ( var_10._id_0B5D == "" )
                var_10._id_0B5D = undefined;

            if ( var_10._id_0B69 == "" )
                var_10._id_0B69 = undefined;

            if ( var_10._id_0B6B == "" )
                var_10._id_0B6B = undefined;

            if ( var_10._id_A4B2 == "" )
                var_10._id_A4B2 = undefined;

            if ( var_10._id_5FD1 == "" )
                var_10._id_5FD1 = undefined;

            if ( var_10._id_5FD2 == "" )
                var_10._id_5FD2 = undefined;

            if ( var_10._id_60AB == "" )
                var_10._id_60AB = undefined;

            if ( var_2._id_6834 == "" )
                var_2._id_6834 = undefined;

            level._id_9F93[var_1] = var_2;
            level._id_9F92[var_1] = var_10;
            var_0++;
        }
    }
}

#using_animtree("turret");

_id_40A3( var_0 )
{
    if ( isdefined( var_0 ) && var_0 != "" )
        return _func_2CB( #animtree, var_0 );
}

#using_animtree("player");

_id_40A2( var_0 )
{
    if ( isdefined( var_0 ) && var_0 != "" )
        return _func_2CB( #animtree, var_0 );
}

#using_animtree("generic_human");

_id_40A1( var_0 )
{
    if ( isdefined( var_0 ) && var_0 != "" )
        return _func_2CB( #animtree, var_0 );
}

_id_5277( var_0 )
{
    foreach ( var_2 in var_0 )
    {
        if ( var_2.type != "Turret" )
            continue;

        if ( !isdefined( var_2.target ) )
            continue;

        var_3 = getentarray( var_2.target, "targetname" );
        var_4 = var_3[0];
        var_5 = 0;

        foreach ( var_4 in var_3 )
        {
            if ( isdefined( var_4._id_003B ) && var_4._id_003B == "misc_turret" )
            {
                var_5++;
                _func_022( var_2, var_4 );
                var_2._id_9EDD = var_4;
            }
        }
    }
}

_id_2CC6( var_0 )
{
    waitframe();
}

_id_875A()
{
    var_0 = _func_0CD();

    foreach ( var_2 in var_0 )
        var_2 _id_0321::_id_0961( ::_id_0A75 );

    var_4 = _func_0CB( "all" );

    foreach ( var_6 in var_4 )
        var_6 _id_0A75();
}

_id_89BE()
{
    var_0 = _func_024();

    foreach ( var_2 in var_0 )
    {
        thread _id_89BD( var_2 );
        var_3 = _id_031C::_id_439F( var_2.classname );

        if ( isdefined( var_3 ) )
        {
            if ( isdefined( var_3._id_A4B2 ) && var_3._id_A4B2 != "" )
                precachemodel( var_3._id_A4B2 );

            if ( isdefined( var_3._id_5FD1 ) && var_3._id_5FD1 != "" )
                precachemodel( var_3._id_5FD1 );

            if ( isdefined( var_3._id_5FD2 ) && var_3._id_5FD2 != "" )
                precachemodel( var_3._id_5FD2 );

            if ( isdefined( var_3._id_60AB ) && var_3._id_60AB != "" )
                precachemodel( var_3._id_60AB );
        }
    }
}

_id_89BD( var_0 )
{
    var_0 thread _id_9F36();
    var_0 thread _id_9F39();
    var_0 thread _id_032F::_id_9F41( var_0 );

    if ( !_id_5633( var_0 ) )
        _id_89EF( var_0, var_0 );
}

_id_89EF( var_0, var_1 )
{
    var_0 thread _id_9F39();
    var_0 thread _id_4A8B();
    var_0 thread _id_8F62();
    var_1 thread _id_02D9::_id_7387( var_0 );
    var_0 thread _id_031B::_id_9F26();
    var_0 thread _id_9F35();
}

_id_5633( var_0 )
{
    var_1 = var_0 _meth_83F2();

    if ( !isdefined( var_1 ) || !isdefined( var_1._id_003B ) || var_1._id_003B != "script_vehicle" )
        return 0;
    else
        return 1;
}

_id_9F36()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "turret_deactivate" );

        if ( common_scripts\utility::_id_4B3F() )
        {
            var_0 = self _meth_85B0();

            foreach ( var_2 in var_0 )
            {
                var_2._id_76C8 = var_2 _id_431C();
                var_2 _meth_8063( 0, "all" );
            }

            common_scripts\utility::script_delay();

            foreach ( var_2 in var_0 )
            {
                var_5 = var_2 _id_431C();

                if ( isdefined( var_2 ) && var_5.size == 0 )
                {
                    foreach ( var_7 in var_2._id_76C8 )
                        var_2 _meth_8063( 1, var_7 );
                }

                var_2._id_76C8 = undefined;
            }
        }
    }
}

_id_431C()
{
    var_0 = [];
    var_1 = [ "axis", "allies", "neutral" ];

    foreach ( var_3 in var_1 )
    {
        if ( self _meth_86A2( var_3 ) )
            var_0[var_0.size] = var_3;
    }

    return var_0;
}

_id_9F39()
{
    self endon( "death" );

    for (;;)
    {
        var_0 = self _meth_80E2();
        self waittill( "turretownerchange" );
        var_1 = self _meth_80E2();

        if ( isdefined( var_1 ) )
        {
            _id_0323::_id_20BD( var_1 );
            continue;
        }
    }
}

_id_0A75()
{
    var_0 = self;

    if ( isdefined( var_0.target ) )
    {
        var_1 = _func_18E( var_0.target, "targetname" );

        if ( isdefined( var_1 ) && var_1 _id_031C::_id_562F() && var_0 _meth_818B( var_1 ) )
        {
            if ( isdefined( var_0._id_828E ) && var_0._id_828E )
                var_0 thread _id_031C::_id_0B21( var_1 );
        }
    }
}

_id_9EE5( var_0 )
{
    var_1 = _id_031C::_id_43A0( var_0.classname );

    if ( isdefined( var_1 ) && isdefined( var_1._id_0D9C ) && var_1._id_0D9C != 0 )
        return 1;

    if ( !var_0 _meth_80D8() )
        return 0;
    else
        return 1;
}

_id_8F62()
{
    self endon( "disable_turret_ammo" );

    if ( !_id_9EE5( self ) )
        return;

    var_0 = _id_031C::_id_43A0( self.classname );

    if ( !isdefined( var_0 ) )
        return;

    self._id_0D9C = var_0._id_0D9C;
    self._id_6047 = self._id_0D9C;

    if ( self._id_0D9C != -1 )
        thread _id_9F37();
}

_id_9F37()
{
    self endon( "death" );
    self endon( "disable_turret_ammo" );

    if ( !isdefined( self._id_0D9C ) )
    {
        self notify( "disable_turret_ammo" );
        return;
    }

    for (;;)
    {
        self waittill( "turret_fire", var_0 );
        var_1 = self _meth_80E2();

        if ( !isplayer( var_1 ) )
        {
            var_2 = 1;

            if ( isdefined( var_0 ) && var_0.size > 0 )
                var_2 = var_0.size;

            if ( var_2 > 0 )
            {
                self._id_0D9C = max( self._id_0D9C - var_2, 0 );

                if ( self._id_0D9C == 0 )
                    self notify( "turret_clip_empty" );
            }
        }
    }
}

_id_4A8B()
{
    if ( isdefined( self._id_8106 ) )
    {
        if ( self._id_8106 == -1 )
            self _meth_80DA();
        else
        {
            self _meth_80DB();
            var_0 = self _meth_817C();
            self _meth_817D( var_0, self._id_8106 );
        }
    }

    if ( isdefined( self._id_8104 ) )
    {
        if ( self._id_8104 == -1 )
            return;

        var_1 = self _meth_817B();
        self _meth_817D( self._id_8104, var_1 );
        return;
    }
}

_id_85B5( var_0 )
{
    var_1 = _id_46F2();
    var_2 = int( clamp( var_0, 0, _func_1A3( self._id_01D1 ) ) );
    level.player setweaponammoclip( self._id_01D1, var_2 );
}

_id_85B6( var_0 )
{
    var_1 = int( clamp( var_0, 0, _func_1D6( self._id_01D1 ) ) );
    var_2 = _id_46F1();
    level.player setweaponammostock( self._id_01D1, var_2 );
}

_id_30E0()
{
    self _meth_8175();
    self._id_0D9C = self._id_6047;
    self notify( "reload_complete" );
}

_id_46F1()
{
    if ( !self _meth_80D8() )
        return undefined;

    var_0 = self _meth_80E2();

    if ( isdefined( var_0 ) && var_0 == level.player )
        return level.player getweaponammoclip( self._id_01D1 );
    else
        return self _meth_817C();
}

_id_46F2()
{
    if ( !self _meth_80D8() )
        return undefined;

    var_0 = self _meth_80E2();

    if ( isdefined( var_0 ) && var_0 == level.player )
        return level.player getweaponammostock( self._id_01D1 );
    else
        return self _meth_817B();
}

_id_9F35()
{
    self endon( "death" );
    var_0 = level._id_9F93[self.classname];

    if ( !isdefined( var_0 ) || !isdefined( var_0._id_3926 ) )
        return;

    for (;;)
    {
        self waittill( "turret_fire", var_1 );

        if ( var_1.size > 0 )
        {
            foreach ( var_3 in var_1 )
                var_3 thread _id_623B( _func_0AD( var_0._id_3926 ), self _meth_80E2(), self );
        }

        waitframe();
    }
}

_id_623B( var_0, var_1, var_2 )
{
    self endon( "death" );
    var_3 = self.origin;
    var_4 = self.origin;

    for (;;)
    {
        if ( distancesquared( self.origin, var_4 ) > 576000000 )
        {
            self delete();
            return;
        }

        if ( !isdefined( level._id_0B90 ) || level._id_0B90 != gettime() )
        {
            var_5 = _func_1E1();
            level._id_0B8F = [];

            foreach ( var_7 in var_5 )
            {
                foreach ( var_10, var_9 in level._id_0B91 )
                {
                    if ( var_7._id_01C8 == var_10 )
                        level._id_0B8F[level._id_0B8F.size] = var_7;
                }
            }

            if ( isdefined( level._id_9F97 ) && level._id_9F97 )
            {
                var_12 = getentarray( "grenade", "classname" );
                level._id_0B8F = common_scripts\utility::_id_0F73( level._id_0B8F, var_12 );
            }

            level._id_0B90 = gettime();
        }

        var_13 = 0;
        var_14 = undefined;

        foreach ( var_16 in level._id_0B8F )
        {
            if ( !isalive( var_16 ) && var_16.classname != "grenade" )
                continue;

            var_17 = 0;
            var_18 = undefined;

            if ( !var_17 )
            {
                [var_20, var_21, var_18] = _id_02FA::_id_4107( var_16.origin, self.origin, var_3 );

                if ( var_21 < var_0 * var_0 )
                    var_17 = 1;
            }

            if ( var_17 )
            {
                playfx( level._effect["flak38_explosion"], var_18 );

                if ( isdefined( level._id_9F97 ) && level._id_9F97 )
                {
                    if ( var_16.classname == "grenade" )
                        var_16 notify( "my_explode", var_16.origin );
                }

                var_22 = var_16 _id_0323::_id_A321() / 2;

                if ( isdefined( var_2 ) && var_2.classname == "misc_turret_flak38" )
                    var_16 _meth_8059( var_22 + 1, var_18, var_1, self, "MOD_PROJECTILE", "turretweapon_ger_btry_flak38" );
                else
                    var_16 _meth_8059( var_22 + 1, var_18, var_1, self, "MOD_PROJECTILE" );

                var_13 = 1;
            }
        }

        if ( var_13 )
        {
            self delete();
            return;
        }

        var_3 = self.origin;
        waitframe();
    }
}

_id_7EE8( var_0, var_1, var_2 )
{
    var_3 = 100.0;
    var_4 = var_0 _meth_85E5();
    var_5 = var_3 * _func_0A6( -1 * var_4 );
    var_6 = var_3 * _func_0A6( -1 * var_1 );
    var_7 = _func_0D9( var_3 * var_3 - var_5 * var_5 );
    var_8 = _func_0D9( var_3 * var_3 - var_6 * var_6 );
    var_9 = ( var_7, 0, var_5 );
    var_10 = ( var_8, 0, var_6 );
    var_11 = var_0 gettagorigin( "TAG_PITCH" ) + _func_112( var_9, var_0.angles );
    var_12 = var_0 gettagorigin( "TAG_PITCH" ) + _func_112( var_10, var_0.angles );
    var_13 = common_scripts\utility::_id_8FFC();
    var_13.origin = var_11;
    var_14 = var_0 _meth_80FC();

    if ( isdefined( var_14 ) )
        return;

    var_15 = var_0 _meth_806D();

    if ( var_15 != "manual" )
        var_0 _meth_806C( "manual" );

    var_16 = var_0 _meth_8698();

    if ( var_16 )
        var_0 _meth_8158();

    var_0 _meth_8158();
    var_0 _meth_80FD( var_13, ( 0, 0, 0 ), 1 );
    var_13 _meth_82B1( var_12, var_2 );
    wait( var_2 );

    if ( isdefined( var_0 ) )
    {
        var_0 _meth_80FE();

        if ( var_15 != "manual" )
            var_0 _meth_806C( var_15 );

        if ( var_16 )
            var_0 _meth_8175();
    }

    var_13 delete();
}

_id_85BA( var_0, var_1 )
{
    [var_3, var_4] = _id_40A9( var_0 );

    if ( !isdefined( self._id_34A4 ) )
        self._id_34A4 = self _meth_85E7();

    self _meth_85A9( var_3 );
}

_id_85B8( var_0, var_1 )
{
    [var_3, var_4] = _id_40A9( var_0 );

    if ( !isdefined( self._id_34A4 ) )
        self._id_34A4 = self _meth_85E7();

    if ( !isdefined( self._id_34BA ) )
        self._id_34BA = self _meth_85E6();

    self _meth_85A9( var_3, var_4 );
}

_id_85B9( var_0 )
{
    [var_2, var_3] = _id_40A7( var_0 );

    if ( !isdefined( self._id_34A4 ) )
        self._id_34A4 = self _meth_85E7();

    self _meth_85A9( var_2 );
}

_id_40A7( var_0 )
{
    return _id_40A8( self, var_0, 1 );
}

_id_40A9( var_0 )
{
    return _id_40A8( self, var_0, 0 );
}

#using_animtree("turret");

_id_40A8( var_0, var_1, var_2 )
{
    var_0 endon( "death" );
    var_3 = _func_286( var_1 );
    var_4 = undefined;

    if ( var_2 )
        var_4 = "first_frame";
    else
        var_4 = "last_frame";

    if ( !isdefined( level._id_9EF0 ) )
        level._id_9EF0 = [];

    if ( !isdefined( level._id_9EF0[var_0.model] ) )
        level._id_9EF0[var_0.model] = [];

    if ( !isdefined( level._id_9EF0[var_0.model][var_3] ) )
        level._id_9EF0[var_0.model][var_3] = [];

    if ( !isdefined( level._id_9EF0[var_0.model][var_3][var_4] ) )
    {
        level._id_9EF0[var_0.model][var_3][var_4] = [];
        var_5 = spawn( "script_model", var_0.origin );
        var_5 setmodel( var_0.model );
        var_5.angles = var_0.angles;

        if ( isdefined( var_0._id_0EC4 ) && isdefined( level._id_80C8[var_0._id_0EC4] ) )
            var_5 _meth_810F( level._id_80C8[var_0._id_0EC4] );
        else
            var_5 _meth_810F( #animtree );

        var_5 _meth_805C();
        var_5 _meth_8146( var_1, 1.0, 0.0 );
        var_5 _meth_83CC( var_1, 0.0 );

        if ( !var_2 )
            var_5 _meth_8111( var_1, 1.0 );
        else
            var_5 _meth_8111( var_1, 0.0 );

        waitframe();
        var_6 = var_5 _meth_8181( "TAG_PITCH" );
        var_7 = _func_233( var_0.angles );
        var_8 = _func_110( var_7, var_6 );
        var_9 = _func_0DD( var_8[1] );
        var_10 = _func_0DD( var_8[0] );
        var_5 delete();
        level._id_9EF0[var_0.model][var_3][var_4][0] = var_10;
        level._id_9EF0[var_0.model][var_3][var_4][1] = var_9;
    }

    for ( var_11 = 0; !isdefined( level._id_9EF0[var_0.model][var_3][var_4][0] ) || !isdefined( level._id_9EF0[var_0.model][var_3][var_4][1] ); var_11 = var_11 + 1 )
        waitframe();

    return [ level._id_9EF0[var_0.model][var_3][var_4][0], level._id_9EF0[var_0.model][var_3][var_4][1] ];
}

_id_9F0D()
{
    if ( isdefined( self._id_81FA ) && isdefined( self._id_9F0E ) )
    {
        if ( self._id_9F0E.size >= self._id_81FA )
            return 0;
    }

    return 1;
}

_id_9F0C( var_0 )
{
    if ( isdefined( self._id_81FA ) )
    {
        if ( !isdefined( self._id_9F0E ) )
        {
            self._id_9F0E = [];
            self._id_9F0E[self._id_9F0E.size] = var_0._id_A01E;
        }
        else if ( !common_scripts\utility::_id_0F79( self._id_9F0E, var_0._id_A01E ) )
            self._id_9F0E[self._id_9F0E.size] = var_0._id_A01E;
    }
}

_id_9F0F()
{
    self._id_9F0E = [];
}

_id_4348( var_0, var_1 )
{
    var_2 = undefined;

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    var_3 = ( 62.36, 3.827, 0 );
    var_4 = _id_031C::_id_43A0( var_0.classname, var_0 );

    if ( isdefined( var_4._id_9F40 ) )
        var_2 = var_4._id_9F40;
    else
        var_2 = var_3;

    if ( var_1 )
    {
        if ( var_0 _meth_8445( "TAG_TURRET" ) == -1 )
            var_7 = var_0.origin;
        else
            var_7 = var_0 gettagorigin( "TAG_TURRET" );

        var_8 = var_7 - _func_112( var_2, var_0.angles );
        return var_8;
    }
    else
        return var_2;
}
