// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_3416()
{
    _id_10CE();
    self _meth_8064();

    if ( isdefined( self._id_8209 ) )
        self._id_64BA = self._id_8209;
    else
        self._id_64BA = 1;

    if ( self.team == "allies" )
    {
        _id_02DF::_id_4238();

        if ( isdefined( self.name ) )
            self _meth_8047( self.name, &"" );
    }

    if ( isdefined( level._id_3438 ) )
        self thread [[ level._id_3438 ]]();

    if ( !isdefined( self._id_81B4 ) )
        level thread _id_02B8::_id_3EAE( self );
}

_id_10CE()
{
    if ( isdefined( self.type ) )
    {
        if ( self.type == "dog" )
            _id_10C9();
        else
            _id_10CF();
    }
}

#using_animtree("generic_human");

_id_10CF()
{
    self _meth_810F( #animtree );
}

#using_animtree("animals");

_id_10C9()
{
    self _meth_810F( #animtree );
}
