// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    self endon( "death" );
    self endon( "stop_animmode" );
    self notify( "killanimscript" );
    self._id_072A endon( self._id_059D );

    if ( isdefined( self._id_05F6 ) )
    {
        self thread [[ self._id_05F6 ]]();
        self._id_05F6 = undefined;
    }

    var_0 = isdefined( self._id_05F5 ) && self._id_05F5;

    if ( var_0 )
    {
        self endon( "stop_loop" );
        self._id_05F5 = undefined;
    }
    else
        thread _id_67FC( self._id_059D );

    var_1 = self._id_059D;
    self._id_059D = undefined;
    var_2 = 0;

    if ( var_0 || _func_0C0( level._id_80C5[self._id_05A1][var_1] ) )
    {
        var_2 = level._id_80C5[self._id_05A1][var_1].size;
        var_3 = level._id_80C5[self._id_05A1][var_1][randomint( var_2 )];
    }
    else
        var_3 = level._id_80C5[self._id_05A1][var_1];

    var_4 = _func_06D( self._id_072A.origin, self._id_072A.angles, var_3 );
    var_5 = _func_06E( self._id_072A.origin, self._id_072A.angles, var_3 );
    var_6 = self _meth_8137( var_4 );

    if ( isdefined( var_6 ) )
        var_4 = var_6;
    else
    {

    }

    if ( !isdefined( self._id_6763 ) )
        self _meth_81C1( var_4, var_5 );

    self._id_014B = 0;
    var_7 = 0.3;
    var_8 = 0.2;

    if ( isdefined( self._id_0DEE ) )
    {
        var_7 = self._id_0DEE;
        var_8 = self._id_0DEE;
    }

    self _meth_818D( self._id_05A0 );

    if ( isdefined( self._id_7EDC ) )
        self _meth_813D( self._id_7EDC, var_7 );

    self _meth_818E( "face angle", var_5[1] );
    var_9 = "custom_animmode";
    self _meth_810D( var_9, var_3, 1, var_8, 1 );
    self._id_072A thread _id_0293::_id_9251( self, var_9, var_1, self._id_05A1, var_3 );
    self._id_072A thread _id_0293::_id_0ED9( self, var_9, var_1 );
    var_10 = self._id_072A;
    self._id_072A = undefined;
    self._id_05A0 = undefined;
    self endon( "killanimscript" );
    var_11 = "end";

    if ( !var_0 )
    {
        if ( _func_066( var_3, "finish" ) )
            var_11 = "finish";
        else if ( _func_066( var_3, "stop anim" ) )
            var_11 = "stop anim";
    }

    for (;;)
    {
        self waittillmatch( var_9, var_11 );

        if ( var_0 )
        {
            var_3 = level._id_80C5[self._id_05A1][var_1][randomint( var_2 )];
            self _meth_8108( var_9, var_3, 1, 0.2, 1 );

            if ( isdefined( var_10 ) )
            {
                var_10 thread _id_0293::_id_9251( self, var_9, var_1, self._id_05A1, var_3 );
                var_10 thread _id_0293::_id_0ED9( self, var_9, var_1 );
            }

            continue;
        }

        break;
    }

    if ( var_11 != "end" )
        self _meth_818E( "face motion" );

    self notify( "finished_custom_animmode" + var_1 );
}

_id_67FC( var_0 )
{
    self endon( "death" );
    self endon( "finished_custom_animmode" + var_0 );
    self waittill( "killanimscript" );
    self notify( "finished_custom_animmode" + var_0 );
}
