// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5285()
{
    setdvarifuninitialized( "weapon_plant_stand_upper_limit", 10.0 );
    setdvarifuninitialized( "weapon_plant_crouch_lower_limit", 30.0 );

    if ( !isdefined( level._id_A9B1 ) )
    {
        level._id_A9B1 = spawnstruct();
        level._id_A9B1._id_4295 = ::_id_4295;
        level._id_A9B1._id_707B = ::_id_707B;
        level._id_A9B1._id_2FEE = ::_id_2FEE;
        level._id_A9B1._id_3A66 = ::_id_3A66;
        level._id_A9B1._id_8B6B = ::_id_8B6B;
        level._id_A9B1._id_43DE = ::_id_43DE;
        level._id_A9B1._id_43DA = ::_id_43DA;
        level._id_A9B1._id_941B = ::_id_941B;
        level._id_A9B1._id_4355 = ::_id_4355;
        level._id_A9B1._id_2373 = ::_id_2373;
        level._id_A9B1._id_4074 = ::_id_4074;
        level._id_A9B1._id_43DC = ::_id_43DC;
        level._id_A9B1._id_8B53 = ::_id_8B53;
        level._id_A9B1._id_439E = ::_id_439E;
        level._id_A9B1._id_41C4 = ::_id_41C4;
        level._id_A9B1._id_41B5 = ::_id_41B5;
        level._id_A9B1._id_43D9 = ::_id_43D9;
        level._id_A9B1._id_8C6C = ::_id_8C6C;
        level._id_A9B1._id_5778 = ::_id_5778;
        level._id_A9B1._id_8BAF = ::_id_8BAF;
    }
}

_id_43DC( var_0 )
{
    if ( var_0 == "none" )
        return "SCRIPTED_SWAP";

    if ( _func_05F( var_0 ) == "mg42_sp" || _func_05F( var_0 ) == "m1919_sp" )
        return "NATIVE_DPAD_LEFT";
    else
        return "SCRIPTED_SWAP";
}

_id_4295( var_0 )
{
    return "alt+" + var_0;
}

_id_40D7( var_0 )
{
    if ( issubstr( var_0, "bipod_sp" ) || issubstr( var_0, "bipod_3" ) )
        return var_0;

    var_1 = _func_061( var_0 );

    if ( _func_05F( var_0 ) == "mg42_sp" || _func_05F( var_0 ) == "m1919_sp" )
        var_1 = common_scripts\utility::_id_0F73( var_1, [ "bipod_sp" ] );
    else
        var_1 = common_scripts\utility::_id_0F73( var_1, [ "bipod_3" ] );

    var_1 = common_scripts\utility::alphabetize( var_1 );
    var_2 = _func_05F( var_0 );

    foreach ( var_4 in var_1 )
        var_2 = var_2 + ( "+" + var_4 );

    return var_2;
}

_id_707B( var_0, var_1, var_2 )
{
    var_3 = bullettrace( var_1 + ( 0, 0, 20 ), var_1 + ( 0, 0, -20 ), 0, self );
    self notify( "movable_turret_audio", "movable_turret_deploy_prone", self, var_3["surfacetype"] );
}

_id_2FEE()
{
    self notify( "movable_turret_audio", "movable_turret_pickup", self );
}

_id_3A66()
{
    _func_18C( &"WEAPON_PLANT_BLOCKED" );
}

_id_8B6B()
{
    return 0;
}

_id_43DE()
{
    return getdvarfloat( "weapon_plant_stand_upper_limit", 10.0 );
}

_id_43DA()
{
    return getdvarfloat( "weapon_plant_crouch_lower_limit", 30.0 );
}

_id_941B( var_0, var_1, var_2, var_3 )
{
    if ( isdefined( var_0 ) )
        self._id_706C = var_0;

    if ( isdefined( var_1 ) )
        self._id_7071 = var_1;

    if ( isdefined( var_2 ) )
        self._id_7079 = var_2;

    if ( isdefined( var_3 ) )
        self._id_7067 = var_3;
}

_id_2373()
{
    self._id_706C = undefined;
    self._id_7071 = undefined;
    self._id_7079 = undefined;
    self._id_7067 = undefined;
}

_id_4355( var_0 )
{
    var_1 = 90;
    var_2 = 90;
    var_3 = 45;
    var_4 = 45;

    if ( isdefined( self._id_706C ) )
        var_1 = self._id_706C;

    if ( isdefined( self._id_7071 ) )
        var_2 = self._id_7071;

    if ( isdefined( self._id_7079 ) )
        var_3 = self._id_7079;

    if ( isdefined( self._id_7067 ) )
        var_4 = self._id_7067;

    return [ var_1, var_2, var_3, var_4 ];
}

_id_8B53()
{
    var_0 = 0;

    if ( _id_02AA::_id_43B2() )
    {
        if ( isdefined( self._id_7072 ) )
            var_0 = self._id_7072;
    }

    return !var_0;
}

_id_4074()
{
    return getdvarfloat( "5099", 0 );
}

_id_A9B2( var_0, var_1 )
{
    if ( _id_43DC( var_0 ) == "SCRIPTED_SWAP" )
        return var_0 == var_1;
    else
        return var_0 == var_1 || var_0 == "alt+" + var_1;
}

_id_439E( var_0 )
{
    if ( !isdefined( var_0 ) || !isdefined( var_0._id_8260 ) || !_func_2C6( var_0._id_8260, "TURRET_PLANTING_PROBE_SPAN_LENGTH" ) )
        return undefined;

    var_1 = strtok( var_0._id_8260, "=" );

    if ( var_1.size != 2 )
        return undefined;

    var_2 = int( var_1[1] );
    return var_2;
}

_id_41C4()
{
    return 2.0;
}

_id_41B5()
{
    return 20.0;
}

_id_43D9()
{
    return getdvarfloat( "4485", 32.98 ) + 15;
}

_id_8C6C()
{
    return self _meth_859F();
}

_id_5778( var_0 )
{
    if ( isdefined( var_0 ) && var_0 _id_0323::_id_5845() )
        return 1;
    else
        return 0;
}

_id_8BAF()
{
    return 1;
}
