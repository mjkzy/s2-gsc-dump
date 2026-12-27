// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

#using_animtree("animated_props");

main()
{
    waittillframeend;
    _id_5287();
    level._id_515F = [];
    level._id_0E30 = #animtree;

    if ( !isdefined( level._id_0E2F ) )
        level._id_0E2F = [];

    if ( !isdefined( level._id_0E2E ) )
        level._id_0E2E = [];

    var_0 = getentarray( "animated_model", "targetname" );
    common_scripts\utility::_id_0FB2( var_0, ::_id_6285 );

    if ( isdefined( level._id_515F ) && level._id_515F.size )
    {
        var_1 = " ";

        foreach ( var_3 in level._id_515F )
            var_1 = var_1 + ( var_3 + " " );
    }

    foreach ( var_6 in var_0 )
    {
        if ( isdefined( level._id_0E2E[var_6.model] ) )
            var_6 thread [[ level._id_0E2E[var_6.model] ]]();
        else
        {
            var_7 = getarraykeys( level._id_0E2F[var_6.model] );
            var_8 = 0;

            foreach ( var_10 in var_7 )
            {
                if ( var_10 == "still" )
                {
                    var_8 = 1;
                    break;
                }
            }

            if ( var_8 )
                var_6 thread _id_0EA2();
            else
                var_6 thread _id_0E9F();
        }
    }
}

_id_5287()
{
    if ( isdefined( level._id_AA25 ) )
        return;

    level._id_AA25 = spawnstruct();
    level._id_AA25.rate = 0.4;
    level._id_AA25._id_A9FE = 1;
    level._id_AA25._id_A2AD = 0.2;
}

_id_6285()
{
    if ( !isdefined( level._id_0E2F[self.model] ) )
    {
        if ( !_id_0C9F( level._id_515F, self.model ) )
            level._id_515F[level._id_515F.size] = self.model;
    }
}

_id_0C9F( var_0, var_1 )
{
    if ( var_0.size <= 0 )
        return 0;

    foreach ( var_3 in var_0 )
    {
        if ( var_3 == var_1 )
            return 1;
    }

    return 0;
}

_id_0E9F()
{
    self _meth_810F( #animtree );
    var_0 = getarraykeys( level._id_0E2F[self.model] );
    var_1 = var_0[randomint( var_0.size )];
    var_2 = level._id_0E2F[self.model][var_1];
    self _meth_8146( var_2, 1, self _meth_814A( var_2 ), 1 );
    self _meth_8111( var_2, _func_0A5( 0, 1 ) );
}

_id_0EA2()
{
    self _meth_810F( #animtree );
    var_0 = "strong";

    for (;;)
    {
        thread _id_1798( var_0 );
        level waittill( "windchange", var_0 );
    }
}

_id_1798( var_0 )
{
    level endon( "windchange" );
    var_1 = level._id_AA25._id_A9FE;
    var_2 = level._id_AA25.rate + _func_0A3( level._id_AA25._id_A2AD );
    self _meth_8146( level._id_0E2F[self.model]["still"], 1, self _meth_814A( level._id_0E2F[self.model]["still"] ), var_2 );
    self _meth_8146( level._id_0E2F[self.model][var_0], var_1, self _meth_814A( level._id_0E2F[self.model][var_0] ), var_2 );
}
