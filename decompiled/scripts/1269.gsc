// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_533B()
{
    _id_52FB();
    var_0 = _id_0502::_id_2548( "destructionObjective", ::_id_2E32 );
    var_1 = var_0 _id_0502::_id_2548( "destructionRepairTrigger", ::_id_2E35 );
    var_2 = var_0 _id_0502::_id_2548( "overtime_trigger", ::destructionovertimezoneinit );
    var_3 = var_1 _id_0502::_id_2548( "destructionTarget", ::_id_2E34 );
    var_4 = var_3 _id_0502::_id_2548( "destructionNode" );
    var_5 = var_3 _id_0502::_id_2548( "ownedByParent", _id_0502::ces_setownedbyparent );
}

_id_2E32( var_0 )
{
    _id_04FF::_id_6934( var_0 );
    _id_04FF::_id_6983( self.targetname );
    _id_04FF::_id_6965( "objectHealth", 750, [] );
    _id_04FF::_id_6963( "grenadeDamageMult", 0.1, [ 0, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0 ] );
    var_0.team = game["attackers"];
    var_1 = _id_04FF::_id_27DE( "A", var_0.team, self.origin );
    var_1 _id_04D1::_id_8A60( "any" );
    var_0._id_2563 = var_1;
    var_0._id_6896 = 0;
    var_0._id_294F = 0;

    if ( isdefined( var_0.numexternaltargets ) )
        _id_2E33( var_0.numexternaltargets );

    var_0 thread _id_7F99();
}

_id_7F99()
{
    thread _id_2E31( self._id_2563 );

    if ( isdefined( self.overtimezone ) )
        thread runovertimezone( self.overtimezone );

    _id_04FF::_id_6982( self.targetname );
    thread _id_2E30();
}

_id_2E31( var_0 )
{
    self endon( "death" );
    level endon( "game_ended" );
    waitframe();
    var_1 = self._id_6896 * 1000;
    var_0._id_A23F = var_1;
    var_2 = 110;

    if ( isdefined( self.iconimageindexoverride ) )
        var_2 = self.iconimageindexoverride;

    if ( isdefined( self.externaliconent ) )
        var_0 _id_04FF::_id_0990( self.externaliconent, undefined, ( 0, 0, 0 ), var_1, var_2, 0, 1, 0, 1, 0, undefined, undefined, undefined, undefined, self._id_6896 );
    else
        var_0 _id_04FF::_id_0990( self.origin, undefined, ( 0, 0, 0 ), var_1, var_2, 0, 1, 0, 1, 0, undefined, undefined, undefined, undefined, self._id_6896 );

    var_0 _id_04FF::_id_860A( var_2 );
    var_3 = self._id_6896;

    for (;;)
    {
        if ( self._id_6896 != var_3 )
        {
            var_4 = ( var_3 - self._id_6896 ) * 1000;
            var_0 _id_04FF::_id_8615( var_4 );
        }

        self waittill( "prop_destroyed" );
    }
}

_id_2E30()
{
    self endon( "death" );
    level endon( "game_ended" );
    self._id_2563 _id_04FF::_id_7CCA();
    self._id_2563 _id_04D1::_id_2D58();
}

destructionobjectoverrideiconimageindex( var_0 )
{
    self.iconimageindexoverride = var_0;
}

destructionobjectsetexternaliconent( var_0 )
{
    self.externaliconent = var_0;
}

destructionobjectsetnumexternalobjects( var_0 )
{
    self.numexternaltargets = var_0;
}

_id_2E33( var_0 )
{
    self._id_6896 = self._id_6896 + var_0;
    self notify( "prop_destroyed" );

    if ( self._id_6896 <= 0 )
        _id_04FF::_id_6935( self.targetname );
}

_id_52FB()
{
    level._effect["destructionExplode"] = loadfx( "vfx/map/mp_raid_d_day/r_dday_equipment_damaged_state_2" );
    level._effect["engine_smoke"] = loadfx( "vfx/fire/fire_licks_small" );
    level._effect["engine_damage"] = loadfx( "vfx/vehicle/vehicle_tank_engine_damage_3_lightfire" );
    level._effect["engine_fire"] = loadfx( "vfx/fire/fire_licks_small" );
    level._effect["engine_explode"] = loadfx( "vfx/explosion/drone_swarm_projectile_explode" );
}

_id_2E34( var_0 )
{
    var_0._id_65EA = self;
    var_0._id_7D11 = undefined;

    if ( var_0._id_982E._id_0165 != "destructionObjective" )
    {
        var_0._id_982E._id_6DA7 = var_0;
        var_0._id_7D11 = var_0._id_982E;
    }

    _id_04FF::_id_6983( var_0._id_65EA.targetname );
    waittillframeend;
    var_0 _meth_849F( 1 );
    var_0.damagecallback = ::_id_2E2C;
    var_0 _meth_82C3( 1 );
    var_0 _meth_86B7();
    var_0 _meth_80B0( 8576 );
    var_1 = _id_04FF::_id_45D0( "objectHealth" );
    var_0.health = var_1;
    var_0.maxhealth = var_0.health;
    var_0.repairdamageto = 0;
    var_0._id_006A = 0;
    var_0.team = game["defenders"];
    var_0._id_29D7 = 1;
    var_0._id_29DD = [];
    var_0._id_3F7C = -1;
    var_0.outlinecolor = 0;
    var_0 thread updatehudoutline();
    var_0._id_6E56 = _id_0502::_id_4679( var_0 );

    if ( _id_0502::_id_A273( var_0._id_6E56, [], [ "type", "healthMult", "damaged", "partial_damage" ] ) )
        destructionpropapplyparamaters( var_0 );

    var_0 initfxnodes( var_0 );
    var_0 initdamageportions();
    thread _id_2E2D( var_0 );
    _id_2E33( 1 );
}

destructionpropapplyparamaters( var_0 )
{
    var_1 = var_0._id_6E56;

    if ( isdefined( var_1["healthMult"] ) )
    {
        var_1["healthMult"] = _func_0AD( var_1["healthMult"] );
        var_0.health = int( var_0.health * var_1["healthMult"] );
        var_0.maxhealth = var_0.health;
    }

    var_2 = _id_0501::_id_4647( "destroy_objectHealthPercent" );
    var_0.health = int( int( var_2 ) / 100 * var_0.health );
    var_0.maxhealth = var_0.health;

    if ( isdefined( var_1["damaged"] ) )
        var_0.destroyed_model = var_1["damaged"];

    if ( isdefined( var_1["partial_damage"] ) )
        var_0.partialdamaged_model = var_1["partial_damage"];
}

initfxnodes( var_0 )
{
    foreach ( var_6, var_2 in var_0._id_982D )
    {
        foreach ( var_4 in var_2 )
        {
            if ( var_4._id_0165 == "fxSource" )
                fxstructinit( var_4 );
        }
    }
}

initdamageportions()
{
    var_0 = 0;
    var_1 = int( self.maxhealth / self._id_29D7 );

    foreach ( var_3 in self._id_29DD )
    {
        var_0 = var_0 + var_3._id_6E56["portions"];
        var_3.healththreashold = var_0 * var_1;
    }
}

_id_2E2D( var_0 )
{
    var_0 endon( "death" );
    _id_04FF::_id_6982( self.targetname );
    var_0 _meth_83FF();
    var_0 _meth_849F( 0 );
}

_id_2E2E()
{
    self _meth_849F( 0 );
    self _meth_82C3( 0 );

    if ( isdefined( self._id_7D11 ) )
        self._id_7D11._id_7D0D _id_04D1::_id_2F93();

    self._id_65EA _id_2E33( -1 );
    self notify( "destroyed" );

    foreach ( var_1 in self._id_29DD )
        var_1 _id_36EB();

    playfx( common_scripts\utility::_id_44F5( "destructionExplode" ), self.origin );
    self playsound( "mp_war_radio_lrg_explo" );

    if ( isdefined( self.destroyed_model ) )
    {
        self _meth_83FF();
        self setmodel( self.destroyed_model );

        if ( maps\mp\_utility::_id_4571() == "mp_raid_dlc3" )
            self.angles = self.angles + ( 0, 90, 0 );

        self _meth_83FF();
    }
    else
    {
        self _meth_8511();
        thread _id_0502::_id_2D2D();
    }
}

_id_2E2C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( !isdefined( var_1 ) || var_1.classname == "worldspawn" || !isplayer( var_1 ) && !_id_0502::_id_57F9( var_1 ) )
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

    if ( maps\mp\_utility::_id_4571() == "mp_raid_dlc3" )
    {
        if ( var_5 != "usa_tank_sherman_turret_player_mp" && var_5 != "turretweapon_usa_m1919_tank_sherman_bucket_mp" )
            return;

        if ( var_5 == "usa_tank_sherman_turret_player_mp" && var_4 == "MOD_CRUSH" )
            return;
    }

    var_1 _id_04C7::_id_A102( "standard_nosound" );

    if ( isplayer( var_1 ) )
    {
        var_12 = var_1 _meth_8317();

        if ( var_12 != "flamethrower_mp" && var_12 != "flamethrower_grenadier_mp" )
            self playsound( "mp_war_radio_lrg_hit" );
    }

    var_13 = modifydamagefordestructibles( var_4, var_2, self, var_0 );

    if ( maps\mp\_utility::_id_4571() == "mp_raid_dlc3" && var_5 == "turretweapon_usa_m1919_tank_sherman_bucket_mp" )
        var_13 = int( var_13 / 3 );

    self._id_006A = self._id_006A + var_13;
    var_14 = var_13;
    var_15 = "aud_stop_radio_fire_lp";
    var_16 = "mp_war_radio_lrg_destruct_fire_lp";

    if ( self._id_006A >= self.maxhealth )
    {
        var_17 = self._id_006A - self.maxhealth;
        var_14 = var_14 - var_17;
        level thread maps\mp\gametypes\_rank::_id_1457( "raids_destruct_equipment", var_1 );
        _id_2E2E();
        level notify( var_15 );
    }
    else
    {
        var_18 = _id_469D( self );

        if ( var_18 != self._id_3F7C )
        {
            _id_0A15( var_18 );
            var_19 = _id_0380::_id_2889( var_16, undefined, self.origin, 1 );
            _id_0380::_id_05F2( var_19, 1, var_15 );
        }
    }

    _id_04FF::_id_6981( self._id_65EA.targetname );
}

modifydamagefordestructibles( var_0, var_1, var_2, var_3 )
{
    if ( var_0 == "MOD_RIFLE_BULLET" )
        return var_1;

    if ( maps\mp\_utility::_id_5755( var_0 ) )
        return 0.6 * var_1;

    if ( var_0 == "MOD_GRENADE_SPLASH" )
    {
        var_4 = 0;

        if ( isdefined( var_3._id_A9E0 ) )
            var_4 = _func_1FE( var_3._id_A9E0 );

        if ( var_4 != 0 )
        {
            var_5 = distance( self.origin, var_3.origin );
            var_6 = _func_2CA( 0.1, self._id_65EA _id_04FF::_id_45D0( "grenadeDamageMult" ), var_5 / var_4 );
        }
        else
            var_6 = self._id_65EA _id_04FF::_id_45D0( "grenadeDamageMult" );

        return max( var_2.maxhealth * var_6, var_1 );
    }

    if ( _func_17B( var_0 ) )
        return _func_0AF( int( var_2.maxhealth * 0.51 ), var_1 );

    return var_1;
}

setoutline( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = game["attackers"];

    if ( !isdefined( var_0.outlinecolor ) )
        var_0.outlinecolor = 1;

    if ( var_1 == game["attackers"] )
        var_2 = 1;
    else
        var_2 = 2;

    var_0 _meth_8428( self );
    var_0 _meth_8427( self, var_2, 1 );
}

updatehudoutline()
{
    self endon( "death" );
    self endon( "destroyed" );

    for (;;)
    {
        foreach ( var_1 in level.players )
            var_1 setoutline( self, var_1.team );

        wait 3;
    }
}

_id_469D( var_0 )
{
    if ( var_0._id_29DD.size == 0 )
        return -1;

    var_1 = var_0._id_006A;
    var_2 = -1;

    for ( var_3 = 0; var_3 < var_0._id_29DD.size; var_3++ )
    {
        var_4 = var_0._id_29DD[var_3];

        if ( var_1 < var_4.healththreashold )
            break;

        var_2 = var_3;
    }

    return var_2;
}

_id_0A15( var_0 )
{
    var_1 = self._id_3F7C;

    if ( var_0 > var_1 )
        self.repairdamageto = max( 0, self._id_29DD[var_0].healththreashold - 1 );

    if ( isdefined( self._id_29DD[var_1] ) )
        self._id_29DD[var_1] _id_36EB();

    for ( var_2 = -1; var_2 <= var_0; var_2++ )
    {
        if ( isdefined( self._id_29DD[var_2] ) )
        {
            if ( var_2 > var_1 )
                self._id_29DD[var_2] thread _id_74E0();
        }

        self._id_3F7C = var_2;
    }
}

fxstructinit( var_0 )
{
    var_0._id_65EB = self;
    var_0._id_3F78 = 0;
    var_0._id_6E56 = _id_0502::_id_4679( var_0 );

    if ( _id_0502::_id_A273( var_0._id_6E56, [ "effect", "portions" ], [] ) == 0 )
        return;

    fxstructapplyparamaters( var_0 );
    initfxnodes( var_0 );
}

fxstructapplyparamaters( var_0 )
{
    if ( !isdefined( level._effect[var_0._id_6E56["effect"]] ) )
        return;

    var_0._id_6E56["portions"] = int( var_0._id_6E56["portions"] );
    self._id_29DD[self._id_29DD.size] = var_0;
    self._id_29D7 = self._id_29D7 + var_0._id_6E56["portions"];
    self._id_3F7D = int( self.maxhealth / self._id_29D7 );
}

_id_74E0()
{
    self._id_65EB endon( "death" );
    level endon( "game_ended" );

    if ( self._id_3F78 )
        return;

    var_0 = spawn( "script_model", self.origin );
    var_0 setmodel( "tag_origin" );
    var_0.angles = self.angles;
    self._id_3F6E = var_0;
    self._id_3F73 = common_scripts\utility::_id_44F5( self._id_6E56["effect"] );
    self._id_3F78 = 1;
    _func_147( self._id_3F73, self._id_3F6E, "tag_origin" );

    if ( isdefined( self._id_65EB ) && isdefined( self._id_65EB.partialdamaged_model ) )
        self._id_65EB setmodel( self._id_65EB.partialdamaged_model );

    if ( isdefined( self._id_6E56["duration"] ) )
    {
        wait( int( self._id_6E56["duration"] ) );
        self._id_3F6E delete();
        self._id_3F78 = 0;
    }
}

_id_36EB()
{
    if ( self._id_3F78 == 0 )
        return;

    self._id_3F6E delete();
    self._id_3F78 = 0;
}

_id_2E35( var_0 )
{
    var_0._id_65EA = self;
    var_0._id_6DA7 = undefined;
    _id_04FF::_id_6983( self.targetname );

    if ( !isdefined( var_0._id_6DA7 ) )
        return;

    var_1 = _id_04D1::_id_2837( game["defenders"], var_0, [], var_0.origin, 1, 1 );
    var_1 _id_04D1::_id_0C30( "friendly" );
    var_1 _id_04D1::_id_8A60( "any" );
    var_1 _id_04D1::_id_8A59( &"RAIDS_RESUPPLY_USING_DEST" );
    var_1 _id_04D1::_id_8A57( &"RAIDS_USE_CONSTRUCT" );
    var_1._id_A23E = 7;
    var_1.type = "repair_trigger";
    var_1._id_695F = 1;
    var_1._id_A414 = 1;
    var_1 _id_04D1::_id_8A5A( 1 );
    var_1._id_9D65 = var_0;
    var_1._id_6AFA = ::_id_2E26;
    var_0._id_7D0D = var_1;
    var_1 _id_04D1::_id_2F93();
    _id_04FF::_id_6982( self.targetname );
    var_1 _id_04D1::_id_2D58();
}

_id_2E26( var_0, var_1, var_2 )
{
    if ( var_2 == 0 )
        return;

    if ( !isdefined( self._id_9D65._id_6DA7 ) )
        return;

    var_3 = self._id_9D65._id_6DA7;
    var_3._id_006A = var_3.repairdamageto;
    var_4 = _id_469D( var_3 );

    if ( var_4 != var_3._id_3F7C )
        var_3 _id_0A15( var_4 );

    self._id_9D65._id_7D0D _id_04D1::_id_2F93();
}

destructionovertimezoneinit( var_0 )
{
    self.overtimezone = var_0;
}

runovertimezone( var_0 )
{
    level endon( "game_ended" );
    var_1 = _id_04FF::_id_45CE( self );
    var_2 = game["attackers"];
    var_3 = [];
    var_4 = _func_0AF( 10, self._id_6896 ) * 1000;
    var_5 = _id_04D1::_id_2837( var_2, var_0, var_3, var_1, 0, 1 );
    var_5 thread destructionovertimeupdate( self.targetname );
    _id_04FF::_id_6982( self.targetname );
    var_5 _id_04D1::_id_2F93();
    var_5 _id_04D1::deleteuseobjectobjectives();
    waittillframeend;
    var_5 _id_04D1::_id_2D58();
}

destructionobjectiveupdate( var_0 )
{
    level endon( "game_ended" );
    var_1 = self._id_6896;

    while ( self._id_6896 > 0 )
    {
        if ( self._id_6896 != var_1 )
        {
            _id_04F3::_id_79CE( game["music"]["stinger_pos"], game["attackers"] );
            _id_04F3::_id_79CE( game["music"]["stinger_neg"], game["defenders"] );
            var_2 = ( var_1 - self._id_6896 ) * 1000;
            var_0 _id_04FF::_id_8615( var_2 );
        }

        self waittill( "prop_destroyed" );
    }
}

destructionovertimeupdate( var_0 )
{
    self endon( "deleted" );

    for (;;)
    {
        if ( self._id_9AC3[game["attackers"]].size > 0 && _id_04FF::_id_79B8() / 1000 < 120 )
            _id_04FF::_id_6981( var_0 );

        waitframe();
    }
}
