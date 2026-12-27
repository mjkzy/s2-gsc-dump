// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_4D98()
{
    precachestring( &"SPHudAddHud" );
    precachestring( &"SPHudRemoveHud" );
    precachestring( &"hint_set_title" );
    precachestring( &"hint_set_hint_text" );
    precachestring( &"hint_add_image_or_widget" );
    precachestring( &"hint_animate_widget" );
    precachestring( &"hint_send_event_to_widget" );
    precachestring( &"hint_show" );
    precachestring( &"hint_hide" );
    precachestring( &"hint_reset" );
    precachestring( &"hint_close" );
    level._id_4DA4 = [];
    level._id_4DA8 = 0;
    level._id_4D97 = 0;
}

_id_4D7D( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8 )
{
    level notify( "hint_add" );

    if ( level._id_4DA8 || common_scripts\utility::_id_562E( level._id_4D9E ) )
    {
        var_9 = spawnstruct();
        var_9._id_4DB4 = var_0;
        var_9._id_4D7E = var_1;
        var_9.duration = var_2;
        var_9._id_1BB1 = var_3;
        var_9._id_9A2A = var_4;
        var_9._id_50AE = var_5;
        var_9._id_50AF = var_6;
        var_9._id_AA22 = var_7;
        var_9._id_AA23 = var_8;
        level._id_4DA4[level._id_4DA4.size] = var_9;
    }
    else
    {
        if ( !level._id_4D97 )
        {
            if ( isdefined( var_5 ) )
            {
                if ( isdefined( var_6 ) )
                    _func_327( &"SPHudAddHud", 6, "SPHint", 0, var_0, common_scripts\utility::_id_98E7( isdefined( var_4 ), var_4, 0 ), var_5, var_6 );
                else
                    _func_327( &"SPHudAddHud", 5, "SPHint", 0, var_0, common_scripts\utility::_id_98E7( isdefined( var_4 ), var_4, 0 ), var_5 );
            }
            else if ( isdefined( var_4 ) )
                _func_327( &"SPHudAddHud", 4, "SPHint", 0, var_0, var_4 );
            else if ( isdefined( var_0 ) )
                _func_327( &"SPHudAddHud", 3, "SPHint", 0, var_0 );
            else
                _func_327( &"SPHudAddHud", 1, "SPHint" );

            level._id_4D97 = 1;
        }
        else
        {
            _func_226( &"hint_reset", 0 );

            if ( isdefined( var_5 ) )
                _id_4DA6( var_5, var_6 );

            if ( isdefined( var_4 ) )
                _func_327( &"hint_set_title", 1, var_4 );

            if ( isdefined( var_0 ) )
                _func_327( &"hint_set_hint_text", 1, var_0 );
        }

        if ( isdefined( var_0 ) && !_func_031( var_0 ) )
            level._id_4D90 = _func_36E( var_0 );
        else
            level._id_4D90 = var_0;

        level._id_4D8F = var_1;
        _id_4DA7();

        if ( isdefined( var_3 ) )
            thread _id_4D8B( var_3 );

        if ( isdefined( var_2 ) )
            thread _id_4D8C( var_2 );

        if ( isdefined( var_5 ) && isdefined( var_7 ) )
            thread _id_4D7F( var_7, var_8 );
    }
}

_id_4DA7( var_0, var_1 )
{
    _func_226( &"hint_show", 0 );

    if ( isdefined( var_0 ) )
        thread _id_4D8B( var_0 );

    if ( isdefined( var_1 ) )
        thread _id_4D8C( var_1 );

    level._id_4DA8 = 1;

    if ( isdefined( level._id_4D90 ) )
        level notify( level._id_4D90 + "_shown" );
}

_id_4D96( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 0;
    else
        var_0 = int( var_0 * 1000 );

    _func_226( &"hint_hide", 1, var_0 );
}

_id_4D8A( var_0, var_1 )
{
    if ( isdefined( var_0 ) && !_func_031( var_0 ) )
        var_0 = _func_36E( var_0 );

    if ( isdefined( var_0 ) )
    {
        if ( common_scripts\utility::_id_562E( var_1 ) )
        {
            if ( !isdefined( level._id_4D8F ) || var_0 != level._id_4D8F )
            {
                foreach ( var_3 in level._id_4DA4 )
                {
                    var_4 = var_3._id_4D7E;

                    if ( isdefined( var_4 ) && !_func_031( var_4 ) )
                        var_4 = _func_36E( var_4 );

                    if ( isdefined( var_4 ) && var_4 == var_0 )
                    {
                        level._id_4DA4 = common_scripts\utility::_id_0F93( level._id_4DA4, var_3 );
                        return;
                    }
                }
            }
        }
        else if ( !isdefined( level._id_4D90 ) || var_0 != level._id_4D90 )
        {
            foreach ( var_3 in level._id_4DA4 )
            {
                var_7 = var_3._id_4DB4;

                if ( isdefined( var_7 ) && !_func_031( var_7 ) )
                    var_7 = _func_36E( var_7 );

                if ( var_7 == var_0 )
                {
                    level._id_4DA4 = common_scripts\utility::_id_0F93( level._id_4DA4, var_3 );
                    return;
                }
            }
        }
    }

    if ( !isdefined( var_0 ) || ( common_scripts\utility::_id_562E( var_1 ) && isdefined( level._id_4D8F ) && var_0 == level._id_4D8F || !common_scripts\utility::_id_562E( var_1 ) && ( !isdefined( level._id_4D90 ) || var_0 == level._id_4D90 ) ) )
    {
        level notify( "hint_close" );
        _func_226( &"hint_close", 0 );
        wait 0.5;

        while ( common_scripts\utility::_id_562E( level._id_4D9E ) )
            waitframe();

        if ( isdefined( level._id_4D90 ) )
            level notify( level._id_4D90 + "_closed" );

        if ( isdefined( level._id_4D8F ) )
            level notify( level._id_4D8F + "_closed" );

        level._id_4DA8 = 0;
        level._id_4D90 = undefined;
        level._id_4D8F = undefined;

        if ( level._id_4DA4.size > 0 )
        {
            var_9 = level._id_4DA4[0];
            thread _id_4D7D( var_9._id_4DB4, var_9._id_4D7E, var_9.duration, var_9._id_1BB1, var_9._id_9A2A, var_9._id_50AE, var_9._id_50AF, var_9._id_AA22, var_9._id_AA23 );
            level._id_4DA4 = common_scripts\utility::_id_0F9A( level._id_4DA4, 0 );
        }
        else
        {
            _func_327( &"SPHudRemoveHud", 1, "SPHint" );
            level._id_4D97 = 0;
        }
    }
}

_id_4D8B( var_0 )
{
    level endon( "hint_close" );

    while ( ![[ var_0 ]]() || common_scripts\utility::_id_562E( level._id_4D9E ) )
        waitframe();

    thread _id_4D8A();
}

_id_4D8C( var_0 )
{
    level endon( "hint_close" );
    var_1 = gettime();
    wait( var_0 );

    while ( common_scripts\utility::_id_562E( level._id_4D9E ) )
        waitframe();

    if ( isdefined( level._id_4D9F ) && level._id_4D9F >= var_1 )
        thread _id_4D8C( var_0 - ( level._id_4D9F - var_1 ) / 1000 );
    else
        thread _id_4D8A();
}

_id_4D9D()
{
    level._id_4D9E = 1;
    level._id_4D9F = gettime();

    if ( isdefined( level._id_4D90 ) )
        _id_4D96();
}

_id_4DB8()
{
    level._id_4D9E = 0;

    if ( isdefined( level._id_4D90 ) )
        _id_4DA7();
    else if ( !common_scripts\utility::_id_562E( level._id_4DA8 ) )
    {
        if ( level._id_4DA4.size > 0 )
        {
            var_0 = level._id_4DA4[0];
            thread _id_4D7D( var_0._id_4DB4, var_0._id_4D7E, var_0.duration, var_0._id_1BB1, var_0._id_9A2A, var_0._id_50AE, var_0._id_50AF, var_0._id_AA22, var_0._id_AA23 );
            level._id_4DA4 = common_scripts\utility::_id_0F9A( level._id_4DA4, 0 );
        }
    }
}

_id_4DA6( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
        _func_327( &"hint_add_image_or_widget", 2, var_0, var_1 );
    else
        _func_327( &"hint_add_image_or_widget", 1, var_0 );
}

_id_4D7F( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
        wait( var_1 );

    while ( common_scripts\utility::_id_562E( level._id_4D9E ) )
        waitframe();

    _func_327( &"hint_animate_widget", 1, var_0 );
    level notify( level._id_4D90 + "_" + var_0 );
}

_id_4DA5( var_0, var_1 )
{
    if ( isdefined( var_1 ) )
        wait( var_1 );

    while ( common_scripts\utility::_id_562E( level._id_4D9E ) )
        waitframe();

    _func_327( &"hint_send_event_to_widget", 1, var_0 );
    level notify( level._id_4D90 + "_" + var_0 );
}

_id_4DB9( var_0 )
{
    _func_327( &"hint_set_hint_text", 1, var_0 );
}
