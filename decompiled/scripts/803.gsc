// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5282()
{
    if ( isdefined( level._id_2FA8 ) && level._id_2FA8 )
        return;

    _id_032A::_id_8876();
    level._id_4C92 = common_scripts\utility::_id_0F73( level._id_4C92, _id_0321::_id_46B8( "helicopter_crash_location", "targetname" ) );
    _id_032A::_id_89F0();
    common_scripts\utility::_id_0FB2( getentarray( "truckjunk", "targetname" ), _id_032A::_id_9DFE );
    common_scripts\utility::_id_0FB2( getentarray( "truckjunk", "script_noteworthy" ), _id_032A::_id_9DFE );
    common_scripts\utility::_id_0FB2( common_scripts\utility::_id_46B7( "truckjunk", "targetname" ), _id_032A::_id_9DFE );
    common_scripts\utility::_id_0FB2( common_scripts\utility::_id_46B7( "truckjunk", "script_noteworthy" ), _id_032A::_id_9DFE );
    _id_032A::_id_8756();
    _id_032A::_id_89DE();
    var_0 = _id_032A::_id_764C();
    _id_032A::_id_89F1( var_0 );

    if ( isdefined( level._id_6C0F ) )
        common_scripts\utility::_id_0F8A( level._id_A396, ::_id_9DA9 );
    else
        common_scripts\utility::_id_0F8A( level._id_A396, _id_032A::_id_9DA7 );

    level._id_A396 = undefined;
    level._id_5CC2 = getentarray( "script_vehicle", "code_classname" ).size > 0;
    _id_0321::_id_0930( "invulerable_frags", &"SCRIPT_INVULERABLE_FRAGS", undefined );
    _id_0321::_id_0930( "invulerable_bullets", &"SCRIPT_INVULERABLE_BULLETS", undefined );
    precachestring( "SCRIPT_SEAT_TO_VEHICLE_INTERIOR" );
    _id_0321::_id_0930( "SCRIPT_SEAT_TO_VEHICLE_INTERIOR", &"SCRIPT_SEAT_TO_VEHICLE_INTERIOR", ::_id_4CF5 );
    _id_0331::_id_5280();
    _id_032E::_id_527F();
    common_scripts\utility::_id_27A6( "aircraft_wash_math" );
    level.player _id_02FA::_id_89AA();
}

_id_9DA9( var_0 )
{
    var_0._id_6C0E = 1;
}

_id_8A50( var_0 )
{
    var_1 = "sp/vehicleUi.csv";
    var_2 = 0;
    var_3 = 1;
    var_4 = tablelookup( var_1, var_3, var_0, var_2 );
    self _meth_82FF( "ui_vehicle_hud_index", int( var_4 ) );
    var_5 = 3;
    var_6 = tablelookup( var_1, var_3, var_0, var_5 );
    self _meth_82FF( "ui_vehicle_overheat_visibility", _func_0AD( var_6 ) );
}

_id_A381( var_0, var_1, var_2 )
{
    return _id_032A::_id_0767( var_0, var_1, var_2 );
}

_id_27C5( var_0 )
{
    var_1 = _id_8312( var_0 );

    foreach ( var_3 in var_1 )
        level thread _id_4816( var_3 );

    return var_1;
}

_id_4816( var_0 )
{
    return _id_032A::_id_0645( var_0 );
}

_id_8312( var_0 )
{
    var_1 = _id_032A::_id_0640( var_0 );
    var_2 = [];

    foreach ( var_4 in var_1 )
        var_2[var_2.size] = _id_A3B8( var_4 );

    return var_2;
}

_id_A3B8( var_0 )
{
    return _id_032A::_id_0769( var_0 );
}

_id_5A06( var_0, var_1 )
{
    return _id_032A::_id_066A( var_0, var_1 );
}

_id_1D1D( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( level._id_A2F4 ) )
        level._id_A2F4 = [];

    if ( !isdefined( var_4 ) )
        var_4 = 0;

    if ( !isdefined( var_0 ) )
        var_0 = ( 0, 0, 0 );

    var_6 = spawnstruct();
    var_6._id_6A15 = var_0;
    var_6._id_7A63 = var_1;
    var_6._id_607B = var_2;
    var_6._id_61BD = var_3;
    var_6._id_176E = var_4;
    var_6._id_2CAC = var_5;
    level._id_A2F4[level._id_A635] = var_6;
}

_id_1D20( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( level._id_A3A1 ) )
        level._id_A3A1 = [];

    var_6 = _id_1D1C( var_1, var_2, var_3, var_4, var_5 );
    _func_142( var_0 );
    var_6._id_7F47 = var_0;
    level._id_A3A1[level._id_A635] = var_6;
}

_id_1D21( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( !isdefined( level._id_A3A2 ) )
        level._id_A3A2 = [];

    var_7 = _id_1D1C( var_2, var_3, var_4, var_5, var_6 );
    _func_142( var_1 );
    var_7._id_7F47 = var_1;
    level._id_A3A2[var_0] = var_7;
}

_id_1D22( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = _id_1D1C( var_1, var_2, var_3, var_4, var_5 );
    var_6._id_7F47 = var_0;
    self._id_A3A3 = var_6;
    _id_A355();
    thread _id_032A::_id_A3A1();
}

_id_1D02( var_0, var_1, var_2 )
{
    var_3 = level._id_A635;

    if ( !isdefined( level._id_A2F0 ) )
        level._id_A2F0 = [];

    level._id_A2F0[var_3] = _id_1D1C( var_0, var_1, var_2 );
}

_id_1D1C( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = spawnstruct();
    var_5._id_807E = var_0;
    var_5.duration = var_1;
    var_5.radius = var_2;

    if ( isdefined( var_3 ) )
        var_5._id_162F = var_3;

    if ( isdefined( var_4 ) )
        var_5._id_7A47 = var_4;

    return var_5;
}

_id_1D0B( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    if ( !isdefined( var_5 ) )
        var_5 = 0;

    if ( !isdefined( var_3 ) )
        var_3 = 0;

    if ( !isdefined( var_4 ) )
        var_4 = 1;

    var_11 = spawnstruct();
    var_11._id_359B = loadfx( var_0 );
    var_11._id_95A6 = var_1;
    var_11.sound = var_2;
    var_11._id_1CD7 = var_5;
    var_11._id_2CAC = var_4;
    var_11._id_A68B = var_6;
    var_11._id_9340 = var_7;
    var_11.notifystring = var_8;
    var_11._id_16FE = var_3;
    var_11._id_83C2 = var_9;
    var_11._id_7C80 = var_10;
    return var_11;
}

_id_1D00( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 )
{
    if ( !isdefined( level._id_015D ) )
        level._id_015D = _func_117( getdvar( "1673" ) );

    level._id_A639 = var_1;
    level._id_A637 = var_2;
    level._id_A638 = 1;
    level._id_A635 = var_0;

    if ( !isdefined( level._id_A2F1 ) )
        level._id_A2F1 = [];

    if ( !_id_55D1( var_0 ) )
        level._id_A2F1[var_0] = [];

    level._id_A2F2[var_0] = 1;

    if ( !isdefined( level._id_A2F1[var_0] ) )
        level._id_A2F1[var_0] = [];

    level._id_A2F1[var_0][level._id_A2F1[var_0].size] = _id_1D0B( var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12 );
    level._id_A638 = undefined;
}

_id_1CFE( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    var_11 = level._id_A635;

    if ( _id_55D1( var_11 ) )
        return;

    if ( !isdefined( level._id_A2F1[var_11] ) )
        level._id_A2F1[var_11] = [];

    level._id_A2F1[var_11][level._id_A2F1[var_11].size] = _id_1D0B( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );
}

_id_1CFF( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    var_11 = level._id_A635;
    level._id_A635 = "script_model";
    _id_1CFE( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );
    level._id_A635 = var_11;
}

_id_1CFD( var_0 )
{
    var_1 = level._id_A635;

    if ( !isdefined( level._id_A2EE[var_1] ) )
        level._id_A2EE[var_1] = [];

    level._id_A2EE[var_1] = var_0;
}

_id_55D1( var_0 )
{
    if ( !isdefined( level._id_A2F2 ) )
        return 0;

    if ( !isdefined( level._id_A2F2[var_0] ) )
        return 0;

    if ( isdefined( level._id_A638 ) )
        return 1;

    return level._id_A2F2[var_0];
}

_id_1D1F( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 )
{
    var_11 = level._id_A635;
    level._id_A635 = "rocket_death" + var_11;
    _id_1CFE( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10 );
    level._id_A635 = var_11;
}

_id_3DF1()
{
    return _id_032A::_id_062A();
}

_id_4811()
{
    self._id_480F = 1;
}

_id_4810()
{
    self._id_480F = 0;
}

_id_6159()
{
    return _id_032A::_id_0679();
}

_id_615A()
{
    return _id_032A::_id_067A();
}

_id_5845()
{
    return isdefined( self._id_01C8 );
}

_id_1D18( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11 )
{
    if ( !isdefined( level._id_A374 ) )
        level._id_A374 = [];

    var_12 = level._id_A635;

    if ( !isdefined( level._id_A374[var_12] ) )
        level._id_A374[var_12] = [];

    precachemodel( var_2 );
    var_13 = spawnstruct();
    var_13._id_95A6 = var_1;
    var_13._id_623D = var_2;
    var_13._id_623E = var_3;
    var_13._id_762E = var_4;
    var_13._id_75CA = var_5;
    var_13._id_53F9 = var_6;
    var_13._id_4DF3 = var_7;
    var_13._id_4DF2 = var_8;
    var_13._id_8039 = var_9;
    var_13._id_8038 = var_10;
    var_13._id_6236 = var_11;
    level._id_A374[var_12][level._id_A374[var_12].size] = var_13;
}

_id_1D2C( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9, var_10, var_11, var_12, var_13, var_14, var_15 )
{
    if ( !isdefined( level._id_A372 ) )
        level._id_A372 = [];

    var_16 = level._id_A635;

    if ( !isdefined( level._id_A372[var_16] ) )
        level._id_A372[var_16] = [];

    precachemodel( var_3 );
    _func_001( var_1 );

    if ( isdefined( var_9 ) )
        precachemodel( var_9 );

    var_17 = spawnstruct();
    var_17._id_231A = var_0;
    var_17._id_5135 = var_1;
    var_17._id_95A6 = var_2;
    var_17.model = var_3;
    var_17._id_00FC = var_4;
    var_17._id_2BD0 = var_5;
    var_17._id_2D32 = var_6;
    var_17._id_0071 = var_7;
    var_17._id_2A8A = var_9;

    if ( isdefined( var_10 ) && var_10 == 1 )
        var_17._id_9B81 = 1;
    else
        var_17._id_9B81 = 0;

    if ( isdefined( var_11 ) && var_11 == 1 )
        var_17._id_3238 = 1;
    else
        var_17._id_3238 = 0;

    if ( isdefined( var_12 ) )
        var_17._id_5C65 = var_12;

    if ( isdefined( var_13 ) )
        var_17._id_7E85 = var_13;

    if ( isdefined( var_14 ) )
        var_17._id_9A94 = var_14;

    if ( isdefined( var_15 ) )
        var_17._id_1B4A = var_15;

    level._id_A372[var_16][level._id_A372[var_16].size] = var_17;
}

_id_A34C()
{
    return _id_032A::_id_0765();
}

_id_5587()
{
    return _id_032A::_id_0664();
}

_id_A355()
{
    self notify( "kill_rumble_forever" );
}

_id_6494( var_0 )
{
    if ( !isdefined( self._id_9DFE ) )
        return;

    foreach ( var_2 in self._id_9DFE )
    {
        if ( var_2 == var_0 )
            continue;

        var_2 _meth_8057();

        if ( isdefined( var_2._id_81C7 ) )
        {
            var_2 _meth_8055( var_0, var_2._id_81C7, var_2._id_15EE, var_2._id_15E4 );
            continue;
        }

        var_2 _meth_8055( var_0 );
    }
}

_id_34D7()
{
    if ( _id_570E() )
        self._id_6296.origin = self gettagorigin( "tag_ground" );
    else
    {
        self._id_6296.origin = self.origin;
        self._id_6296.angles = self.angles;
    }

    self _meth_805B();
    _id_6489( self );
    _id_032A::_id_6495( self );
    thread _id_032A::_id_647F( self );
    _id_032A::_id_647B( self );
    self._id_6297 = 0;
    self._id_6296 delete();
    self._id_6296 = undefined;

    if ( _id_032A::_id_4B6C() )
    {
        self notify( "stop_kicking_up_dust" );
        thread _id_032A::_id_0B7E();
    }

    return self._id_6296;
}

_id_6489( var_0 )
{
    if ( !isdefined( self._id_7E77 ) )
        return;

    var_1 = self._id_7E77;

    foreach ( var_3 in var_1 )
    {
        if ( !isdefined( var_3 ) )
            continue;

        var_4 = _id_0324::_id_0E2D( self, var_3._id_A390 );

        if ( isdefined( var_4._id_6EAC ) )
            continue;

        var_3 _meth_8057();
        var_3 _meth_8055( var_0, var_4._id_8C6E, ( 0, 0, 0 ), ( 0, 0, 0 ) );

        if ( _func_0C1( var_3 ) )
        {
            var_3 _meth_81C2( var_0 gettagorigin( var_4._id_8C6E ) );
            continue;
        }

        var_3.origin = var_0 gettagorigin( var_4._id_8C6E );
    }
}

_id_901C( var_0 )
{
    var_1 = [];
    var_1 = _id_032A::_id_901E( var_0 );
    return var_1;
}

_id_901A( var_0 )
{
    var_1 = _id_901C( var_0 );
    return var_1[0];
}

_id_901B( var_0 )
{
    var_1 = _id_901C( var_0 );
    thread _id_4816( var_1[0] );
    return var_1[0];
}

_id_901D( var_0 )
{
    var_1 = _id_901C( var_0 );

    foreach ( var_3 in var_1 )
        thread _id_4816( var_3 );

    return var_1;
}

_id_0B7D( var_0 )
{
    thread _id_032A::_id_0B7E( var_0 );
}

_id_A3EA()
{
    _id_032A::_id_AA12( 1 );
}

_id_A3E9()
{
    _id_032A::_id_AA12( 0 );
}

_id_1D14( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( level._id_A362 ) )
        level._id_A362 = [];

    if ( !isdefined( level._id_A364 ) )
        level._id_A364 = [];

    if ( isdefined( level._id_A364[var_4] ) && !level._id_A638 )
        return;

    var_6 = spawnstruct();
    var_6.name = var_1;
    var_6._id_95A6 = var_2;
    var_6._id_2CAC = var_5;
    var_6._id_359B = loadfx( var_3 );
    level._id_A362[var_0][var_1] = var_6;
    _id_032A::_id_4890( var_0, var_1, "all" );

    if ( isdefined( var_4 ) )
        _id_032A::_id_4890( var_0, var_1, var_4 );
}

_id_1D15( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( level._id_015D ) )
        level._id_015D = _func_117( getdvar( "1673" ) );

    level._id_A635 = var_0;
    _id_1D14( var_0, var_1, var_2, var_3, var_4, var_5 );
    level._id_A638 = 0;
    level._id_A364[var_4] = 1;
}

_id_1D0F( var_0, var_1 )
{
    if ( !isdefined( level._id_A341 ) )
        level._id_A341 = [];

    level._id_A341[var_0] = var_1;
}

_id_1D01( var_0, var_1, var_2, var_3 )
{
    if ( var_0 != level._id_A637 && level._id_A637 != "script_model" )
        return;

    if ( !isdefined( var_1 ) )
        var_1 = var_0;

    precachemodel( var_0 );
    precachemodel( var_1 );

    if ( !isdefined( var_2 ) )
        var_2 = 0;

    if ( !isdefined( var_3 ) )
    {
        level._id_A2F8[var_0] = var_1;
        level._id_A2F9[var_0] = var_2;
    }
    else
    {
        level._id_A2F8[var_3] = var_1;
        level._id_A2F9[var_3] = var_2;
    }
}

_id_1D23( var_0 )
{
    _func_13E( var_0 );
    level._id_A3AF[level._id_A635] = var_0;
}

_id_1D10( var_0 )
{
    if ( !isdefined( level._id_A344 ) )
        level._id_A344 = [];

    if ( !isdefined( level._id_A344[level._id_A637] ) )
        level._id_A344[level._id_A637] = [];

    level._id_A344[level._id_A637][level._id_A344[level._id_A637].size] = var_0;
}

_id_1D06( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( var_2 ) )
        var_2 = 10;

    level._id_A30A[level._id_A635] = var_0;

    if ( isdefined( var_1 ) )
        level._id_A30E[level._id_A635] = var_1;

    level._id_A30C[level._id_A635] = var_2;

    if ( isdefined( var_3 ) )
        level._id_A30B[level._id_A635] = var_3;

    if ( isdefined( var_4 ) )
        level._id_A37E[level._id_A635] = var_4;

    if ( isdefined( var_5 ) )
        level._id_A30D[level._id_A635] = var_5;
}

_id_1D26( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( level._id_015D ) )
        level._id_015D = _func_117( getdvar( "1673" ) );

    if ( isdefined( var_2 ) )
        var_0 = var_2;

    if ( var_0 != "script_model" )
        _func_1DF( var_0 );

    if ( !isdefined( level._id_A2F1 ) )
        level._id_A2F1 = [];

    if ( !isdefined( level._id_A2EE ) )
        level._id_A2EE = [];

    if ( !isdefined( level._id_A2F1[var_3] ) )
        level._id_A2F1[var_3] = [];

    level._id_A3C9[var_3] = "axis";
    level._id_A35D[var_3] = 999;
    level._id_A339[var_1] = 0;
    level._id_A370[var_1] = [];
    level._id_A637 = var_1;
    level._id_A639 = var_0;
    level._id_A635 = var_3;
}

_id_1D09( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    if ( !isdefined( var_2 ) )
        var_2 = level._id_A635;

    if ( !isdefined( var_1 ) )
        var_1 = "tag_engine_exhaust";

    if ( !_func_0C0( var_1 ) )
        var_1 = [ var_1 ];

    var_9 = spawnstruct();
    var_9._id_359B = loadfx( var_0 );
    var_9._id_35A2 = var_1;

    if ( isdefined( var_3 ) )
    {
        var_9._id_6051 = loadfx( var_3 );
        var_9._id_6052 = var_4;
    }

    if ( isdefined( var_5 ) )
    {
        var_9._id_60BB = loadfx( var_5 );
        var_9._id_60BC = var_6;
    }

    if ( isdefined( var_7 ) )
    {
        var_9._id_61A7 = loadfx( var_7 );
        var_9._id_61A8 = var_8;
    }

    level._id_A317[var_2] = var_9;
}

_id_1D08( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    if ( !isdefined( var_2 ) )
        var_2 = level._id_A635;

    if ( !isdefined( var_1 ) )
        var_1 = "tag_engine_fx";

    var_9 = spawnstruct();
    var_9._id_359B = loadfx( var_0 );
    var_9._id_35A1 = var_1;

    if ( isdefined( var_3 ) )
    {
        var_9._id_6051 = loadfx( var_3 );
        var_9._id_6052 = var_4;
    }

    if ( isdefined( var_5 ) )
    {
        var_9._id_60BB = loadfx( var_5 );
        var_9._id_60BC = var_6;
    }

    if ( isdefined( var_7 ) )
    {
        var_9._id_61A7 = loadfx( var_7 );
        var_9._id_61A8 = var_8;
    }

    level._id_A316[var_2] = var_9;
}

_id_1CFA( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    for ( var_7 = 0; var_7 < var_0.size; var_7++ )
    {

    }

    if ( !isdefined( var_4 ) )
        var_4 = level._id_A635;

    var_8 = spawnstruct();
    var_8._id_ACB7 = var_2;
    var_8._id_ACB5 = var_3;
    var_8._id_ACB4 = var_1;
    var_8._id_ACB6 = [];

    foreach ( var_10 in var_0 )
    {
        var_11 = var_8._id_ACB6.size;
        var_8._id_ACB6[var_11] = [];

        foreach ( var_13 in var_10 )
        {
            var_14 = var_8._id_ACB6[var_11].size;
            var_8._id_ACB6[var_11][var_14] = loadfx( var_13 );
        }
    }

    if ( !isdefined( var_5 ) )
        var_5 = 0;

    var_8._id_29AE = var_5;
    var_8._id_29AF = var_6;
    var_8._id_2F3D = 1;
    level._id_A2EC[var_4] = var_8;
}

_id_29C8()
{
    var_0 = self.classname;
    var_1 = level._id_A2EC[var_0];
    return var_1._id_ACB6.size;
}

_id_29C7()
{
    var_0 = self.classname;
    var_1 = level._id_A2EC[var_0];
    var_2 = 0;

    if ( isdefined( var_1._id_ACB6 ) )
    {
        foreach ( var_4 in var_1._id_ACB6 )
        {
            if ( var_2 == 0 )
            {
                var_2 = var_4.size;
                continue;
            }

            var_2 = int( _func_0AF( var_2, var_4.size ) );
        }
    }

    return var_2;
}

_id_29CA( var_0 )
{
    var_1 = self.classname;
    var_2 = level._id_A2EC[var_1];

    if ( !isdefined( var_2._id_ACB4 ) )
        var_2._id_ACB4 = var_0;
    else
    {
        foreach ( var_8, var_4 in var_2._id_ACB4 )
        {
            if ( isdefined( var_0[var_8] ) )
            {
                foreach ( var_7, var_6 in var_4 )
                {
                    if ( isdefined( var_0[var_8][var_7] ) )
                        var_2._id_ACB4[var_8][var_7] = var_0[var_8][var_7];
                }
            }
        }
    }

    level._id_A2EC[var_1] = var_2;
}

_id_1D27( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    if ( isdefined( var_0 ) )
    {
        _id_85E9( var_0, var_1, var_2 );

        if ( isdefined( var_3 ) && var_3 )
        {
            _id_85E9( var_0, var_1, var_2, "_bank" );
            _id_85E9( var_0, var_1, var_2, "_bank_lg" );
        }

        if ( isdefined( var_4 ) && var_4 )
        {
            _id_85E9( var_0, var_1, var_2, "_slip" );
            _id_85E9( var_0, var_1, var_2, "_slip_lg" );
        }

        if ( isdefined( var_5 ) && var_5 )
        {
            _id_85E9( var_0, var_1, var_2, "_front" );

            if ( !isdefined( level._id_0764 ) )
                level._id_0764 = [];

            level._id_0764[var_0] = var_6;
        }
    }
    else
    {
        var_0 = level._id_A635;
        _id_0318::main( var_0 );
    }
}

_id_1D2A( var_0, var_1, var_2, var_3 )
{
    _id_1D27( var_0, var_1 + "_script_model", var_2, var_3 );
}

_id_1D29( var_0, var_1 )
{
    if ( !isdefined( level._id_0763 ) )
        level._id_0763 = [];

    if ( !isdefined( level._id_0763[var_0] ) )
        level._id_0763[var_0] = spawnstruct();

    level._id_0763[var_0]._id_95BA = var_1;
}

_id_1D28( var_0, var_1 )
{
    if ( !isdefined( level._id_0763 ) )
        level._id_0763 = [];

    if ( !isdefined( level._id_0763[var_0] ) )
        level._id_0763[var_0] = spawnstruct();

    level._id_0763[var_0]._id_4366 = var_1;
}

_id_1CF6( var_0, var_1 )
{
    var_2 = _id_4367();

    foreach ( var_4 in var_2 )
        _id_85E9( var_0, var_4 );
}

_id_85E9( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( level._id_0762 ) )
        level._id_0762 = [];

    if ( isdefined( var_3 ) )
    {
        var_1 = var_1 + var_3;
        var_2 = var_2 + var_3;
    }

    if ( isdefined( var_2 ) )
        level._id_0762[var_0][var_1] = loadfx( var_2 );
    else if ( isdefined( level._id_0762[var_0] ) && isdefined( level._id_0762[var_0][var_1] ) )
        level._id_0762[var_0][var_1] = undefined;
}

_id_4B48()
{
    var_0 = self.classname;

    if ( !isdefined( level._id_0762[var_0] ) )
        return 0;

    return 1;
}

_id_4367()
{
    var_0 = [];
    var_0[var_0.size] = "brick";
    var_0[var_0.size] = "bark";
    var_0[var_0.size] = "carpet";
    var_0[var_0.size] = "cloth";
    var_0[var_0.size] = "concrete";
    var_0[var_0.size] = "dirt";
    var_0[var_0.size] = "flesh";
    var_0[var_0.size] = "foliage";
    var_0[var_0.size] = "glass";
    var_0[var_0.size] = "grass";
    var_0[var_0.size] = "gravel";
    var_0[var_0.size] = "ice";
    var_0[var_0.size] = "metal";
    var_0[var_0.size] = "mud";
    var_0[var_0.size] = "paper";
    var_0[var_0.size] = "plaster";
    var_0[var_0.size] = "rock";
    var_0[var_0.size] = "sand";
    var_0[var_0.size] = "snow";
    var_0[var_0.size] = "water";
    var_0[var_0.size] = "wood";
    var_0[var_0.size] = "asphalt";
    var_0[var_0.size] = "ceramic";
    var_0[var_0.size] = "plastic";
    var_0[var_0.size] = "rubber";
    var_0[var_0.size] = "cushion";
    var_0[var_0.size] = "fruit";
    var_0[var_0.size] = "paintedmetal";
    var_0[var_0.size] = "riotshield";
    var_0[var_0.size] = "slush";
    var_0[var_0.size] = "default";
    return var_0;
}

_id_1D25( var_0 )
{
    level._id_A3C9[level._id_A635] = var_0;
}

_id_1D17( var_0, var_1, var_2, var_3 )
{
    level._id_A339[level._id_A637] = 1;

    if ( isdefined( var_0 ) )
        level._id_A370[level._id_A637][var_0] = 1;

    if ( isdefined( var_1 ) )
        level._id_A370[level._id_A637][var_1] = 1;

    if ( isdefined( var_2 ) )
        level._id_A370[level._id_A637][var_2] = 1;

    if ( isdefined( var_3 ) )
        level._id_A370[level._id_A637][var_3] = 1;
}

_id_1CF8( var_0 )
{
    level._id_A2E1[level._id_A635] = var_0;
}

_id_1D0C( var_0 )
{
    level._id_A332[level._id_A635] = var_0;
}

_id_1CF5( var_0, var_1, var_2 )
{
    var_3 = level._id_A635;
    level._id_A2CC[var_3] = [[ var_0 ]]();

    if ( isdefined( var_1 ) )
        level._id_A2CC[var_3] = [[ var_1 ]]( level._id_A2CC[var_3] );

    if ( isdefined( var_2 ) )
        level._id_A2CC[var_3] = [[ var_2 ]]( level._id_A2CC[var_3] );
}

_id_1D1B( var_0, var_1, var_2 )
{
    var_3 = level._id_A635;

    if ( !isdefined( level._id_A384 ) )
        level._id_A384 = [];

    if ( !isdefined( level._id_A31F ) )
        level._id_A31F = [];

    if ( isdefined( level._id_A384[var_3] ) )
        return;

    if ( isdefined( var_0 ) )
    {
        [var_5, var_6] = [[ var_0 ]]();
        level._id_A384[var_3] = var_5;
        level._id_A31F[var_3] = var_6;

        foreach ( var_8 in level._id_A384[var_3] )
        {
            if ( isdefined( var_8._id_6293 ) )
                precachemodel( var_8._id_6293 );
        }
    }

    if ( isdefined( var_1 ) )
        level._id_A384[var_3] = [[ var_1 ]]( level._id_A384[var_3] );

    if ( !isdefined( level._id_A36E ) )
        level._id_A36E = [];

    if ( !isdefined( level._id_A36F ) )
        level._id_A36F = [];

    if ( isdefined( var_2 ) )
    {
        [var_11, var_12] = [[ var_2 ]]();
        level._id_A36E[var_3] = var_11;
        level._id_A36F[var_3] = var_12;
    }
}

_id_1D0A( var_0 )
{
    level._id_A31D[level._id_A635] = var_0;
}

_id_1CF7( var_0 )
{
    level._id_A2DD[level._id_A635] = [[ var_0 ]]();
}

_id_1D2E( var_0 )
{
    level._id_A3E4[level._id_A635] = [[ var_0 ]]();

    if ( !isdefined( level._id_A3E4[level._id_A635]["default"] ) )
    {
        if ( isdefined( level._id_A2CC[level._id_A635] ) )
        {
            for ( var_1 = 0; var_1 < level._id_A2CC[level._id_A635].size; var_1++ )
                level._id_A3E4[level._id_A635]["default"][var_1] = var_1;
        }
    }
}

_id_1D13( var_0, var_1, var_2 )
{
    var_3 = level._id_A635;
    level._id_A35D[var_3] = var_0;
    level._id_A35F[var_3] = var_1;
    level._id_A35E[var_3] = var_2;
}

_id_1D03( var_0 )
{
    level._id_A2FB[level._id_A637] = loadfx( var_0 );
}

_id_1D04( var_0, var_1 )
{
    if ( isdefined( level._id_A2EA ) )
        return;

    if ( var_0 != level._id_A637 )
        return;

    var_2 = spawnstruct();
    var_2.model = var_0;
    var_2 _id_0321::_id_7642( var_1 );
    level._id_2E0D[level._id_A637] = var_1;
}

_id_1D16( var_0 )
{
    level._id_A3F5[level._id_A639][level._id_A635] = var_0;
}

_id_556D()
{
    return self._id_6297;
}

_id_A36A( var_0, var_1, var_2, var_3 )
{
    _id_0324::_id_5DE1( var_0, undefined, var_2 );

    if ( isdefined( var_3 ) && var_3 )
    {
        self endon( "death" );

        while ( self._id_7FBA.size > 0 )
            waitframe();
    }
}

_id_A36B( var_0, var_1, var_2 )
{
    var_3 = [];
    var_3[0] = var_0;
    _id_0324::_id_5DE1( var_3, var_1, var_2 );
}

_id_1CFB( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    if ( !isdefined( level._id_A2EF ) )
        level._id_A2EF = [];

    var_6 = spawnstruct();
    var_6._id_2CAC = var_0;
    var_6.duration = var_1;
    var_6._id_00BD = var_2;
    var_6.radius = var_3;
    var_6._id_9847 = var_4;
    var_6._id_9848 = var_5;
    level._id_A2EF[level._id_A635] = var_6;
}

_id_6467( var_0, var_1 )
{
    return _id_032A::_id_067F( var_0, var_1 );
}

_id_9019()
{
    var_0 = _id_0321::_id_9016();

    if ( isdefined( self._id_8292 ) )
    {
        if ( !_id_570E() )
            var_0 _meth_822B( self._id_8292 );
    }

    var_0 thread _id_4816( var_0 );
    return var_0;
}

_id_A325( var_0 )
{
    var_1 = [];
    var_2 = self.classname;

    if ( !isdefined( level._id_A3E4[var_2] ) )
        return var_1;

    var_3 = level._id_A3E4[var_2];

    if ( !isdefined( var_0 ) )
        return var_1;

    foreach ( var_5 in self._id_7E77 )
    {
        if ( !isdefined( var_5 ) )
            continue;

        foreach ( var_7 in var_3[var_0] )
        {
            if ( var_5._id_A390 == var_7 )
                var_1[var_1.size] = var_5;
        }
    }

    return var_1;
}

_id_A2C9( var_0 )
{
    return _id_0324::_id_0E98( var_0 );
}

_id_A3E3( var_0, var_1 )
{
    var_2 = _id_032A::_id_076B( var_0 );

    if ( isdefined( var_1 ) && var_1 )
    {
        self endon( "death" );

        while ( self._id_7E77.size > 0 || self._id_A037.size > 0 )
            waitframe();
    }

    return var_2;
}

_id_A3DB()
{
    self endon( "death" );
    self endon( "stop_scanning_turret" );
    var_0 = randomint( 2 );

    while ( isdefined( self ) )
    {
        if ( common_scripts\utility::_id_24A6() )
        {
            _id_032A::_id_A2CE( 0 );
            wait( _func_0A5( 2, 10 ) );
        }

        if ( var_0 == 0 )
        {
            var_1 = _func_0A4( 10, 30 );
            var_0 = 1;
        }
        else
        {
            var_1 = _func_0A4( -30, -10 );
            var_0 = 0;
        }

        _id_032A::_id_A2CE( var_1 );
        wait( _func_0A5( 2, 10 ) );
    }
}

_id_A3DA()
{
    self notify( "stop_scanning_turret" );
}

_id_A322()
{
    self endon( "death" );
    var_0 = [];
    var_1 = self._id_1146;

    if ( !isdefined( self._id_1146 ) )
        return var_0;

    var_2 = var_1;
    var_2._id_268E = 0;

    while ( isdefined( var_2 ) )
    {
        if ( isdefined( var_2._id_268E ) && var_2._id_268E == 1 )
            break;

        var_0 = common_scripts\utility::_id_0F6F( var_0, var_2 );
        var_2._id_268E = 1;

        if ( !isdefined( var_2.target ) )
            break;

        if ( !_id_570E() )
        {
            var_2 = _func_1DB( var_2.target, "targetname" );
            continue;
        }

        var_2 = common_scripts\utility::_id_44BD( var_2.target, "targetname" );
    }

    return var_0;
}

_id_A366( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        var_0 = "all";

    _id_032A::_id_5D77( var_0, var_1 );
}

_id_A365( var_0, var_1 )
{
    _id_032A::_id_5D75( var_0, var_1 );
}

_id_A3B5( var_0 )
{
    if ( !isdefined( self ) || !isdefined( self.classname ) || !isdefined( var_0 ) )
        return;

    if ( !isdefined( level._id_A362[self.classname] ) )
        return;

    var_1 = level._id_A362[self.classname][var_0];

    if ( !isdefined( var_1 ) )
        return;

    if ( isdefined( var_1._id_2CAC ) )
        var_2 = var_1._id_2CAC;
    else
        var_2 = 0;

    self endon( "death" );
    childthread common_scripts\utility::_id_6755( ::_func_147, var_2, var_1._id_359B, self, var_1._id_95A6 );
    self._id_5D72[var_0] = 1;
}

_id_A3B4( var_0 )
{
    if ( !isdefined( self._id_5D72 ) )
        return;

    if ( !isdefined( self._id_5D72[var_0] ) )
        return;

    var_1 = level._id_A362[self.classname][var_0];

    if ( !isdefined( var_1 ) )
        return;

    _func_148( var_1._id_359B, self, var_1._id_95A6 );
    self._id_5D72[var_0] = undefined;
}

_id_A3C7( var_0, var_1 )
{
    self _meth_827D( var_0, var_1 );
    self._id_1146 = var_1;
    thread _id_A381();
}

_id_A3C4( var_0, var_1, var_2 )
{
    return _id_032A::_id_076A( var_0, var_1, var_2 );
}

_id_A399( var_0 )
{
    return _id_032A::_id_0768( var_0 );
}

_id_1D12( var_0 )
{
    if ( !isdefined( level._id_4C99 ) )
        level._id_4C99 = [];

    if ( !isdefined( var_0 ) )
        var_0 = level._id_A639;

    level._id_4C99[var_0] = 1;
}

_id_1D11( var_0 )
{
    if ( !isdefined( level._id_0B91 ) )
        level._id_0B91 = [];

    if ( !isdefined( var_0 ) )
        var_0 = level._id_A639;

    level._id_0B91[var_0] = 1;
}

_id_1D24( var_0 )
{
    if ( !isdefined( level._id_A3B6 ) )
        level._id_A3B6 = [];

    if ( !isdefined( var_0 ) )
        var_0 = level._id_A639;

    level._id_A3B6[var_0] = 1;
}

_id_A3AA( var_0 )
{
    if ( isdefined( self._id_4C17 ) )
        self.health = var_0 + self._id_4C17;
    else
        self.health = var_0;

    self._id_2937 = self.health;
}

_id_A320()
{
    if ( isdefined( self._id_4C17 ) )
        return self.health - self._id_4C17;
    else
        return self.health;
}

_id_A321()
{
    if ( isdefined( self._id_4C17 ) )
        return self.maxhealth - self._id_4C17;
    else
        return self.maxhealth;
}

_id_1D1E( var_0 )
{
    if ( !isdefined( level._id_A39F ) )
        level._id_A39F = [];

    level._id_A39F[level._id_A635] = var_0;
}

_id_570E()
{
    return _id_032A::_id_0666();
}

_id_5669()
{
    return _id_032A::_id_0665();
}

_id_4168()
{
    return _id_032A::_id_0630();
}

#using_animtree("vehicles");

_id_A3CF()
{
    self._id_6296 = spawn( "script_model", self.origin );
    self._id_6296 setmodel( self.model );
    self._id_6296.origin = self.origin;
    self._id_6296.angles = self.angles;
    self._id_6296 _meth_810F( #animtree );
    self _meth_805C();
    thread _id_032A::_id_627F();
    _id_6489( self._id_6296 );
    _id_032A::_id_6495( self._id_6296 );
    _id_6494( self._id_6296 );
    thread _id_032A::_id_647F( self._id_6296 );
    _id_032A::_id_647B( self._id_6296 );
    _id_032A::_id_2663( self._id_6296 );
    self._id_6297 = 1;

    if ( _id_032A::_id_4B6C() )
    {
        self notify( "stop_kicking_up_dust" );
        thread _id_032A::_id_0B7E( self._id_6296 );
    }

    return self._id_6296;
}

_id_1CFC( var_0 )
{
    if ( !isdefined( level._id_A2F3 ) )
        level._id_A2F3 = [];

    var_1 = spawnstruct();
    var_1._id_2CAC = var_0;
    level._id_A2F3[level._id_A635] = var_1;
}

_id_3626()
{
    level._id_A3B9 = 1;
}

_id_A300()
{
    if ( !isdefined( level._id_A37A ) || !isdefined( level._id_A37A[self._id_01C8] ) )
        return;

    if ( !isdefined( self._id_29AC ) )
        self._id_29AC = [];

    foreach ( var_4, var_1 in level._id_A37A[self._id_01C8] )
    {
        if ( !isdefined( self._id_29AC[var_4] ) )
            self._id_29AC[var_4] = [];

        self._id_29AC[var_4] = 0;

        for ( var_2 = 1; var_2 <= var_1; var_2++ )
        {
            var_3 = var_4 + var_2;
            self _meth_8050( var_3 );
        }
    }

    thread _id_A301();
}

_id_A301()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "veh_contact", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 );

        if ( isdefined( var_7 ) && isdefined( self._id_29AC[var_7] ) && isdefined( level._id_A37A[self._id_01C8][var_7] ) )
        {
            var_8 = self._id_29AC[var_7];
            var_9 = level._id_A37A[self._id_01C8][var_7];

            if ( var_8 < var_9 )
            {
                self _meth_8050( var_7 + var_8 );
                var_10 = var_8 + 1;
                self _meth_8053( var_7 + var_10 );
                self._id_29AC[var_7] = var_10;
            }
        }
    }
}

_id_1D2F( var_0, var_1 )
{
    if ( !isdefined( level._id_A37A ) )
        level._id_A37A = [];

    if ( !isdefined( level._id_A37A[level._id_A639] ) )
        level._id_A37A[level._id_A639] = [];

    level._id_A37A[level._id_A639][var_0] = var_1;
}

_id_4CF5()
{
    if ( !isdefined( level.player._id_3401 ) )
        return 1;

    return 0;
}

_id_0B22( var_0 )
{
    var_1 = _id_032F::_id_42C4( var_0._id_6DB3, var_0 );

    if ( !isdefined( var_1 ) )
        return 0;

    var_0._id_6DB3 _id_032F::_id_0BD4();
    thread _id_0321::_id_4923( self, var_0._id_6DB3, 0, undefined, var_1 );
    return 1;
}

_id_628C( var_0 )
{
    return var_0 / 63360.0 * 60.0 * 60.0;
}

_id_6507( var_0 )
{
    return var_0 * 63360.0 / 60.0 / 60.0;
}

_id_20BD( var_0 )
{
    var_1 = undefined;

    if ( isdefined( var_0.team ) )
        var_1 = var_0.team;
    else if ( isdefined( var_0._id_82B2 ) )
        var_1 = var_0._id_82B2;

    if ( isdefined( self._id_82B2 ) && self._id_82B2 != var_1 )
        self._id_82B2 = var_1;

    if ( isdefined( self.team ) && self.team != var_1 )
        self.team = var_1;

    var_2 = self _meth_843A();

    foreach ( var_4 in var_2 )
    {
        if ( isdefined( var_4._id_82B2 ) )
            var_4._id_82B2 = var_1;

        if ( isdefined( var_4.team ) )
            var_4.team = var_1;
    }
}

_id_A3F2()
{
    if ( self.team == "axis" )
    {
        var_0 = self._id_7E7F;

        if ( isdefined( var_0 ) && common_scripts\utility::_id_0F79( var_0._id_7E77, self ) )
        {
            if ( isdefined( var_0 ) && isdefined( var_0._id_7E78 ) )
                return var_0._id_7E78;
        }
    }

    return undefined;
}

_id_4917()
{
    var_0 = self._id_7E7F;

    if ( isdefined( var_0 ) && common_scripts\utility::_id_0F79( var_0._id_7E77, self ) )
        return 1;
    else
        return 0;
}
