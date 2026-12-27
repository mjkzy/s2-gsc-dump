// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_660C()
{
    if ( self._id_269E == "SS" )
        return 0;

    return 1;
}

_id_660D()
{
    if ( self._id_269E == "US" || self._id_269E == "XS" || self._id_269E == level.player._id_269E )
        return 1;

    return 0;
}
