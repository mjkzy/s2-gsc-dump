// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

#using_animtree("generic_human");

main()
{
    self endon( "death" );
    self._id_24A1["root"] = %body;
    self endon( "end_sequence" );
    self _meth_823C( self._id_24A1["notifyName"], self._id_24A1["origin"], self._id_24A1["angles"], self._id_24A1["anim"], self._id_24A1["animMode"], self._id_24A1["root"], self._id_24A1["goalTime"], self._id_24A1["rate"] );
    self._id_24A1 = undefined;

    if ( isdefined( self._id_8308 ) || isdefined( self._id_39A4 ) )
    {
        animscripts\face::_id_807B( self._id_39A4, self._id_8308, 0.9, "scripted_anim_facedone" );
        self._id_39A4 = undefined;
        self._id_8308 = undefined;
    }

    if ( isdefined( self._id_2AB7 ) )
        self._id_2AB6 = self._id_2AB7;

    self waittill( "killanimscript" );
}

init( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7 )
{
    self._id_24A1["notifyName"] = var_0;
    self._id_24A1["origin"] = var_1;
    self._id_24A1["angles"] = var_2;
    self._id_24A1["anim"] = var_3;

    if ( isdefined( var_4 ) )
        self._id_24A1["animMode"] = var_4;
    else
        self._id_24A1["animMode"] = "normal";

    if ( isdefined( var_5 ) )
        self._id_24A1["root"] = var_5;
    else
        self._id_24A1["root"] = %body;

    self._id_24A1["goalTime"] = var_6;
    self._id_24A1["rate"] = var_7;
}

_id_0085()
{

}
