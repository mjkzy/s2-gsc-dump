// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_1B5E()
{
    precachestring( &"SPHudAddHud" );
    precachestring( &"SPHudRemoveHud" );
    precachestring( &"boundary_set_text" );
    precachestring( &"boundary_set_time" );
    precachestring( &"boundary_show_time" );
    precachestring( &"boundary_hide_time" );
    precachestring( &"boundary_show" );
    precachestring( &"boundary_hide" );
    precachestring( &"BOUNDARY_WARNING_RETURN_TO_MISSION" );
    precachestring( &"BOUNDARY_WARNING_RETURN_TO_COMBAT" );
    precachestring( &"BOUNDARY_WARNING_MISSION_FAIL" );
}

_id_1B60( var_0, var_1 )
{
    _func_327( &"SPHudAddHud", 1, "SPBoundaryLayout" );

    if ( !isdefined( var_0 ) )
        var_0 = &"BOUNDARY_WARNING_RETURN_TO_MISSION";

    _func_226( &"boundary_set_text", 1, var_0 );
    _func_226( &"boundary_show", 0 );

    if ( isdefined( var_1 ) && var_1 > 0 )
    {
        _func_226( &"boundary_set_time", 1, var_1 );
        _id_1B61();
    }
    else
        level._id_1B62 = 0;

    _id_02C4::_id_4D9D();
}

_id_1B5F( var_0 )
{
    _func_226( &"boundary_set_time", 1, var_0 );
}

_id_1B61()
{
    if ( !common_scripts\utility::_id_562E( level._id_1B62 ) )
    {
        _func_226( &"boundary_show_time", 0 );
        level._id_1B62 = 1;
    }
}

_id_1B5D()
{
    if ( common_scripts\utility::_id_562E( level._id_1B62 ) )
    {
        _func_226( &"boundary_hide_time", 0 );
        level._id_1B62 = 0;
    }
}

_id_1B5C()
{
    _func_327( &"SPHudRemoveHud", 1, "SPBoundaryLayout" );
    level._id_1B62 = 0;
    _id_02C4::_id_4DB8();
}

_id_1B58()
{
    if ( !isdefined( level._id_1B57 ) )
        _id_02E3::_id_8455( &"BOUNDARY_WARNING_MISSION_FAIL" );
    else
        _id_02E3::_id_8455( level._id_1B57 );

    _id_1B5C();
    _id_0321::_id_6257();
}
