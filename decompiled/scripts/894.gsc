// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8DF5()
{
    _id_8D6E();
    _id_8DD2( "" );
}

_id_8DD2( var_0 )
{
    level._id_071D._id_9A15._id_2911 = var_0;
}

_id_8D41()
{
    return level._id_071D._id_9A15._id_2911;
}

_id_8D6E()
{
    level._id_071D._id_9A15 = spawnstruct();
    var_0 = [];
    var_0[var_0.size] = "soundtables/sp_defaults.csv";
    var_0[var_0.size] = "soundtables/" + level._id_015D + ".csv";
    level._id_071D._id_9A15._id_76AC = _id_0363::_id_8D8C( "Timescale", var_0, 3, "timescale_names", "zone_names;reverb_names;filter_names;occlusion_names;timescale_names;dynamic_ambience_names;components;loop_defs;whizby_preset_names;mix_names;healthfx_params" );
}

_id_8DDF( var_0 )
{
    var_1 = _id_8D4E( var_0 );

    if ( !isdefined( var_1 ) )
        return;

    if ( _id_8D41() != var_0 )
        thread _id_8DE4( var_1 );
}

_id_8D4E( var_0 )
{
    if ( isdefined( level._id_071D._id_9A15._id_76AC ) && isdefined( level._id_071D._id_9A15._id_76AC[var_0] ) )
        return level._id_071D._id_9A15._id_76AC[var_0];

    return undefined;
}

_id_8DE4( var_0 )
{
    var_1 = _id_0363::_id_8D4D();

    foreach ( var_3 in var_0._id_8746 )
    {
        var_4 = var_3["dsp_bus_name"];

        if ( var_4 == "all" )
        {
            var_5 = _id_0375::_id_8D42();

            foreach ( var_7 in var_5 )
            {
                _func_34F( var_7, var_3["scalefactor"] );
                var_1 _id_0363::_id_8DF2();
            }
        }
        else
            _func_34F( var_4, var_3["scalefactor"] );
    }
}

_id_8DE0( var_0 )
{
    thread _id_8DE1( var_0 );
}

_id_8DE1( var_0 )
{
    var_1 = _id_0363::_id_8D4D();
    var_2 = _id_0375::_id_8D42();

    foreach ( var_4 in var_2 )
    {
        _func_34F( var_4, var_0 );
        var_1 _id_0363::_id_8DF2();
    }
}

_id_8DE2( var_0, var_1 )
{
    thread _id_8DE3( var_0, var_1 );
}

_id_8DE3( var_0, var_1 )
{
    var_2 = _id_0363::_id_8D4D();

    foreach ( var_4 in var_0 )
    {
        _func_34F( var_4, var_1 );
        var_2 _id_0363::_id_8DF2();
    }
}
