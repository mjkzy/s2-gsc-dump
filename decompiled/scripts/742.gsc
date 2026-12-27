// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    level._effect["sniper_hold_breath"] = loadfx( "vfx/divisions/divisions_sniper" );
    level.player thread _id_A8BB();
}

_id_A8BB()
{
    thread _id_A8BC();
    thread _id_A8BD();
}

_id_A8BC()
{
    self endon( "death" );
    var_0 = 1;
    var_1 = 0.3;
    var_2 = 1;
    var_3 = 1;
    var_4 = 1;
    var_5 = 0.4;

    for (;;)
    {
        self waittill( "hold_breath_begin" );

        if ( self _meth_86A0() )
        {
            if ( !isdefined( self._id_35A5 ) )
            {
                self._id_35A5 = common_scripts\utility::_id_8FFC();
                self._id_35A5 _meth_809A( self, "tag_origin", ( 0, 0, 0 ), ( 0, 0, 0 ), 1 );
            }

            var_6 = common_scripts\utility::_id_44F5( "sniper_hold_breath" );
            _func_147( var_6, self._id_35A5, "tag_origin" );
            self._id_7631 = self _meth_8679();
            self _meth_806B( var_0, var_1, var_2, var_3, var_4, var_5 );
            _id_02FA::_id_4CF0();
            _id_02FA::_id_4CED();
            _id_02FA::_id_4CE9();
            self._id_4DEC = 1;
        }
    }
}

_id_A8BD()
{
    self endon( "death" );

    for (;;)
    {
        self waittill( "hold_breath_end" );

        if ( common_scripts\utility::_id_562E( self._id_4DEC ) )
        {
            if ( isdefined( self._id_35A5 ) )
            {
                var_0 = common_scripts\utility::_id_44F5( "sniper_hold_breath" );
                _func_149( var_0, self._id_35A5, "tag_origin" );
            }

            if ( isdefined( self._id_7631 ) )
                self _meth_806B( self._id_7631.intensity, self._id_7631._id_0093, self._id_7631._id_015A, self._id_7631._id_015B, self._id_7631._id_018B );

            _id_02FA::_id_8BDB();
            _id_02FA::_id_8BD8();
            _id_02FA::_id_8BD1();
            self._id_4DEC = 0;
        }
    }
}
