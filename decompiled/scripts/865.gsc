// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_AA15()
{
    level._id_05A5._id_AA14 = spawnstruct();
    level._id_05A5._id_AA14._id_A1F2 = 0;
}

_id_AA1B()
{
    level._id_05A5._id_AA14._id_A1F2 = 1;
}

_id_AA17( var_0 )
{
    var_1 = [];
    var_1 = _id_AA20( var_0 );
    var_1["name"] = var_0;
    var_2 = var_1["probability"];
    var_3 = var_1["spread"];
    var_4 = var_1["radius"];
    var_5 = var_1["offset"];
    level.player _meth_80B6( 0, var_2[0], var_2[1], var_2[2] );
    level.player _meth_8333( 0, var_3[0], var_3[1], var_3[2] );
    level.player _meth_8334( 0, var_4[0], var_4[1], var_4[2] );
    level.player _meth_80F8( 0, var_5 );
}

_id_AA18( var_0, var_1, var_2 )
{
    level.player _meth_80B6( var_0, var_1, var_2 );
}

_id_AA1A( var_0, var_1, var_2 )
{
    level.player _meth_8333( 0, var_0, var_1, var_2 );
}

_id_AA19( var_0, var_1, var_2 )
{
    level.player _meth_8334( 0, var_0, var_1, var_2 );
}

_id_AA16( var_0 )
{
    level.player _meth_80F8( 0, var_0 );
}

_id_AA20( var_0 )
{
    var_1 = "soundtables/sp_defaults.csv";
    var_2 = [];
    var_2 = _id_AA1F( var_1, var_0 );
    return var_2;
}

_id_AA1F( var_0, var_1 )
{
    var_2 = [];
    var_3 = "";
    var_4 = "";
    var_5 = 12;
    var_6 = [];
    var_7 = [];
    var_8 = [];
    var_9 = 0;
    var_10 = 0;
    var_11 = _func_274( var_0, "whizby_preset_names", "zone_names;reverb_names;filter_names;occlusion_names;timescale_names;dynamic_ambience_names;components;loop_defs;whizby_preset_names;mix_names;healthfx_params" );

    if ( isdefined( var_11 ) )
    {
        for ( var_12 = 1; var_12 < var_5; var_12++ )
        {
            var_3 = _func_275( var_0, 0, "whizby_preset_names", var_12, var_11[0], var_11[1] );
            var_4 = _func_275( var_0, 0, var_1, var_12, var_11[0], var_11[1] );

            if ( !isdefined( var_4 ) )
                break;

            if ( var_4 != "" && var_4 != "comments" )
            {
                var_10++;

                switch ( var_3 )
                {
                    case "radius_offset":
                        var_9 = _func_0AD( var_4 );
                        break;
                    case "near_radius":
                        var_6[0] = _func_0AD( var_4 );
                        break;
                    case "medium_radius":
                        var_6[1] = _func_0AD( var_4 );
                        break;
                    case "far_radius":
                        var_6[2] = _func_0AD( var_4 );
                        break;
                    case "near_spread":
                        var_7[0] = _func_0AD( var_4 );
                        break;
                    case "medium_spread":
                        var_7[1] = _func_0AD( var_4 );
                        break;
                    case "far_spread":
                        var_7[2] = _func_0AD( var_4 );
                        break;
                    case "near_prob":
                        var_8[0] = _func_0AD( var_4 );
                        break;
                    case "medium_prob":
                        var_8[1] = _func_0AD( var_4 );
                        break;
                    case "far_prob":
                        var_8[2] = _func_0AD( var_4 );
                        break;
                }
            }
        }

        if ( var_10 > 0 )
        {
            var_2["radius"] = var_6;
            var_2["spread"] = var_7;
            var_2["probability"] = var_8;

            if ( isdefined( var_9 ) )
                var_2["offset"] = var_9;
        }

        return var_2;
    }
}
