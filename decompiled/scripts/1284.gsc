// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5341()
{
    var_0 = _id_0502::_id_2548( "raid_escort_vehicle_gate", ::_id_7943 );
    var_1 = var_0 _id_0502::_id_2548( "model", ::_id_7944 );
    var_1 _id_0502::_id_2548( "close_pos", _id_0502::_id_2081 );
    var_1 _id_0502::_id_2548( "open_pos", _id_0502::_id_2080 );
    var_2 = var_0 _id_0502::_id_2548( "trigger", ::_id_7946 );
    var_3 = _id_0502::_id_2548( "raid_escort_vehicle_wall", ::_id_795F );
    var_4 = var_3 _id_0502::_id_2548( "explosive_trigger", _id_04F7::_id_7968 );
    var_4 _id_0502::_id_2548( "explosive_model", _id_04F7::_id_7964 );
    var_4 _id_0502::_id_2548( "explosive_model_cant_use", _id_04F7::_id_7965 );
    var_4 _id_0502::_id_2548( "delete_on_trigger", _id_0502::_id_207A );
    var_4 _id_0502::_id_2548( "physics_launch_on_trigger", _id_0502::_id_2087 );
    var_4 _id_0502::_id_2548( "show_on_trigger", _id_0502::_id_2088 );
    var_4 _id_0502::_id_2548( "fx_on_trigger", _id_0502::_id_207B );
    var_3 _id_0502::_id_2548( "cant_use_trigger", _id_04F7::_id_7962 );
    var_5 = _id_0502::_id_2548( "raid_bridge", ::_id_792B );
    var_5 _id_0502::_id_2548( "engineer_crate", ::_id_79C5 );
    var_5 _id_0502::_id_2548( "destroyed", ::_id_7932 );
    var_5 _id_0502::_id_2548( "build", ::_id_7933 );
    var_5 _id_0502::_id_2548( "remove", ::_id_7934 );
    var_2 = var_5 _id_0502::_id_2548( "cant_build_trigger", ::_id_7931 );
    var_6 = _id_0502::_id_2548( "raid_hedgehog", ::_id_797D );
    var_6 _id_0502::_id_2548( "trigger", ::_id_7990 );
    var_6 _id_0502::_id_2548( "model", ::_id_798C );
    var_6 _id_0502::_id_2548( "ghost_model", ::_id_798A );
    var_6 _id_0502::_id_2548( "explosive_model", ::_id_7988 );
    var_6 _id_0502::_id_2548( "collision", ::_id_7980 );
    var_6 _id_0502::_id_2548( "animated_model", ::_id_797E );
    var_7 = _id_0502::_id_2548( "raid_blocker_vehicle", ::_id_7928 );
    var_8 = var_7 _id_0502::_id_2548( "repair_trigger", ::_id_7927 );
    var_9 = var_8 _id_0502::_id_2548( "part_pick_up_trigger", ::_id_79F5 );
    var_10 = var_8 _id_0502::_id_2548( "missing_part_model" );
    var_11 = _id_0502::_id_2548( "move_gravity_on_trigger", _id_0502::_id_2085 );
    var_12 = _id_0502::_id_2548( "move_on_trigger", _id_0502::_id_2086 );
    var_13 = _id_0502::_id_2548( "fx_on_trigger", _id_0502::_id_207B );
    var_14 = _id_0502::_id_2548( "delete_on_trigger", _id_0502::_id_207A );
    var_15 = _id_0502::_id_2548( "link_to_on_trigger", _id_0502::_id_2083 );
    var_16 = _id_0502::_id_2548( "sound_on_trigger", _id_0502::_id_2089 );
}

raiddrivablevehiclespawn( var_0, var_1 )
{
    waittillframeend;
    var_2 = _id_0503::_id_2838( var_0, var_1, 1, 0, 0 );
    var_2.target = var_0.target;
    var_2 _meth_82C3( 1 );
    var_2.health = 2000;
    var_2.maxhealth = 2000;
    var_2 _meth_867B( 1 );
    var_2 thread _id_0502::_id_2FC4();
    var_2.isdrivable = 1;
    _id_0502::_id_09FF( var_2 );
    thread _id_7954( var_2 );
    _id_794B( var_2, undefined, undefined, undefined, var_1 );
    var_2._id_835F notify( "end_watchForSecondPlayerUsage" );
    var_2._id_9EDD thread _id_0503::_id_A914();
    var_2.secondplayerturret_prev = var_2._id_835F;
    var_2._id_835F = var_2._id_9EDD;
    var_2 thread vehiclesetusablebyteam( var_1 );
    return var_2;
}

_id_795B( var_0 )
{
    waittillframeend;
    var_1 = _id_0503::_id_2838( var_0, game["attackers"], 1, 0, 0 );
    var_1.target = var_0.target;
    var_1 _meth_80B3();
    var_1 _meth_82C3( 1 );
    var_1.damagecallback = ::_id_7941;
    var_1.health = 2000;
    var_1.maxhealth = 2000;
    var_1._id_A3EF = 1;
    var_1 _meth_867B( 1 );
    var_1 thread _id_0502::_id_2FC4();
    var_1 thread _id_7947();
    _id_7949( var_1 );
    var_1 _meth_827C( var_1._id_92ED );
    thread _id_7954( var_1 );
    var_1._id_384F = 4;
    var_1._id_3835 = 5;
    var_1._id_3837 = 5;
    var_1._id_931A = "";
    var_1._id_17D9 = 0;
    var_1._id_17DC = 0;
    var_1._id_664C = 0;
    var_1._id_6EA0 = 0;
    var_1._id_A045 = ::_id_A3FE;
    _id_794B( var_1 );
    _id_795C( var_1 );

    if ( isdefined( var_1._id_9EDD ) && var_1 _meth_8221() )
        var_1 thread _id_795E();

    self._id_A2C8 = var_1;
}

_id_7947()
{
    var_0 = 4000000;
    var_1 = 0.85;

    for (;;)
    {
        var_2 = self.health - self._id_006A;
        var_3 = var_2 / self.health;

        foreach ( var_5 in level.players )
        {
            if ( !maps\mp\_utility::isreallyalive( var_5 ) || common_scripts\utility::_id_562E( self._id_664C ) )
            {
                var_5 _id_73D1();
                continue;
            }

            var_6 = distancesquared( var_5.origin, self.origin );
            var_7 = 0;

            if ( var_6 < var_0 )
            {
                var_8 = anglestoforward( var_5 getplayerangles() );
                var_9 = vectornormalize( self.origin - var_5 getvieworigin() );
                var_10 = vectordot( var_8, var_9 );

                if ( var_10 >= var_1 )
                    var_7 = 1;
            }

            if ( var_7 && _func_07E( var_5 getvieworigin(), self.origin + ( 0, 0, 30 ), 0, self ) )
            {
                if ( !isdefined( var_5._id_97BC ) )
                {
                    var_5._id_97BC = var_5 maps\mp\gametypes\_hud_util::_id_27CF( ( 1, 1, 1 ), 200, 10 );
                    var_5._id_97BC maps\mp\gametypes\_hud_util::setpoint( "CENTER", undefined, 0, -200 );
                }

                var_11 = 1;

                if ( var_3 > 0.5 )
                    var_11 = 1 - 2 * ( var_3 - 0.5 );

                var_12 = 1;

                if ( var_3 < 0.5 )
                    var_12 = var_3 / 0.5;

                var_13 = 0;
                var_5._id_97BC maps\mp\gametypes\_hud_util::_id_A0E3( var_3 );
                var_5._id_97BC._id_1586.color = ( var_11, var_12, var_13 );
            }
            else
                var_5 _id_73D1();
        }

        waitframe();
    }
}

_id_73D1()
{
    if ( isdefined( self._id_97BC ) )
    {
        if ( isdefined( self._id_97BC._id_1586 ) )
            self._id_97BC._id_1586 destroy();

        self._id_97BC destroy();
    }
}

_id_7941( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( !isdefined( var_1 ) || var_1.classname == "worldspawn" || !isplayer( var_1 ) )
        return;

    if ( !_func_17B( var_4 ) )
        return;

    if ( isdefined( var_1.team ) )
    {
        if ( self.team == var_1.team )
            return;
    }
    else if ( isdefined( var_1._id_0117 ) && isdefined( var_1._id_0117.team ) )
    {
        if ( self.team == var_1._id_0117.team )
            return;
    }

    var_12 = var_2;

    if ( isdefined( var_5 ) )
    {
        var_13 = var_5;

        if ( _func_30D( var_5 ) )
            var_13 = maps\mp\_utility::_id_452B( var_5 );

        if ( maps\mp\_utility::_id_5856( var_13 ) )
            var_13 = maps\mp\gametypes\_class::_id_4432( var_13 );

        switch ( var_13 )
        {
            case "panzerschreck_mp":
            case "bazooka_mp":
            case "bouncingbetty_mp":
            case "c4_mp":
                var_12 = self.health * 0.25;
                break;
        }
    }

    var_1 _id_04C7::_id_A102( "standard" );
    self._id_006A = self._id_006A + var_12;

    if ( self._id_006A >= self.maxhealth )
    {
        self _meth_82C3( 0 );
        self notify( "break_down" );
    }
}

_id_7954( var_0 )
{
    var_0 endon( "death" );
    level endon( "game_ended" );

    for (;;)
    {
        var_1 = [];
        var_2 = [];

        foreach ( var_4 in level.players )
        {
            if ( var_4.team == var_0.team )
            {
                var_1[var_1.size] = var_4;
                continue;
            }

            var_2[var_2.size] = var_4;
        }

        if ( var_1.size > 0 )
            var_0 _meth_8429( var_1, 2, 1 );

        if ( var_2.size > 0 )
            var_0 _meth_8429( var_2, 1, 1 );

        level waittill( "joined_team" );
    }
}

_id_A3FE( var_0 )
{
    if ( var_0 _meth_803D() )
        var_0 _id_028D::forcedismountweapon();
    else if ( common_scripts\utility::_id_562E( var_0._id_5A4C ) )
        var_0 maps\mp\_utility::_suicide();
    else if ( !isdefined( self._id_9EDD ) || !var_0 _meth_8347() || !isdefined( var_0 _meth_85E3() ) || var_0 _meth_85E3() != self._id_9EDD )
        _id_0488::_id_A047( var_0 );
}

_id_794B( var_0, var_1, var_2, var_3, var_4 )
{
    var_1 = undefined;
    var_2 = undefined;
    var_3 = undefined;

    if ( !isdefined( var_4 ) )
        var_4 = game["attackers"];

    switch ( var_0._id_01C8 )
    {
        case "ger_tank_king_tiger_mp":
            var_1 = "TAG_TURRET_4";
            var_2 = "npc_ger_mg42_tigerii_bucket_mp";
            var_3 = "turretweapon_mg42_bucket_mp";
            break;
        case "ger_tank_panzer_4_player_mp":
            var_1 = "TAG_TURRET_4";
            var_2 = "npc_ger_mg42_tigerii_bucket_mp";
            var_3 = "turretweapon_mg42_bucket_mp";
            break;
        case "ger_tank_king_tiger_mp_snow":
            var_1 = "TAG_TURRET_4";
            var_2 = "npc_ger_mg42_tigerii_bucket_mp_snow";
            var_3 = "turretweapon_mg42_bucket_mp";
            break;
        default:
            var_1 = "TAG_TURRET_ATTACH2";
            var_2 = "usa_tank_sherman_m1919_bucket_turret_mp";
            var_3 = "turretweapon_usa_m1919_tank_sherman_bucket_mp";
            break;
    }

    var_0.team = var_4;
    var_0._id_9EDD = var_0 _id_0503::_id_1D62( var_3, var_2, var_1, 1 );
    var_0._id_9EDD thread _id_0483::_id_A8E7();

    if ( !isdefined( self._id_6967 ) || _id_04FF::_id_45D0( "escort_turretActive" ) )
        var_0._id_9EDD thread _id_9F9B( var_4 );
}

vehiclesetusablebyteam( var_0 )
{
    thread turretorvehiclesetusablebyteam( var_0 );
}

_id_9F9B( var_0 )
{
    thread turretorvehiclesetusablebyteam( var_0 );
}

turretorvehiclesetusablebyteam( var_0 )
{
    self endon( "death" );

    foreach ( var_2 in level.players )
    {
        thread vehicleorturretsetplayerteamusability( var_2, var_0 );
        var_2 thread playersetvehicleorturretteamusabilityonspawn( self, var_0 );
    }

    for (;;)
    {
        level waittill( "connected", var_2 );
        var_2 thread playersetvehicleorturretteamusabilityonspawn( self, var_0 );
    }
}

playersetvehicleorturretteamusabilityonspawn( var_0, var_1 )
{
    self endon( "disconnect" );
    var_0 endon( "death" );

    for (;;)
    {
        self waittill( "spawned_player" );
        var_0 thread vehicleorturretsetplayerteamusability( self, var_1 );
    }
}

vehicleorturretsetplayerteamusability( var_0, var_1 )
{
    var_0 endon( "disconnect" );
    var_0 endon( "death" );
    self endon( "death" );
    var_2 = 4;

    if ( isdefined( var_1 ) && var_1 != var_0.team )
    {
        self disableplayeruse( var_0 );
        return;
    }

    for (;;)
    {
        self enableplayeruse( var_0 );

        if ( _id_5812( self ) )
        {
            _id_A78D( var_0, self );
            var_0.hideshieldmodels = 1;
            var_0 notify( "weapon_change", self._id_01D1 );
            waittillframeend;
            self waittill( "turretownerchange" );
            var_0.hideshieldmodels = 0;
            var_0 notify( "weapon_change", var_0 getcurrentweapon() );
        }
        else if ( _id_0502::_id_5845( self ) )
        {
            waittillplayerusestank( var_0, self );
            waittillframeend;
        }
        else
        {
            _id_A78C( var_0, self );
            self._id_9EDD waittill( "turretownerchange" );
            waittillframeend;
            self._id_9EDD waittill( "turretownerchange" );
            var_3 = 0;
        }

        self disableplayeruse( var_0 );
        maps\mp\gametypes\_hostmigration::_id_A6F5( var_2 );
    }
}

_id_5812( var_0 )
{
    return isdefined( var_0.classname ) && issubstr( var_0.classname, "misc_turret" );
}

_id_A78D( var_0, var_1 )
{
    for (;;)
    {
        var_0 waittill( "turretownerchange", var_2 );

        if ( var_1 == var_2 )
            break;
    }
}

waittillplayerusestank( var_0, var_1 )
{
    for (;;)
    {
        var_1 waittill( "vehicle_mount", var_2 );

        if ( isdefined( var_2 ) && var_0 == var_2 )
            break;
    }
}

_id_A78C( var_0, var_1 )
{
    for (;;)
    {
        var_1 waittill( "trigger", var_2 );

        if ( var_0 == var_2 )
            break;
    }
}

_id_795E( var_0 )
{
    self._id_9EDD endon( "death" );

    for (;;)
    {
        var_1 = self._id_9EDD _meth_80E2();

        if ( common_scripts\utility::_id_562E( self._id_9734 ) )
        {

        }
        else if ( isdefined( var_1 ) && var_0 )
        {
            var_2 = var_1 getplayerangles();
            var_3 = ( 0, var_2[1], 0 );
            var_4 = anglestoforward( var_3 );
            var_5 = var_1 getvieworigin();
            var_6 = var_5 + var_4 * 1000;
            self _meth_825B( var_6 );
        }
        else
        {
            var_3 = self.angles;
            var_4 = anglestoforward( var_3 );
            var_5 = self.origin + ( 0, 0, 100 );
            var_6 = var_5 + var_4 * 1000;
            self _meth_825B( var_6 );
        }

        waitframe();
    }
}

_id_9F82( var_0 )
{
    var_1 = self _meth_84C8();

    if ( !isdefined( var_1 ) )
        return undefined;

    var_2 = var_1 _meth_864F();

    if ( !isdefined( var_2 ) )
        return undefined;

    var_3 = 0;
    var_4 = 0;

    for ( var_5 = self.origin; isdefined( var_2 ); var_2 = var_2 _meth_864F() )
    {
        var_6 = var_2.origin;
        var_3 = var_3 + _func_0E1( var_5, var_6 );

        if ( var_3 > var_0 )
        {
            var_7 = var_0 - var_4;
            var_8 = vectornormalize( var_6 - var_5 );
            var_9 = var_5 + var_8 * var_7;
            var_9 = ( var_9[0], var_9[1], self.origin[2] + 100 );
            return var_9;
        }

        var_4 = var_3;
        var_5 = var_6;
    }

    return undefined;
}

_id_794C( var_0 )
{
    waittillframeend;
    var_1 = self._id_A2C8;
    var_0 _meth_8055( var_1 );
}

_id_795D( var_0 )
{
    waittillframeend;
    var_1 = self._id_A2C8;
    var_0 _meth_83EF();
    var_0 _meth_8070();
    var_0 _meth_8055( var_1 );

    for (;;)
    {
        if ( 0 )
            var_0 waittill( "trigger" );

        var_2 = undefined;
        var_3 = undefined;

        for (;;)
        {
            if ( var_1._id_664C )
            {
                _id_795C( var_1 );
                var_1 waittill( "repaired" );
            }

            if ( 0 )
            {
                var_4 = isdefined( var_2 ) && var_2 istouching( var_0 );
                var_5 = isdefined( var_3 ) && var_3 istouching( var_0 );

                foreach ( var_7 in level.players )
                {
                    var_8 = var_7.team == var_1.team;

                    if ( var_8 && !var_4 && var_7 istouching( var_0 ) )
                    {
                        var_4 = 1;
                        var_2 = var_7;
                        continue;
                    }

                    if ( !var_8 && !var_5 && var_7 istouching( var_0 ) )
                    {
                        var_5 = 1;
                        var_3 = var_7;
                    }
                }

                if ( !var_4 && !var_5 )
                {
                    _id_795C( var_1 );
                    break;
                }
                else if ( var_4 && var_5 )
                    _id_795C( var_1 );
                else if ( var_5 )
                {
                    if ( var_1._id_17DC )
                        _id_795C( var_1 );
                    else
                        _id_795A( var_1 );
                }
                else if ( var_1._id_17D9 )
                    _id_795C( var_1 );
                else
                    _id_7942( var_1 );
            }
            else if ( var_1._id_17D9 )
                _id_795C( var_1 );
            else
                _id_7942( var_1 );

            waitframe();
        }
    }
}

_id_7942( var_0 )
{
    if ( var_0._id_931A == "forward" )
        return;

    var_0 notify( "forward" );
    var_0._id_931A = "forward";

    if ( 1 )
        var_0 _meth_8293( var_0._id_3835 );
    else
        var_0 _meth_8280( var_0._id_384F, var_0._id_3835, var_0._id_3837 );

    var_0._id_01C7 = "forward";
    var_0._id_01C1 = "forward";
    var_0._id_17DC = 0;
}

_id_795A( var_0 )
{
    if ( var_0._id_931A == "reverse" )
        return;

    var_0 notify( "reverse" );
    var_0._id_931A = "reverse";

    if ( 1 )
        var_0 _meth_8293( var_0._id_3835 );
    else
        var_0 _meth_8280( var_0._id_384F, var_0._id_3835, var_0._id_3837 );

    var_0._id_01C7 = "reverse";
    var_0._id_01C1 = "reverse";
    var_0._id_17D9 = 0;
}

_id_795C( var_0 )
{
    if ( var_0._id_931A == "stop" )
        return;

    var_0._id_931A = "stop";
    var_0 _meth_8280( 0, var_0._id_3835, var_0._id_3837 );
}

_id_7943( var_0 )
{
    var_1 = var_0 common_scripts\utility::_id_41F2();

    foreach ( var_3 in var_1 )
        thread _id_7945( var_3 );

    for (;;)
    {
        self waittill( "trigger", var_5, var_6 );

        switch ( var_5 )
        {
            case "opened":
                foreach ( var_3 in var_1 )
                    _id_7950( var_3, 0 );

                break;
            case "close":
                foreach ( var_3 in var_1 )
                    _id_7950( var_3, 1 );

                break;
            default:
                break;
        }
    }
}

_id_7945( var_0 )
{
    _id_7952( var_0 );
    self._id_A3F6 = 0;

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        switch ( var_0._id_0165 )
        {
            case "blocker_forward":
            case "blocker_reverse":
                self._id_A3F6 = !self._id_A3F6;
                break;
            default:
                break;
        }
    }
}

_id_7944( var_0 )
{
    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        switch ( var_1 )
        {
            case "open":
                _id_0502::_id_64D5( var_0, "open_pos", 1.5 );
                break;
            case "close":
                _id_0502::_id_64D5( var_0, "close_pos", 1.5 );
                break;
            default:
                break;
        }
    }
}

_id_7946( var_0 )
{
    for (;;)
    {
        _id_0502::_id_79E1( var_0, "OPEN ME" );
        var_0 waittill( "used", var_1 );
        var_0 _meth_80CE( "" );
        self notify( "trigger", "open", var_1 );
        self waittill( "moveToPosDone" );
        self notify( "trigger", "opened", var_1 );
        _id_0502::_id_79E1( var_0, "CLOSE ME" );

        for (;;)
        {
            var_0 waittill( "used", var_1 );

            if ( !self._id_A3F6 )
                break;
        }

        var_0 _meth_80CE( "" );
        self notify( "trigger", "close", var_1 );
        self waittill( "moveToPosDone" );
        self notify( "trigger", "closed", var_1 );
    }
}

_id_7949( var_0 )
{
    var_0._id_92ED = _func_1DB( var_0.target, "targetname" );

    for ( var_1 = var_0._id_92ED; !common_scripts\utility::_id_562E( var_1._id_793E ); var_1 = _func_1DB( var_1.target, "targetname" ) )
    {
        var_1._id_793E = 1;

        if ( isdefined( var_1._id_0165 ) )
            thread _id_794D( var_0, var_1 );

        var_0._id_36DA = var_1;

        if ( !isdefined( var_1.target ) )
            break;
    }

    thread _id_7951( var_0, var_0._id_92ED );
    thread _id_794E( var_0, var_0._id_36DA );
}

_id_7951( var_0, var_1 )
{
    for (;;)
        var_1 waittill( "trigger" );
}

_id_794E( var_0, var_1 )
{
    for (;;)
        var_1 waittill( "trigger" );
}

_id_7952( var_0 )
{
    if ( !common_scripts\utility::_id_562E( var_0._id_17E4 ) )
        var_0 waittill( "node_init" );
}

_id_794F( var_0 )
{
    if ( common_scripts\utility::_id_562E( var_0._id_17E4 ) )
        return;

    switch ( var_0._id_0165 )
    {
        case "blocker":
        case "blocker_forward":
        case "blocker_reverse":
            _id_7950( var_0, 1 );
            break;
        default:
            break;
    }

    var_0._id_17E4 = 1;
    var_0 notify( "node_init" );
}

_id_794D( var_0, var_1 )
{
    _id_794F( var_1 );

    for (;;)
    {
        var_1 waittill( "trigger", var_2 );

        if ( var_2 != var_0 )
            continue;

        switch ( var_1._id_0165 )
        {
            case "blocker_forward":
                if ( var_0._id_931A == "forward" )
                    thread _id_793F( var_0, var_1 );

                break;
            case "blocker_reverse":
                if ( var_0._id_931A == "reverse" )
                    thread _id_793F( var_0, var_1 );

                break;
            case "blocker":
                thread _id_793F( var_0, var_1 );
                break;
            case "notify_level":
                level notify( var_1._id_8260 );
                break;
            case "notify_object_nearby":
                _id_7953( var_0.origin, var_1._id_8260 );
                break;
            case "trigger_targets":
                var_3 = getentarray( var_1.target, "targetname" );
                var_4 = common_scripts\utility::_id_46B7( var_1.target, "targetname" );
                var_5 = common_scripts\utility::_id_0F73( var_3, var_4 );

                foreach ( var_7 in var_5 )
                {
                    if ( isdefined( var_1._id_8260 ) )
                    {
                        var_7 notify( "trigger", var_1._id_8260 );
                        continue;
                    }

                    var_7 notify( "trigger" );
                }

                break;
            case "start_push":
                break;
            default:
                break;
        }
    }
}

_id_7953( var_0, var_1 )
{
    var_2 = getentarray( var_1, "targetname" );
    var_3 = 100000;
    var_4 = undefined;

    foreach ( var_6 in var_2 )
    {
        if ( !isdefined( var_6._id_67EB ) )
            var_6._id_67EB = 0;

        var_7 = _func_0E1( var_0, var_6.origin );

        if ( var_7 < var_3 && var_6._id_67EB == 0 )
        {
            var_3 = var_7;
            var_4 = var_6;
        }
    }

    if ( isdefined( var_4 ) )
    {
        var_4 notify( var_1 );
        var_4._id_67EB = 1;
    }
}

_id_793F( var_0, var_1 )
{
    var_0 endon( "death" );
    var_0 endon( "forward" );
    var_0 endon( "reverse" );

    for (;;)
    {
        var_0._id_17D9 = var_1._id_17D9;
        var_0._id_17DC = var_1._id_17DC;
        var_2 = var_0._id_17D9 && var_0._id_931A == "forward" || var_0._id_17DC && var_0._id_931A == "reverse";

        if ( !var_2 )
            break;

        var_1 waittill( "blocked_update" );
    }
}

_id_7950( var_0, var_1 )
{
    switch ( var_0._id_0165 )
    {
        case "blocker_forward":
            var_0._id_17D9 = var_1;
            var_0._id_17DC = 0;
            break;
        case "blocker_reverse":
            var_0._id_17D9 = 0;
            var_0._id_17DC = var_1;
            break;
        case "blocker":
        default:
            var_0._id_17D9 = var_1;
            var_0._id_17DC = var_1;
            break;
    }

    var_0 notify( "blocked_update" );
}

_id_79F8( var_0 )
{
    waittillframeend;
    var_1 = self._id_A2C8;
    var_0 _meth_8070();
    var_0 _meth_8055( var_1 );
    self._id_6EA0 = var_0._id_982D["part_pick_up_trigger"].size;

    for (;;)
    {
        var_2 = undefined;
        var_1._id_664C = 1;

        if ( self._id_6EA0 > 0 )
        {
            var_3 = [];
            var_4 = _id_04D1::_id_2837( game["attackers"], var_0, var_3, ( 0, 0, 30 ), 0, 1 );
            var_4 _id_04D1::_id_0C30( "friendly" );
            var_4 _id_04D1::_id_8A5A( 0 );
            var_4 _id_04D1::_id_86B5( var_0._id_6E9E );
            var_4._id_6BBF = ::_id_6B8D;
            var_4._id_6AC9 = ::_id_6B8E;
            thread _id_7956();
            var_0 _meth_80CE( &"RAIDS_PART_INSTALL" );

            while ( self._id_6EA0 > 0 )
                self waittill( "part_installed" );
        }
        else
        {
            _id_0502::_id_79E1( var_0, &"RAIDS_REPAIR_USE", 10, 7 );
            thread _id_7958( var_0._id_A240 );
            var_0._id_A240._id_5F95 = 1;
            var_0._id_A240._id_502A = "raidRepair";
            var_0._id_A240._id_681A = 1;
            var_0._id_A240._id_A248 = "war_wrench_assemble_mp";
            var_0._id_A240._id_113F = 0;
            var_0._id_A240._id_7894 = 1;
            var_0 _meth_8016( game["attackers"] );
            var_2 = _func_14B( common_scripts\utility::_id_44F5( "needs_repair" ), var_1.origin + ( 0, 0, 120 ) );
            _func_14C( var_2 );
            var_0 waittill( "used", var_5 );
        }

        var_1 notify( "repaired" );
        var_1 _meth_82C3( 1 );
        var_1._id_006A = 0;

        if ( isdefined( var_2 ) )
            var_2 delete();

        var_1._id_664C = 0;
        var_0 _meth_80CE( "" );
        var_1 waittill( "break_down" );
    }
}

_id_79EF( var_0 )
{
    var_0 delete();
}

_id_794A( var_0 )
{
    waittillframeend;
    var_0 _meth_8070();
    var_0 _meth_8055( self._id_A2C8 );

    for (;;)
    {
        var_1 = self._id_A2C8 _meth_8289();
        var_2 = length( var_1 );

        if ( var_2 > 10 )
        {
            var_3 = var_0 _meth_809E( level._id_6E97 );

            foreach ( var_5 in var_3 )
            {
                if ( isalive( var_5 ) )
                    var_5 _meth_8059( var_5.maxhealth * 10, var_5.origin );
            }
        }

        waitframe();
    }
}

_id_7956()
{
    if ( !0 )
        return;

    var_0 = maps\mp\gametypes\_hud_util::_id_2830( undefined );
    var_1 = maps\mp\gametypes\_hud_util::_id_2831( undefined );
    var_1 settext( "Parts Installed" );
    _id_7955( var_0 );
    wait 0.25;

    if ( isdefined( var_0 ) )
        var_0 maps\mp\gametypes\_hud_util::destroyelem();

    if ( isdefined( var_1 ) )
        var_1 maps\mp\gametypes\_hud_util::destroyelem();
}

_id_7955( var_0 )
{
    self._id_A2C8 endon( "repaired" );
    var_1 = self._id_6EA0;

    for (;;)
    {
        var_2 = ( var_1 - self._id_6EA0 ) / var_1;
        var_3 = int( var_0._id_01D2 * var_2 + 0.5 );
        var_0._id_1586 scaleovertime( 0.2, var_3, var_0._id_00BD );
        self waittill( "part_installed" );
    }
}

_id_7958( var_0 )
{
    if ( !0 )
        return;

    var_1 = maps\mp\gametypes\_hud_util::_id_2830( undefined );
    var_2 = maps\mp\gametypes\_hud_util::_id_2831( undefined );
    var_2 settext( "Tank Repairing..." );
    _id_7959( var_0, var_1 );

    if ( isdefined( var_1 ) )
        var_1 maps\mp\gametypes\_hud_util::destroyelem();

    if ( isdefined( var_2 ) )
        var_2 maps\mp\gametypes\_hud_util::destroyelem();
}

_id_7959( var_0, var_1 )
{
    self._id_A2C8 endon( "repaired" );

    for (;;)
    {
        var_2 = var_0._id_A22B;
        var_3 = isdefined( level.hostmigrationtimer );
        var_4 = var_0._id_54F5;
        waitframe();

        if ( common_scripts\utility::_id_562E( var_4 ) != common_scripts\utility::_id_562E( var_0._id_54F5 ) || var_2 != var_0._id_A22B || var_3 != isdefined( level.hostmigrationtimer ) )
        {
            if ( var_0._id_28D5 > var_0._id_A23F )
                var_0._id_28D5 = var_0._id_A23F;

            var_5 = var_0._id_28D5 / var_0._id_A23F;
            var_6 = 1000 / var_0._id_A23F * var_0._id_A22B;

            if ( isdefined( level.hostmigrationtimer ) || !common_scripts\utility::_id_562E( var_0._id_54F5 ) )
                var_6 = 0;

            var_1 maps\mp\gametypes\_hud_util::_id_A0E3( var_5, var_6 );
        }
    }
}

_id_6B8D( var_0 )
{
    var_1 = self._id_9D65._id_982E;
    var_1._id_6EA0--;
    var_1 notify( "part_installed" );

    if ( isdefined( var_0._id_6E96 ) )
        var_0._id_6E96 destroy();

    var_0._id_2016 _id_04D1::_id_2F93();
}

_id_6B8E( var_0 )
{
    var_0 iprintlnbold( "Find Missing Part" );
}

_id_79F5( var_0 )
{
    var_1 = var_0._id_982D["missing_part_model"];
    var_2 = _id_04D1::_id_27D6( game["attackers"], var_0, var_1, ( 0, 0, 30 ) );
    var_2 _id_04D1::_id_0C30( "friendly" );
    var_2 _id_04D1::_id_8A57( &"RAIDS_PART_PICKUP" );
    var_2._id_6B62 = ::_id_6B8A;
    var_2._id_6AEF = ::_id_6B89;
    var_2._id_6B63 = ::_id_6B8B;
    var_2._id_0C33 = 1;
    var_3 = var_0._id_982E;

    if ( !isdefined( var_3._id_6E9E ) )
        var_3._id_6E9E = [];

    var_3._id_6E9E[var_3._id_6E9E.size] = var_2;
}

_id_6B8A( var_0 )
{
    var_0._id_6E96 = var_0 maps\mp\gametypes\_hud_util::createfontstring( "default", 1 );
    var_0._id_6E96 maps\mp\gametypes\_hud_util::setpoint( "BOTTOM", undefined, 0, -50 );
}

_id_6B89( var_0 )
{
    if ( isdefined( var_0._id_6E96 ) )
        var_0._id_6E96 destroy();
}

_id_6B8B( var_0 )
{
    var_0 iprintlnbold( "Can only carry one part at a time." );
}

_id_7957( var_0 )
{
    var_1 = _func_1DB( var_0.script_exploder, "script_linkname" );
    var_1 waittill( "trigger", var_2 );
    level notify( "raidEscortVehiclePushObject" );
    var_3 = var_2 _meth_8289();
    var_4 = length( var_3 );
    var_5 = var_0.origin;
    var_6 = var_0._id_64DB["end_pos"].origin;
    var_7 = var_6 - var_5;
    var_8 = vectordot( var_7, var_3 ) / var_4;
    var_9 = _func_0AE( var_8 / var_4 );
    _id_0502::_id_64D5( var_0, "end_pos", var_9 );
}

_id_795F( var_0 )
{
    var_1 = _func_1DB( var_0.script_exploder, "script_linkname" );
    thread _id_7960( var_1 );
    waittillframeend;
    var_2 = self._id_982D["explosive_trigger"][0]._id_A240;
    var_2 _id_04D1::_id_8A60( "none" );
    var_3 = 0;

    while ( !var_3 )
    {
        self waittill( "trigger", var_4 );

        switch ( var_4 )
        {
            case "explode":
                _id_7950( var_1, 0 );
                self notify( "wall_explode" );
                var_3 = 1;
                break;
            case "vehicle_arrive":
                var_2 _id_04D1::_id_8A60( "any" );
                break;
            default:
                break;
        }
    }
}

_id_7960( var_0 )
{
    self endon( "wall_explode" );
    var_0 waittill( "trigger" );
    self notify( "trigger", "vehicle_arrive" );
}

_id_79C5( var_0 )
{
    var_0 _meth_83FE( 0, 1 );
    var_0._id_982E waittill( "built" );
    var_0 delete();
}

_id_792B( var_0 )
{
    var_1 = getentarray( var_0.target, "targetname" );
    var_2 = [];

    foreach ( var_4 in var_1 )
    {
        if ( var_4._id_0165 == "build_trigger" )
            var_2[var_2.size] = var_4;
    }

    var_0._id_5B3A = 0;
    var_0 thread _id_7930( var_2 );

    if ( isdefined( var_0.script_exploder ) )
    {
        var_6 = _func_1DB( var_0.script_exploder, "script_linkname" );

        if ( isdefined( var_6 ) )
        {
            thread _id_7940( var_6 );
            var_7 = 0;

            while ( !var_7 )
            {
                self waittill( "trigger", var_8 );

                switch ( var_8 )
                {
                    case "100_percent":
                        _id_7950( var_6, 0 );
                        var_7 = 1;
                        break;
                    case "vehicle_arrive":
                        break;
                    default:
                        break;
                }
            }
        }
    }
}

_id_7940( var_0 )
{
    self endon( "100_percent" );
    var_0 waittill( "trigger" );
    self notify( "trigger", "vehicle_arrive" );
}

_id_7930( var_0 )
{
    var_1 = [];

    foreach ( var_3 in var_0 )
    {
        _id_0502::_id_79E1( var_3, &"RAIDS_REPAIR_USE", 15, 7 );
        var_3 _meth_8016( game["attackers"] );
        var_3._id_A240._id_A248 = "war_hammer_assemble_mp";
        var_3._id_A240._id_113F = 0;
        var_3._id_A240._id_7894 = 1;
        var_1[var_1.size] = var_3._id_A240;
    }

    self._id_1C71 = var_1;
    var_5 = _id_04D1::_id_A226( var_1 );
    var_5._id_5F95 = 1;
    var_5 _id_04D1::_id_8A5A( 15 );
    var_5 _id_04D1::_id_8A59( &"RAIDS_REPAIR_USE_BAR" );
    var_5._id_6ABC = ::_id_792D;
    var_5._id_6AFA = ::_id_792E;
    var_5._id_6BBF = ::_id_792C;
    var_5._id_1C6E = self;
    var_5._id_502A = "raidConstruct";
    var_5._id_681A = 1;
}

_id_792C( var_0 )
{
    self._id_1C6E notify( "built" );
    level notify( "raidBridgeFinishedBuilding" );

    foreach ( var_2 in self._id_21F7 )
        var_2._id_9D65 _meth_80CE( "" );
}

_id_7931( var_0 )
{
    var_0 delete();
}

_id_792D( var_0 )
{
    thread _id_792F( var_0 );
}

_id_792F( var_0 )
{
    if ( self._id_54F6.size > 0 )
        return;

    self endon( "stop_percent_update" );
    var_1 = self._id_1C6E;

    for (;;)
    {
        waitframe();
        var_2 = int( self._id_28D5 / self._id_A23F * 100 );

        if ( var_2 >= var_1._id_5B3A + 5 )
        {
            var_1._id_5B3A = var_1._id_5B3A + 5;
            var_1 notify( "trigger", var_1._id_5B3A + "_percent", var_0 );
        }

        if ( self._id_28D5 / self._id_A23F >= 1.0 )
            break;
    }
}

_id_792E( var_0, var_1, var_2 )
{
    if ( self._id_54F6.size > 0 )
        return;

    if ( self._id_28D5 / self._id_A23F < 1.0 )
        self notify( "stop_percent_update" );
}

_id_7932( var_0 )
{
    var_1 = var_0._id_003B == "script_brushmodel";
    var_0 _id_0502::_id_7997();

    for (;;)
    {
        self waittill( "trigger", var_2, var_3 );

        if ( var_2 == "explode" )
        {
            var_0 _id_0502::_id_79C6();
            continue;
        }

        if ( var_2 == "5_percent" )
            var_0 _id_0502::_id_7997();
    }
}

_id_7933( var_0 )
{
    var_0 _id_0502::_id_7997();

    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        if ( var_1 == "explode" )
        {
            var_0 _id_0502::_id_7997();
            continue;
        }

        if ( var_1 == var_0._id_8260 || var_1 == "100_percent" )
            var_0 _id_0502::_id_79C6();
    }
}

_id_7934( var_0 )
{
    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        if ( var_1 == var_0._id_8260 || var_1 == "100_percent" )
            var_0 _id_0502::_id_7997();
    }
}

_id_7948( var_0 )
{
    var_0._id_2F74 = 1;
    var_0._id_17DF = 1;
    var_0 notify( "disabled" );
    var_0._id_4C28 = self;
    self._id_A3F6 = 0;
    waittillframeend;

    if ( var_0._id_0165 == "blocker_forward" )
    {
        if ( isdefined( var_0._id_0112 ) )
            var_0._id_0112._id_4C32[var_0._id_0112._id_4C32.size] = self;

        self._id_17E3 = var_0;
    }
    else
        self._id_17E6 = var_0;

    for (;;)
    {
        var_0 waittill( "trigger", var_1 );

        switch ( var_0._id_0165 )
        {
            case "blocker_forward":
            case "blocker_reverse":
                self._id_A3F6 = !self._id_A3F6;

                if ( self._id_A3F6 )
                    self notify( "trigger", "vehicle_block" );
                else
                    self notify( "trigger", "vehicle_unblock" );

                if ( !self._id_A3F6 )
                {
                    if ( var_0._id_0165 == "blocker_forward" )
                        _id_797F( game["defenders"] );
                    else
                        _id_797F( game["attackers"] );
                }

                break;
            default:
                break;
        }
    }
}

_id_797D( var_0 )
{
    var_1 = var_0 common_scripts\utility::_id_41F2();

    foreach ( var_3 in var_1 )
        thread _id_7948( var_3 );

    _id_0502::_id_1D39( var_0 );

    if ( !isdefined( level._id_79C2._id_4C32 ) )
        level._id_79C2._id_4C32 = [];

    level._id_79C2._id_4C32[level._id_79C2._id_4C32.size] = var_0;
    self._id_172D = "";
    _id_797F( game["defenders"] );
    self._id_2599 = 0;

    for (;;)
    {
        self waittill( "trigger", var_5, var_6 );

        switch ( var_5 )
        {
            case "constructed":
                foreach ( var_3 in var_1 )
                {
                    var_3._id_2F74 = undefined;
                    var_3 notify( "enabled" );
                }

                break;
            case "bomb_planted":
                self._id_18C6 = 1;
                break;
            case "bomb_exploded":
            case "destroyed":
                self._id_18C6 = 0;

                foreach ( var_3 in var_1 )
                {
                    var_3._id_2F74 = 1;
                    var_3 notify( "disabled" );
                }

                break;
            default:
                break;
        }
    }
}

_id_797F( var_0 )
{
    if ( self._id_172D == var_0 )
        return;

    self._id_172D = var_0;
}

_id_798F()
{
    var_0 = common_scripts\utility::_id_46B7( "raid_hedgehog", "script_noteworthy" );

    foreach ( var_2 in var_0 )
        var_2 _id_798E();
}

_id_7986()
{
    var_0 = common_scripts\utility::_id_46B7( "raid_hedgehog", "script_noteworthy" );

    foreach ( var_2 in var_0 )
        var_2 thread _id_7985();
}

_id_7983( var_0 )
{
    self waittillmatch( "trigger", "remove" );
    var_0 delete();
}

_id_798E()
{
    if ( isdefined( self._id_9D65 ) )
        self._id_9D65 delete();

    self notify( "trigger", "remove" );
}

_id_7985()
{
    if ( common_scripts\utility::_id_562E( self._id_18C6 ) )
    {
        self waittillmatch( "trigger", "bomb_exploded" );
        waittillframeend;
    }

    self notify( "trigger", "disable" );

    if ( isdefined( self._id_9D65 ) )
    {
        if ( isdefined( self._id_9D65._id_A240 ) )
            self._id_9D65._id_A240 thread _id_2F6E();

        waittillframeend;
        self._id_9D65 delete();
    }
}

_id_7994( var_0 )
{
    self notify( "raidHedgehogWaittillBombPlanted" );
    self endon( "raidHedgehogWaittillBombPlanted" );
    var_0 waittill( "used", var_1 );
    self notify( "trigger", "bomb_planted", var_1 );
}

_id_7996( var_0 )
{
    self notify( "hedgehogWatchForVehicleInterrupt" );
    self endon( "hedgehogWatchForVehicleInterrupt" );
    var_0 endon( "death" );

    if ( common_scripts\utility::_id_562E( self._id_A3F6 ) )
        var_0 common_scripts\utility::_id_9D9F();

    for (;;)
    {
        self waittill( "trigger", var_1 );

        if ( var_1 == "constructed" )
            return;
        else
        {
            if ( var_1 == "vehicle_block" )
            {
                var_0 common_scripts\utility::_id_9D9F();
                continue;
            }

            if ( var_1 == "vehicle_unblock" )
                var_0 common_scripts\utility::_id_9DA3();
        }
    }
}

_id_7992( var_0 )
{
    _id_0502::_id_79E3( var_0 );
    var_0 _meth_8305( 0 );
}

_id_7993( var_0, var_1, var_2 )
{
    _id_0502::_id_79E4( var_0, var_1, var_2 );

    if ( isdefined( var_1 ) )
        var_1 _meth_8305( 1 );
}

_id_7991( var_0, var_1 )
{
    var_0._id_A240._id_4C28 = self;
    var_0._id_A240._id_2F90 = 1;
    var_0._id_A240._id_6ABC = ::_id_7992;
    var_0._id_A240._id_6AFA = ::_id_7993;
    var_0._id_A240._id_A248 = var_1;
    var_0._id_A240._id_A23C = 0;
    var_0._id_A240._id_7894 = 1;
}

_id_7990( var_0 )
{
    var_0 endon( "death" );
    self._id_9D65 = var_0;
    _id_0502::_id_1D3A( var_0, self._id_2599 );

    for (;;)
    {
        _id_0502::_id_79E1( var_0, &"RAIDS_USE_CONSTRUCT", 3, 6 );
        _id_7991( var_0, "war_wrench_assemble_mp" );
        _id_0502::_id_1D3B( self._id_2599 );
        thread _id_7996( var_0 );
        var_0 waittill( "used", var_1 );
        var_0 _meth_80CE( "" );
        self._id_2599 = 1;
        _id_0502::_id_1D3B( self._id_2599 );
        self notify( "trigger", "constructed", var_1 );

        if ( _id_0502::_id_21AC( self, var_1 ) )
            _id_0502::_id_7922( var_1 );

        for (;;)
        {
            var_2 = undefined;
            var_3 = undefined;
            _id_0502::_id_79E1( var_0, &"RAIDS_USE_PLACE_EXPLOSIVE", 3, 8 );
            _id_7991( var_0, "war_dynamite_mp" );
            thread _id_7994( var_0 );

            for (;;)
            {
                self waittill( "trigger", var_2, var_3 );

                if ( var_2 == "bomb_planted" || var_2 == "destroyed" )
                    break;
            }

            var_0 _meth_80CE( "" );

            if ( var_2 == "destroyed" )
                break;

            thread _id_7989( var_0, var_3 );
            var_0 _meth_80CE( "" );

            for (;;)
            {
                self waittill( "trigger", var_2, var_3 );

                if ( var_2 == "bomb_exploded" || var_2 == "destroyed" )
                    break;
            }

            var_0 _meth_80CE( "" );
            self notify( "stop_timer" );

            if ( var_2 == "bomb_exploded" || var_2 == "destroyed" )
                break;
        }
    }
}

_id_7989( var_0, var_1 )
{
    self endon( "stop_timer" );
    var_2 = 5;

    if ( isdefined( var_1 ) && var_1 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
        var_2 = 2.5;

    var_3 = gettime() + var_2 * 1000;
    var_4 = 0;

    while ( var_3 > gettime() )
    {
        if ( var_4 != 0 )
            _id_04F3::_id_79CB( "dynamite_timer_tick", var_0.origin );
        else
            _id_04F3::_id_79CB( "dynamite_timer_tock", var_0.origin );

        var_4 = ( var_4 + 1 ) % 2;
        var_5 = ( var_3 - gettime() ) / 1000;
        var_6 = 0.05;

        if ( var_5 > 2.0 )
            var_6 = 0.5;
        else if ( var_5 > 1.0 )
            var_6 = 0.25;

        maps\mp\gametypes\_hostmigration::_id_A783( var_6 );

        if ( isdefined( level.hostmigrationtimer ) )
        {
            var_7 = maps\mp\gametypes\_hostmigration::_id_A782();
            var_3 = var_3 + var_7;
        }
    }

    maps\mp\gametypes\_hostmigration::_id_A782();
    thread _id_7987( var_0, var_1, 0 );
}

_id_7987( var_0, var_1, var_2 )
{
    var_3 = var_0 _id_0502::_id_207F();
    var_4 = var_3._id_982D["explosive_model"][0];
    self._id_2599 = 0;

    if ( !common_scripts\utility::_id_562E( var_2 ) )
        var_0 _meth_81D5( var_4.origin, 256, 150, 20, var_1, "MOD_EXPLOSIVE", "bomb_site_mp" );

    self notify( "stop_timer" );

    if ( isdefined( var_0 ) && isdefined( var_0._id_A240 ) )
        var_0._id_A240 thread _id_2F6E();

    self notify( "trigger", "bomb_exploded", var_1, var_2 );

    if ( _id_0502::_id_21AC( self, var_1 ) )
        _id_0502::_id_7923( var_1 );
}

_id_2F6E()
{
    self notify( "disabled" );
    waittillframeend;
    _id_04D1::_id_2D58();
}

_id_798C( var_0 )
{
    var_0._id_79AD = self;
    var_0 _id_0502::_id_7997();

    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        if ( var_1 == "constructed" )
        {
            var_0 _id_0502::_id_79C6();
            thread _id_798B( var_0 );
            continue;
        }

        if ( var_1 == "bomb_exploded" || var_1 == "destroyed" )
        {
            var_0 _id_0502::_id_7997();
            continue;
        }

        if ( var_1 == "remove" || var_1 == "disable" )
        {
            var_0 delete();
            return;
        }
    }
}

_id_797E( var_0 )
{
    var_0 endon( "death" );
    thread _id_7983( var_0 );
    thread _id_798B( var_0 );
    var_1 = 1;
    waittillframeend;

    for (;;)
    {
        var_0._id_93FD = 1;

        if ( var_1 )
            var_0 _meth_8278( "mp_raids_hedgehog_inactive_idle", "hedgehog" );

        self._id_9D65 waittill( "beginUse", var_2 );

        if ( !self._id_9D65._id_A240._id_54F5 )
            continue;

        if ( isdefined( var_2 ) && var_2 maps\mp\_utility::_hasperk( "specialty_improvedobjectives" ) )
            var_0 _meth_8278( "mp_raids_hedgehog_assemble_fast", "hedgehog" );
        else
            var_0 _meth_8278( "mp_raids_hedgehog_assemble", "hedgehog" );

        self._id_9D65 waittill( "endUse", var_2, var_3 );

        if ( var_3 )
        {
            var_0 _meth_8278( "mp_raids_hedgehog_idle", "hedgehog" );
            _id_0502::_id_7D5C( var_0 );

            for (;;)
            {
                self waittill( "trigger", var_4, var_2 );

                if ( var_4 == "bomb_exploded" || var_4 == "destroyed" )
                    break;
            }

            var_0 _meth_8278( "mp_raids_hedgehog_destroy", "hedgehog" );
        }

        var_1 = !var_3;
    }
}

_id_798A( var_0 )
{
    var_1 = 1;

    for (;;)
    {
        self waittill( "trigger", var_2, var_3 );

        if ( var_2 == "constructed" )
        {
            var_0 _id_0502::_id_7997();
            var_1 = 0;
            continue;
        }

        if ( var_2 == "bomb_exploded" || var_2 == "destroyed" )
        {
            if ( !common_scripts\utility::_id_562E( self._id_A3F6 ) )
                var_0 _id_0502::_id_79C6();

            var_1 = 1;
            continue;
        }

        if ( var_2 == "vehicle_block" )
        {
            if ( var_1 )
                var_0 _id_0502::_id_7997();

            continue;
        }

        if ( var_2 == "vehicle_unblock" )
        {
            if ( var_1 )
                var_0 _id_0502::_id_79C6();

            continue;
        }

        if ( var_2 == "remove" || var_2 == "disable" )
        {
            var_0 delete();
            return;
        }
    }
}

_id_7988( var_0, var_1 )
{
    level._effect["raid_door_explode"] = loadfx( "vfx/map/mp_raid_cobra/raid_wall_breach_mp" );
    var_2 = var_0._id_982E;
    var_0._id_6A55 = var_0 _meth_85A0();
    var_0 _id_0502::_id_7997();
    var_0 thread maps\mp\gametypes\_damage::_id_8676( 10, "normal", ::_id_7981, _id_0502::_id_1D37, 0 );
    var_0 _meth_82C3( 0 );
    var_0._id_0C2E = 1;
    var_3 = undefined;

    for (;;)
    {
        self waittill( "trigger", var_4, var_5, var_6 );

        switch ( var_4 )
        {
            case "bomb_exploded":
                if ( !common_scripts\utility::_id_562E( var_6 ) )
                {
                    _id_04F3::_id_79CB( "mp_war_bomb_explo", var_0.origin );
                    playfx( common_scripts\utility::_id_44F5( "raid_door_explode" ), var_0.origin, var_0.angles + ( 0, -90, 0 ) );
                }

                var_0 _id_0502::_id_7997();
                var_0 _meth_82C3( 0 );

                if ( isdefined( var_3 ) )
                    var_3 delete();

                break;
            case "bomb_planted":
                var_3 = _func_071( "war_dynamite_mp", var_0.origin, ( 0, 0, 0 ), 6 );
                var_3 linktosynchronizedparent( var_0 );
                var_0 setmodel( "par_dynamite_01" );
                var_0 _meth_82C3( 1 );
                var_0._id_706B = var_5.team;
                _func_01E( "war_dynamite_mp", 6, var_0.origin, 300, 128, "allies", "axis" );
                _id_0502::_id_7D5C( var_0 );
                self._id_9D65 thread _id_0502::_id_8A18( var_0 );
                break;
            case "constructed":
                var_0 setmodel( "par_dynamite_01_sheen" );
                var_0 _id_0502::_id_79C6();
                var_0 _meth_82C3( 0 );

                if ( isdefined( var_3 ) )
                    var_3 delete();

                break;
            case "destroyed":
                var_0 _id_0502::_id_7997();
                var_0 _meth_82C3( 0 );

                if ( isdefined( var_3 ) )
                    var_3 delete();

                break;
            case "disable":
            case "remove":
                var_0 delete();
                return;
            default:
                break;
        }
    }
}

_id_7981( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = _id_0502::_id_207F();
    var_6 = var_5._id_982D["trigger"][0];
    var_5 _id_7987( var_6, var_0, var_4 );
}

_id_6B8C( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_0502::_id_207F();

    if ( !var_4._id_2599 )
        return 0;

    if ( isplayer( var_0 ) && isdefined( self._id_706B ) && var_0.team != self._id_706B )
        return 0;

    if ( maps\mp\_utility::isbulletdamage( var_2 ) || _func_17B( var_2 ) )
        return var_3;

    return 0;
}

_id_7980( var_0 )
{
    var_0 _meth_82C2();

    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        if ( var_1 == "constructed" )
        {
            var_0 _id_0502::_id_79C6();
            continue;
        }

        if ( var_1 == "bomb_exploded" || var_1 == "destroyed" )
        {
            var_0 _id_0502::_id_7997();
            continue;
        }

        if ( var_1 == "remove" )
        {
            var_0 delete();
            return;
        }
    }
}

_id_798B( var_0 )
{
    var_1 = 6;
    var_0._id_93FD = undefined;
    var_0 thread maps\mp\gametypes\_damage::_id_8676( var_1, "raid_buildable", ::_id_7982, _id_0502::_id_1D38 );
}

_id_7982( var_0, var_1, var_2, var_3 )
{
    var_4 = self._id_982E;

    if ( !var_4._id_2599 )
        return;

    var_4._id_2599 = 0;
    var_4 notify( "trigger", "destroyed", var_0 );

    if ( isdefined( var_4._id_9D65 ) && isdefined( var_4._id_9D65._id_A240 ) )
        var_4._id_9D65._id_A240 notify( "disabled" );

    if ( _id_0502::_id_21AC( var_4, var_0 ) )
        _id_0502::_id_7923( var_0 );
}

_id_798D( var_0, var_1, var_2, var_3 )
{
    var_4 = _id_04F7::_id_7A02( var_1, var_2 );
    return var_4;
}

_id_7995()
{
    if ( !self._id_2599 )
        return;

    for (;;)
    {
        self waittill( "trigger", var_0, var_1 );

        if ( var_0 == "bomb_exploded" || var_0 == "destroyed" )
            break;
    }
}

_id_7984( var_0 )
{
    var_0 endon( "death" );
    _id_7995();
    var_0 delete();
}

_id_79D3( var_0 )
{
    self._id_565F = 0;
    self._id_7433 = undefined;
    thread _id_79DD();
}

_id_79D5()
{
    foreach ( var_5, var_1 in self._id_982D )
    {
        if ( var_5 != "script_struct" )
        {
            foreach ( var_3 in var_1 )
            {
                if ( isdefined( var_3 ) )
                    var_3 delete();
            }
        }
    }
}

_id_79DD()
{
    var_0 = _func_18E( "raid_escort_vehicle", "script_noteworthy" );
    var_1 = 120.0;

    for (;;)
    {
        var_2 = var_0.origin;

        if ( isdefined( var_0._id_A2C8 ) )
            var_2 = var_0._id_A2C8.origin;

        var_3 = self.origin;
        var_4 = _func_0E1( var_2, var_3 );

        if ( var_4 <= var_1 )
        {
            if ( self._id_565F )
            {
                radiusdamage( var_3, 256, 150, 20, self._id_7433, "MOD_EXPLOSIVE", "bomb_site_mp" );
                _id_04F3::_id_79CB( "mp_war_bomb_explo", var_3 );
                playfx( common_scripts\utility::_id_44F5( "hedgehog_explode" ), var_3 );
            }

            _id_79D5();
            return;
        }

        waitframe();
    }
}

_id_79DC( var_0 )
{
    var_0 endon( "death" );
    var_0 endon( "defuse_over" );
    self notify( "raidTankMineWaittillDefused" );
    self endon( "raidTankMineWaittillDefused" );
    var_0 waittill( "used", var_1 );
    self notify( "trigger", "defused", var_1 );
}

_id_79DA( var_0 )
{
    var_0 endon( "death" );

    for (;;)
    {
        var_1 = undefined;
        var_2 = undefined;
        _id_0502::_id_79E1( var_0, &"RAIDS_PLACE_MINE", 3, &"RAIDS_PLACING_MINE" );
        var_0 _meth_8016( game["defenders"] );
        var_0 waittill( "used", var_3 );
        var_0 _meth_80CE( "" );
        self notify( "trigger", "placed", var_3 );
        self._id_565F = 1;
        self._id_7433 = var_3;
        _id_0502::_id_79E1( var_0, &"RAIDS_USE_DEFUSE", 3, 11 );
        var_0 _meth_8016( game["attackers"] );
        thread _id_79DC( var_0 );

        for (;;)
        {
            self waittill( "trigger", var_1, var_2 );

            if ( var_1 == "defused" || var_1 == "destroyed" )
            {
                var_0 notify( "defuse_over" );
                break;
            }
        }

        var_0 _meth_80CE( "" );
        self._id_565F = 0;
        self._id_7433 = undefined;
    }
}

_id_79DB( var_0 )
{
    var_0 delete();
}

_id_79D7( var_0 )
{
    var_1 = 1;
    var_0._id_93FD = undefined;
    var_0 thread maps\mp\gametypes\_damage::_id_8676( var_1, undefined, ::_id_79D4, ::_id_79D9 );
}

_id_79D4( var_0, var_1, var_2, var_3 )
{
    var_4 = self._id_982E;
    var_4 notify( "trigger", "destroyed", var_0 );
}

_id_79D9( var_0, var_1, var_2, var_3 )
{
    var_4 = -1;
    return var_4;
}

_id_79D8( var_0 )
{
    var_0 endon( "death" );
    var_0 _id_0502::_id_7997();

    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        if ( var_1 == "placed" )
        {
            var_0 _id_0502::_id_79C6();
            thread _id_79D7( var_0 );
            continue;
        }

        if ( var_1 == "defused" || var_1 == "destroyed" )
            var_0 _id_0502::_id_7997();
    }
}

_id_79D6( var_0 )
{
    var_0 endon( "death" );

    for (;;)
    {
        self waittill( "trigger", var_1, var_2 );

        if ( var_1 == "placed" )
        {
            var_0 _id_0502::_id_7997();
            continue;
        }

        if ( var_1 == "defused" || var_1 == "destroyed" )
            var_0 _id_0502::_id_79C6();
    }
}

_id_7928( var_0 )
{
    waittillframeend;
    var_1 = _id_0503::_id_2838( var_0, game["attackers"], 1, 0, 0 );
    var_0.targetname = var_0.targetname + "_spawner";
    var_1.target = var_0.target;
    var_1 _meth_80B3();
    var_1 _meth_82C3( 0 );
    var_1._id_384F = 4;
    var_1._id_3835 = 5;
    var_1._id_3837 = 5;
    var_1._id_931A = "";
    var_1._id_17D9 = 0;
    var_1._id_17DC = 0;
    self._id_A2C8 = var_1;
    _id_7949( var_1 );
    self waittillmatch( "unblock", var_1.targetname );
    var_1 _meth_827C( var_1._id_92ED );
}

_id_7927( var_0 )
{
    thread _id_79F8( var_0 );
    waitframe();
    self._id_A2C8 waittill( "repaired" );
    _id_79FA( self._id_A2C8.targetname );
}

_id_79FA( var_0 )
{
    self notify( "unblock", var_0 );
}

_id_79F3( var_0, var_1, var_2 )
{
    foreach ( var_4 in var_1 )
    {
        if ( isdefined( var_4._id_0165 ) )
        {
            var_5 = strtok( var_4._id_0165, " " );

            foreach ( var_7 in var_5 )
                self thread [[ var_2 ]]( var_0, var_4, var_7 );
        }
    }
}
