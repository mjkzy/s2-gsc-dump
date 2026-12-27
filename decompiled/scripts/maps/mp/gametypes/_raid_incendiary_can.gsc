// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

runincendiarycanlogic()
{
    level._effect["incendiary_fire"] = loadfx( "vfx/fire/fire_bomb_impact_fire" );
    level._id_5A61["incendiary_can"] = ::tryuseincendiarycan;
    level._id_5A7D["incendiary_can"] = "tripwire";
    setdvarifuninitialized( "scorestreak_enabled_incendiary_can", 1 );
}

tryuseincendiarycan( var_0 )
{
    var_1 = useincendiarycanwatcher();
    return 1;
}

useincendiarycanwatcher()
{
    var_0 = spawnandattachcan();

    if ( isdefined( var_0 ) )
    {
        var_0 incendiarycanitemenable();
        var_0 _id_04D1::_id_86F9( self );
    }

    return 1;
}

spawnandattachcan()
{
    var_0 = spawn( "script_model", self.origin );
    var_0 setmodel( "ger_jerry_can_01_gas_raid_projectile" );
    var_1 = spawn( "trigger_radius", var_0.origin, 0, 48.0, 20.0 );
    var_1 _meth_8070();
    var_1._id_66F0 = 1;
    var_2 = [ var_0 ];
    var_3 = _id_04D1::_id_27D6( game["attackers"], var_1, var_2, ( 0, 0, 0 ), 1, 1 );
    var_3._id_695F = 1;
    var_3._id_7D25 = 1;
    var_3._id_10F5 = 1;
    var_3._id_0C2C = 1;
    var_3._id_A414 = 1;
    var_3 _id_04D1::_id_6B52( 1 );
    var_1._id_2016 = var_3;
    var_3 _id_04D1::_id_873F( "friendly", &"RAIDS_RESUPPLY_USING_SOURCE_PICKUP" );
    var_3 _id_04D1::_id_873F( "enemy", &"MP_RETURNING_FLAG" );
    var_3 _id_04D1::_id_0C1D( "friendly" );
    var_3 _id_04D1::_id_8A5A( 1.0 );
    var_3._id_9D65 = var_1;
    var_3._id_A23E = 14;
    var_3._id_6B62 = ::onincediarycanpickup;
    var_3._id_6AEF = ::onincendiarycandrop;
    var_3._id_866E = ::onincendiarycansetdropped;
    var_3._id_6ABC = ::oncanbeginuse;
    var_3._id_6AFA = ::oncanenduse;
    var_3._id_201C = "m712carry_mp";

    if ( var_3._id_201C == "noWeapSwitch" )
        var_3._id_201C = undefined;

    var_3._id_59D9 = ::shouldplayerkeepcarryweapon;
    var_3._id_201D = ::_id_A900;
    var_3._id_6BBE = ::oncanupdateuserate;
    var_3._id_1F84 = ::canuseincendiarycan;
    var_3._id_1F6A = ::canseeincendiarycan;
    var_3._id_0C33 = 1;
    var_3._id_2D5A = 0;
    var_3._id_501F = spawn( "script_origin", var_2[0].origin );
    var_3._id_501F setmodel( "tag_origin" );
    var_3.ignoreboundaries = 1;
    var_3._id_4B80 = [];
    var_3 incendiarycandisable();
    return var_3;
}

onincediarycanpickup( var_0 )
{
    self notify( "picked_up" );
    self._id_A879 = 0;
    var_1 = var_0.pers["team"];
    var_2 = maps\mp\_utility::getotherteam( var_1 );
    self._id_10F5 = 0;
    var_3 = self._id_A582[0] _meth_83F2();

    if ( isdefined( var_3 ) )
        self._id_A582[0] _meth_8057();

    self._id_A582[0] _meth_84E0();
    self._id_A582[0] _id_0488::_id_67F9();
    self._id_A582[0] _meth_805B();
    self._id_A582[0] _meth_8511();
    self._id_A582[0].origin = self._id_A582[0].origin + ( 0, 0, -10000 );
    self._id_9D65 _id_0488::_id_93CE();
    var_0 thread attachcan( self );
    var_0 common_scripts\utility::_id_0601();
    var_0 _id_0502::replacehintstringclient( &"RAIDS_USE_CONSTRUCT", &"RAIDS_TRIPWIRE_BLANK" );
    _id_04D1::_id_8A60( "any" );
    _id_04D1::_id_8740( "friendly", 1.0 );
    _id_04D1::_id_8740( "enemy", 1.0 );

    if ( isdefined( self._id_201C ) )
        var_0 givemaxammo( self._id_201C );

    var_0 thread _id_941D( self._id_79AD );
    thread supplycarrierwithammo();
    var_0 thread _id_2CE1();
}

attachcan( var_0 )
{
    self endon( "detachCan" );
    self endon( "disconnect" );
    wait 0.2;
    self._id_2013 = "ger_jerry_can_01_gas_raid_projectile";

    if ( !isdefined( self.carryflagtag ) )
        self.carryflagtag = "tag_weapon_left";

    self attach( self._id_2013, self.carryflagtag, 1 );
}

_id_941D( var_0 )
{
    self endon( "death" );
    self endon( "disconnect" );
    self endon( "drop_object" );

    while ( self _meth_8126() )
        waitframe();

    var_1 = "raid_carryflag_mp";

    if ( 1 )
    {
        if ( !isdefined( self._id_9426 ) )
            self._id_9426 = [];

        var_2 = spawnstruct();
        var_2.name = self _meth_834A();
        var_2._id_2420 = self getweaponammoclip( var_2.name, "right" );
        var_2._id_93AF = self getweaponammostock( var_2.name );
        self._id_9426["lethal_offhand"] = var_2;
        var_3 = spawnstruct();
        var_3.name = self getoffhandsecondaryclass();
        var_3._id_2420 = self getweaponammoclip( var_3.name, "right" );
        var_3._id_93AF = self getweaponammostock( var_3.name );
        self._id_9426["tactical_offhand"] = var_3;

        if ( var_2.name != "none" )
            self takeweapon( var_2.name );

        if ( var_3.name != "none" )
            self takeweapon( var_3.name );

        self _meth_8349( var_1 );
        self giveweapon( var_1 );
        self setweaponammoclip( var_1, 1, "right" );
        self setweaponammostock( var_1, 1 );
    }
    else
        self giveweapon( var_1 );
}

supplycarrierwithammo()
{
    level endon( "game_ended" );
    self endon( "reset" );
    self endon( "dropped" );
    var_0 = self._id_2006;

    if ( !isdefined( var_0 ) )
        return;

    var_0 endon( "death" );
    var_0 endon( "disconnect" );

    while ( maps\mp\_utility::isreallyalive( var_0 ) )
    {
        var_0 waittill( "reload" );
        var_1 = var_0 _meth_8317();
        var_2 = var_0 getweaponammostock( var_1 );
        var_3 = _func_1A3( var_1, var_0 );

        if ( var_2 < var_3 )
            var_0 setweaponammostock( var_1, var_3 );
    }
}

_id_2CE1()
{
    wait 1;
    self _meth_8327();
}

onincendiarycandrop( var_0 )
{
    _id_04D1::_id_0C1D( "any" );
    _id_04D1::_id_8740( "enemy", 1.0 );
    _id_04D1::_id_8740( "friendly", 1.0 );
    _id_04D1::_id_8A60( "any" );

    if ( isdefined( var_0 ) )
    {
        var_1 = undefined;

        if ( common_scripts\utility::_id_562E( self._id_A879 ) )
            var_1 = 0.5;

        var_0 thread _id_7DE9( var_1 );
        var_0 detachcan();
        var_0 _id_0502::replacehintstringclient( &"RAIDS_USE_CONSTRUCT", undefined );
    }
}

_id_7DE9( var_0 )
{
    if ( isdefined( var_0 ) )
        wait( var_0 );

    var_1 = "m712carry_mp";

    if ( var_1 != "noWeapSwitch" && self _meth_8319( var_1 ) )
        self takeweapon( var_1 );

    var_2 = "raid_carryflag_mp";

    if ( self _meth_8319( var_2 ) )
        self takeweapon( var_2 );

    if ( !isdefined( self._id_9426 ) )
        return;

    var_3 = self._id_9426["lethal_offhand"];

    if ( var_3.name != "none" )
    {
        self _meth_8349( var_3.name );
        self giveweapon( var_3.name );
        self setweaponammoclip( var_3.name, var_3._id_2420, "right" );
        self setweaponammostock( var_3.name, var_3._id_93AF );
    }

    var_4 = self._id_9426["tactical_offhand"];

    if ( var_4.name != "none" )
    {
        self setoffhandsecondaryclass( var_4.name );
        self giveweapon( var_4.name );
        self setweaponammoclip( var_4.name, var_4._id_2420, "right" );
        self setweaponammostock( var_4.name, var_4._id_93AF );
    }
}

detachcan()
{
    self notify( "detachCan" );
    var_0 = 0;

    if ( common_scripts\utility::_id_562E( self._id_A871 ) )
        var_0 = 1;

    if ( isdefined( self._id_2013 ) )
        var_1 = self detach( self._id_2013, self.carryflagtag, !_func_2BD() );

    self._id_A871 = 0;
    self._id_2013 = undefined;
}

onincendiarycansetdropped( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;

    self._id_57A6 = 1;
    self notify( "dropped" );
    var_1 = self._id_2006;

    if ( isdefined( var_1 ) && isdefined( var_1._id_230C ) )
        var_1._id_230C._id_28D5 = 0;

    if ( isdefined( var_1 ) && var_1.pers["team"] != "spectator" )
        var_2 = var_1.origin;
    else
        var_2 = self._id_802F;

    var_2 = var_2 + ( 0, 0, 40 );
    var_3 = ( 0, 0, 0 );

    for ( var_4 = 0; var_4 < self._id_A582.size; var_4++ )
    {
        self._id_A582[var_4].origin = var_2;
        self._id_A582[var_4].angles = var_3;
        self._id_A582[var_4] _meth_805B();
    }

    self._id_9D65.origin = var_2;
    self._id_A582[0] _meth_808C();
    self._id_28D4 = self._id_9D65.origin;
    can_carrier_cleanup();

    if ( isdefined( self._id_6AEF ) )
        self [[ self._id_6AEF ]]( self._id_2006 );

    _id_04D1::_id_23DA();
    _id_04D1::_id_A0FE();
    _id_04D1::_id_A19B();
    self._id_57A6 = 0;

    if ( !var_0 )
        canphysicslaunch( ( 0, 0, 80 ) );
    else
        _id_04D1::_id_8740( "friendly", 1.0 );

    var_5 = self._id_A582[0];
    var_5._id_2016 = self;
    var_5 _meth_849F( 1 );
    var_5.damagecallback = ::incendiarydamagecallback;
    var_5 _meth_82C3( 1 );
    var_5 _meth_86B7();
    var_5 _meth_80B0( 8576 );
    var_1 maps\mp\_utility::_id_955C( var_1 getweaponlistprimaries()[1] );
    return 1;
}

can_carrier_cleanup()
{
    if ( isdefined( self._id_2006 ) )
        self._id_2006 common_scripts\utility::_id_0615();
}

canphysicslaunch( var_0, var_1 )
{
    var_2 = self._id_A582[0];
    var_2._id_6C43 = undefined;

    if ( isdefined( var_1 ) )
    {
        var_3 = var_1.angles;
        var_2.angles = ( 0, var_3[1] + 250, 120 );
    }

    var_2 _meth_8272( var_2.origin, var_0 );
}

oncanbeginuse( var_0 )
{
    var_0._id_230C = self;
}

oncanenduse( var_0, var_1, var_2 )
{
    if ( isdefined( var_1 ) )
    {
        var_1._id_230C = undefined;
        var_1 _meth_8332();
    }
}

shouldplayerkeepcarryweapon( var_0 )
{
    return var_0.pers["team"] == _id_04D1::_id_45F7();
}

_id_A900()
{
    thread _id_5FD8();
    thread _id_5FDE();
}

_id_5FDE()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "drop_object" );

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );

        if ( var_1 != "raid_carryflag_mp" )
            continue;

        self._id_6735 = gettime() + 500;
        self._id_A871 = 1;
        thread throwphysicscan( self, var_0 );
        var_0 _meth_81D6();
        self notify( "incendiary_can_used" );
        break;
    }
}

throwphysicscan( var_0, var_1 )
{
    var_2 = var_0._id_2016;
    var_3 = -8;
    var_4 = 1;
    var_5 = 37000.0 * var_4;
    var_6 = var_0 getplayerangles();
    var_6 = var_6 + ( var_3, 0, 0 );
    var_6 = ( clamp( var_6[0], -85, 85 ), var_6[1], var_6[2] );
    var_7 = anglestoforward( var_6 );
    var_8 = var_0 _meth_833D();
    var_9 = vectornormalize( ( var_7[0], var_7[1], 0 ) );
    var_10 = vectornormalize( ( var_8[0], var_8[1], 0 ) );
    var_11 = 0;

    if ( vectordot( var_9, var_10 ) >= 0.42 && length( var_8 ) > 120 )
    {
        var_12 = 1;
        var_11 = 6000.0 * var_12;
    }

    var_2._id_A879 = 1;
    var_2 thread onincendiarycansetdropped( 1 );
    var_2._id_A582[0].origin = var_1.origin;
    var_2 canphysicslaunch( var_7 * ( var_5 + var_11 ), var_0 );
}

_id_5FD8()
{
    level endon( "game_ended" );
    self endon( "disconnect" );
    self endon( "death" );
    self endon( "drop_object" );

    for (;;)
    {
        wait 1;
        self waittill( "weapon_change", var_0 );

        if ( isdefined( var_0 ) && ( var_0 == "raid_carryflag_mp" || var_0 == "m712carry_mp" ) )
            continue;

        if ( isdefined( self._id_2016 ) )
        {
            self._id_6735 = gettime() + 2000;
            self._id_2016 thread onincendiarycansetdropped( 0 );
            self notify( "incendiary_can_used" );
            return;
        }
    }
}

oncanupdateuserate()
{
    self._id_A22B = 0;

    if ( self._id_230F != "none" )
    {
        var_0 = self._id_689F[self._id_230F];
        var_1 = self._id_689F[maps\mp\_utility::getotherteam( self._id_230F )];
        var_2 = var_0 && var_1;

        if ( var_0 && !var_1 )
            self._id_A22B = 1;
    }
    else
        var_2 = 0;

    self._id_915C = var_2;
}

canuseincendiarycan( var_0 )
{
    if ( var_0 _meth_806F() )
        return 0;

    if ( var_0 _meth_8347() )
        return 0;

    if ( isdefined( var_0.throwinggrenade ) )
        return 0;

    if ( isdefined( var_0._id_2016 ) )
        return 0;

    if ( isdefined( var_0._id_2310 ) )
        return 0;

    if ( isdefined( var_0._id_230C ) && var_0._id_230C != self )
        return 0;

    if ( isdefined( var_0._id_6735 ) && var_0._id_6735 > gettime() )
        return 0;

    return 1;
}

canseeincendiarycan( var_0, var_1 )
{
    var_2 = var_1[0];
    var_3 = self._id_A582[0];
    var_4 = [];
    var_5 = [ -1, 0, 1 ];

    foreach ( var_7 in var_5 )
        var_4[var_4.size] = var_3 _meth_8549( 0, 0, var_7 );

    var_9 = var_0.origin - self._id_9D65.origin;
    var_10 = common_scripts\utility::_id_3D5D( var_9 );
    var_11 = vectornormalize( var_10 );
    var_12 = var_11 * 5;

    foreach ( var_14 in var_4 )
    {
        var_15 = var_0.origin + ( 0, 0, 10 );
        var_16 = var_14 + var_12;
        var_17 = bullettrace( var_15, var_16, 0, var_2, 0, 0, 0, 0, 1, 0, 0 );

        if ( var_17["fraction"] == 1 )
            return 1;
    }

    return 0;
}

incendiarycandisable()
{
    if ( self._id_9D65 _meth_806F() )
        self._id_9D65 _meth_8057();

    _id_04D1::_id_2F93();
    _id_04D1::_id_8A60( "none" );
}

incendiarycanitemenable()
{
    _id_04D1::_id_365D();
    self._id_9D65.origin = self._id_A582[0].origin;
    self._id_9D65 _meth_8055( self._id_A582[0] );
    _id_04D1::_id_8A60( "any" );
}

incendiarydamagecallback( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    var_12 = self.origin;
    var_13 = self.angles;

    if ( isdefined( self._id_2016 ) )
    {
        self._id_2016 _id_04D1::_id_2F93();
        waitframe();
        waittillframeend;
        self.carryobjectobjidallies = undefined;
        self.carryobjectobjidaxis = undefined;
        self.carryobjectobjidbroadcaster = undefined;

        if ( isdefined( self._id_2016 ) )
            self._id_2016 _id_04D1::_id_2D2F();

        radiusdamage( var_12, 50, 20, 200 );
        level thread _id_749B( var_12, var_13 );
        level thread monitorfiredamage( var_12, var_13, var_1, var_1.team );
    }
}

_id_749B( var_0, var_1 )
{
    var_2 = undefined;
    var_2 = _func_14B( level._effect["incendiary_fire"], var_0 );
    _func_14C( var_2 );
    wait 12;

    if ( isdefined( var_2 ) )
        var_2 delete();
}

monitorfiredamage( var_0, var_1, var_2, var_3, var_4 )
{
    level endon( "game_ended" );

    if ( !isdefined( var_0 ) || !isdefined( var_1 ) )
        return;

    var_5 = gettime();
    var_6 = 0;
    var_7 = anglestoforward( var_1 );
    var_7 = ( var_7[0], var_7[1], 0 );

    for ( var_7 = vectornormalize( var_7 ); var_6 < 12; var_6 = ( gettime() - var_5 ) / 1000 )
    {
        foreach ( var_9 in level.players )
        {
            if ( _func_279( var_9 ) )
                continue;

            if ( var_9.team != var_3 || isdefined( var_2 ) && var_9 == var_2 || isdefined( level.hardcoremode ) && level.hardcoremode )
            {
                if ( !isdefined( var_9._id_A019 ) )
                {
                    if ( !isdefined( var_9.lastincendiarycandamagetime ) || var_9.lastincendiarycandamagetime != gettime() )
                    {
                        if ( _id_73E1( var_9, var_0, var_7 ) )
                        {
                            if ( _id_740F( var_9, var_0 ) )
                            {
                                var_9.lastincendiarycandamagetime = gettime();
                                var_9 _meth_8059( 40, var_9.origin, var_2, undefined, "MOD_BURNED", "firebomb_flames_mp" );
                            }
                        }
                    }
                }
            }
        }

        wait 0.4;
    }
}

_id_740F( var_0, var_1 )
{
    if ( var_0.origin[2] <= var_1[2] )
        return _func_07E( var_0.origin + ( 0, 0, 10 ), ( var_0.origin[0], var_0.origin[1], var_1[2] + 10 ), 0, var_0 ) && _func_07E( var_1 + ( 0, 0, 10 ), ( var_0.origin[0], var_0.origin[1], var_1[2] + 10 ), 0, var_0 );
    else
        return _func_07E( var_1 + ( 0, 0, 10 ), ( var_1[0], var_1[1], var_0.origin[2] + 10 ), 0, var_0 ) && _func_07E( var_0.origin + ( 0, 0, 10 ), ( var_1[0], var_1[1], var_0.origin[2] + 10 ), 0, var_0 );
}

_id_73E1( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        return 0;

    var_3 = var_0 _meth_808F();

    if ( var_3[2] - var_1[2] > 256 )
        return 0;

    var_4 = 103;
    var_5 = _id_2825( var_1, var_2, var_4 );
    return _id_7542( var_3, var_5 );
}

_id_2825( var_0, var_1, var_2 )
{
    var_3 = spawnstruct();
    var_4 = var_1 * var_2;
    var_5 = _func_0E9( var_1, ( 0, 0, 1 ) ) * var_2;
    var_3._id_0794 = var_0 + var_4 - var_5;
    var_3._id_14C2 = var_0 + var_4 + var_5;
    var_3._id_1DEC = var_0 - var_4 + var_5;
    var_3._id_298F = var_0 - var_4 - var_5;
    return var_3;
}

_id_7542( var_0, var_1 )
{
    return _id_803F( var_0, var_1._id_0794, var_1._id_14C2, var_1._id_298F ) && _id_803F( var_0, var_1._id_14C2, var_1._id_1DEC, var_1._id_0794 ) && _id_803F( var_0, var_1._id_1DEC, var_1._id_298F, var_1._id_14C2 ) && _id_803F( var_0, var_1._id_298F, var_1._id_0794, var_1._id_1DEC );
}

_id_803F( var_0, var_1, var_2, var_3 )
{
    var_4 = _func_0E9( var_2 - var_1, var_3 - var_1 );
    var_5 = _func_0E9( var_2 - var_1, var_0 - var_1 );
    return vectordot( var_4, var_5 ) >= 0;
}
