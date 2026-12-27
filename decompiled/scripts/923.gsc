// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_A3E7()
{
    if ( _id_4B4B() )
    {
        _id_A3A8( 0 );
        _id_A3AB( 0 );
        _id_A3DE();
    }
}

_id_A3E6()
{
    if ( _id_4B4B() )
    {
        _id_A3A8( 1 );
        _id_A3AB( 1 );
    }
}

_id_4B4B()
{
    if ( self _meth_85C3() != "none" && self _meth_8445( "TAG_FLASH" ) >= 0 )
        return 1;
    else
        return 0;
}

_id_A3DF( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 1.5;

    if ( !isdefined( var_1 ) )
        var_1 = 1;

    if ( !isdefined( var_2 ) )
        var_2 = 3;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    if ( !isdefined( var_4 ) )
        var_4 = undefined;

    if ( !isdefined( var_5 ) )
        var_5 = undefined;

    thread _id_A3DD( var_0 );
    thread _id_A3DC( var_1, var_2, var_3, var_4, var_5 );
    thread _id_A3E0();
}

_id_A3DE()
{
    _id_A3DF( undefined, undefined, undefined, undefined, undefined, undefined );
}

_id_A3E0()
{
    self endon( "death" );
    self endon( "vehicle_dismount" );
    self notify( "stop_vehicleweapon_think" );
    self endon( "stop_vehicleweapon_think" );
    self._id_2F39 = undefined;
    self._id_2F5F = undefined;
    thread _id_0B5F();
    thread _id_A3C8();
    thread _id_A092();
    thread _id_A31A();
}

_id_A3A8( var_0 )
{
    self._id_2F39 = var_0;
}

_id_A3AB( var_0 )
{
    self._id_2F5F = var_0;

    if ( var_0 )
    {
        self._id_0B18 = undefined;

        if ( 0 )
        {
            self._id_0B19 = undefined;
            self._id_0B1B = undefined;
            self._id_0B1A = undefined;
        }

        self _meth_825D();
    }
}

_id_A3AC( var_0 )
{
    self endon( "end_grenade_respose_function" );
    self._id_7DB8 = var_0;

    if ( !var_0 )
        self notify( "end_grenade_respose_function" );
    else
    {
        while ( var_0 )
        {
            level.player waittill( "threat_grenade_marking_started", var_1 );
            self._id_0B18 = undefined;
            self._id_0B1A = undefined;

            foreach ( var_3 in self._id_615C )
                self notify( "mgturret_acquire_new_target" );

            waitframe();
        }
    }
}

_id_A3DC( var_0, var_1, var_2, var_3, var_4 )
{
    if ( !isdefined( self._id_A2CA ) )
        self._id_A2CA = spawnstruct();

    self._id_A2CA._id_61B8 = var_0;
    self._id_A2CA._id_6068 = var_1 + 0.001;
    self._id_A2CA._id_1434 = isdefined( var_2 ) && var_2;
    self._id_A2CA._id_1DBB = var_3;
    self._id_A2CA._id_99E9 = var_4;
}

_id_A3DD( var_0 )
{
    if ( !isdefined( self._id_A2CA ) )
        self._id_A2CA = spawnstruct();

    self._id_A2CA._id_A0CF = var_0;
}

_id_A3A9( var_0 )
{
    if ( _id_5644( var_0 ) && ( _func_296( var_0 ) || !_func_296( var_0 ) && !var_0 _id_032A::_id_5551() ) )
    {
        self._id_0B1B = var_0;

        if ( !isdefined( self._id_2F5F ) || !self._id_2F5F )
        {
            if ( _id_5645( var_0 ) )
                self _meth_825B( var_0 );
            else
                self _meth_825C( var_0 );
        }
    }
}

_id_0B5F()
{
    self endon( "death" );
    self endon( "vehicle_dismount" );
    self endon( "stop_vehicleweapon_think" );

    for (;;)
    {
        self waittill( "damage", var_0, var_1 );

        if ( isdefined( var_0 ) && var_0 > 0 && isdefined( var_1 ) && _func_0C1( var_1 ) && isalive( var_1 ) && !_id_032A::_id_1183( var_1 ) && !_id_032A::_id_1185( var_1 ) )
        {
            self._id_0B1A = var_1;
            waittillframeend;
            self notify( "update_target" );
            self._id_0B1A _id_0321::_id_A652( "death", 7 );
        }
    }
}

_id_4B2E( var_0, var_1 )
{
    if ( _id_5645( var_0 ) && _id_5645( var_1 ) )
        return var_0 != var_1;

    if ( _id_5645( var_0 ) != _id_5645( var_1 ) )
        return 1;

    return self._id_0B18 != self._id_0B19;
}

_id_A3C8()
{
    self endon( "death" );
    self endon( "vehicle_dismount" );
    self endon( "stop_vehicleweapon_think" );
    var_0 = undefined;

    for (;;)
    {
        if ( isdefined( self._id_0B1B ) )
            self._id_0B19 = self._id_0B1B;
        else if ( isdefined( self._id_0B1A ) )
            self._id_0B19 = self._id_0B1A;

        if ( isdefined( self._id_2F5F ) && self._id_2F5F )
        {
            waitframe();
            continue;
        }

        if ( isdefined( self._id_0B19 ) )
        {
            if ( !_id_5644( self._id_0B19 ) )
                self._id_0B19 = undefined;
            else if ( !isdefined( self._id_0B18 ) || _id_4B2E( self._id_0B19, self._id_0B18 ) )
            {
                if ( isdefined( self._id_0B1B ) && self._id_0B19 == self._id_0B1B || isdefined( self._id_0B1A ) && self._id_0B19 == self._id_0B1A && !isdefined( self._id_0B18 ) )
                {
                    if ( isdefined( self._id_0B18 ) && !_id_5645( self._id_0B18 ) )
                        self._id_0B18._id_981A = 0;

                    self._id_0B18 = self._id_0B19;

                    if ( !_id_5645( self._id_0B18 ) )
                        self._id_0B18._id_981A = -50;

                    self notify( "main_barrel_target_update" );
                }
            }
        }
        else
            self._id_0B18 = undefined;

        if ( isdefined( self._id_0B18 ) && ( isdefined( self._id_7D33 ) && self._id_7D33 ) && !_id_9EF5( self._id_0B18 ) )
        {
            if ( isdefined( self._id_0B1B ) && self._id_0B18 == self._id_0B1B )
                self._id_0B1B = undefined;

            if ( isdefined( self._id_0B1A ) && self._id_0B18 == self._id_0B1A )
                self._id_0B1A = undefined;

            self._id_0B18 = undefined;
        }

        if ( !_id_5644( self._id_0B18 ) )
        {
            self._id_0B18 = _id_0871();

            if ( isdefined( self._id_0B18 ) )
            {
                self._id_0B18._id_981A = -50;
                self notify( "main_barrel_target_update" );
            }
        }

        var_1 = 1.5;

        if ( isdefined( self._id_A2CA ) && isdefined( self._id_A2CA._id_A0CF ) )
            var_1 = self._id_A2CA._id_A0CF;

        if ( 0 )
        {
            if ( !isdefined( var_0 ) || !isdefined( self._id_0B18 ) )
                self notify( "main_barrel_target_changed" );
            else if ( _id_5645( var_0 ) && !_id_5645( self._id_0B18 ) )
                self notify( "main_barrel_target_changed" );
            else if ( !_id_5645( var_0 ) && _id_5645( self._id_0B18 ) )
                self notify( "main_barrel_target_changed" );
            else if ( var_0 != self._id_0B18 )
                self notify( "main_barrel_target_changed" );

            var_0 = self._id_0B18;
        }

        _id_0321::_id_A652( "update_target", var_1 );
    }
}

_id_5645( var_0 )
{
    return _func_296( var_0 );
}

_id_5644( var_0 )
{
    if ( _id_5645( var_0 ) )
        return 1;

    return isdefined( var_0 ) && !_func_279( var_0 ) && ( !isdefined( var_0.health ) || isdefined( var_0.health ) && var_0.health >= 0 );
}

_id_55CD( var_0 )
{
    var_1 = undefined;

    if ( !isdefined( var_0 ) )
        return 0;

    if ( _id_5645( var_0 ) )
        var_1 = var_0;
    else
        var_1 = var_0.origin + ( 0, 0, 50 );

    var_2 = var_1 - self gettagorigin( "tag_flash" );
    var_2 = vectornormalize( var_2 );
    var_3 = self _meth_8181( "tag_flash" );
    var_4 = anglestoforward( var_3 );
    var_5 = vectordot( var_2, var_4 );

    if ( var_5 > 0.95 )
        return 1;

    return 0;
}

_id_0871()
{
    var_0 = undefined;

    if ( self._id_82B2 == "allies" )
        var_0 = "axis";
    else if ( self._id_82B2 == "axis" )
        var_0 = "allies";

    if ( isdefined( var_0 ) )
    {
        var_1 = _func_0CB( var_0 );
        var_2 = _id_0321::_id_4711();

        foreach ( var_4 in var_2 )
        {
            if ( isdefined( var_4._id_82B2 ) && var_4._id_82B2 == var_0 )
                var_1[var_1.size] = var_4;
        }

        if ( isdefined( var_1 ) && var_1.size > 0 )
        {
            var_6 = randomint( var_1.size );
            var_7 = undefined;
            var_8 = undefined;

            for ( var_9 = 0; var_9 < var_1.size; var_9++ )
            {
                var_10 = ( var_9 + var_6 ) % var_1.size;
                var_11 = var_1[var_10];

                if ( isdefined( var_11 ) && isalive( var_11 ) )
                {
                    var_12 = _id_4379( var_11 );

                    if ( !isdefined( var_7 ) || var_12 > var_7 )
                    {
                        var_7 = var_12;
                        var_8 = var_11;
                    }
                }
            }

            if ( isdefined( var_7 ) )
                return var_8;
        }
    }

    if ( !0 && self._id_82B2 == "axis" )
        return level.player;

    return undefined;
}

_id_4379( var_0 )
{
    var_1 = 0;
    var_2 = 16384;
    var_3 = 2250000;
    var_4 = self gettagorigin( "tag_flash" );
    var_5 = distancesquared( var_4, var_0.origin );

    if ( var_5 < var_2 )
        return 0;

    if ( var_5 > var_3 )
        return 0;

    var_1 = 100 * ( 1 - ( var_5 - var_2 ) / ( var_3 - var_2 ) );

    if ( !_id_9EF5( var_0 ) )
        return 0;

    if ( _id_55CD( var_0 ) )
        var_1 = var_1 + 50;

    if ( isdefined( var_0._id_981A ) )
        var_1 = var_1 + var_0._id_981A;

    if ( isdefined( self._id_7DB8 ) && self._id_7DB8 && isdefined( var_0._id_2E4F ) && isdefined( var_0._id_2E4F["grenade"] ) )
        var_1 = var_1 + 500;

    return var_1;
}

_id_9EF5( var_0 )
{
    if ( _id_5645( var_0 ) )
        return 1;

    var_1 = self gettagorigin( "tag_flash" );

    if ( _func_07F( var_1, var_0.origin + ( 0, 0, 40 ), 0, self, var_0 ) )
        return 1;
    else
        return 0;
}

_id_A092()
{
    self endon( "death" );
    self endon( "vehicle_dismount" );
    self endon( "stop_vehicleweapon_think" );

    for (;;)
    {
        var_0 = ( _func_0A4( -128, 128 ), _func_0A4( -128, 128 ), _func_0A4( -12, 36 ) );

        if ( !_id_5645( self._id_0B18 ) )
            var_0 = var_0 + ( 0, 0, 50 );

        thread _id_A091( var_0 );
        _id_0321::_id_A652( "main_barrel_target_update", 1.5 );
    }
}

_id_A091( var_0 )
{
    self notify( "kill_update_aim_offset" );
    self endon( "kill_update_aim_offset" );
    self endon( "death" );
    self endon( "vehicle_dismount" );
    self endon( "stop_vehicleweapon_think" );
    self endon( "main_barrel_target_update" );
    var_1 = undefined;
    var_2 = 0.5;
    var_3 = 0;

    for ( var_4 = ( 1, 0, 0 ); isdefined( self._id_0B18 ) && _id_5644( self._id_0B18 ); var_4 = var_4 * 0.5 )
    {
        var_5 = var_0;

        if ( _id_5645( self._id_0B18 ) )
        {
            self _meth_825B( self._id_0B18 + var_5 );
            var_1 = ( 0, 0, 0 );
        }
        else
        {
            if ( isdefined( self._id_0B18._id_0794 ) && isdefined( self._id_0B18._id_0794._id_7587 ) && self._id_0B18._id_0794._id_7587 == "crouch" )
                var_5 = var_0 - ( 0, 0, 15 );

            self _meth_825C( self._id_0B18, var_5 );
            var_1 = ( 0, 0, 50 );
        }

        var_0 = var_0 - var_1;
        var_0 = var_0 * 0.2;
        var_0 = var_0 + var_1;
        wait( var_2 );
        var_3++;
    }
}

_id_A31A()
{
    self endon( "death" );
    self endon( "vehicle_dismount" );
    self endon( "stop_vehicleweapon_think" );
    var_0 = undefined;
    var_1 = undefined;

    if ( isdefined( self._id_A2CA ) && isdefined( self._id_A2CA._id_61B8 ) )
    {
        var_0 = self._id_A2CA._id_61B8;
        var_1 = self._id_A2CA._id_6068;
    }
    else
    {
        var_0 = 1;
        var_1 = 3;
    }

    for (;;)
    {
        var_2 = 0;

        if ( isdefined( self._id_2F39 ) && self._id_2F39 )
        {
            waitframe();
            continue;
        }

        if ( _id_5644( self._id_0B18 ) && _id_9EF5( self._id_0B18 ) )
            var_2 = _id_3BB2();

        var_3 = _func_0A5( var_0, var_1 );

        if ( 0 )
        {
            _id_0321::_id_A652( "main_barrel_target_changed", var_3 );
            continue;
        }

        wait( var_3 );
    }
}

_id_3BB2()
{
    self endon( "death" );
    self endon( "stop_vehicleweapon_think" );
    var_0 = undefined;
    var_1 = undefined;

    if ( isdefined( self._id_A2CA ) && isdefined( self._id_A2CA._id_1DBB ) )
    {
        var_1 = self._id_A2CA._id_1DBB;
        var_0 = self._id_A2CA._id_99E9;
    }

    if ( !isdefined( var_1 ) )
    {
        var_1 = 0;
        var_0 = 0;
    }

    var_1--;

    while ( _id_5644( self._id_0B18 ) && !_id_55CD( self._id_0B18 ) )
        wait 0.5;

    for (;;)
    {
        var_2 = 0;

        if ( isdefined( self._id_A2CA._id_1434 ) )
            var_2 = self._id_A2CA._id_1434;

        if ( isdefined( self._id_A2CA ) && var_2 )
        {
            var_3 = self gettagorigin( "tag_flash" );
            var_4 = var_3 + anglestoforward( self _meth_8181( "tag_flash" ) ) * 10000;

            if ( _id_0321::_id_8B2F( var_3, var_4 ) )
                return 0;
        }

        self _meth_8263();
        _id_0363::_id_8D74( "titan_walker_weapon_fire" );
        var_1--;

        if ( var_1 < 0 )
            break;

        wait( var_0 );
    }

    return 1;
}

_id_4A46()
{
    level.player endon( "death" );
    self endon( "death" );

    for (;;)
    {
        self waittill( "turret_fire" );
        var_0 = self _meth_8251();

        if ( isdefined( var_0 ) && var_0 == level.player )
        {
            if ( isdefined( self._id_01C8 ) && self._id_01C8 == "usa_tank_sherman_player" )
                self _meth_8263( "TAG_CAMERA", 2 );
            else
                self _meth_8263();

            if ( isdefined( self._id_A9C7 ) )
            {
                self _meth_8148( self._id_A9C7, 1, 0 );
                common_scripts\utility::_id_2CBE( _func_065( self._id_A9C7 ), ::_meth_813D, self._id_A9C7, 1 );
            }
        }

        waitframe();
    }
}
