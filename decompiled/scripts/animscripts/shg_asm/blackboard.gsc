// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_1775()
{
    if ( !isdefined( self._id_058D ) )
    {
        self._id_058D = spawnstruct();
        self._id_058D._id_6F71 = [];
        self._id_058D._id_9C86 = [];
    }
}

_id_177B()
{
    self._id_058D._id_9C86 = [];
}

_id_177A( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = "##undefined##";

    if ( var_0 )
        self._id_058D._id_6F71[var_1] = var_2;
    else
        self._id_058D._id_9C86[var_1] = var_2;
}

_id_1774( var_0 )
{
    var_1 = _id_1778( var_0 );
    var_2 = _id_1773( var_1, var_0 );
    var_2++;
    _id_177D( var_1, var_0, var_2 );
}

_id_1771( var_0 )
{
    var_1 = _id_1778( var_0 );
    var_2 = _id_1773( var_1, var_0 );
    var_2--;
    _id_177D( var_1, var_0, var_2 );
}

_id_177C( var_0, var_1 )
{
    _id_177D( _id_1778( var_0 ), var_0, var_1 );
}

_id_177D( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = "##undefined##";

    if ( var_0 )
        self._id_058D._id_6F71[var_1] = var_2;
    else
        self._id_058D._id_9C86[var_1] = var_2;
}

_id_1772( var_0 )
{
    var_1 = _id_1778( var_0 );
    return _id_1773( var_1, var_0 );
}

_id_1778( var_0 )
{
    var_1 = self._id_058D._id_6F71[var_0];
    return isdefined( var_1 ) || _func_279( var_1 );
}

_id_1779( var_0 )
{
    var_1 = self._id_058D._id_9C86[var_0];
    return isdefined( var_1 ) || _func_279( var_1 );
}

_id_1773( var_0, var_1 )
{
    var_2 = "##undefined##";

    if ( var_0 )
        var_2 = self._id_058D._id_6F71[var_1];
    else
        var_2 = self._id_058D._id_9C86[var_1];

    if ( _func_031( var_2 ) && var_2 == "##undefined##" )
        return undefined;

    return var_2;
}

_id_1776( var_0 )
{
    return _id_1778( var_0 ) || _id_1779( var_0 );
}

_id_1777()
{
    return isdefined( self._id_058D );
}
