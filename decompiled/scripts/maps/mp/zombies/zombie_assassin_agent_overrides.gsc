// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

onassassinzombiechooseturn()
{
    var_0 = undefined;
    self._id_1E22 = undefined;
    var_1 = 0.1;
    var_2 = int( var_1 * 20 );

    for (;; wait( var_1 ) )
    {
        if ( maps\mp\agents\humanoid\_humanoid_move::_id_5810() )
            self._id_1E22 = undefined;
        else
        {
            var_3 = nocornerturnassassin();

            if ( isdefined( var_3 ) )
                return var_3;

            var_4 = self _meth_85D6();

            if ( !isdefined( var_4 ) )
                self._id_1E22 = undefined;
            else
            {
                var_5 = var_4["position"];
                var_6 = var_4["angle"];
                var_7 = _func_211( self.origin, var_5 );

                if ( var_7 > _func_0DA( 150 ) )
                {

                }
                else
                {
                    var_10 = !isdefined( self._id_1E22 ) || self._id_1E22._id_266C != var_5 || _func_0AE( _func_0DD( self._id_1E22._id_266F - var_6 ) ) > 20;

                    if ( var_10 )
                    {
                        if ( level._id_AC67 == level._id_AC37 )
                            continue;
                    }

                    if ( var_10 )
                    {
                        level._id_AC67++;
                        self._id_1E22 = spawnstruct();
                        self._id_1E22._id_266C = var_5;
                        self._id_1E22._id_266F = var_6;
                        var_11 = self [[ maps\mp\agents\_agent_utility::_id_0A59( "get_action_params" ) ]]();
                        var_12 = "turn_" + self._id_0108;
                        self._id_1E22._id_6748 = _id_054D::_id_9031( var_12, var_11, var_6 );
                        var_12 = var_12 + "_quick";
                        self._id_1E22._id_789D = _id_054D::_id_9031( var_12, var_11, var_6 );
                    }

                    var_0 = self._id_1E22._id_6748;

                    if ( var_0._id_5811 )
                    {
                        if ( _id_054D::_id_314F( var_5, var_6, var_0 ) )
                            break;
                    }

                    var_0 = self._id_1E22._id_789D;

                    if ( var_0._id_5811 )
                    {
                        if ( _id_054D::_id_314F( var_5, var_6, var_0 ) )
                            break;
                    }
                }
            }
        }
    }

    var_3 = spawnstruct();
    var_3._id_0EE8 = var_0._id_0EE8;
    var_3._id_0873 = var_0._id_0873;
    var_3._id_0EC1 = var_0._id_37E2;
    var_3._id_0EC3 = "code_move";
    var_3._id_6C37 = "face motion";
    return var_3;
}

nocornerturnassassin()
{
    var_0 = 113;
    var_1 = self _meth_83E6();

    if ( var_1 == ( 0, 0, 0 ) )
        return;

    var_2 = self.angles[1];
    var_3 = _func_109( var_1 );
    var_4 = _func_0DD( var_3 - var_2 );

    if ( _func_0AE( var_4 ) < var_0 )
        return;

    var_5 = self [[ maps\mp\agents\_agent_utility::_id_0A59( "get_action_params" ) ]]();
    var_6 = "turn_" + self._id_0108;
    var_7 = maps\mp\agents\_scripted_agent_anim_util::_id_087C( var_6, var_5 );

    if ( !isdefined( var_7 ) )
        return;

    var_8 = self _meth_83DB( var_7 );
    var_9 = maps\mp\agents\_scripted_agent_anim_util::_id_4416( var_4, var_8 );
    var_10 = var_9 == int( var_8 * 0.5 );

    if ( var_10 )
        return;

    var_12 = self _meth_83D9( var_7, var_9 );
    var_13 = self _meth_83D8( var_7, var_9 );
    var_14 = _func_083( var_13 );
    var_15 = length( var_14 );
    var_16 = self _meth_85D5( var_15 );
    var_17 = self _meth_81AB( var_14 );

    if ( vectordot( var_17 - self.origin, var_16 - self.origin ) > 0 )
    {
        var_18 = distance( self.origin, var_16 );
        var_19 = 50;

        if ( var_15 + var_19 > var_18 )
            return;
    }

    var_20 = _func_2E6( var_17, self ) && _func_2DE( self.origin, var_17, self );

    if ( !var_20 )
        return;

    var_22 = spawnstruct();
    var_22._id_0EE8 = var_7;
    var_22._id_0873 = var_6;
    var_22._id_0EC1 = var_9;
    var_22._id_0EC3 = "anim deltas";
    var_22._id_6C37 = "face angle abs";
    var_22._id_6C38 = ( self.angles[0], self.angles[1] + var_4 - _func_084( var_13 ), self.angles[2] );
    return var_22;
}
