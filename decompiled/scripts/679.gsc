// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

init()
{
    _func_13F( "damage_feedback" );
    _func_13F( "damage_feedback_killshot" );
    _id_0321::_id_3615();
    _id_0321::_id_3616();
    common_scripts\utility::_id_0FB2( level.players, ::_id_51A3 );
    common_scripts\utility::_id_0FB2( level.players, _id_0321::_id_401F );
    common_scripts\utility::_id_0FB2( level.players, ::_id_6377 );
}

_id_51A3()
{
    var_0 = 25;
    self._id_4F54 = _func_19B( self );
    self._id_4F54.alignx = "center";
    self._id_4F54.aligny = "middle";
    self._id_4F54._id_00C6 = "center";
    self._id_4F54._id_01CA = "middle";
    self._id_4F54.alpha = 0;
    self._id_4F54.archived = 1;
    self._id_4F54 setshader( "damage_feedback", var_0, var_0 * 2 );
    self._id_4F54._id_AAE4 = var_0 / 2;
    self._id_4F55 = _func_19B( self );
    self._id_4F55.alignx = "center";
    self._id_4F55.aligny = "middle";
    self._id_4F55._id_00C6 = "center";
    self._id_4F55._id_01CA = "middle";
    self._id_4F55.alpha = 0;
    self._id_4F55.archived = 1;
    self._id_4F55 setshader( "damage_feedback_killshot", var_0, var_0 * 2 );
    self._id_4F55._id_AAE4 = var_0 / 2;
}

_id_6377()
{
    _id_0321::_id_0913( ::_id_29C3 );
}

_id_940D()
{
    _id_0321::_id_7C7C( ::_id_29C3 );
}

_id_29C3( var_0, var_1, var_2, var_3, var_4, var_5, var_6, var_7, var_8, var_9 )
{
    var_10 = 0;

    if ( isdefined( self._id_1D79 ) )
    {
        var_11 = [];
        var_11["MOD_PISTOL_BULLET"] = 1;
        var_11["MOD_RIFLE_BULLET"] = 1;

        if ( isdefined( var_11[var_4] ) )
        {
            if ( var_0 <= self._id_1D79 && ( !isdefined( self._id_60B9 ) || !self._id_60B9 || !isdefined( var_9 ) || !issubstr( var_9, "iw5_em1" ) ) )
                return;
        }
    }

    if ( isdefined( self._id_0065 ) && ( self._id_0065 == "head" || self._id_0065 == "helmet" ) )
        var_10 = 1;

    var_1 _id_A102( self, var_10 );
}

_id_A102( var_0, var_1 )
{
    var_2 = undefined;

    if ( isdefined( var_0.team ) )
        var_2 = var_0.team;
    else if ( isdefined( var_0._id_82B2 ) )
        var_2 = var_0._id_82B2;

    if ( !isdefined( var_2 ) )
        return;

    if ( var_2 == "neutral" || isdefined( self.team ) && var_2 == self.team )
        return;

    if ( isdefined( var_0._id_5F6E ) && var_0._id_5F6E )
        return;

    if ( isdefined( var_0._id_480F ) && var_0._id_480F )
        return;

    if ( isdefined( var_0._id_81CE ) && var_0._id_81CE )
        return;

    _id_A104( var_0 );
    _id_A103( var_1, var_0 );
}

_id_A104( var_0 )
{
    if ( !_id_0321::_id_555D() )
        return;

    if ( isdefined( var_0 ) && isdefined( var_0._id_2F76 ) && var_0._id_2F76 )
        return;

    if ( isplayer( self ) )
    {
        var_1 = "SP_hit_alert_npc";

        if ( _func_344( var_1 ) )
        {
            level.player playlocalsound( var_1 );
            return;
        }
    }
    else if ( isplayer( var_0 ) )
    {

    }
}

_id_A103( var_0, var_1, var_2 )
{
    if ( !_id_0321::_id_555C() )
        return;

    if ( !isplayer( self ) )
        return;

    var_3 = 1;

    if ( isdefined( level._id_8CAB._id_90EF ) )
        var_3 = level._id_8CAB._id_90EF;

    var_4 = self._id_4F54;

    if ( isdefined( var_1 ) && ( !isalive( var_1 ) || isdefined( var_2 ) && var_2 ) )
    {
        var_4 = self._id_4F55;
        self._id_4F54.alpha = 0;
        self._id_5A53 = gettime() + var_3 * 1000;
    }
    else if ( isdefined( self._id_5A53 ) && gettime() < self._id_5A53 )
        return;

    var_4.alpha = 1;
    var_4 fadeovertime( var_3 );
    var_4.alpha = 0;
    var_5 = getdvarfloat( "4317" ) * 240;
    var_4.y = var_4._id_AAE4 - int( var_5 );
}
