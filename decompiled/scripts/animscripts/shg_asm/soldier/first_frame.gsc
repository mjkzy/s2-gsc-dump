// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    self endon( "death" );
    self endon( "stop_first_frame" );
    self notify( "killanimscript" );
    self._id_6A46 = self._id_014B;
    self._id_014B = 0;
    self _meth_813D( self._id_7EDC, 0.3 );
    self _meth_818E( "face angle", self.angles[1] );
    self _meth_8146( level._id_80C5[self._id_05A1][self._id_0626], 1, self._id_0627, 0 );
    self._id_0626 = undefined;
    self._id_0627 = undefined;
    self waittill( "killanimscript" );
}

_id_0085()
{
    self._id_014B = self._id_6A46;
}
