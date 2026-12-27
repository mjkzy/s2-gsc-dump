// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_0321::_id_843E();
    level._id_2918 = "default";
    level._id_05E3 = 0;
    _id_3171();
    _id_9905();
    precachemenu( "dev_vision_noloc" );
    precachemenu( "dev_vision_exec" );
    level._id_90CB = [];
    level._id_1DDF = [];

    if ( !isdefined( level._id_A569 ) )
    {
        level._id_A569 = spawnstruct();
        level._id_A569._id_A563 = "";
        level._id_A569.time = 0;
    }

    if ( !isdefined( level._id_94E8 ) )
        level._id_94E8 = [];

    if ( !isdefined( level._id_A565 ) )
    {
        level._id_A565 = [];
        _id_278D( level._id_015D );
        _id_0282::_id_8686();
    }

    if ( !isdefined( level._id_015D ) )
        level._id_015D = _func_117( getdvar( "1673" ) );
}

_id_278D( var_0 )
{
    var_1 = _id_0321::create_vision_set_fog( var_0 );
    var_1._id_92C6 = 3764.17;
    var_1._id_497B = 19391;
    var_1._id_7B4C = 0.661137;
    var_1._id_4848 = 0.554261;
    var_1._id_180C = 0.454014;
    var_1._id_608F = 0.7;
    var_1._id_9C83 = 0;
    var_1._id_8C98 = 0;
    var_1._id_8C9A = 0;
    var_1._id_8C99 = 0;
    var_1._id_4C37 = 0;
    var_1._id_4C36 = 0;
    var_1._id_4C38 = 1000;
}

_id_419C()
{
    return "\\share\\raw\\maps\\createart\\" + common_scripts\utility::get_template_level() + "_fog_hdr.gsc";
}

_id_3182( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    level._id_3157[var_0][var_1]["nearStart"] = var_2;
    level._id_3157[var_0][var_1]["nearEnd"] = var_3;
    level._id_3157[var_0][var_1]["nearBlur"] = var_4;
    level._id_3157[var_0][var_1]["farStart"] = var_5;
    level._id_3157[var_0][var_1]["farEnd"] = var_6;
    level._id_3157[var_0][var_1]["farBlur"] = var_7;
    level._id_3157[var_0][var_1]["weight"] = var_8;

    if ( isdefined( var_9 ) )
        level._id_3157[var_0][var_1]["bias"] = var_9;
}

_id_315E( var_0 )
{
    if ( level._id_3157[var_0]["timeRemaining"] <= 0.0 )
        return;

    var_1 = _func_0AF( 1.0, 0.05 / level._id_3157[var_0]["timeRemaining"] );
    level._id_3157[var_0]["timeRemaining"] = level._id_3157[var_0]["timeRemaining"] - 0.05;

    if ( level._id_3157[var_0]["timeRemaining"] <= 0.0 )
    {
        level._id_3157[var_0]["timeRemaining"] = 0.0;
        level._id_3157[var_0]["current"]["nearStart"] = level._id_3157[var_0]["goal"]["nearStart"];
        level._id_3157[var_0]["current"]["nearEnd"] = level._id_3157[var_0]["goal"]["nearEnd"];
        level._id_3157[var_0]["current"]["nearBlur"] = level._id_3157[var_0]["goal"]["nearBlur"];
        level._id_3157[var_0]["current"]["farStart"] = level._id_3157[var_0]["goal"]["farStart"];
        level._id_3157[var_0]["current"]["farEnd"] = level._id_3157[var_0]["goal"]["farEnd"];
        level._id_3157[var_0]["current"]["farBlur"] = level._id_3157[var_0]["goal"]["farBlur"];
        level._id_3157[var_0]["current"]["weight"] = level._id_3157[var_0]["goal"]["weight"];
        return;
    }

    level._id_3157[var_0]["current"]["nearStart"] = level._id_3157[var_0]["current"]["nearStart"] + var_1 * ( level._id_3157[var_0]["goal"]["nearStart"] - level._id_3157[var_0]["current"]["nearStart"] );
    level._id_3157[var_0]["current"]["nearEnd"] = level._id_3157[var_0]["current"]["nearEnd"] + var_1 * ( level._id_3157[var_0]["goal"]["nearEnd"] - level._id_3157[var_0]["current"]["nearEnd"] );
    level._id_3157[var_0]["current"]["nearBlur"] = level._id_3157[var_0]["current"]["nearBlur"] + var_1 * ( level._id_3157[var_0]["goal"]["nearBlur"] - level._id_3157[var_0]["current"]["nearBlur"] );
    level._id_3157[var_0]["current"]["farStart"] = level._id_3157[var_0]["current"]["farStart"] + var_1 * ( level._id_3157[var_0]["goal"]["farStart"] - level._id_3157[var_0]["current"]["farStart"] );
    level._id_3157[var_0]["current"]["farEnd"] = level._id_3157[var_0]["current"]["farEnd"] + var_1 * ( level._id_3157[var_0]["goal"]["farEnd"] - level._id_3157[var_0]["current"]["farEnd"] );
    level._id_3157[var_0]["current"]["farBlur"] = level._id_3157[var_0]["current"]["farBlur"] + var_1 * ( level._id_3157[var_0]["goal"]["farBlur"] - level._id_3157[var_0]["current"]["farBlur"] );
    level._id_3157[var_0]["current"]["weight"] = level._id_3157[var_0]["current"]["weight"] + var_1 * ( level._id_3157[var_0]["goal"]["weight"] - level._id_3157[var_0]["current"]["weight"] );
}

_id_3171()
{
    if ( getdvar( "scr_dof_enable" ) == "" )
        _func_0C8( "scr_dof_enable", "1" );

    setdvar( "ads_dof_tracedist", 8192 );
    setdvar( "ads_dof_maxEnemyDist", 10000 );
    setdvar( "ads_dof_playerForgetEnemyTime", 5000 );
    setdvar( "ads_dof_nearStartScale", 0.25 );
    setdvar( "ads_dof_nearEndScale", 0.85 );
    setdvar( "ads_dof_farStartScale", 1.15 );
    setdvar( "ads_dof_farEndScale", 3 );
    setdvar( "ads_dof_nearBlur", 4 );
    setdvar( "ads_dof_farBlur", 1.5 );
    setdvar( "ads_dof_debug", 0 );
    var_0 = 1;
    var_1 = 1;
    var_2 = 4.5;
    var_3 = 500;
    var_4 = 500;
    var_5 = 0.05;
    level._id_3157 = [];
    level._id_3157["base"] = [];
    level._id_3157["base"]["current"] = [];
    level._id_3157["base"]["goal"] = [];
    level._id_3157["base"]["timeRemaining"] = 0.0;
    _id_3182( "base", "current", var_0, var_1, var_2, var_3, var_4, var_5, 1.0, 0.5 );
    _id_3182( "base", "goal", 0, 0, 0, 0, 0, 0, 0.0, 0.5 );
    level._id_3157["script"] = [];
    level._id_3157["script"]["current"] = [];
    level._id_3157["script"]["goal"] = [];
    level._id_3157["script"]["timeRemaining"] = 0.0;
    _id_3182( "script", "current", 0, 0, 0, 0, 0, 0, 0.0, 0.5 );
    _id_3182( "script", "goal", 0, 0, 0, 0, 0, 0, 0.0, 0.5 );
    level._id_3157["ads"] = [];
    level._id_3157["ads"]["current"] = [];
    level._id_3157["ads"]["goal"] = [];
    _id_3182( "ads", "current", 0, 0, 0, 0, 0, 0, 0.0, 0.5 );
    _id_3182( "ads", "goal", 0, 0, 0, 0, 0, 0, 0.0, 0.5 );
    level._id_3157["results"] = [];
    level._id_3157["results"]["current"] = [];
    _id_3182( "results", "current", var_0, var_1, var_2, var_3, var_4, var_5, 1.0, 0.5 );

    foreach ( var_7 in level.players )
        var_7 thread _id_3185();
}

_id_3180( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    _id_3182( "base", "goal", var_0, var_1, var_2, var_3, var_4, var_5, 1.0, var_7 );
    level._id_3157["base"]["timeRemaining"] = var_6;

    if ( var_6 <= 0.0 )
        _id_3182( "base", "current", var_0, var_1, var_2, var_3, var_4, var_5, 1.0, var_7 );
}

_id_3169( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    _id_3182( "script", "goal", var_0, var_1, var_2, var_3, var_4, var_5, 1.0, var_7 );
    level._id_3157["script"]["timeRemaining"] = var_6;

    if ( var_6 <= 0.0 )
        _id_3182( "script", "current", var_0, var_1, var_2, var_3, var_4, var_5, 1.0, var_7 );
    else if ( level._id_3157["script"]["current"]["weight"] <= 0.0 )
        _id_3182( "script", "current", var_0, var_1, var_2, var_3, var_4, var_5, 0.0, var_7 );
}

_id_3166( var_0 )
{
    level._id_3157["script"]["goal"]["weight"] = 0.0;
    level._id_3157["script"]["timeRemaining"] = var_0;

    if ( var_0 <= 0.0 )
        level._id_3157["script"]["current"]["weight"] = 0.0;
}

_id_3168( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    _id_3182( "ads", "goal", var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 );

    if ( level._id_3157["ads"]["current"]["weight"] <= 0.0 )
        _id_3182( "ads", "current", var_0, var_1, var_2, var_3, var_4, var_5, 0.0, var_7 );
}

_id_315C( var_0, var_1, var_2, var_3 )
{
    if ( var_0 > var_1 )
    {
        var_4 = ( var_0 - var_1 ) * var_3;

        if ( var_4 > var_2 )
            var_4 = var_2;
        else if ( var_4 < 1 )
            var_4 = 1;

        if ( var_0 - var_4 <= var_1 )
            return var_1;
        else
            return var_0 - var_4;
    }
    else if ( var_0 < var_1 )
    {
        var_4 = ( var_1 - var_0 ) * var_3;

        if ( var_4 > var_2 )
            var_4 = var_2;
        else if ( var_4 < 1 )
            var_4 = 1;

        if ( var_0 + var_4 >= var_1 )
            return var_1;
        else
            return var_0 + var_4;
    }

    return var_0;
}

_id_315B()
{
    var_0 = level._id_3157["ads"]["goal"]["weight"];

    if ( var_0 < 1.0 )
    {
        if ( self _meth_8343() && self _meth_8345() > 0.0 )
            var_0 = _func_0AF( 1, var_0 + 0.7 );
        else
            var_0 = 0;

        level._id_3157["ads"]["current"]["nearStart"] = level._id_3157["ads"]["goal"]["nearStart"];
        level._id_3157["ads"]["current"]["nearEnd"] = level._id_3157["ads"]["goal"]["nearEnd"];
        level._id_3157["ads"]["current"]["nearBlur"] = level._id_3157["ads"]["goal"]["nearBlur"];
        level._id_3157["ads"]["current"]["farStart"] = level._id_3157["ads"]["goal"]["farStart"];
        level._id_3157["ads"]["current"]["farEnd"] = level._id_3157["ads"]["goal"]["farEnd"];
        level._id_3157["ads"]["current"]["farBlur"] = level._id_3157["ads"]["goal"]["farBlur"];
        level._id_3157["ads"]["current"]["weight"] = var_0;
        level._id_3157["ads"]["current"]["bias"] = level._id_3157["ads"]["goal"]["bias"];
        return;
    }

    if ( isdefined( level._id_315D ) )
        var_1 = level._id_315D;
    else
        var_1 = 0.1;

    var_2 = 10;
    var_3 = max( var_2, _func_0AE( level._id_3157["ads"]["current"]["nearStart"] - level._id_3157["ads"]["goal"]["nearStart"] ) * var_1 );
    var_4 = max( var_2, _func_0AE( level._id_3157["ads"]["current"]["nearEnd"] - level._id_3157["ads"]["goal"]["nearEnd"] ) * var_1 );
    var_5 = max( var_2, _func_0AE( level._id_3157["ads"]["current"]["farStart"] - level._id_3157["ads"]["goal"]["farStart"] ) * var_1 );
    var_6 = max( var_2, _func_0AE( level._id_3157["ads"]["current"]["farEnd"] - level._id_3157["ads"]["goal"]["farEnd"] ) * var_1 );
    var_7 = 0.1;
    var_8 = 0.1;
    level._id_3157["ads"]["current"]["nearStart"] = _id_315C( level._id_3157["ads"]["current"]["nearStart"], level._id_3157["ads"]["goal"]["nearStart"], var_3, 0.33 );
    level._id_3157["ads"]["current"]["nearEnd"] = _id_315C( level._id_3157["ads"]["current"]["nearEnd"], level._id_3157["ads"]["goal"]["nearEnd"], var_4, 0.33 );
    level._id_3157["ads"]["current"]["nearBlur"] = _id_315C( level._id_3157["ads"]["current"]["nearBlur"], level._id_3157["ads"]["goal"]["nearBlur"], var_7, 0.33 );
    level._id_3157["ads"]["current"]["farStart"] = _id_315C( level._id_3157["ads"]["current"]["farStart"], level._id_3157["ads"]["goal"]["farStart"], var_5, 0.33 );
    level._id_3157["ads"]["current"]["farEnd"] = _id_315C( level._id_3157["ads"]["current"]["farEnd"], level._id_3157["ads"]["goal"]["farEnd"], var_6, 0.33 );
    level._id_3157["ads"]["current"]["farBlur"] = _id_315C( level._id_3157["ads"]["current"]["farBlur"], level._id_3157["ads"]["goal"]["farBlur"], var_7, 0.33 );
    level._id_3157["ads"]["current"]["weight"] = 1.0;
    level._id_3157["ads"]["current"]["bias"] = _id_315C( level._id_3157["ads"]["current"]["bias"], level._id_3157["ads"]["goal"]["bias"], var_8, 0.33 );
}

_id_3164()
{
    level._id_3157["ads"]["goal"]["weight"] = 0.0;
    level._id_3157["ads"]["current"]["weight"] = 0.0;
}

_id_315A( var_0 )
{
    var_1 = level._id_3157[var_0]["current"]["weight"];
    var_2 = 1.0 - var_1;
    level._id_3157["results"]["current"]["nearStart"] = level._id_3157["results"]["current"]["nearStart"] * var_2 + level._id_3157[var_0]["current"]["nearStart"] * var_1;
    level._id_3157["results"]["current"]["nearEnd"] = level._id_3157["results"]["current"]["nearEnd"] * var_2 + level._id_3157[var_0]["current"]["nearEnd"] * var_1;
    level._id_3157["results"]["current"]["nearBlur"] = level._id_3157["results"]["current"]["nearBlur"] * var_2 + level._id_3157[var_0]["current"]["nearBlur"] * var_1;
    level._id_3157["results"]["current"]["farStart"] = level._id_3157["results"]["current"]["farStart"] * var_2 + level._id_3157[var_0]["current"]["farStart"] * var_1;
    level._id_3157["results"]["current"]["farEnd"] = level._id_3157["results"]["current"]["farEnd"] * var_2 + level._id_3157[var_0]["current"]["farEnd"] * var_1;
    level._id_3157["results"]["current"]["farBlur"] = level._id_3157["results"]["current"]["farBlur"] * var_2 + level._id_3157[var_0]["current"]["farBlur"] * var_1;
    level._id_3157["results"]["current"]["bias"] = level._id_3157["results"]["current"]["bias"] * var_2 + level._id_3157[var_0]["current"]["bias"] * var_1;
}

_id_315F()
{
    _id_315E( "base" );
    _id_315E( "script" );
    _id_315B();
    _id_315A( "base" );
    _id_315A( "script" );
    _id_315A( "ads" );
    var_0 = level._id_3157["results"]["current"]["nearStart"];
    var_1 = level._id_3157["results"]["current"]["nearEnd"];
    var_2 = level._id_3157["results"]["current"]["nearBlur"];
    var_3 = level._id_3157["results"]["current"]["farStart"];
    var_4 = level._id_3157["results"]["current"]["farEnd"];
    var_5 = level._id_3157["results"]["current"]["farBlur"];
    var_6 = level._id_3157["results"]["current"]["bias"];
    var_0 = max( 0, var_0 );
    var_1 = max( 0, var_1 );
    var_3 = max( 0, var_3 );
    var_4 = max( 0, var_4 );
    var_2 = max( 4, var_2 );
    var_2 = _func_0AF( 10, var_2 );
    var_5 = max( 0, var_5 );
    var_5 = _func_0AF( var_2, var_5 );

    if ( var_5 > 0.0 )
        var_3 = max( var_1, var_3 );

    var_6 = max( 0, var_6 );
    level._id_3157["results"]["current"]["nearStart"] = var_0;
    level._id_3157["results"]["current"]["nearEnd"] = var_1;
    level._id_3157["results"]["current"]["nearBlur"] = var_2;
    level._id_3157["results"]["current"]["farStart"] = var_3;
    level._id_3157["results"]["current"]["farEnd"] = var_4;
    level._id_3157["results"]["current"]["farBlur"] = var_5;
    level._id_3157["results"]["current"]["bias"] = var_6;
}

_id_317D()
{
    var_0 = self _meth_8345();

    if ( var_0 <= 0.0 )
    {
        _id_3164();
        return;
    }

    if ( isdefined( level._id_2965 ) )
    {
        [[ level._id_2965 ]]();
        return;
    }

    var_1 = getdvarfloat( "ads_dof_tracedist", 4096 );
    var_2 = getdvarfloat( "ads_dof_maxEnemyDist", 0 );
    var_3 = getdvarint( "ads_dof_playerForgetEnemyTime", 5000 );
    var_4 = getdvarfloat( "ads_dof_nearStartScale", 0.25 );
    var_5 = getdvarfloat( "ads_dof_nearEndScale", 0.85 );
    var_6 = getdvarfloat( "ads_dof_farStartScale", 1.15 );
    var_7 = getdvarfloat( "ads_dof_farEndScale", 3 );
    var_8 = getdvarfloat( "ads_dof_nearBlur", 4 );
    var_9 = getdvarfloat( "ads_dof_farBlur", 2.5 );
    var_10 = self geteye();
    var_11 = self getplayerangles();

    if ( isdefined( self._id_317F ) )
        var_12 = _func_110( self._id_317F.angles, var_11 );
    else
        var_12 = var_11;

    var_13 = vectornormalize( anglestoforward( var_12 ) );
    var_14 = bullettrace( var_10, var_10 + var_13 * var_1, 1, self, 0, 0, 0, 0, 0 );
    var_15 = _func_0CB( "axis" );
    var_16 = self getcurrentweapon();

    if ( isdefined( level._id_90CB[var_16] ) )
    {
        [[ level._id_90CB[var_16] ]]( var_14, var_15, var_10, var_13, var_0 );
        return;
    }

    if ( var_14["fraction"] == 1 )
    {
        var_1 = 2048;
        var_17 = 256;
        var_18 = var_1 * var_6 * 2;
    }
    else
    {
        var_1 = distance( var_10, var_14["position"] );
        var_17 = var_1 * var_4;
        var_18 = var_1 * var_6;
    }

    foreach ( var_20 in var_15 )
    {
        var_21 = var_20 _meth_8415();
        var_22 = var_20 _meth_8416( var_3 );

        if ( !var_21 && !var_22 )
            continue;

        var_23 = vectornormalize( var_20.origin - var_10 );
        var_24 = vectordot( var_13, var_23 );

        if ( var_24 < 0.923 )
            continue;

        var_25 = distance( var_10, var_20.origin );

        if ( var_25 - 30 < var_17 )
            var_17 = var_25 - 30;

        var_26 = _func_0AF( var_25, var_2 );

        if ( var_26 + 30 > var_18 )
            var_18 = var_26 + 30;
    }

    if ( var_17 > var_18 )
        var_17 = var_18 - 256;

    if ( var_17 > var_1 )
        var_17 = var_1 - 30;

    if ( var_17 < 1 )
        var_17 = 1;

    if ( var_18 < var_1 )
        var_18 = var_1;

    var_28 = var_17 * var_4;
    var_29 = var_18 * var_7;
    _id_3168( var_28, var_17, var_8, var_18, var_29, var_9, var_0 );
}

_id_317E( var_0 )
{
    if ( isdefined( level._id_2965 ) )
        return [[ level._id_2965 ]]();

    var_1 = getdvarfloat( "ads_dof_tracedist", 4096 );
    var_2 = getdvarfloat( "ads_dof_maxEnemyDist", 0 );
    var_3 = getdvarint( "ads_dof_playerForgetEnemyTime", 5000 );
    var_4 = self geteye();
    var_5 = self getplayerangles();

    if ( isdefined( self._id_317F ) )
        var_6 = _func_110( self._id_317F.angles, var_5 );
    else
        var_6 = var_5;

    var_7 = vectornormalize( anglestoforward( var_6 ) );
    var_8 = bullettrace( var_4, var_4 + var_7 * var_1, 1, self, 0, 1, 0, 0, 0 );
    var_9 = _func_0CB( "axis" );
    var_10 = self getcurrentweapon();

    if ( isdefined( level._id_90CB[var_10] ) )
        return [[ level._id_90CB[var_10] ]]( var_8, var_9, var_4, var_7, var_0 );

    var_11["start"] = distance( var_4, var_8["position"] );
    var_11["end"] = var_11["start"];

    foreach ( var_13 in var_9 )
    {
        var_14 = var_13 _meth_8415();
        var_15 = var_13 _meth_8416( var_3 );

        if ( !var_14 && !var_15 )
            continue;

        var_16 = vectornormalize( var_13.origin - var_4 );
        var_17 = vectordot( var_7, var_16 );

        if ( var_17 < 0.923 )
            continue;

        var_18 = distance( var_4, var_13.origin );

        if ( var_18 < var_11["start"] )
            var_11["start"] = var_18;

        var_19 = _func_0AF( var_18, var_2 );

        if ( var_19 > var_11["end"] )
            var_11["end"] = var_19;
    }

    return var_11;
}

_id_5878( var_0, var_1, var_2, var_3, var_4 )
{
    if ( var_4 < 0.88 )
    {
        _id_3164();
        return;
    }

    var_5 = 10000;
    var_6 = -1;
    var_5 = 2400;
    var_7 = 2400;

    for ( var_8 = 0; var_8 < var_1.size; var_8++ )
    {
        var_9 = vectornormalize( var_1[var_8].origin - var_2 );
        var_10 = vectordot( var_3, var_9 );

        if ( var_10 < 0.923 )
            continue;

        var_11 = distance( var_2, var_1[var_8].origin );

        if ( var_11 < 2500 )
            var_11 = 2500;

        if ( var_11 - 30 < var_5 )
            var_5 = var_11 - 30;

        if ( var_11 + 30 > var_6 )
            var_6 = var_11 + 30;
    }

    if ( var_5 > var_6 )
    {
        var_5 = 2400;
        var_6 = 3000;
    }
    else
    {
        if ( var_5 < 50 )
            var_5 = 50;

        if ( var_6 > 2500 )
            var_6 = 2500;
        else if ( var_6 < 1000 )
            var_6 = 1000;
    }

    var_12 = distance( var_2, var_0["position"] );

    if ( var_12 < 2500 )
        var_12 = 2500;

    if ( var_5 > var_12 )
        var_5 = var_12 - 30;

    if ( var_5 < 1 )
        var_5 = 1;

    if ( var_6 < var_12 )
        var_6 = var_12;

    if ( var_7 >= var_5 )
        var_7 = var_5 - 1;

    var_13 = var_6 * 4;
    var_14 = 4;
    var_15 = 1.8;
    _id_3168( var_7, var_5, var_14, var_6, var_13, var_15, var_4 );
}

_id_3185()
{
    for (;;)
    {
        waitframe();

        if ( level._id_5CB8 )
            continue;

        if ( !getdvarint( "scr_dof_enable" ) )
            continue;

        if ( getdvarint( "5575" ) )
        {
            var_0 = self _meth_8345();

            if ( var_0 > 0.0 )
            {
                var_1 = _id_317E( var_0 );
                self _meth_84B8( var_1["start"], var_1["end"] );
            }
        }
        else
        {
            _id_317D();
            _id_315F();
            var_2 = level._id_3157["results"]["current"]["nearStart"];
            var_3 = level._id_3157["results"]["current"]["nearEnd"];
            var_4 = level._id_3157["results"]["current"]["farStart"];
            var_5 = level._id_3157["results"]["current"]["farEnd"];
            var_6 = level._id_3157["results"]["current"]["nearBlur"];
            var_7 = level._id_3157["results"]["current"]["farBlur"];
            self setdepthoffield( var_2, var_3, var_4, var_5, var_6, var_7 );
        }
    }
}

_id_9905()
{
    var_0 = getdvar( "1390" );

    if ( var_0 == "" )
        return;

    level._id_9904 = spawnstruct();
    level._id_9904._id_2989 = getdvarfloat( "2827", 960.0 );
    level._id_9904._id_298A = level._id_9904._id_2989;
    level._id_9904._id_298B = getdvarfloat( "4728", 320.0 );
    level._id_9904._id_298C = level._id_9904._id_298B;
    level._id_9904._id_99E3 = 0.0;

    foreach ( var_2 in level.players )
        var_2 thread _id_9907();
}

_id_9906( var_0, var_1, var_2 )
{
    level._id_9904._id_298A = var_0;
    level._id_9904._id_298C = var_1;
    level._id_9904._id_99E3 = var_2;
}

_id_9907()
{
    for (;;)
    {
        var_0 = level._id_9904._id_2989;
        var_1 = level._id_9904._id_298B;
        waitframe();

        if ( level._id_9904._id_99E3 > 0.0 )
        {
            var_2 = level._id_9904._id_99E3 * 20;
            var_3 = ( level._id_9904._id_298A - level._id_9904._id_2989 ) / var_2;
            var_4 = ( level._id_9904._id_298C - level._id_9904._id_298B ) / var_2;
            level._id_9904._id_2989 = level._id_9904._id_2989 + var_3;
            level._id_9904._id_298B = level._id_9904._id_298B + var_4;
            level._id_9904._id_99E3 = level._id_9904._id_99E3 - 0.05;
        }
        else
        {
            level._id_9904._id_2989 = level._id_9904._id_298A;
            level._id_9904._id_298B = level._id_9904._id_298C;
        }

        if ( var_0 != level._id_9904._id_2989 )
            _func_0C8( "2827", level._id_9904._id_2989 );

        if ( var_1 != level._id_9904._id_298B )
            _func_0C8( "4728", level._id_9904._id_298B );
    }
}

_id_94E7( var_0, var_1 )
{
    if ( !isdefined( level._id_94E8[var_0] ) )
        return;

    self notify( "sunflare_start_adjust" );
    self endon( "sunflare_start_adjust" );
    var_2 = gettime();
    var_3 = var_1 * 1000;
    var_4 = _func_03C( "r_sunflare_position", ( 0, 0, 0 ) );
    var_5 = gettime() - var_2;
    var_6 = level._id_94E8[var_0]._id_7588;

    for ( level._id_2918 = var_0; var_5 < var_3; var_5 = gettime() - var_2 )
    {
        var_6 = level._id_94E8[var_0]._id_7588;
        var_7 = _func_0AF( _func_0AD( var_5 / var_3 ), 1 );
        var_8 = var_4 + ( var_6 - var_4 ) * var_7;
        setdvar( "r_sunflare_position", var_8 );
        _func_0F7( var_8 );
        waitframe();
    }

    setdvar( "r_sunflare_position", level._id_94E8[var_0]._id_7588 );
    _func_0F7( var_6 );
}

_id_51D3()
{
    if ( !isdefined( level._id_3DA9 ) )
    {
        level._id_3DA9 = spawnstruct();
        level._id_3DA9._id_3DAC = "";
        level._id_3DA9.time = 0;
    }
}

_id_849F( var_0 )
{

}

_id_9141( var_0, var_1 )
{
    level notify( "ssao_set_target_over_time_internal" );
    level endon( "ssao_set_target_over_time_internal" );
    _id_0321::_id_843E();

    if ( !_id_0321::_id_5583() )
        return;

    var_2 = getdvarfloat( "212", 1.0 );

    for ( var_3 = var_1; var_3 > 0.0; var_3 = var_3 - 0.05 )
    {
        var_4 = _func_0AF( 1.0, 0.05 / var_3 );
        var_5 = var_2;
        var_2 = var_2 + var_4 * ( var_0 - var_2 );

        if ( var_5 != var_2 )
            _func_0C8( "212", var_2 );

        waitframe();
    }

    _func_0C8( "212", var_0 );
}

_id_2F5C( var_0 )
{
    level thread _id_9141( 0.0, var_0 );
}

_id_3644( var_0 )
{
    level thread _id_9141( 1.0, var_0 );
}
