// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_149B()
{
    if ( !isdefined( level._id_05A5._id_AC89 ) )
    {
        level._id_05A5._id_AC89 = spawnstruct();
        level._id_05A5._id_AC89._id_291F = "";
        level._id_05A5._id_AC89._id_ACB3 = [];
        level._id_05A5._id_AC89._id_6CC7 = spawnstruct();
        level._id_05A5._id_AC89._id_6CC7._id_803A = [];
        level._id_05A5._id_AC89._id_6CC7._id_29E3 = [];
        level._id_05A5._id_AC89._id_6CC7._id_625D = [];
        level._id_05A5._id_AC89._id_6CC7._id_7E38 = [];
        level._id_05A5._id_AC89._id_6CC7._id_699E = [];
        _id_14A7( 1 );
        _id_14A0( 1 );
        _id_14A4( 1 );
        _id_14A9( 1 );
        _id_14A2( 1 );
        _id_14A6( 1 );
        _id_14A3( 0 );
        _id_14A8( 0 );
        _id_14A1( 0 );
        _id_14A5( 0 );
        level._id_05A5._id_AC89._id_A1F2 = 0;
    }

    if ( !isdefined( level._id_05A5._id_A1E8 ) )
        level._id_05A5._id_5CAD = undefined;
}

_id_14B2()
{
    level._id_05A5._id_AC89._id_A1F2 = 1;
}

_id_14AF( var_0, var_1, var_2 )
{
    if ( level._id_05A5._id_AC89._id_291F == var_0 )
        return;
    else if ( level._id_05A5._id_AC89._id_291F != "" )
        _id_14B0( level._id_05A5._id_AC89._id_291F, var_1 );

    level._id_05A5._id_AC89._id_291F = var_0;

    if ( isdefined( level._id_05A5._id_AC89._id_ACB3[var_0] ) && isdefined( level._id_05A5._id_AC89._id_ACB3[var_0]["state"] ) && level._id_05A5._id_AC89._id_ACB3[var_0]["state"] != "stopping" )
    {
        _id_0359::_id_12A8( "ZONEM_start_zone(\"" + var_0 + "\") being called even though audio zone, \"" + var_0 + "\", is already started." );
        return;
    }

    var_3 = 2.0;

    if ( isdefined( var_1 ) )
        var_3 = var_1;

    if ( !isdefined( level._id_05A5._id_AC89._id_ACB3[var_0] ) )
    {
        var_4 = _id_14BA( var_0 );

        if ( !isdefined( var_4 ) )
            return;

        level._id_05A5._id_AC89._id_ACB3[var_0] = var_4;
    }

    var_4 = level._id_05A5._id_AC89._id_ACB3[var_0];
    _id_0359::_id_12A9( "ZONE START: " + var_0 );
    level._id_05A5._id_AC89._id_ACB3[var_0]["state"] = "playing";
    var_5 = var_4["priority"];
    var_6 = var_4["interrupt_fade"];

    if ( isdefined( var_4["streamed_ambience"] ) )
    {
        if ( var_4["streamed_ambience"] != "none" )
            _id_035F::_id_8CC6( var_4["streamed_ambience"], var_3, var_5, var_6 );
        else
            _id_035F::_id_8CC7( var_3 );
    }

    if ( isdefined( var_4["dynamic_ambience"] ) )
    {
        if ( var_4["dynamic_ambience"] != "none" )
            _id_035A::_id_29F7( var_4["dynamic_ambience"], 1.0 );
        else
            _id_035A::_id_29F4( 1.0 );
    }

    if ( isdefined( var_4["occlusion"] ) && !_id_1496() )
    {
        if ( var_4["occlusion"] != "none" )
            _id_0375::_id_8DD8( var_4["occlusion"] );
        else
            _id_0375::_id_8DD8( undefined );
    }

    if ( isdefined( var_4["filter"] ) && !_id_1492() )
    {
        if ( var_4["filter"] != "none" )
        {
            _id_0375::_id_8DD4( var_4["filter"], 0 );
            _id_0375::_id_8DD5( 1 );
        }
    }

    if ( isdefined( var_4["reverb"] ) && !_id_1499() )
    {
        if ( var_4["reverb"] != "none" )
            _id_035E::_id_7FEE( var_4["reverb"] );
        else
            _id_035E::_id_7FE9();
    }

    if ( isdefined( var_4["mix"] ) && !_id_1494() )
    {
        if ( var_4["mix"] != "none" )
            _id_035B::_id_627B( var_4["mix"] );
        else
            _id_035B::_id_6273( undefined, 1.0 );
    }
}

_id_14AE( var_0, var_1, var_2 )
{
    var_3 = _id_14C0( var_0, "streamed_ambience", var_1, ::_id_14BF, var_2 );

    if ( !var_3 )
    {
        if ( !isdefined( var_1 ) )
            var_1 = "none";

        level._id_05A5._id_AC89._id_6CC7._id_803A[var_0] = var_1;
    }
}

_id_14AA( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = "none";

    _id_14C0( var_0, "dynamic_ambience", var_1, ::_id_14BB, var_2 );
    level._id_05A5._id_AC89._id_6CC7._id_29E3[var_0] = var_1;
}

_id_14AD( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = "none";

    _id_14C0( var_0, "reverb", var_1, ::_id_14BE, var_2 );
    level._id_05A5._id_AC89._id_6CC7._id_7E38[var_0] = var_1;
}

_id_14AC( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = "none";

    _id_14C0( var_0, "occlusion", var_1, ::_id_14BD, var_2 );
    level._id_05A5._id_AC89._id_6CC7._id_625D[var_1] = var_1;
}

_id_14AB( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
        var_1 = "none";

    _id_14C0( var_0, "mix", var_1, ::_id_14BC, var_2 );
    level._id_05A5._id_AC89._id_6CC7._id_625D[var_1] = var_1;
}

_id_14B1( var_0 )
{
    var_1 = 1.0;

    if ( isdefined( var_0 ) )
        var_1 = var_0;

    _id_0359::_id_12A9( "ZONE STOP ALL" );

    foreach ( var_3 in level._id_05A5._id_AC89._id_ACB3 )
        _id_14B0( var_3["name"], var_1, 0 );
}

_id_14B0( var_0, var_1, var_2 )
{
    if ( isdefined( level._id_05A5._id_AC89._id_ACB3[var_0] ) && isdefined( level._id_05A5._id_AC89._id_ACB3[var_0]["state"] ) && level._id_05A5._id_AC89._id_ACB3[var_0]["state"] != "stopping" )
    {
        var_3 = 1.0;

        if ( isdefined( var_1 ) )
            var_3 = var_1;

        var_4 = level._id_05A5._id_AC89._id_ACB3[var_0];
        var_5 = 0;

        if ( isdefined( var_2 ) )
            var_5 = var_2;

        if ( var_5 )
            _id_0359::_id_12A9( "ZONE STOP ZONE: " + var_0 );

        if ( isdefined( var_4["streamed_ambience"] ) )
            _id_035F::_id_8CC8( var_4["streamed_ambience"], var_3 );

        if ( isdefined( var_4["dynamic_ambience"] ) )
            _id_035A::_id_29F8( var_4["dynamic_ambience"], var_3 );

        if ( isdefined( var_4["mix"] ) && !_id_1494() )
            _id_035B::_id_6273( var_4["mix"], var_3 );

        level._id_05A5._id_AC89._id_ACB3[var_0]["state"] = "stopping";
        thread _id_14C1( var_0, var_3 );
    }
}

_id_1490()
{
    return level._id_05A5._id_AC89._id_291F;
}

_id_149F( var_0 )
{
    level._id_05A5._id_AC89._id_291F = var_0;
}

_id_149C( var_0, var_1, var_2 )
{

}

_id_149D( var_0 )
{

}

_id_149E( var_0 )
{

}

_id_14A7( var_0 )
{
    level._id_05A5._id_AC89._id_6CC7._id_7818 = var_0;
}

_id_1498()
{
    return level._id_05A5._id_AC89._id_6CC7._id_7818;
}

_id_14A0( var_0 )
{
    level._id_05A5._id_AC89._id_6CC7._id_29E4 = var_0;
}

_id_1491()
{
    return level._id_05A5._id_AC89._id_6CC7._id_29E4;
}

_id_14A4( var_0 )
{
    level._id_05A5._id_AC89._id_6CC7._id_6260 = var_0;
}

_id_1495()
{
    return level._id_05A5._id_AC89._id_6CC7._id_6260;
}

_id_14A9( var_0 )
{
    level._id_05A5._id_AC89._id_6CC7._id_7E42 = var_0;
}

_id_149A()
{
    return level._id_05A5._id_AC89._id_6CC7._id_7E42;
}

_id_14A2( var_0 )
{
    level._id_05A5._id_AC89._id_6CC7._id_3AC7 = var_0;
}

_id_1493()
{
    return level._id_05A5._id_AC89._id_6CC7._id_3AC7;
}

_id_14A6( var_0 )
{
    level._id_05A5._id_AC89._id_6CC7._id_69A2 = var_0;
}

_id_1497()
{
    return level._id_05A5._id_AC89._id_6CC7._id_69A2;
}

_id_14A3( var_0 )
{
    level._id_05A5._id_AC89._id_6CC7._id_625E = var_0;
}

_id_1494()
{
    return level._id_05A5._id_AC89._id_6CC7._id_625E;
}

_id_14A8( var_0 )
{
    level._id_05A5._id_AC89._id_6CC7._id_7E41 = var_0;
}

_id_1499()
{
    return level._id_05A5._id_AC89._id_6CC7._id_7E41;
}

_id_14A1( var_0 )
{
    level._id_05A5._id_AC89._id_6CC7._id_3AC6 = var_0;
}

_id_1492()
{
    return level._id_05A5._id_AC89._id_6CC7._id_3AC6;
}

_id_14A5( var_0 )
{
    level._id_05A5._id_AC89._id_6CC7._id_69A1 = var_0;
}

_id_1496()
{
    return level._id_05A5._id_AC89._id_6CC7._id_69A1;
}

_id_14BA( var_0 )
{
    if ( isdefined( level._id_05A5._id_AC89._id_ACB3[var_0] ) )
        return;

    if ( !isdefined( level._id_05A5._id_AC89._id_76A9 ) )
        level._id_05A5._id_AC89._id_76A9 = [];

    var_1 = [];

    if ( isdefined( level._id_05A5._id_AC89._id_76A9[var_0] ) )
        var_1 = level._id_05A5._id_AC89._id_76A9[var_0];
    else
        var_1 = _id_14B5( var_0, 1 );

    if ( !isdefined( var_1 ) || var_1.size == 0 )
        return;

    level._id_05A5._id_AC89._id_76A9[var_0] = var_1;
    var_2 = 0;

    if ( _id_1498() && isdefined( level._id_05A5._id_AC89._id_6CC7._id_803A[var_0] ) )
    {
        if ( level._id_05A5._id_AC89._id_6CC7._id_803A[var_0] == "none" )
            var_1["streamed_ambience"] = undefined;
        else
            var_1["streamed_ambience"] = level._id_05A5._id_AC89._id_6CC7._id_803A[var_0];

        var_2 = 1;
        level._id_05A5._id_AC89._id_6CC7._id_803A[var_0] = undefined;
    }

    if ( _id_1491() && isdefined( level._id_05A5._id_AC89._id_6CC7._id_29E3[var_0] ) )
    {
        if ( level._id_05A5._id_AC89._id_6CC7._id_29E3[var_0] == "none" )
            var_1["dynamic_ambience"] = undefined;
        else
            var_1["dynamic_ambience"] = level._id_05A5._id_AC89._id_6CC7._id_29E3[var_0];

        var_2 = 1;
        level._id_05A5._id_AC89._id_6CC7._id_29E3[var_0] = undefined;
    }

    if ( _id_149A() && isdefined( level._id_05A5._id_AC89._id_6CC7._id_7E38[var_0] ) )
    {
        if ( level._id_05A5._id_AC89._id_6CC7._id_7E38[var_0] == "none" )
            var_1["reverb"] = undefined;
        else
            var_1["reverb"] = level._id_05A5._id_AC89._id_6CC7._id_7E38[var_0];

        var_2 = 1;
        level._id_05A5._id_AC89._id_6CC7._id_7E38[var_0] = undefined;
    }

    if ( _id_1497() && isdefined( level._id_05A5._id_AC89._id_6CC7._id_699E[var_0] ) )
    {
        if ( level._id_05A5._id_AC89._id_6CC7._id_699E[var_0] == "none" )
            var_1["occlusion"] = undefined;
        else
            var_1["occlusion"] = level._id_05A5._id_AC89._id_6CC7._id_699E[var_0];

        var_2 = 1;
        level._id_05A5._id_AC89._id_6CC7._id_699E[var_0] = undefined;
    }

    if ( _id_1493() && isdefined( level._id_05A5._id_AC89._id_6CC7._id_625D[var_0] ) )
    {
        if ( level._id_05A5._id_AC89._id_6CC7._id_625D[var_0] == "none" )
            var_1["mix"] = undefined;
        else
            var_1["mix"] = level._id_05A5._id_AC89._id_6CC7._id_625D[var_0];

        var_2 = 1;
        level._id_05A5._id_AC89._id_6CC7._id_625D[var_0] = undefined;
    }

    if ( var_2 )
        level._id_05A5._id_AC89._id_76A9[var_0] = var_1;

    var_1["name"] = var_0;

    if ( !isdefined( var_1["priority"] ) )
        var_1["priority"] = 1;

    if ( !isdefined( var_1["interrupt_fade"] ) )
        var_1["interrupt_fade"] = 0.1;

    return var_1;
}

_id_14B5( var_0, var_1 )
{
    var_2 = "soundtables/sp_defaults.csv";
    var_3 = _id_0359::_id_43F7();
    var_4 = [];

    if ( var_1 )
        var_4 = _id_14B6( var_3, var_0 );

    if ( !isdefined( var_4 ) || var_4.size == 0 )
        var_4 = _id_14B6( var_2, var_0 );

    if ( !isdefined( var_4 ) || var_4.size == 0 )
        return;

    return var_4;
}

_id_14B6( var_0, var_1 )
{
    var_2 = [];
    var_3 = "";
    var_4 = "";
    var_5 = _func_274( var_0, "zone_names", "zone_names;reverb_names;filter_names;occlusion_names;timescale_names;dynamic_ambience_names;components;loop_defs;whizby_preset_names;mix_names;healthfx_params" );

    if ( isdefined( var_5 ) )
    {
        var_6 = 8;

        for ( var_7 = 1; var_7 < var_6; var_7++ )
        {
            if ( var_3 != "comments" && var_4 != "" )
                var_2[var_3] = var_4;

            var_3 = _func_275( var_0, 0, "zone_names", var_7, var_5[0], var_5[1] );
            var_4 = _func_275( var_0, 0, var_1, var_7, var_5[0], var_5[1] );

            if ( var_3 != "comment" && var_3 != "comments" && var_4 != "" )
            {
                switch ( var_3 )
                {
                    case "streamed_ambience":
                        var_2["streamed_ambience"] = var_4;
                        break;
                    case "dynamic_ambience":
                        var_2["dynamic_ambience"] = var_4;
                        break;
                    case "mix":
                        var_2["mix"] = var_4;
                        break;
                    case "reverb":
                        var_2["reverb"] = var_4;
                        break;
                    case "filter":
                        var_2["filter"] = var_4;
                        break;
                    case "occlusion":
                        var_2["occlusion"] = var_4;
                        break;
                    default:
                        break;
                }
            }
        }

        return var_2;
    }
}

_id_14BF( var_0, var_1 )
{
    var_2 = level._id_05A5._id_AC89._id_ACB3[var_0]["streamed_ambience"];

    if ( isdefined( var_2 ) )
        _id_035F::_id_8CC6( var_2, var_1 );
    else
        _id_035F::_id_8CC7( var_1 );
}

_id_14BB( var_0, var_1 )
{
    var_2 = 1.0;

    if ( isdefined( var_1 ) )
        var_2 = var_1;

    var_3 = level._id_05A5._id_AC89._id_ACB3[var_0]["dynamic_ambience"];

    if ( isdefined( var_3 ) )
        _id_035A::_id_29F7( var_3, var_2 );
    else
        _id_035A::_id_29F8( undefined, var_2 );
}

_id_14BE( var_0, var_1 )
{
    var_2 = level._id_05A5._id_AC89._id_ACB3[var_0]["reverb"];

    if ( isdefined( var_2 ) && !_id_1499() )
        _id_035E::_id_7FEE( var_2 );
}

_id_14BD( var_0, var_1 )
{
    var_2 = level._id_05A5._id_AC89._id_ACB3[var_0]["occlusion"];

    if ( isdefined( var_2 ) && !_id_1496() )
        _id_0375::_id_8DD8( var_2 );
}

_id_14BC( var_0, var_1 )
{
    var_2 = level._id_05A5._id_AC89._id_ACB3[var_0]["mix"];

    if ( !_id_1494() )
    {
        if ( isdefined( var_2 ) )
            _id_035B::_id_627B( var_2 );
        else
            _id_035B::_id_6273( undefined, var_1 );
    }
}

_id_14C0( var_0, var_1, var_2, var_3, var_4 )
{
    if ( isdefined( level._id_05A5._id_AC89._id_ACB3[var_0] ) )
    {
        if ( isdefined( level._id_05A5._id_AC89._id_ACB3[var_0][var_1] ) && level._id_05A5._id_AC89._id_ACB3[var_0][var_1] != var_2 || !isdefined( level._id_05A5._id_AC89._id_ACB3[var_0][var_1] ) && var_2 != "none" )
        {
            if ( var_2 == "none" )
                level._id_05A5._id_AC89._id_ACB3[var_0][var_1] = undefined;
            else
                level._id_05A5._id_AC89._id_ACB3[var_0][var_1] = var_2;

            if ( var_0 == _id_1490() )
                [[ var_3 ]]( var_0, var_4 );
        }

        return 1;
    }
    else
        return 0;
}

_id_14C1( var_0, var_1 )
{
    wait( var_1 );
    waitframe();

    if ( level._id_05A5._id_AC89._id_ACB3[var_0]["state"] == "stopping" )
    {

    }
}

_id_14B4( var_0, var_1 )
{
    var_2 = spawnstruct();
    var_2._id_AC84 = var_0;
    var_2._id_AC8F = var_1;
    var_2._id_803B = undefined;
    var_2._id_803C = undefined;
    var_2._id_29F9 = undefined;
    var_2._id_29FA = undefined;
    var_2._id_69A3 = undefined;
    var_2._id_69A4 = undefined;
    var_2._id_3AC8 = undefined;
    var_2._id_3AC9 = undefined;
    var_2._id_7E45 = undefined;
    var_2._id_7E46 = undefined;
    var_2._id_6267 = undefined;
    var_2._id_6269 = undefined;

    if ( !isdefined( level._id_05A5._id_AC89._id_ACB3[var_0] ) )
    {
        var_3 = _id_14BA( var_0 );

        if ( !isdefined( var_3 ) )
        {
            _id_0359::_id_12A8( "Couldn't find zone: " + var_0 );
            return;
        }

        level._id_05A5._id_AC89._id_ACB3[var_0] = var_3;
    }

    var_4 = level._id_05A5._id_AC89._id_ACB3[var_0];

    if ( !isdefined( level._id_05A5._id_AC89._id_ACB3[var_1] ) )
    {
        var_3 = _id_14BA( var_1 );

        if ( !isdefined( var_3 ) )
        {
            _id_0359::_id_12A8( "Couldn't find zone: " + var_1 );
            return;
        }

        level._id_05A5._id_AC89._id_ACB3[var_1] = var_3;
    }

    var_5 = level._id_05A5._id_AC89._id_ACB3[var_1];
    var_2._id_69A3 = var_4["occlusion"];
    var_2._id_69A4 = var_5["occlusion"];
    var_2._id_3AC8 = var_4["filter"];
    var_2._id_3AC9 = var_5["filter"];
    var_2._id_7E45 = var_4["reverb"];
    var_2._id_7E46 = var_5["reverb"];
    var_2._id_6266 = var_4["mix"];
    var_2._id_6268 = var_5["mix"];
    var_2._id_803B = var_4["streamed_ambience"];
    var_2._id_803C = var_5["streamed_ambience"];
    var_6 = level._id_05A5._id_29E3._id_74AD["zone"].size;

    if ( var_6 > 1 )
        _id_035A::_id_29F1( 1.0, "zone" );

    var_2._id_29F9 = var_4["dynamic_ambience"];
    var_2._id_29FA = var_5["dynamic_ambience"];
    return var_2;
}

_id_14B8( var_0, var_1 )
{
    var_2 = 0;

    if ( isdefined( var_0 ) && isdefined( var_1 ) && var_0 != var_1 )
        var_2 = 1;
    else if ( isdefined( var_1 ) && !isdefined( var_0 ) )
        var_2 = 1;
    else if ( isdefined( var_0 ) && !isdefined( var_1 ) )
        var_2 = 1;

    return var_2;
}

_id_14B7( var_0, var_1 )
{
    var_2 = 0;

    if ( isdefined( var_0 ) && isdefined( var_1 ) && var_0 != var_1 )
        var_2 = 1;
    else if ( isdefined( var_1 ) && !isdefined( var_0 ) )
        var_2 = 1;
    else if ( isdefined( var_0 ) && !isdefined( var_1 ) )
        var_2 = 1;

    return var_2;
}

_id_14B9( var_0, var_1 )
{
    var_2 = 0;

    if ( isdefined( var_0 ) && isdefined( var_1 ) && var_0 != var_1 )
        var_2 = 1;
    else if ( isdefined( var_1 ) && !isdefined( var_0 ) )
        var_2 = 1;

    return var_2;
}

_id_14B3( var_0, var_1, var_2 )
{
    if ( _id_14B9( var_2._id_803B, var_2._id_803C ) )
    {
        var_3 = [];
        var_4 = 0;

        if ( isdefined( var_2._id_803B ) && var_2._id_803B != "" )
        {
            var_5 = level._id_05A5._id_AC89._id_ACB3[var_2._id_AC84];
            var_3[var_4] = spawnstruct();
            var_3[var_4]._id_0BB4 = var_2._id_803B;
            var_3[var_4]._id_A60B = var_0;
            var_3[var_4]._id_39AC = var_5["interrupt_fade"];
            var_3[var_4].priority = var_5["priority"];
            var_4++;
        }

        if ( isdefined( var_2._id_803C ) && var_2._id_803C != "" )
        {
            var_6 = level._id_05A5._id_AC89._id_ACB3[var_2._id_AC8F];
            var_3[var_4] = spawnstruct();
            var_3[var_4]._id_0BB4 = var_2._id_803C;
            var_3[var_4]._id_A60B = var_1;
            var_3[var_4]._id_39AC = var_6["interrupt_fade"];
            var_3[var_4].priority = var_6["priority"];
        }

        if ( var_3.size > 0 )
            _id_035F::_id_8CC4( var_3 );
    }

    if ( _id_14B7( var_2._id_29F9, var_2._id_29FA ) )
        _id_035A::_id_29EA( var_2._id_29F9, var_0, var_2._id_29FA, var_1 );

    if ( _id_14B8( var_2._id_6266, var_2._id_6268 ) && !_id_1494() )
        _id_035B::_id_626E( var_2._id_6266, var_0, var_2._id_6268, var_1 );

    if ( isdefined( var_2._id_3AC8 ) )
    {
        if ( !_id_1492() )
            _id_0375::_id_8DD4( var_2._id_3AC8, 0, 0 );
    }
    else if ( !_id_1492() )
        _id_0375::_id_8DD4( undefined, 0, 0 );

    if ( isdefined( var_2._id_3AC9 ) )
    {
        if ( !_id_1492() )
            _id_0375::_id_8DD4( var_2._id_3AC9, 1, 0 );
    }
    else if ( !_id_1492() )
        _id_0375::_id_8DD4( undefined, 1, 0 );

    if ( isdefined( var_2._id_3AC8 ) || isdefined( var_2._id_3AC9 ) )
    {
        if ( !_id_1492() )
            _id_0375::_id_8DD5( var_0 );
    }

    if ( var_0 >= 0.75 )
    {
        if ( isdefined( var_2._id_7E45 ) && !_id_1499() )
        {
            if ( var_2._id_7E45 == "none" )
                _id_035E::_id_7FEE( undefined );
            else
                _id_035E::_id_7FEE( var_2._id_7E45 );
        }

        if ( isdefined( var_2._id_69A3 ) && _id_1496() )
        {
            if ( var_2._id_69A3 == "none" )
                _id_0375::_id_8DD8( undefined );
            else
                _id_0375::_id_8DD8( var_2._id_69A3 );
        }
    }
    else if ( var_1 >= 0.75 )
    {
        if ( isdefined( var_2._id_7E46 ) && !_id_1499() )
        {
            if ( var_2._id_7E46 == "none" )
                _id_035E::_id_7FEE( undefined );
            else
                _id_035E::_id_7FEE( var_2._id_7E46 );
        }

        if ( isdefined( var_2._id_69A4 ) && !_id_1496() )
        {
            if ( var_2._id_69A4 == "none" )
                _id_0375::_id_8DD8( undefined );
            else
                _id_0375::_id_8DD8( var_2._id_69A4 );
        }
    }
}
