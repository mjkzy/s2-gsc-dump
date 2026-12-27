// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    var_0 = self _meth_8193();
    self._id_2D97 = "stand";
    var_1 = self._id_7E7F.classname;
    var_2 = self._id_A390;

    if ( isdefined( level._id_A2CC[var_1] ) && isdefined( level._id_A2CC[var_1][var_2] ) && isdefined( level._id_A2CC[var_1][var_2]._id_7E6C ) )
    {
        var_3 = level._id_A2CC[var_1][var_2];
        self._id_7701 = _func_2C3( _func_2C3( var_3._id_7E6C["aim_5"] ) );
        self._id_09BF = var_3._id_7E6C["aim_6"];
        self._id_09C0 = var_3._id_7E6C["aim_4"];
        self._id_09BE = var_3._id_7E6C["aim_5"];
        self._id_09BC = var_3._id_7E6C["aim_5"];
        self._id_09BD = var_3._id_7E6C["fire_1"];
        self._id_9F7D = var_3._id_2A83;
        self._id_9F8E = [];

        if ( isdefined( var_3._id_7E6C["react"] ) )
        {
            if ( _func_0C0( var_3._id_7E6C["react"] ) )
            {
                foreach ( var_6, var_5 in var_3._id_7E6C["react"] )
                    self._id_9F8E[self._id_9F8E.size] = var_5;
            }
            else
                self._id_9F8E[0] = var_3._id_7E6C["react"];
        }

        self._id_9F9D = [];
        self._id_9F84 = undefined;
        self._id_9F94 = undefined;
        self._id_9F9D["humvee_turret_flinchA"] = undefined;
    }
    else
    {

    }

    _id_10D4();
    var_0 _id_89E7();
    thread animscripts\hummer_turret\minigun_code::main( var_0 );
}

_id_89E7()
{

}

_id_10D4()
{
    self._id_09BB = _func_2C3( self._id_09C0 );
    self._id_09C1 = _func_2C3( self._id_09BD );
    self._id_9F7E = _func_2C3( self._id_9F7D );

    if ( isdefined( self._id_9F8E ) && isdefined( self._id_9F8E[0] ) )
        self._id_9F9E = _func_2C3( self._id_9F8E[0] );
    else if ( isdefined( self._id_9F84 ) )
        self._id_9F9E = _func_2C3( self._id_9F84 );
}

_id_7E72( var_0, var_1, var_2 )
{

}
