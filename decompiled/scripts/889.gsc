// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_8D91( var_0, var_1, var_2, var_3 )
{
    thread _id_8E7F( var_0, var_1, var_2, var_3 );
}

_id_8D93( var_0, var_1, var_2, var_3 )
{
    thread _id_8E7F( var_0, var_1, var_2, 30, var_3 );
}

_id_8D92( var_0, var_1, var_2 )
{
    thread _id_8E7F( var_0, var_1, var_2, 20 );
}

_id_8D8E( var_0, var_1, var_2, var_3 )
{
    thread _id_8E7E( var_0, var_1, var_2, var_3 );
}

_id_8D90( var_0, var_1, var_2 )
{
    thread _id_8E7E( var_0, var_1, var_2, 60 );
}

_id_8D8F( var_0, var_1, var_2 )
{
    thread _id_8E7E( var_0, var_1, var_2, 30 );
}

_id_8D8D( var_0, var_1, var_2 )
{
    var_3 = _id_8E7D( var_0 );
    var_4 = var_3["animname"];
    var_5 = var_3["anime"];
    _id_0293::_id_09CC( var_4, var_1, var_2, var_5 );
}

_id_8E7F( var_0, var_1, var_2, var_3, var_4, var_5 )
{
    var_6 = self;
    var_2 = _id_0359::_id_1225( undefined, var_2 );
    var_5 = _id_0359::_id_1225( 0.1, var_5 );
    _id_8E80( var_1, var_3 );

    if ( _func_031( var_4 ) )
        var_7 = _id_0380::_id_684B( var_0, undefined, var_6, "j_head", undefined, undefined, undefined, level, var_4 );
    else
        var_7 = _id_0380::_id_6848( var_0, undefined, var_6, "j_head" );

    if ( _func_031( var_2 ) )
    {
        if ( isdefined( var_7 ) )
            var_7 waittill( "death" );

        level notify( var_2 );
    }
}

_id_8E7E( var_0, var_1, var_2, var_3 )
{
    var_2 = _id_0359::_id_1225( undefined, var_2 );
    _id_8E80( var_1, var_3 );
    level _id_0321::_id_2EC5( var_0 );

    if ( _func_031( var_2 ) )
        level notify( var_2 );
}

_id_8E80( var_0, var_1 )
{
    var_0 = _id_0359::_id_1225( 0, var_0 );
    var_1 = _id_0359::_id_1225( 60, var_1 );
    var_2 = _func_0D4( var_0 );
    var_3 = ( var_0 - var_2 ) * 100;
    var_4 = var_2 + var_3 * 1 / var_1;
    wait( var_4 );
}

_id_8E7D( var_0 )
{
    foreach ( var_7, var_2 in level._id_80C5 )
    {
        if ( _func_031( var_7 ) && _func_0C0( var_2 ) )
        {
            foreach ( var_6, var_4 in var_2 )
            {
                if ( _func_031( var_6 ) && !_func_0C0( var_4 ) )
                {
                    if ( var_0 == var_4 )
                    {
                        var_5 = [];
                        var_5["anime"] = var_6;
                        var_5["animname"] = var_7;
                        return var_5;
                    }
                }
            }
        }
    }
}
