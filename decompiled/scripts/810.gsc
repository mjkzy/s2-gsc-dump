// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_89B3( var_0 )
{
    var_1 = [];

    if ( isdefined( var_0._id_81C6 ) )
        return level._id_A31E[var_0._id_81C6];

    return var_1;
}

_id_89F0()
{
    var_0 = _id_063F();

    foreach ( var_2 in var_0 )
        var_2 thread _id_A3BA();
}

_id_A3BA()
{
    self endon( "entitydeleted" );

    if ( isdefined( self._id_81E5 ) )
    {
        var_0 = self._id_81E5;

        if ( !isdefined( level._id_A357[var_0] ) )
            level._id_A357[var_0] = [];

        level._id_A357[var_0][level._id_A357[var_0].size] = self;
    }

    if ( isdefined( self._id_814E ) )
        thread _id_02FC::_id_A3BE();

    thread _id_A369();
    self._id_005C = 1;
    self._id_8FB9 = [];

    for (;;)
    {
        var_1 = undefined;
        self waittill( "spawned", var_1 );
        self._id_005C--;

        if ( !isdefined( var_1 ) )
            continue;

        var_1._id_8FB8 = self._id_8FB9;
        var_1._id_0186 = self;
        var_1 thread _id_02FC::_id_7F71();
    }
}

_id_A369()
{
    if ( !isdefined( self._id_82D5 ) )
        return;

    if ( !isdefined( self.script_exploder ) )
        return;

    var_0 = getentarray( self.script_exploder, "script_linkname" );

    if ( var_0.size == 0 )
        return;

    var_1 = var_0[0].targetname;
    var_0 = getentarray( var_1, "targetname" );
    var_2 = undefined;

    foreach ( var_4 in var_0 )
    {
        if ( var_4.classname == "script_origin" )
            var_2 = var_4;

        var_4 _meth_805C();
    }

    foreach ( var_4 in var_0 )
    {
        if ( var_4 != var_2 )
            var_4 _meth_8055( var_2 );
    }

    self waittill( "spawned", var_8 );

    foreach ( var_4 in var_0 )
    {
        var_4 _meth_805B();

        if ( var_4 != var_2 )
            var_4 _meth_8055( var_8 );
    }

    var_8 waittill( "death" );
    common_scripts\utility::_id_0F71( var_0, ::delete );
}

_id_562D()
{
    if ( !isdefined( self.classname ) )
        return 0;

    if ( self.classname == "trigger_multiple" )
        return 1;

    if ( self.classname == "trigger_radius" )
        return 1;

    if ( self.classname == "trigger_lookat" )
        return 1;

    return self.classname == "trigger_disk";
}

_id_9DA7( var_0 )
{
    var_1 = var_0 _id_562D();
    var_0._id_7755 = undefined;

    if ( isdefined( var_0._id_0165 ) && var_0._id_0165 == "trigger_multiple" )
        var_1 = 0;

    var_2 = _id_89B3( var_0 );
    var_3 = isdefined( var_0._id_82DD );
    var_4 = isdefined( var_0._id_82D6 ) && ( _id_55C7( var_0 ) || _id_55C8( var_0 ) );
    var_5 = isdefined( var_0._id_2E6C ) && !( _id_55C7( var_0 ) || _id_55C8( var_0 ) );
    var_6 = 1;

    while ( var_6 )
    {
        var_0 waittill( "trigger", var_7 );

        if ( isdefined( var_0._id_82DF ) )
        {
            if ( !isdefined( var_7._id_82DF ) )
                continue;

            if ( var_7._id_82DF != var_0._id_82DF )
                continue;
        }

        if ( isdefined( var_0._id_3655 ) && !var_0._id_3655 )
            var_0 waittill( "enable" );

        if ( isdefined( var_0._id_81A0 ) )
            common_scripts\utility::flag_set( var_0._id_81A0 );

        if ( isdefined( var_0._id_819B ) )
            common_scripts\utility::_id_3C7B( var_0._id_819B );

        if ( var_4 )
            var_7 thread _id_6EC0( var_0 );
        else if ( var_5 && isdefined( var_7 ) )
            var_7 thread _id_6EBE( var_0 );

        var_0 common_scripts\utility::script_delay();

        if ( var_1 )
            var_6 = 0;

        if ( isdefined( var_0._id_82DA ) )
        {
            if ( !isdefined( level._id_A2FC[var_0._id_82DA] ) )
                level._id_A2FC[var_0._id_82DA] = [];

            common_scripts\utility::_id_0F8A( level._id_A2FC[var_0._id_82DA], _id_0321::_id_2D36 );
        }

        if ( var_3 )
            _id_06CD( var_0._id_82DD );

        if ( var_2.size > 0 && var_1 )
            common_scripts\utility::_id_0F8A( var_2, ::_id_6EC4 );

        if ( isdefined( var_0._id_82DE ) )
        {
            if ( !isdefined( level._id_A3C0[var_0._id_82DE] ) )
                return;

            common_scripts\utility::_id_0F8A( level._id_A3C0[var_0._id_82DE], ::_id_0645 );
        }
    }
}

_id_9DA8( var_0, var_1 )
{
    var_2 = var_0 _id_562D();
    var_0._id_7755 = undefined;

    if ( isdefined( var_0._id_0165 ) && var_0._id_0165 == "trigger_multiple" )
        var_2 = 0;

    var_3 = _id_89B3( var_0 );
    var_4 = isdefined( var_0._id_82DD );
    var_5 = isdefined( var_0._id_82D6 ) && ( _id_55C7( var_0 ) || _id_55C8( var_0 ) );
    var_6 = isdefined( var_0._id_2E6C ) && !( _id_55C7( var_0 ) || _id_55C8( var_0 ) );
    var_7 = 1;

    if ( isdefined( var_0._id_82DF ) )
    {
        if ( !isdefined( var_1._id_82DF ) )
            return;

        if ( var_1._id_82DF != var_0._id_82DF )
            return;
    }

    if ( isdefined( var_0._id_3655 ) && !var_0._id_3655 )
        var_0 waittill( "enable" );

    if ( isdefined( var_0._id_81A0 ) )
        common_scripts\utility::flag_set( var_0._id_81A0 );

    if ( isdefined( var_0._id_819B ) )
        common_scripts\utility::_id_3C7B( var_0._id_819B );

    if ( var_5 )
        var_1 thread _id_6EC0( var_0 );
    else if ( var_6 && isdefined( var_1 ) )
        var_1 thread _id_6EBE( var_0 );

    var_0 common_scripts\utility::script_delay();

    if ( var_2 )
        var_7 = 0;

    if ( isdefined( var_0._id_82DA ) )
    {
        if ( !isdefined( level._id_A2FC[var_0._id_82DA] ) )
            level._id_A2FC[var_0._id_82DA] = [];

        common_scripts\utility::_id_0F8A( level._id_A2FC[var_0._id_82DA], _id_0321::_id_2D36 );
    }

    if ( var_4 )
        _id_06CD( var_0._id_82DD );

    if ( var_3.size > 0 && var_2 )
        common_scripts\utility::_id_0F8A( var_3, ::_id_6EC4 );

    if ( isdefined( var_0._id_82DE ) )
    {
        if ( !isdefined( level._id_A3C0[var_0._id_82DE] ) )
            return;

        common_scripts\utility::_id_0F8A( level._id_A3C0[var_0._id_82DE], ::_id_0645 );
    }
}

_id_6EBF( var_0 )
{
    var_1 = undefined;

    foreach ( var_3 in level._id_A303[var_0._id_82D6] )
    {
        if ( var_3 != var_0 )
        {
            if ( !_id_5741( var_3 ) )
                var_1 = var_3;
        }
    }

    return var_1;
}

_id_6EC0( var_0 )
{
    var_1 = _id_6EBF( var_0 );

    if ( isdefined( var_1 ) )
        thread _id_0767( var_1 );
}

_id_271C( var_0 )
{
    return ( isdefined( self._id_2A80 ) || self.health < self._id_4C17 || var_0._id_8144 == "forced" ) && ( !isdefined( var_0._id_2D8B ) || var_0._id_8144 == "plane" );
}

_id_2719( var_0 )
{
    return isdefined( var_0._id_2D8B ) && var_0._id_2D8B;
}

_id_6EBE( var_0 )
{
    var_1 = _func_1DB( var_0.target, "targetname" );
    var_2 = _id_6EBF( var_1 );

    if ( !isdefined( var_2 ) )
        return;

    if ( var_0._id_2E6C && !isdefined( var_2._id_82D7 ) )
        return;

    if ( isdefined( var_2._id_8144 ) )
    {
        if ( !_id_271C( var_2 ) )
            return;

        self notify( "crashpath", var_2 );
        var_2._id_2D8B = 1;
        self notify( "newpath" );
        _id_06DA( var_0, var_2 );
        return;
    }
    else
    {
        if ( _id_2719( var_2 ) )
            return;

        if ( isdefined( var_2._id_82D7 ) )
        {
            if ( !isdefined( self._id_82D7 ) )
                return;

            if ( var_2._id_82D7 != self._id_82D7 )
                return;
        }

        self notify( "newpath" );
        _id_06DA( var_1, var_2 );
        thread _id_2E6B( var_2 );

        if ( !_id_5741( var_1 ) && !( isdefined( var_0._id_8304 ) && var_0._id_8304 ) )
            var_0._id_2E6C = 1;

        self._id_1146 = var_2;
        thread _id_0767();

        if ( self _meth_8226() && isdefined( var_1._id_82BD ) )
            thread _id_7E48( var_1 );

        return;
    }
}

_id_7E48( var_0 )
{
    self endon( "death" );
    var_0 waittillmatch( "trigger", self );
    _id_7E49( var_0 );
}

_id_7E49( var_0 )
{
    if ( !isdefined( var_0 ) || !isdefined( var_0._id_82BD ) )
        return;

    self._id_01C7 = var_0._id_82BD;

    if ( self._id_01C7 == "forward" )
        _id_AA12( 1 );
    else
        _id_AA12( 0 );
}

_id_06DA( var_0, var_1 )
{
    self _meth_827D( var_0, var_1 );
}

_id_2E6B( var_0 )
{
    self endon( "death" );
    self._id_2E6D = var_0;
    var_0 waittillmatch( "trigger", self );
    self._id_2E6D = undefined;
}

_id_A35C( var_0, var_1 )
{
    if ( isdefined( var_0._id_0164 ) )
        level._id_A368 = _id_0F6E( level._id_A368, var_0._id_0164, var_0 );

    if ( isdefined( var_0._id_82DE ) )
        level._id_A3C0 = _id_0F6E( level._id_A3C0, var_0._id_82DE, var_0 );

    if ( isdefined( var_0._id_82DA ) )
        level._id_A2FC = _id_0F6E( level._id_A2FC, var_0._id_82DA, var_0 );
}

_id_8F83( var_0 )
{
    var_1 = [];
    var_2 = common_scripts\utility::_id_3798( "no_riders_until_unload" );

    foreach ( var_4 in var_0 )
    {
        var_4._id_005C = 1;
        var_5 = 0;

        if ( isdefined( var_4._id_8173 ) )
        {
            var_5 = 1;
            var_6 = _id_0321::_id_3441( var_4 );
            var_6 _id_02B1::_id_3416();
        }
        else
        {
            var_7 = isdefined( var_4._id_82A2 ) && common_scripts\utility::_id_3C77( "stealth_enabled" );
            var_8 = var_4;
            var_6 = var_8 _meth_808E( var_7 );
        }

        if ( !var_5 && !isalive( var_6 ) )
            continue;

        var_1[var_1.size] = var_6;
    }

    var_1 = _id_7CA7( var_1 );
    return var_1;
}

_id_7CA7( var_0 )
{
    var_1 = [];

    foreach ( var_3 in var_0 )
    {
        if ( !_id_0ADA( var_3 ) )
            continue;

        var_1[var_1.size] = var_3;
    }

    return var_1;
}

_id_0ADA( var_0 )
{
    if ( isalive( var_0 ) )
        return 1;

    if ( !isdefined( var_0 ) )
        return 0;

    if ( !isdefined( var_0.classname ) )
        return 0;

    return var_0.classname == "script_model";
}

_id_8FBD()
{
    if ( common_scripts\utility::_id_3798( "no_riders_until_unload" ) && !common_scripts\utility::_id_3794( "no_riders_until_unload" ) )
        return [];

    var_0 = _id_43BB();

    if ( !var_0.size )
        return [];

    var_1 = [];
    var_2 = _id_8F83( var_0 );
    var_2 = common_scripts\utility::_id_0F73( var_2, _id_43BA() );
    var_2 = _id_8F1E( var_2 );

    foreach ( var_4 in var_2 )
        thread _id_0324::_id_4904( var_4 );

    return var_2;
}

_id_9013( var_0 )
{
    if ( !isdefined( var_0 ) )
        return _id_8FBD();

    var_1 = _id_43BB();

    if ( !var_1.size )
        return [];

    var_2 = [];
    var_3 = self.classname;

    if ( isdefined( level._id_A3E4[var_3] ) && isdefined( level._id_A3E4[var_3][var_0] ) )
    {
        var_4 = level._id_A3E4[var_3][var_0];

        foreach ( var_6 in var_4 )
            var_2[var_2.size] = var_1[var_6];

        var_8 = _id_8F83( var_2 );

        for ( var_9 = 0; var_9 < var_4.size; var_9++ )
            var_8[var_9]._id_829B = var_4[var_9];

        var_8 = common_scripts\utility::_id_0F73( var_8, _id_43BA() );
        var_8 = _id_8F1E( var_8 );

        foreach ( var_11 in var_8 )
            thread _id_0324::_id_4904( var_11 );

        return var_8;
    }
    else
        return _id_8FBD();
}

_id_8F1E( var_0 )
{
    var_1 = [];
    var_2 = [];

    foreach ( var_4 in var_0 )
    {
        if ( isdefined( var_4._id_829B ) )
        {
            var_1[var_1.size] = var_4;
            continue;
        }

        var_2[var_2.size] = var_4;
    }

    return common_scripts\utility::_id_0F73( var_1, var_2 );
}

_id_8845( var_0 )
{
    var_1 = _func_1DB( var_0.targetname, "target" );

    if ( !isdefined( var_1 ) )
        return;

    var_1._id_2E6C = 0;
    _id_0957( var_1 );
}

_id_9E99()
{
    var_0 = _id_0324::_id_43B0();

    foreach ( var_3, var_2 in self._id_7E77 )
    {
        if ( !isalive( var_2 ) )
            continue;

        if ( isdefined( var_0[var_2._id_A390] ) )
            self._id_7E77[var_3] = _id_0324::_id_48F6( var_2, var_2._id_A390 );
    }
}

_id_0957( var_0 )
{
    if ( isdefined( var_0._id_7755 ) )
        return;

    level._id_A396[level._id_A396.size] = var_0;
    var_0._id_7755 = 1;
}

_id_5741( var_0 )
{
    if ( !isdefined( var_0.target ) )
        return 1;

    if ( !isdefined( _func_1DB( var_0.target, "targetname" ) ) && !isdefined( _id_43C5( var_0.target ) ) )
        return 1;

    return 0;
}

_id_4286( var_0 )
{
    var_1 = ::_id_41A7;

    if ( _id_0666() && isdefined( var_0.target ) )
    {
        if ( isdefined( _id_41A3( var_0.target ) ) )
            var_1 = ::_id_41A3;

        if ( isdefined( _id_41A5( var_0.target ) ) )
            var_1 = ::_id_41A5;
    }

    return var_1;
}

_id_4287( var_0 )
{
    var_1 = ::_id_41A8;

    if ( _id_0666() && isdefined( var_0.target ) )
    {

    }

    return var_1;
}

_id_6715( var_0, var_1, var_2 )
{
    if ( self._id_1146 == var_0 && !isdefined( var_1 ) )
    {
        self notify( "node_wait_terminated" );
        waittillframeend;
        return;
    }

    if ( isdefined( self._id_A01E ) )
        var_3 = "node_wait_triggered" + self._id_A01E;
    else
        var_3 = "node_wait_triggered";

    if ( !isdefined( var_0._id_9DBB ) || var_0._id_9DBB != gettime() )
    {
        var_4 = spawnstruct();
        _id_A674( var_4, var_3, var_0, var_2 );
        var_4 waittill( var_3 );
    }

    var_0._id_9DBB = undefined;
}

_id_A674( var_0, var_1, var_2, var_3 )
{
    var_4 = 0;

    for ( var_5 = var_2; isdefined( var_2 ) && var_4 < 3; var_2 = [[ var_3 ]]( var_2.target ) )
    {
        var_4++;
        thread _id_6716( var_0, var_1, var_2 );

        if ( !isdefined( var_2.target ) )
            return;
    }
}

_id_6716( var_0, var_1, var_2 )
{
    self endon( "newpath" );
    self endon( "death" );
    var_0 endon( var_1 );
    var_2 waittill( "trigger" );
    var_2._id_9DBB = gettime();
    waittillframeend;
    var_0 notify( var_1 );
}

_id_A383( var_0 )
{
    self notify( "newpath" );

    if ( isdefined( var_0 ) )
        self._id_1146 = var_0;

    var_1 = self._id_1146;
    self._id_2944 = self._id_1146;

    if ( !isdefined( var_1 ) )
        return;

    self endon( "newpath" );
    self endon( "death" );
    var_2 = var_1;
    var_3 = undefined;
    var_4 = var_1;
    var_5 = _id_4286( var_1 );
    var_6 = _id_4287( var_1 );

    if ( self._id_01C1 == "reverse" )
        var_7 = var_6;
    else
        var_7 = var_5;

    while ( isdefined( var_4 ) )
    {
        _id_6715( var_4, var_3, var_7 );

        if ( !isdefined( self ) )
            return;

        if ( isdefined( var_4._id_6C0E ) )
            level thread _id_9DA8( var_4, self );

        self._id_2944 = var_4;

        if ( isdefined( var_4._id_4001 ) && !var_4._id_4001 )
            thread _id_6EC5( var_4 );

        if ( isdefined( var_4._id_0165 ) )
        {
            self notify( var_4._id_0165 );
            self notify( "noteworthy", var_4._id_0165 );
        }

        waittillframeend;

        if ( !isdefined( self ) )
            return;

        if ( isdefined( var_4._id_8272 ) )
        {
            var_4._id_8186 = var_4._id_8272;
            var_4._id_8272 = undefined;
        }

        if ( isdefined( var_4._id_8186 ) )
        {
            var_8 = var_4._id_8187;

            if ( isdefined( var_8 ) )
                level _id_0321::_id_2CED( var_8, common_scripts\_exploder::exploder, var_4._id_8186 );
            else
                level common_scripts\_exploder::exploder( var_4._id_8186 );
        }

        if ( isdefined( var_4._id_81A0 ) )
            common_scripts\utility::flag_set( var_4._id_81A0 );

        if ( isdefined( var_4._id_8183 ) )
            common_scripts\utility::_id_379A( var_4._id_8183 );

        if ( isdefined( var_4._id_8182 ) )
            common_scripts\utility::_id_3796( var_4._id_8182 );

        if ( isdefined( var_4._id_819B ) )
            common_scripts\utility::_id_3C7B( var_4._id_819B );

        if ( isdefined( var_4._id_0165 ) )
        {
            if ( var_4._id_0165 == "kill" )
                _id_062A();

            if ( var_4._id_0165 == "godon" )
                self._id_480F = 1;

            if ( var_4._id_0165 == "godoff" )
                self._id_480F = 0;

            if ( var_4._id_0165 == "deleteme" )
            {
                level thread _id_0321::_id_2D36( self );
                return;
            }

            if ( var_4._id_0165 == "engineoff" )
                self _meth_828D();
        }

        if ( isdefined( var_4._id_8145 ) )
            self._id_8145 = var_4._id_8145;

        if ( isdefined( var_4._id_8121 ) )
            self._id_8121 = var_4._id_8121;

        var_4 _id_4A16( self, 1 );

        if ( isdefined( var_4._id_82B2 ) )
            self._id_82B2 = var_4._id_82B2;

        if ( isdefined( var_4._id_82C1 ) )
            self notify( "turning", var_4._id_82C1 );

        if ( isdefined( var_4._id_8150 ) )
        {
            if ( var_4._id_8150 == 0 )
                thread _id_2AAB();
            else
                thread _id_2AAC();
        }

        if ( isdefined( var_4._id_82D4 ) )
        {
            if ( isdefined( var_4._id_8260 ) && var_4._id_8260 == "queue" )
                self._id_7889 = 1;
        }

        if ( isdefined( var_4._id_82EA ) )
            _id_AA12( var_4._id_82EA );

        if ( _id_A3B3( ::_id_6715, var_4 ) )
            thread _id_A034( var_4 );

        if ( isdefined( var_4._id_812B ) )
            self._id_01C0 = var_4._id_812B;

        if ( isdefined( var_4._id_8265 ) )
            self._id_01C3 = var_4._id_8265;

        if ( isdefined( var_4._id_8262 ) )
            self._id_01C1 = var_4._id_8262;

        if ( isdefined( var_4._id_818D ) )
        {
            var_9 = _func_1DB( var_4._id_818D, "targetname" );

            if ( isdefined( var_9 ) )
            {
                var_10 = 1;

                if ( isdefined( var_4._id_818C ) )
                    var_10 = var_4._id_818C;

                self _meth_85D8( var_9.origin, var_10 );

                while ( self _meth_85D9() )
                    waitframe();
            }
        }

        if ( isdefined( var_4._id_8184 ) )
        {
            var_11 = 35;

            if ( isdefined( var_4._id_8151 ) )
                var_11 = var_4._id_8151;

            self _meth_8280( 0, var_11 );
            common_scripts\utility::_id_379C( var_4._id_8184 );

            if ( !isdefined( self ) )
                return;

            var_12 = 60;

            if ( isdefined( var_4.script_accel ) )
                var_12 = var_4.script_accel;

            self _meth_8293( var_12 );
        }

        if ( isdefined( var_4.script_delay ) )
        {
            if ( _id_5741( var_4 ) )
                var_4 common_scripts\utility::script_delay();
            else
            {
                var_11 = 35;

                if ( isdefined( var_4._id_8151 ) )
                    var_11 = var_4._id_8151;

                self _meth_8280( 0, var_11 );

                if ( isdefined( var_4.target ) )
                    thread _id_6CCD( [[ var_7 ]]( var_4.target ) );

                var_4 common_scripts\utility::script_delay();
                self notify( "delay_passed" );
                var_12 = 60;

                if ( isdefined( var_4.script_accel ) )
                    var_12 = var_4.script_accel;

                self _meth_8293( var_12 );
            }
        }

        if ( isdefined( var_4._id_82BD ) )
            _id_7E49( var_4 );

        if ( isdefined( var_4._id_81A3 ) )
        {
            var_13 = 0;

            if ( !common_scripts\utility::_id_3C77( var_4._id_81A3 ) || isdefined( var_4._id_8155 ) )
            {
                var_13 = 1;
                var_12 = 5;
                var_11 = 35;

                if ( isdefined( var_4.script_accel ) )
                    var_12 = var_4.script_accel;

                if ( isdefined( var_4._id_8151 ) )
                    var_11 = var_4._id_8151;

                _id_076A( "script_flag_wait_" + var_4._id_81A3, var_12, var_11 );
                thread _id_6CCD( [[ var_7 ]]( var_4.target ) );
            }

            common_scripts\utility::_id_3C9F( var_4._id_81A3 );

            if ( !isdefined( self ) )
                return;

            if ( isdefined( var_4._id_8155 ) )
            {
                wait( var_4._id_8155 );

                if ( !isdefined( self ) )
                    return;
            }

            var_12 = 10;

            if ( isdefined( var_4.script_accel ) )
                var_12 = var_4.script_accel;

            if ( var_13 )
                _id_0768( "script_flag_wait_" + var_4._id_81A3 );

            self notify( "delay_passed" );
        }

        if ( isdefined( self._id_8519 ) )
        {
            self._id_8519 = undefined;
            self _meth_8261();
        }

        if ( isdefined( var_4._id_82D1 ) )
            thread _id_5D75( var_4._id_82D1 );

        if ( isdefined( var_4._id_82D2 ) )
            thread _id_5D77( var_4._id_82D2 );

        if ( isdefined( var_4._id_81AD ) )
            thread _id_A3A6( var_4._id_81AD );

        var_3 = var_4;

        if ( !isdefined( var_4.target ) )
            break;

        if ( self._id_01C1 == "reverse" )
            var_7 = var_6;
        else
            var_7 = var_5;

        var_4 = [[ var_7 ]]( var_4.target );

        if ( !isdefined( var_4 ) )
        {
            var_4 = var_3;
            break;
        }
        else if ( _id_5741( var_4 ) || isdefined( var_4._id_82CA ) )
        {
            var_14 = max( 0.01, length( self _meth_8289() ) );
            var_15 = distance( self.origin, var_4.origin );
            var_16 = max( 0.01, var_15 / var_14 );
            self notify( "about_to_stop", var_16 );
        }
    }

    if ( isdefined( var_4._id_81E9 ) )
        thread _id_0766();

    self notify( "reached_dynamic_path_end" );

    if ( isdefined( self._id_82D3 ) )
    {
        self notify( "delete" );
        waittillframeend;
        self delete();
    }
    else
        thread _id_4819( var_4 );
}

_id_4819( var_0 )
{
    waittillframeend;

    if ( isdefined( var_0 ) && isdefined( var_0.script_exploder ) )
    {
        var_1 = _func_1DC( var_0.script_exploder, "script_linkname" );

        if ( isdefined( var_1 ) && isdefined( var_1[0] ) )
        {
            thread _id_0767( var_1[0] );
            self _meth_827C( var_1[0] );
        }
    }
}

_id_A382( var_0, var_1, var_2 )
{
    self notify( "newpath" );
    self endon( "newpath" );
    self endon( "death" );

    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( isdefined( var_0 ) )
        self._id_1146 = var_0;

    var_3 = self._id_1146;
    self._id_2944 = self._id_1146;

    if ( !isdefined( var_3 ) )
        return;

    var_4 = var_3;

    if ( var_1 )
        self waittill( "start_dynamicpath" );

    if ( isdefined( var_2 ) )
    {
        var_5 = spawnstruct();
        var_5.origin = _id_0321::_id_098D( self.origin, var_2 );
        _id_4C8D( var_5, undefined );
    }

    var_6 = undefined;
    var_7 = var_3;
    var_8 = _id_4286( var_3 );

    while ( isdefined( var_7 ) )
    {
        if ( isdefined( var_7.script_exploder ) )
            _id_8518( var_7 );

        _id_4C8D( var_7, var_6, var_2 );

        if ( !isdefined( self ) )
            return;

        self._id_2944 = var_7;

        if ( isdefined( var_7._id_4001 ) && !var_7._id_4001 )
            thread _id_6EC5( var_7 );

        var_7 notify( "trigger", self );

        if ( isdefined( var_7._id_81D6 ) )
        {
            self _meth_8295( var_7._id_81D6 );

            if ( var_7._id_81D6 == "faster" )
                self _meth_8296( 25, 50 );
        }

        if ( isdefined( var_7._id_0165 ) )
        {
            self notify( var_7._id_0165 );
            self notify( "noteworthy", var_7._id_0165 );
        }

        waittillframeend;

        if ( !isdefined( self ) )
            return;

        if ( isdefined( var_7._id_8272 ) )
        {
            var_7._id_8186 = var_7._id_8272;
            var_7._id_8272 = undefined;
        }

        if ( isdefined( var_7._id_8186 ) )
        {
            var_9 = var_7._id_8187;

            if ( isdefined( var_9 ) )
                level _id_0321::_id_2CED( var_9, common_scripts\_exploder::exploder, var_7._id_8186 );
            else
                level common_scripts\_exploder::exploder( var_7._id_8186 );
        }

        if ( isdefined( var_7._id_81A0 ) )
            common_scripts\utility::flag_set( var_7._id_81A0 );

        if ( isdefined( var_7._id_8183 ) )
            common_scripts\utility::_id_379A( var_7._id_8183 );

        if ( isdefined( var_7._id_8182 ) )
            common_scripts\utility::_id_3796( var_7._id_8182 );

        if ( isdefined( var_7._id_819B ) )
            common_scripts\utility::_id_3C7B( var_7._id_819B );

        if ( isdefined( var_7._id_0165 ) )
        {
            if ( var_7._id_0165 == "kill" )
                _id_062A();

            if ( var_7._id_0165 == "godon" )
                self._id_480F = 1;

            if ( var_7._id_0165 == "godoff" )
                self._id_480F = 0;

            if ( var_7._id_0165 == "deleteme" )
            {
                level thread _id_0321::_id_2D36( self );
                return;
            }

            if ( var_7._id_0165 == "engineoff" )
                self _meth_828D();
        }

        if ( isdefined( var_7._id_8145 ) )
            self._id_8145 = var_7._id_8145;

        if ( isdefined( var_7._id_8121 ) )
            self._id_8121 = var_7._id_8121;

        var_7 _id_4A16( self, 1 );

        if ( isdefined( var_7._id_82B2 ) )
            self._id_82B2 = var_7._id_82B2;

        if ( isdefined( var_7._id_82C1 ) )
            self notify( "turning", var_7._id_82C1 );

        if ( isdefined( var_7._id_8150 ) )
        {
            if ( var_7._id_8150 == 0 )
                thread _id_2AAB();
            else
                thread _id_2AAC();
        }

        if ( isdefined( var_7._id_82D4 ) )
        {
            if ( isdefined( var_7._id_8260 ) && var_7._id_8260 == "queue" )
                self._id_7889 = 1;
        }

        if ( isdefined( var_7._id_82EA ) )
            _id_AA12( var_7._id_82EA );

        if ( _id_A3B3( ::_id_4C8D, var_7 ) )
            thread _id_A034( var_7 );

        if ( self _meth_8226() )
        {
            if ( isdefined( var_7._id_82BD ) )
                _id_7E49( var_7 );

            if ( isdefined( var_7._id_8265 ) )
                self._id_01C3 = var_7._id_8265;
        }

        if ( isdefined( var_7._id_81A3 ) )
        {
            common_scripts\utility::_id_3C9F( var_7._id_81A3 );

            if ( isdefined( var_7._id_8155 ) )
                wait( var_7._id_8155 );

            self notify( "delay_passed" );
        }

        if ( isdefined( self._id_8519 ) )
        {
            self._id_8519 = undefined;
            self _meth_8261();
        }

        if ( isdefined( var_7._id_82D1 ) )
            thread _id_5D75( var_7._id_82D1 );

        if ( isdefined( var_7._id_82D2 ) )
            thread _id_5D77( var_7._id_82D2 );

        if ( isdefined( var_7._id_81AD ) )
            thread _id_A3A6( var_7._id_81AD );

        var_6 = var_7;

        if ( !isdefined( var_7.target ) )
            break;

        var_7 = [[ var_8 ]]( var_7.target );

        if ( !isdefined( var_7 ) )
        {
            var_7 = var_6;
            break;
        }
    }

    if ( isdefined( var_7._id_81E9 ) )
        thread _id_0766();

    self notify( "reached_dynamic_path_end" );

    if ( isdefined( self._id_82D3 ) )
        self delete();
}

_id_A3B3( var_0, var_1 )
{
    if ( isdefined( var_1._id_82CA ) && _id_0328::_id_5648() )
        return 1;

    if ( var_0 != ::_id_6715 )
        return 0;

    if ( !_id_5741( var_1 ) )
        return 0;

    if ( isdefined( self._id_3250 ) )
        return 0;

    if ( self._id_01C8 == "empty" )
        return 0;

    return !_id_5604();
}

_id_6CCD( var_0 )
{

}

_id_5604()
{
    if ( !isdefined( self._id_82D3 ) )
        return 0;

    return self._id_82D3;
}

_id_4C8D( var_0, var_1, var_2 )
{
    self endon( "newpath" );

    if ( isdefined( var_0._id_82CA ) && isdefined( self._id_3A59 ) )
    {
        self notify( "about_to_unload" );
        var_0.radius = 2;

        if ( isdefined( var_0._id_487B ) )
            var_0.origin = var_0._id_487B + ( 0, 0, self._id_3A59 );
        else
        {
            var_3 = _id_0321::_id_4883( var_0.origin ) + ( 0, 0, self._id_3A59 );

            if ( var_3[2] > var_0.origin[2] - 2000 )
                var_0.origin = _id_0321::_id_4883( var_0.origin ) + ( 0, 0, self._id_3A59 );
        }

        self _meth_824A( 0, 0, 0 );
    }

    if ( isdefined( var_0._id_82CA ) && isdefined( self._id_6E52 ) )
    {
        var_0.radius = 100;

        if ( isdefined( var_0._id_487B ) )
            var_0.origin = var_0._id_487B + ( 0, 0, self._id_3498 );
        else
            var_0.origin = _id_0321::_id_4883( var_0.origin ) + ( 0, 0, self._id_3498 );
    }

    if ( isdefined( var_1 ) )
    {
        var_4 = var_1._id_80FD;
        var_5 = var_1._id_018A;
        var_6 = var_1.script_accel;
        var_7 = var_1._id_8151;
        var_8 = var_1._id_8120;
    }
    else
    {
        var_4 = undefined;
        var_5 = undefined;
        var_6 = undefined;
        var_7 = undefined;
        var_8 = undefined;
    }

    var_9 = isdefined( var_0._id_82A7 ) && var_0._id_82A7;
    var_10 = isdefined( var_0._id_82CA );
    var_11 = isdefined( var_0._id_81A3 ) && !common_scripts\utility::_id_3C77( var_0._id_81A3 );
    var_12 = !isdefined( var_0.target );
    var_13 = isdefined( var_0.script_delay );

    if ( isdefined( var_0.angles ) )
        var_14 = var_0.angles[1];
    else
        var_14 = 0;

    if ( self.health <= 0 )
        return;

    var_15 = var_0.origin;

    if ( isdefined( var_2 ) )
        var_15 = _id_0321::_id_098D( var_15, var_2 );

    if ( isdefined( self._id_4C9B ) )
        var_15 = ( var_15[0], var_15[1], self._id_4C9B );

    self _meth_825A( var_15, var_5, var_6, var_7, var_0._id_81CD, var_0._id_8108, var_14, var_4, var_13, var_9, var_10, var_11, var_12, var_8 );

    if ( isdefined( var_0.radius ) )
    {
        self _meth_8254( var_0.radius );
        common_scripts\utility::_id_A70A( "near_goal", "goal" );
    }
    else
        self waittill( "goal" );

    if ( isdefined( self._id_6C0E ) )
        level thread _id_9DA8( var_0, self );

    if ( isdefined( var_0._id_8197 ) )
    {
        if ( !isdefined( level._id_4C97 ) )
        {

        }

        thread [[ level._id_4C97 ]]( var_0 );
    }

    var_0 common_scripts\utility::script_delay();

    if ( isdefined( self._id_6EC6 ) )
        _id_0321::_id_2D4F( var_0 );
}

_id_6EC4( var_0 )
{
    var_0._id_4001 = 1;
    var_0 notify( "gate opened" );
}

_id_6EC5( var_0 )
{
    self endon( "death" );
    self._id_A6E9 = 1;
    _id_076A( "path_gate_wait_till_open", 5, 15 );
    var_0 waittill( "gate opened" );
    self._id_A6E9 = 0;

    if ( self.health > 0 )
    {
        self endon( "death" );

        if ( isdefined( self._id_A6E9 ) && self._id_A6E9 )
            return;

        _id_0768( "path_gate_wait_till_open" );
    }
}

_id_7CC4()
{
    waitframe();
    self._id_A3BB = undefined;
}

#using_animtree("vehicles");

_id_A346( var_0 )
{
    var_0 _meth_810F( #animtree );
    var_1 = var_0.classname;

    if ( isdefined( level._id_A341[var_1] ) )
    {
        foreach ( var_3 in level._id_A341[var_1] )
            var_0 _meth_8050( var_3 );
    }

    if ( var_0._id_01C8 == "empty" )
    {
        var_0 thread _id_45DA();
        return;
    }

    var_0 _id_0321::_id_8402();

    if ( !isdefined( var_0._id_6297 ) )
        var_0._id_6297 = 0;

    var_5 = var_0._id_01C8;
    var_0 _id_A35D();
    var_0 _id_A3AD();
    var_0._id_299C = [];

    if ( !isdefined( level._id_A3F5[var_0._id_01C8][var_0.classname] ) )
    {

    }

    self._id_33F5 = [];

    if ( !isdefined( level._id_A36E ) )
        level._id_A36E = [];

    if ( !isdefined( level._id_A36F ) )
        level._id_A36F = [];

    var_6 = 0;

    if ( var_6 )
    {
        if ( !isdefined( level._id_A36E[var_0.classname] ) )
        {
            [var_8, var_9] = _id_032E::_id_2BB7();
            level._id_A36E[var_0.classname] = var_8;
            level._id_A36F[var_0.classname] = var_9;
        }
    }

    if ( isdefined( level._id_A36E ) && isdefined( level._id_A36E[var_0.classname] ) )
        var_0 _id_032E::_id_8963();

    var_0 _id_032B::_id_51B2();
    var_10 = 0;

    if ( var_10 )
        var_0 _id_032B::_id_51B3();

    var_0 thread [[ level._id_A3F5[var_0._id_01C8][var_0.classname] ]]();
    var_0._id_7E78 = 1;

    if ( var_0 _meth_8562() )
        setdvarifuninitialized( "scrVeh_allow_inplace_dismount", 1 );

    var_0 thread _id_0331::_id_A2CF();
    var_0 thread _id_5F90();
    var_0 thread _id_0323::_id_A300();

    if ( !isdefined( var_0._id_811E ) )
        var_0._id_811E = 0;

    var_0 common_scripts\utility::_id_3799( "unloaded" );
    var_0 common_scripts\utility::_id_3799( "loaded" );
    var_0._id_7E77 = [];
    var_0._id_A037 = [];
    var_0._id_A02F = "default";
    var_0._id_3A5A = [];

    if ( isdefined( level._id_A2DD ) && isdefined( level._id_A2DD[var_1] ) )
    {
        var_11 = level._id_A2DD[var_1];
        var_12 = getarraykeys( var_11 );

        foreach ( var_14 in var_12 )
        {
            var_0._id_3A5A[var_14] = undefined;
            var_0._id_3A5B[var_14] = 0;
        }
    }

    var_0 thread _id_A2DF();

    if ( isdefined( var_0._id_82D2 ) )
        var_0 thread _id_5D77( var_0._id_82D2 );

    if ( isdefined( var_0._id_81CE ) )
        var_0._id_480F = 1;

    if ( !var_0 _id_56AA() || var_0 _id_56AB() )
        var_0 thread _id_3EC8();

    var_0 thread _id_0324::_id_4996();
    var_0 thread _id_0326::_id_8414();

    if ( isdefined( var_0._id_81B6 ) )
        var_0 _meth_8252( var_0._id_81B6, &"" );

    if ( !var_0 _id_56AA() )
        var_0 thread _id_A335();

    if ( isdefined( var_0._id_8171 ) )
        var_0._id_3250 = 1;

    if ( !var_0 _id_56AA() )
        var_0 thread _id_A3AF();

    if ( isdefined( var_0._id_814E ) )
        var_0 thread _id_02FC::_id_A2F7();

    _id_A35C( var_0 );

    if ( isdefined( var_0._id_82B2 ) )
        var_0 _meth_8253( var_0._id_82B2 );

    if ( !var_0 _id_56AA() )
        var_0 thread _id_2FC0();

    var_0 thread _id_45DA();

    if ( !var_0 _id_56AA() )
        var_0 thread _id_6156();

    if ( isdefined( level._id_A3FC ) )
        level thread [[ level._id_A3FC ]]( var_0 );

    if ( var_0 _meth_8226() )
    {
        if ( isdefined( var_0._id_8265 ) )
            var_0._id_01C3 = var_0._id_8265;
    }

    var_0 thread _id_0676();
    var_0 thread _id_032F::_id_89EA();
    var_0 _id_8FBD();
    var_0 thread _id_A351();

    if ( isdefined( level._id_A2EC ) && isdefined( level._id_A2EC[var_0.classname] ) )
        var_0 _id_0321::_id_0913( ::_id_29C9 );

    var_0 _id_0F2C();
    var_0 thread _id_4A97();
    var_0 thread _id_0E95();
    var_0 thread _id_A3A1();

    if ( var_0 _meth_85C3() != "none" )
        var_0 thread _id_039B::_id_4A46();
}

_id_5653()
{
    if ( isdefined( self._id_931A ) )
    {
        if ( self._id_931A == 1 )
            return 1;
    }

    return 0;
}

_id_5652()
{
    if ( isdefined( self._id_931A ) )
    {
        if ( self._id_931A == 2 )
            return 1;
    }

    return 0;
}

_id_5651()
{
    if ( isdefined( self._id_931A ) )
    {
        if ( self._id_931A == 1 )
        {
            if ( isdefined( level._id_A344[self.classname] ) )
                return 1;
            else
                return 0;
        }
        else if ( self._id_931A == 2 )
        {
            if ( isdefined( level._id_A30A[self.classname] ) )
                return 1;
            else
                return 0;
        }
    }

    return 0;
}

_id_4A97()
{
    self endon( "death" );
    waitframe();

    while ( isdefined( self._id_059B ) && self._id_059B > 0 )
        waitframe();

    if ( self _meth_8283() < 1 && _id_0328::_id_5649() )
    {
        self._id_931A = 1;
        thread _id_30DA();
    }
    else
    {
        self._id_931A = 2;
        thread _id_30AB();
    }

    for (;;)
    {
        switch ( self._id_931A )
        {
            case 1:
                if ( !_id_0328::_id_5649( undefined, undefined, 0 ) || self _meth_8283() > 0 )
                {
                    self._id_931A = 2;

                    if ( self _meth_8564() == "jetbike" )
                    {
                        var_0 = self _meth_8251();

                        if ( !isdefined( var_0 ) || !isplayer( var_0 ) )
                            thread _id_30AB();
                    }
                    else
                        thread _id_30AB();
                }

                break;
            case 2:
                if ( self _meth_8283() < 1 && _id_0328::_id_5649() && _id_0328::_id_5650() )
                {
                    self._id_931A = 1;
                    thread _id_30DA();
                }

                break;
        }

        waitframe();
    }
}

_id_30DA()
{
    self notify( "parked" );
    thread _id_5047();
}

_id_30AB()
{
    var_0 = self _meth_8251();
    var_1 = isdefined( var_0 ) && isplayer( var_0 );
    self notify( "drive" );
    thread _id_5048();
    thread _id_74E4();
    thread _id_74E3();

    if ( isdefined( self._id_826A ) && self._id_826A )
        thread _id_0321::_id_6FA8();

    thread _id_A3D2();

    if ( self _meth_8564() == "offroad" && var_1 )
        thread _id_A309();

    if ( isdefined( level._id_50A3 ) )
        var_2 = level._id_50A3;
    else
        var_2 = 0;

    if ( _id_4B6C() && !var_2 )
        thread _id_0B7E();
}

_id_56AB()
{
    return isdefined( level._id_2133 ) && level._id_2133;
}

_id_59FC( var_0, var_1 )
{
    if ( !isdefined( level._id_A2F4 ) || !isdefined( level._id_A2F4[var_0] ) )
        return;

    if ( !isdefined( var_1 ) )
        var_1 = self;

    if ( isdefined( self._id_2A9F ) )
        var_2 = self._id_2A9F;
    else
        var_2 = level._id_A2F4[var_0]._id_607B;

    if ( isdefined( self._id_2AA0 ) )
        var_3 = self._id_2AA0;
    else
        var_3 = level._id_A2F4[var_0]._id_61BD;

    if ( isdefined( level._id_A2F4[var_0]._id_2CAC ) )
        wait( level._id_A2F4[var_0]._id_2CAC );

    if ( !isdefined( self ) )
        return;

    if ( level._id_A2F4[var_0]._id_176E )
        level.player _meth_812D( 0 );

    self _meth_81D5( self.origin + level._id_A2F4[var_0]._id_6A15, level._id_A2F4[var_0]._id_7A63, var_2, var_3, var_1 );

    if ( level._id_A2F4[var_0]._id_176E )
        level.player _meth_812D( 1 );
}

_id_A353( var_0, var_1 )
{
    var_2 = self._id_01C8;
    var_3 = self.classname;
    var_4 = self.model;
    var_5 = self.targetname;
    thread _id_59FC( var_3, var_0 );
    thread _id_59F6( var_3 );
    thread _id_5A12( var_3 );
    _id_0324::_id_2D02();

    if ( isdefined( level._id_A2F8[var_3] ) )
        thread _id_8458( level._id_A2F8[var_3], level._id_A2F9[var_3] );
    else if ( isdefined( level._id_A2F8[var_4] ) )
        thread _id_8458( level._id_A2F8[var_4], level._id_A2F9[var_4] );

    var_6 = _id_A3B1( var_4, var_0, var_1 );
    thread _id_59FD( var_3 );
    thread _id_066A( var_4, var_6 );

    if ( self._id_003B == "script_vehicle" )
        thread _id_5A11( var_3 );

    return var_6;
}

_id_A3D6( var_0 )
{
    if ( isdefined( var_0 ) )
    {
        var_0 _meth_80B3();
        var_0 delete();
    }
}

_id_A31B()
{
    if ( isdefined( self ) )
    {
        if ( isdefined( self._id_615C ) )
            common_scripts\utility::_id_0F8A( self._id_615C, ::_id_A3D6 );

        self delete();
    }
}

_id_A351()
{
    self endon( "nodeath_thread" );
    var_0 = self._id_01C8;
    var_1 = self.classname;
    var_2 = self.model;
    var_3 = self.targetname;
    var_4 = undefined;
    var_5 = undefined;
    var_6 = undefined;
    var_7 = 0;

    for (;;)
    {
        if ( isdefined( self ) )
        {
            self waittill( "death", var_4, var_5, var_6 );

            if ( !isdefined( var_5 ) )
                var_5 = "none";
        }

        if ( isdefined( self._id_2964 ) )
            self thread [[ self._id_2964 ]]();

        self notify( "clear_c4" );

        if ( isdefined( self._id_7F56 ) )
            self._id_7F56 delete();

        if ( isdefined( self._id_615C ) )
            common_scripts\utility::_id_0F8A( self._id_615C, _id_02D7::_id_9F02 );

        if ( isdefined( self._id_82B2 ) )
            level._id_A3FA[self._id_82B2] = common_scripts\utility::_id_0F93( level._id_A3FA[self._id_82B2], self );

        if ( isdefined( self._id_0164 ) )
            level._id_A368[self._id_0164] = common_scripts\utility::_id_0F93( level._id_A368[self._id_0164], self );

        if ( isdefined( self._id_82DE ) )
            level._id_A3C0[self._id_82DE] = common_scripts\utility::_id_0F93( level._id_A3C0[self._id_82DE], self );

        if ( isdefined( self._id_82DA ) )
            level._id_A2FC[self._id_82DA] = common_scripts\utility::_id_0F93( level._id_A2FC[self._id_82DA], self );

        if ( !isdefined( self ) || _id_5551() )
        {
            if ( isdefined( self._id_7E77 ) )
            {
                foreach ( var_9 in self._id_7E77 )
                {
                    if ( isdefined( var_9 ) && !var_9 _meth_81E0() )
                        var_9 delete();
                }
            }

            if ( _id_5551() )
            {
                self._id_7E77 = [];
                continue;
            }

            self notify( "delete_destructible" );
            return;
        }

        var_11 = level.player _meth_8565();

        if ( isdefined( var_11 ) && var_11 == self )
            _id_0331::_id_A2FE();

        var_12 = undefined;

        if ( isdefined( self._id_A3A3 ) )
            var_12 = self._id_A3A3;
        else if ( isdefined( level._id_A3A2 ) && isdefined( level._id_A3A2[var_1] ) )
            var_12 = level._id_A3A2;
        else if ( isdefined( level._id_A3A1[var_1] ) )
            var_12 = level._id_A3A1[var_1];

        if ( isdefined( var_12 ) )
            self _meth_80A1( var_12._id_7F47 );

        if ( isdefined( level._id_A2F5 ) && isdefined( var_0 ) && isdefined( level._id_A2F5[var_0] ) )
            thread [[ level._id_A2F5[var_0] ]]();

        if ( isdefined( var_0 ) && isdefined( _id_0324::_id_493A ) )
            common_scripts\utility::_id_0F8A( self._id_7E77, _id_0324::_id_493A, var_4, var_0 );

        var_13 = _id_A353( var_4, var_5 );
        var_14 = self _meth_8564();

        if ( ( var_14 == "tank" || var_14 == "4 wheel" || var_14 == "ball wheel" || var_14 == "walker" ) && !_id_2A8B() )
            _id_062D();

        if ( isdefined( self._id_2D18 ) )
        {
            waitframe();

            if ( !isdefined( self._id_3243 ) && !self _meth_8226() )
                self _meth_805F();

            _id_062D();
            waitframe();
            _id_A318( var_2 );
            self delete();
            continue;
        }

        if ( isdefined( self._id_3E78 ) )
        {
            self notify( "newpath" );

            if ( !isdefined( self._id_3243 ) )
                self _meth_805F();

            _id_A352();
            _id_062D();
            return;
        }

        _id_A307( var_2, var_4, var_5, var_13 );

        if ( !isdefined( self ) )
            return;

        if ( isdefined( level._id_A2F0[var_1] ) )
            _func_17F( level._id_A2F0[var_1]._id_807E, level._id_A2F0[var_1].duration, self.origin, level._id_A2F0[var_1].radius );

        wait 0.5;

        if ( _id_5551() )
            continue;

        if ( isdefined( self ) )
        {
            while ( isdefined( self._id_3248 ) && isdefined( self ) )
                waitframe();

            if ( !isdefined( self ) )
                continue;

            if ( self _meth_8226() )
            {
                while ( isdefined( self ) && self._id_01C4 != 0 )
                    wait 1;

                if ( !isdefined( self ) )
                    return;

                self _meth_805F();
                self notify( "kill_badplace_forever" );
                self _meth_805A();
                self notify( "newpath" );
                self _meth_828D();
                return;
            }
            else
                _id_062D();

            if ( self._id_6297 )
                self _meth_805C();
        }

        if ( _id_0765() )
        {
            self delete();
            continue;
        }
    }
}

_id_2A8B()
{
    if ( self _meth_8445( "tag_wheel_front_left" ) == -1 )
        return 0;
    else
        return 1;
}

_id_062D( var_0 )
{
    self notify( "newpath" );

    if ( !isdefined( var_0 ) )
        var_0 = 0;

    _id_5045();
    self _meth_824C( 1 );
    _id_0321::_id_2CED( 0.05, ::_id_3989 );
}

_id_3989()
{
    self._id_0006 = undefined;
    self._id_1143 = undefined;
    self._id_117B = undefined;
    self._id_14FE = undefined;
    self._id_14FF = undefined;
    self._id_2937 = undefined;
    self._id_2944 = undefined;
    self._id_299C = undefined;
    self._id_2CE2 = undefined;
    self._id_3A5A = undefined;
    self._id_4523 = undefined;
    self._id_4B99 = undefined;
    self._id_4C17 = undefined;
    self._id_6A1E = undefined;
    self._id_6A1F = undefined;
    self._id_7EB6 = undefined;
    self._id_7F49 = undefined;
    self._id_7F4A = undefined;
    self._id_7F4F = undefined;
    self._id_810D = undefined;
    self._id_811E = undefined;
    self._id_810D = undefined;
    self._id_811E = undefined;
    self._id_812F = undefined;
    self._id_8166 = undefined;
    self._id_0164 = undefined;
    self._id_823E = undefined;
    self._id_82B2 = undefined;
    self._id_82C2 = undefined;
    self._id_82C7 = undefined;
    self._id_82DC = undefined;
    self._id_82DD = undefined;
    self._id_82DE = undefined;
    self._id_8B31 = undefined;
    self._id_8B3A = undefined;
    self._id_8FB8 = undefined;
    self._id_8FB9 = undefined;
    self._id_9704 = undefined;
    self.target = undefined;
    self._id_9811 = undefined;
    self._id_9DC9 = undefined;
    self._id_9DC9 = undefined;
    self._id_9DCA = undefined;
    self._id_9EFC = undefined;
    self._id_9EFD = undefined;
    self._id_9EFE = undefined;
    self._id_14FB = undefined;
    self._id_1146 = undefined;
    self._id_14FB = undefined;
    self._id_7F53 = undefined;
    self._id_7F54 = undefined;
    self._id_7F55 = undefined;
    self._id_7F56 = undefined;
    self._id_7FBA = undefined;
    self._id_824C = undefined;
    self._id_829A = undefined;
    self._id_98C2 = undefined;
    self._id_9EFE = undefined;
    self._id_9F74 = undefined;
    self._id_9F75 = undefined;
    self._id_9F83 = undefined;
    self._id_9F8A = undefined;
    self._id_9F8B = undefined;
    self._id_A01E = undefined;
    self._id_A02F = undefined;
    self._id_A037 = undefined;
    self._id_A20A = undefined;
    self._id_A3BC = undefined;
    self._id_A6E9 = undefined;
    self._id_A961 = undefined;
    self._id_A963 = undefined;
    self._id_6A20 = undefined;
    self._id_80F9 = undefined;
    self._id_A963 = undefined;
    self._id_AA11 = undefined;
    self._id_3250 = undefined;
    self._id_3243 = undefined;
    self._id_81CE = undefined;
    self._id_3794 = undefined;
    self._id_3975 = undefined;
    self._id_480F = undefined;
    self._id_01C8 = undefined;
    self._id_A3C4 = undefined;
    self._id_363D = undefined;
    self._id_9ABF = undefined;
    self._id_2BBC = undefined;
    self._id_8121 = undefined;
    self._id_A962 = undefined;
}

_id_0765()
{
    return isdefined( self._id_272B ) && self._id_272B == 1;
}

_id_A318( var_0 )
{
    if ( isdefined( self._id_3235 ) && self._id_3235 )
        return;

    self notify( "death_finished" );

    if ( !isdefined( self ) )
        return;

    self _meth_810F( #animtree );

    if ( isdefined( level._id_A30A[var_0] ) )
        self _meth_813D( level._id_A30A[var_0], 0 );

    if ( isdefined( level._id_A30E[var_0] ) )
        self _meth_813D( level._id_A30E[var_0], 0 );
}

_id_A3B1( var_0, var_1, var_2 )
{
    if ( !isdefined( self._id_0CB5 ) || self._id_0CB5 == 0 )
    {
        if ( isdefined( self._id_3661 ) && self._id_3661 == 0 )
            return 0;

        if ( !isdefined( var_2 ) )
            return 0;

        if ( !( var_2 == "MOD_PROJECTILE" || var_2 == "MOD_PROJECTILE_SPLASH" ) )
            return 0;
    }

    if ( isdefined( self._id_5531 ) && self._id_5531 )
        return 1;

    return _id_A337( var_0 );
}

_id_A337( var_0 )
{
    return isdefined( level._id_A2F1["rocket_death" + self.classname] ) && isdefined( self._id_3661 ) && self._id_3661 == 1;
}

_id_A307( var_0, var_1, var_2, var_3 )
{
    var_4 = "tank";

    if ( isdefined( self._id_8145 ) )
        var_4 = self._id_8145;

    if ( self.classname == "script_vehicle_corpse" )
        var_4 = "corpse";
    else if ( self _meth_8226() )
        var_4 = "physics";
    else if ( _id_0666() )
        var_4 = "helicopter";
    else if ( _id_0665() )
        var_4 = "airplane";
    else if ( isdefined( self._id_2944 ) && _id_2720( self._id_2944 ) )
        var_4 = "none";

    switch ( var_4 )
    {
        case "airplane":
            thread _id_032B::_id_3F2D( var_1, 0.0, var_2 );
            break;
        case "helicopter":
            thread _id_4C8F( var_1, var_2, var_3 );
            break;
        case "tank":
            if ( !isdefined( self._id_7ED6 ) )
                self _meth_8280( 0, 25 );
            else
            {
                self _meth_8280( 8, 25 );
                self waittill( "deathrolloff" );
                self _meth_8280( 0, 25 );
            }

            self notify( "deadstop" );

            if ( !isdefined( self._id_3243 ) )
                self _meth_805F();

            if ( isdefined( self._id_97BA ) && self._id_97BA > 0 )
                self waittill( "animsdone" );

            break;
        case "diveboat":
            if ( !isdefined( self._id_3243 ) )
                self _meth_805F();

            break;
        case "physics":
            self _meth_8227();
            self notify( "deadstop" );

            if ( !isdefined( self._id_3243 ) )
                self _meth_805F();

            if ( isdefined( self._id_97BA ) && self._id_97BA > 0 )
                self waittill( "animsdone" );

            break;
    }

    if ( isdefined( level._id_A339[var_0] ) && level._id_A339[var_0] )
        self _meth_825D();

    if ( _id_0666() || _id_0665() )
    {
        if ( isdefined( self._id_272B ) && self._id_272B == 1 )
            self waittill( "crash_done" );
    }
    else
    {
        while ( !_id_5551() && isdefined( self ) && self _meth_8283() > 0 )
            wait 0.1;
    }

    self notify( "stop_looping_death_fx" );
    _id_A318( self.classname );
}

_id_5551()
{
    var_0 = 0;

    if ( isdefined( self ) && self.classname == "script_vehicle_corpse" )
        var_0 = 1;

    return var_0;
}

_id_8458( var_0, var_1 )
{
    if ( isdefined( self._id_8C88 ) && self._id_8C88 )
        return;

    if ( isdefined( var_1 ) && var_1 > 0 )
        wait( var_1 );

    if ( !isdefined( self ) )
        return;

    var_2 = _id_0630();

    if ( isdefined( self._id_23A3 ) )
        var_2 _meth_813D( %root, 0 );

    if ( isdefined( self ) )
        var_2 setmodel( var_0 );
}

_id_4C8F( var_0, var_1, var_2 )
{
    if ( isdefined( var_0 ) && isplayer( var_0 ) )
        self._id_086E = var_0;

    self._id_272B = 1;

    if ( !isdefined( self ) )
        return;

    _id_2E3A();

    if ( !var_2 )
        thread _id_4C93( var_0, var_1 );
}

_id_5A1C( var_0 )
{
    foreach ( var_2 in var_0 )
    {
        if ( !isalive( var_2 ) )
            continue;

        if ( !isdefined( var_2._id_7E7F ) && !isdefined( var_2._id_3401 ) )
            continue;

        if ( isdefined( var_2._id_5F6E ) )
            var_2 _id_0321::_id_93D8();

        var_2 _meth_805A();
    }
}

_id_A39E( var_0, var_1 )
{
    if ( !var_0 _id_0328::_id_5588( self ) )
        return;

    var_2 = self._id_A390;
    _id_0321::sethealth_notmaxhealth( 1 );
    var_0 endon( "death" );
    self._id_15F2 = 0.15;
    self waittill( "death" );

    if ( !_id_0328::_id_5649( var_2 ) )
        return;

    var_0 notify( "driver_died" );
    _id_5A1C( var_1 );
}

_id_A2E0()
{
    self endon( "death" );
    self endon( "enable_spline_path" );
    self endon( "enable_free_path" );
    waittillframeend;
    self._id_7E77 = _id_0321::_id_7C7F( self._id_7E77 );

    if ( self._id_4B3C && self._id_7E77.size )
    {
        common_scripts\utility::_id_0FB2( self._id_7E77, ::_id_A39E, self, self._id_7E77 );
        common_scripts\utility::_id_A732( "veh_collision", "driver_died" );
        _id_5A1C( self._id_7E77 );
        wait 0.25;
    }
    else
    {
        self waittill( "veh_collision" );
        wait 0.25;
    }

    self notify( "script_crash_vehicle" );
    self _meth_8227();
}

_id_0766( var_0, var_1 )
{
    self notify( "newpath" );

    if ( !isdefined( var_0 ) )
        var_0 = 2;

    self _meth_8254( var_0 );
    self _meth_824A( 0, 0, 0 );
    self _meth_8257();
    self _meth_8258( common_scripts\utility::_id_3D5C( self.angles )[1] );
    _id_06DE( _id_0321::_id_4883( self.origin ), 1 );
    self waittill( "goal" );
}

_id_5D77( var_0, var_1 )
{
    var_2 = strtok( var_0, " " );
    common_scripts\utility::_id_0F8A( var_2, ::_id_5D78, var_1 );
}

_id_4890( var_0, var_1, var_2 )
{
    if ( !isdefined( level._id_A363 ) )
        level._id_A363 = [];

    if ( !isdefined( level._id_A363[var_0] ) )
        level._id_A363[var_0] = [];

    if ( !isdefined( level._id_A363[var_0][var_2] ) )
        level._id_A363[var_0][var_2] = [];

    foreach ( var_4 in level._id_A363[var_0][var_2] )
    {
        if ( var_1 == var_4 )
            return;
    }

    level._id_A363[var_0][var_2][level._id_A363[var_0][var_2].size] = var_1;
}

_id_5D74()
{
    level notify( "new_lights_delayfxforframe" );
    level endon( "new_lights_delayfxforframe" );

    if ( !isdefined( level._id_3F6C ) )
        level._id_3F6C = 0;

    level._id_3F6C = level._id_3F6C + _func_0A5( 0.2, 0.4 );

    if ( level._id_3F6C > 2 )
        level._id_3F6C = 0;

    waitframe();
    level._id_3F6C = undefined;
}

_id_5A12( var_0 )
{
    _id_5D76( "all", var_0 );
}

_id_A2CE( var_0 )
{
    self endon( "death" );
    var_1 = anglestoforward( self.angles + ( 0, var_0, 0 ) );
    var_1 = var_1 * 10000;
    var_1 = var_1 + ( 0, 0, 70 );
    self _meth_825B( var_1 );
}

_id_A35A( var_0, var_1 )
{
    return _id_0766( var_0, var_1 );
}

_id_067F( var_0, var_1 )
{
    self endon( "death" );
    self endon( "long_death" );

    if ( _id_0321::_id_3201() )
        return;

    var_2 = [];
    var_2[0] = "snowmobile_driver";
    var_2[1] = "snowmobile_passenger";
    var_3 = [];
    var_3["snowmobile_driver"] = "tag_driver";
    var_3["snowmobile_passenger"] = "tag_passenger";
    var_4 = var_2[var_1];
    var_5 = var_3[var_4];
    var_6 = var_0 gettagorigin( var_5 );
    var_7 = var_0 _meth_8181( var_5 );
    var_8 = undefined;
    var_9 = undefined;
    var_10 = 9999999;

    foreach ( var_16, var_12 in level._id_8ED2[var_4] )
    {
        var_13 = _id_0321::_id_4419( var_16 );
        var_14 = _func_06D( var_6, var_7, var_13 );
        var_15 = distance( self.origin, var_14 );

        if ( var_15 < var_10 )
        {
            var_10 = var_15;
            var_9 = var_14;
            var_8 = var_16;
        }
    }

    var_9 = common_scripts\utility::_id_348B( var_9 );
    self._id_00AE = 8;
    _id_0290::_id_0ACD( "arrivals", 0 );
    self _meth_81A2( var_9 );
    self waittill( "goal" );
    var_0 _id_0293::_id_0E07( self, var_8, var_5 );
    var_0 thread _id_0324::_id_4904( self );
    _id_0290::_id_0ACD( "arrivals", 1 );
}

_id_A75C( var_0 )
{
    var_1 = 12;
    var_2 = 400;
    var_3 = gettime() + var_2;

    if ( isdefined( self._id_3498 ) )
    {
        var_4 = _id_0321::_id_4883( var_0.origin ) + ( 0, 0, self._id_3498 );
        self _meth_8258( var_0.angles[1] );
        self _meth_8255( var_4, 1 );
        self waittill( "goal" );
    }

    while ( isdefined( self ) )
    {
        if ( _func_0AE( self.angles[0] ) > var_1 || _func_0AE( self.angles[2] ) > var_1 )
            var_3 = gettime() + var_2;

        if ( gettime() > var_3 )
            break;

        waitframe();
    }
}

_id_0761()
{
    if ( !isdefined( self._id_8121 ) )
        return;

    self endon( "kill_badplace_forever" );

    if ( !self _meth_8226() )
        self endon( "death" );

    self endon( "delete" );

    if ( isdefined( level._id_2978 ) )
    {
        self thread [[ level._id_2978 ]]();
        return;
    }

    var_0 = isdefined( level._id_A339[self.model] ) && level._id_A339[self.model];
    var_1 = 0.5;
    var_2 = 17;
    var_3 = 17;

    for (;;)
    {
        if ( !isdefined( self ) )
            return;

        if ( !isdefined( self._id_8121 ) || !self._id_8121 )
        {
            while ( isdefined( self ) && ( !isdefined( self._id_8121 ) || !self._id_8121 ) )
                wait 0.5;

            if ( !isdefined( self ) )
                return;
        }

        var_4 = self _meth_8283();

        if ( var_4 <= 0 )
        {
            wait( var_1 );
            continue;
        }

        if ( var_4 < 5 )
            var_5 = 200;
        else if ( var_4 > 5 && var_4 < 8 )
            var_5 = 350;
        else
            var_5 = 500;

        if ( isdefined( self._id_14FB ) )
            var_5 = var_5 * self._id_14FB;

        if ( var_0 )
            var_6 = anglestoforward( self _meth_8181( "tag_turret" ) );
        else
            var_6 = anglestoforward( self.angles );

        _func_01F( self._id_A01E + "arc", var_1, self.origin, var_5 * 1.9, 300, var_6, var_2, var_3, "axis", "team3", "allies" );
        _func_01E( self._id_A01E + "cyl", var_1, self.origin, 200, 300, "axis", "team3", "allies" );
        wait( var_1 + 0.05 );
    }
}

_id_076B( var_0 )
{
    self notify( "unloading" );
    var_1 = [];

    if ( common_scripts\utility::_id_3798( "no_riders_until_unload" ) )
    {
        common_scripts\utility::_id_379A( "no_riders_until_unload" );
        var_1 = _id_9013( var_0 );

        foreach ( var_3 in var_1 )
            _id_0321::_id_8FA3( var_3 );
    }

    if ( isdefined( var_0 ) )
        self._id_A02F = var_0;

    foreach ( var_6 in self._id_7E77 )
    {
        if ( isalive( var_6 ) )
        {
            var_6 notify( "unload" );

            if ( isdefined( var_6 _meth_8193() ) )
            {
                if ( _id_0324::_id_30E2( self, var_6 ) )
                {
                    var_6 notify( "guy_man_turret_stop" );
                    var_6 _meth_818A();
                }
            }
        }
    }

    self._id_7E77 = _id_0321::_id_7C7F( self._id_7E77 );
    var_1 = _id_0324::_id_0E98( "unload" );
    var_8 = level._id_A3E4[self.classname];

    if ( isdefined( var_8 ) )
    {
        var_1 = [];
        var_9 = _id_0324::_id_43B0();

        foreach ( var_12, var_11 in self._id_7E77 )
        {
            if ( isdefined( var_11 ) && isdefined( var_11._id_A390 ) && isdefined( var_9[var_11._id_A390] ) )
                var_1[var_1.size] = var_11;
        }
    }

    return var_1;
}

_id_5D76( var_0, var_1, var_2 )
{
    if ( isdefined( var_2 ) )
        var_1 = var_2;
    else if ( !isdefined( var_1 ) )
        var_1 = self.classname;

    if ( !isdefined( var_0 ) )
        var_0 = "all";

    if ( !isdefined( self._id_5D72 ) )
        return;

    if ( !isdefined( level._id_A363[var_1][var_0] ) )
        return;

    var_3 = level._id_A363[var_1][var_0];
    var_4 = 0;
    var_5 = 2;

    if ( isdefined( self._id_608A ) )
        var_5 = self._id_608A;

    foreach ( var_7 in var_3 )
    {
        var_8 = level._id_A362[var_1][var_7];

        if ( self _meth_8445( var_8._id_95A6 ) > -1 )
            _func_148( var_8._id_359B, self, var_8._id_95A6 );

        var_4++;

        if ( var_4 >= var_5 )
        {
            var_4 = 0;
            waitframe();
        }

        if ( !isdefined( self ) )
            return;

        self._id_5D72[var_7] = undefined;
    }
}

_id_5D78( var_0, var_1 )
{
    level._id_5BB9 = gettime();

    if ( !isdefined( var_0 ) )
        var_0 = "all";

    if ( !isdefined( var_1 ) )
        var_1 = self.classname;

    if ( !isdefined( level._id_A363 ) )
        return;

    if ( !isdefined( level._id_A363[var_1] ) || !isdefined( level._id_A363[var_1][var_0] ) )
        return;

    thread _id_5D74();

    if ( !isdefined( self._id_5D72 ) )
        self._id_5D72 = [];

    var_2 = level._id_A363[var_1][var_0];
    var_3 = 0;
    var_4 = [];

    foreach ( var_6 in var_2 )
    {
        if ( isdefined( self._id_5D72[var_6] ) )
            continue;

        var_7 = level._id_A362[var_1][var_6];

        if ( isdefined( var_7._id_2CAC ) )
            var_8 = var_7._id_2CAC;
        else
            var_8 = 0;

        for ( var_8 = var_8 + level._id_3F6C; isdefined( var_4["" + var_8] ); var_8 = var_8 + 0.05 )
        {

        }

        var_4["" + var_8] = 1;
        self endon( "death" );
        childthread common_scripts\utility::_id_6755( ::_func_147, var_8, var_7._id_359B, self, var_7._id_95A6 );
        self._id_5D72[var_6] = 1;

        if ( !isdefined( self ) )
            break;
    }

    level._id_3F6C = 0;
}

_id_06DE( var_0, var_1 )
{
    if ( self.health <= 0 )
        return;

    if ( isdefined( self._id_6C58 ) )
        var_0 = var_0 + ( 0, 0, self._id_6C58 );

    self _meth_8255( var_0, var_1 );
}

_id_4C93( var_0, var_1 )
{
    self endon( "in_air_explosion" );
    var_2 = _id_032B::_id_4124();

    if ( !isdefined( var_2 ) )
    {
        thread _id_4C98();
        return;
    }

    var_2._id_2307 = 1;
    self notify( "newpath" );
    self notify( "deathspin" );
    var_3 = 0;
    var_4 = 0;

    if ( isdefined( var_2._id_8260 ) && var_2._id_8260 == "direct" )
        var_4 = 1;

    if ( isdefined( self._id_4C6B ) )
    {
        var_4 = 0;
        var_3 = self._id_4C6B;
    }

    if ( var_4 )
    {
        var_5 = 60;
        self _meth_8280( var_5, 15, 10 );
        self _meth_8254( var_2.radius );
        self _meth_8255( var_2.origin, 0 );
        thread _id_4C91( var_2.origin, var_5 );
        common_scripts\utility::_id_A70A( "goal", "near_goal" );
        _id_4C94( var_2 );
    }
    else
    {
        var_6 = ( var_2.origin[0], var_2.origin[1], self.origin[2] + var_3 );

        if ( isdefined( self._id_4C6C ) )
        {
            var_6 = self.origin + self._id_4C6C * self _meth_8289();
            var_6 = ( var_6[0], var_6[1], var_6[2] + var_3 );
        }

        self _meth_8280( 40, 10, 10 );
        self _meth_8254( 300 );
        self _meth_8255( var_6, 1 );
        thread _id_4C91( var_6, 40 );
        var_7 = "blank";

        while ( var_7 != "death" )
        {
            var_7 = common_scripts\utility::_id_A70A( "goal", "near_goal", "death" );

            if ( !isdefined( var_7 ) && !isdefined( self ) )
            {
                var_2._id_2307 = undefined;
                self notify( "crash_done" );
                return;
            }
            else
                var_7 = "death";
        }

        self _meth_8255( var_2.origin, 0 );
        self waittill( "goal" );
        _id_4C94( var_2 );
    }

    var_2._id_2307 = undefined;
    self notify( "stop_crash_loop_sound" );
    self notify( "crash_done" );
}

_id_4C94( var_0 )
{
    self endon( "death" );

    while ( isdefined( var_0.target ) )
    {
        var_0 = common_scripts\utility::_id_46B5( var_0.target, "targetname" );
        var_1 = 56;

        if ( isdefined( var_0.radius ) )
            var_1 = var_0.radius;

        self _meth_8254( var_1 );
        self _meth_8255( var_0.origin, 0 );
        common_scripts\utility::_id_A70A( "goal", "near_goal" );
    }
}

_id_4C91( var_0, var_1 )
{
    self endon( "crash_done" );
    self _meth_8261();
    var_2 = 0;

    if ( isdefined( self._id_766C ) )
    {
        var_2 = self._id_766C;

        if ( self._id_766C < 0 )
        {
            var_3 = [ 1, 2, 2 ];
            var_4 = 5;
            var_5 = randomint( var_4 );
            var_6 = 0;

            foreach ( var_9, var_8 in var_3 )
            {
                var_6 = var_6 + var_8;

                if ( var_5 < var_6 )
                {
                    var_2 = var_9;
                    break;
                }
            }
        }
    }

    switch ( var_2 )
    {
        case 1:
            thread _id_4C96();
            break;
        case 2:
            thread _id_4C90( var_0, var_1 );
            break;
        case 3:
            thread _id_4C98();
            break;
        case 0:
        default:
            thread _id_4C95();
            break;
    }
}

_id_4C98()
{
    self notify( "in_air_explosion" );
    waitframe();
    self notify( "crash_done" );
}

_id_4C90( var_0, var_1 )
{
    self endon( "crash_done" );
    self _meth_8261();
    self _meth_8296( _func_0A4( 20, 90 ), _func_0A4( 5, 90 ) );
    self _meth_8294( 400, 100, 100 );
    var_2 = 90 * _func_0A4( -2, 3 );

    for (;;)
    {
        var_3 = var_0 - self.origin;
        var_4 = _func_109( var_3 );
        var_4 = var_4 + var_2;
        self _meth_8258( var_4 );
        wait 0.1;
    }
}

_id_4C96()
{
    self endon( "crash_done" );
    self _meth_8261();
    self _meth_8294( 400, 100, 100 );
    var_0 = randomint( 2 );

    for (;;)
    {
        if ( !isdefined( self ) )
            return;

        var_1 = _func_0A4( 20, 120 );

        if ( var_0 )
            self _meth_8258( self.angles[1] + var_1 );
        else
            self _meth_8258( self.angles[1] - var_1 );

        var_0 = 1 - var_0;
        var_2 = _func_0A5( 0.5, 1.0 );
        wait( var_2 );
    }
}

_id_4C95( var_0, var_1 )
{
    if ( _id_0328::_id_5650() )
        return;

    var_2 = undefined;
    self endon( "death" );
    self endon( "crash_done" );
    self _meth_8261();

    if ( isdefined( var_0 ) )
        var_2 = gettime() + var_0 * 1000.0;

    var_3 = self.angles;
    self _meth_8280( 10, 20, 1000 );

    while ( !isdefined( var_2 ) || gettime() < var_2 )
    {
        if ( !isdefined( self ) )
            return;

        self _meth_8294( 200, 4000, 40, 0.98 );
        var_4 = _func_0A4( 90, 120 );
        self _meth_8258( self.angles[1] + var_4 );

        if ( isdefined( var_1 ) && var_1 )
        {
            self _meth_8280( 10, 20, 1000 );
            self _meth_8255( self.origin + ( 0, 0, 50 ), 0 );
        }

        wait 0.5;
    }

    if ( isdefined( var_0 ) )
    {
        self _meth_8258( var_3[1] );
        self _meth_8294( 60, 100, 100, 0.0 );
    }
}

_id_43B3()
{
    var_0 = [];
    level._id_4C92 = common_scripts\utility::_id_0FA0( level._id_4C92 );

    foreach ( var_2 in level._id_4C92 )
    {
        if ( isdefined( var_2._id_2307 ) )
            continue;

        var_0[var_0.size] = var_2;
    }

    return var_0;
}

_id_2E3A()
{
    if ( !isdefined( self._id_3A5A ) )
        return;

    if ( !self._id_3A5A.size )
        return;

    var_0 = getarraykeys( self._id_3A5A );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        self._id_3A5A[var_0[var_1]] _meth_8057();
}

_id_0630()
{
    if ( isdefined( self._id_6297 ) && self._id_6297 )
        var_0 = self._id_6296;
    else
        var_0 = self;

    return var_0;
}

_id_2720( var_0 )
{
    var_1 = var_0;
    var_2 = [];

    while ( isdefined( var_1 ) )
    {
        if ( isdefined( var_1._id_2E6C ) && var_1._id_2E6C == 0 )
        {
            var_3 = _id_6EBF( _func_1DB( var_1.target, "targetname" ) );

            if ( isdefined( var_3 ) && isdefined( var_3._id_8144 ) )
                return 1;
        }

        var_2[var_2.size] = var_1;

        if ( isdefined( var_1.target ) )
            var_1 = _func_1DB( var_1.target, "targetname" );
        else
            var_1 = undefined;

        if ( isdefined( var_1 ) && common_scripts\utility::_id_0F79( var_2, var_1 ) )
            break;
    }

    return 0;
}

_id_A352()
{
    self notify( "kill_badplace_forever" );
}

_id_5A11( var_0 )
{
    if ( isdefined( level._id_A2F3[var_0] ) )
    {
        self._id_3248 = 1;
        wait( level._id_A2F3[var_0]._id_2CAC );
    }

    if ( !isdefined( self ) )
        return;

    self _meth_824B( self.origin + ( 23, 33, 64 ), 3 );
    wait 2;

    if ( !isdefined( self ) )
        return;

    self._id_3248 = undefined;
}

_id_066A( var_0, var_1 )
{
    if ( common_scripts\utility::_id_56C3() || isdefined( self._id_5531 ) && self._id_5531 )
        return;

    level notify( "vehicle_explosion", self.origin );
    self notify( "explode", self.origin );

    if ( isdefined( self._id_508C ) && self._id_508C )
        return;

    var_2 = self._id_01C8;
    var_3 = self.classname;

    if ( var_1 )
        var_3 = "rocket_death" + var_3;

    foreach ( var_5 in level._id_A2F1[var_3] )
        thread _id_5A0A( var_0, var_5, var_2 );
}

_id_5A0A( var_0, var_1, var_2 )
{
    if ( isdefined( var_1._id_A68B ) )
    {
        if ( var_1._id_A68B >= 0 )
            wait( var_1._id_A68B );
        else
            self waittill( "death_finished" );
    }

    if ( !isdefined( self ) )
        return;

    if ( isdefined( var_1.notifystring ) )
        self notify( var_1.notifystring );

    var_3 = _id_0630();

    if ( isdefined( var_1._id_83C2 ) )
        common_scripts\utility::_id_2CBE( var_1._id_83C2, ::delete );

    if ( isdefined( var_1._id_359B ) )
    {
        if ( var_1._id_16FE && !isdefined( self._id_2D18 ) )
        {
            if ( isdefined( var_1._id_95A6 ) )
            {
                if ( isdefined( var_1._id_9340 ) && var_1._id_9340 == 1 )
                    thread _id_5EDE( var_1._id_359B, var_1._id_2CAC, var_1._id_95A6 );
                else
                    thread _id_74C1( var_1._id_359B, var_1._id_2CAC, var_1._id_95A6 );
            }
            else
            {
                var_4 = var_3.origin + ( 0, 0, 100 ) - var_3.origin;
                playfx( var_1._id_359B, var_3.origin, var_4 );
            }
        }
        else if ( isdefined( var_1._id_95A6 ) )
        {
            _func_147( var_1._id_359B, _id_2AA4(), var_1._id_95A6 );

            if ( isdefined( var_1._id_7C80 ) )
                _id_2AA4() common_scripts\utility::_id_2CBE( var_1._id_7C80, ::delete );
        }
        else
        {
            var_4 = var_3.origin + ( 0, 0, 100 ) - var_3.origin;
            playfx( var_1._id_359B, var_3.origin, var_4 );
        }
    }

    if ( isdefined( var_1.sound ) && !isdefined( self._id_2D18 ) )
    {
        if ( var_1._id_1CD7 )
            thread _id_2A85( var_1.sound );
        else
            common_scripts\utility::_id_71A9( var_1.sound );
    }
}

_id_5EDE( var_0, var_1, var_2 )
{
    self endon( "stop_looping_death_fx" );

    while ( isdefined( self ) )
    {
        _func_147( var_0, _id_2AA4(), var_2 );
        wait( var_1 );
    }
}

_id_2A85( var_0 )
{
    thread _id_0321::_id_7154( var_0, undefined, 0, 1 );
    common_scripts\utility::_id_A70A( "fire_extinguish", "stop_crash_loop_sound" );

    if ( !isdefined( self ) )
    {
        _func_18B( "^1DEBUG: Infinite looping sound for a vehicle could be happening right now..." );
        return;
    }

    self notify( "stop sound" + var_0 );
}

_id_2AA4()
{
    if ( isdefined( self._id_2A88 ) && self._id_2A88 )
        return self;

    if ( !isdefined( self._id_2AA4 ) )
    {
        var_0 = spawn( "script_model", ( 0, 0, 0 ) );
        var_1 = _id_0630();
        var_0 setmodel( self.model );
        var_0.origin = var_1.origin;
        var_0.angles = var_1.angles;
        var_0 _meth_82C2();
        var_0 _meth_805C();
        var_0 _meth_8055( var_1 );
        self._id_2AA4 = var_0;
    }
    else
        self._id_2AA4 setmodel( self.model );

    return self._id_2AA4;
}

_id_74C1( var_0, var_1, var_2 )
{
    var_3 = _id_0630();
    var_4 = spawn( "script_origin", var_3.origin );
    self endon( "fire_extinguish" );
    thread _id_74C2( var_2, var_4 );

    for (;;)
    {
        playfx( var_0, var_4.origin, var_4._id_A1C8 );
        wait( var_1 );
    }
}

_id_74C2( var_0, var_1 )
{
    var_1.angles = self _meth_8181( var_0 );
    var_1.origin = self gettagorigin( var_0 );
    var_1._id_3E40 = anglestoforward( var_1.angles );
    var_1._id_A1C8 = anglestoup( var_1.angles );

    while ( isdefined( self ) && self._id_003B == "script_vehicle" && self _meth_8283() > 0 )
    {
        var_2 = _id_0630();
        var_1.angles = var_2 _meth_8181( var_0 );
        var_1.origin = var_2 gettagorigin( var_0 );
        var_1._id_3E40 = anglestoforward( var_1.angles );
        var_1._id_A1C8 = anglestoup( var_1.angles );
        waitframe();
    }
}

_id_59F6( var_0 )
{
    if ( !isdefined( level._id_A2EF[var_0] ) )
        return;

    var_1 = level._id_A2EF[var_0];

    if ( isdefined( var_1._id_2CAC ) )
        wait( var_1._id_2CAC );

    if ( !isdefined( self ) )
        return;

    _func_01E( "vehicle_kill_badplace", var_1.duration, self.origin, var_1.radius, var_1._id_00BD, var_1._id_9847, var_1._id_9848 );
}

_id_0F2C()
{
    if ( !isdefined( self._id_9DFE ) )
        return;

    var_0 = self._id_9DFE;
    self._id_9DFE = [];

    foreach ( var_2 in var_0 )
    {
        if ( isdefined( var_2._id_0186 ) )
        {
            var_3 = common_scripts\utility::_id_8FFC();
            var_3._id_0186 = var_2._id_0186;
        }
        else
        {
            var_3 = spawn( "script_model", self.origin );
            var_3 setmodel( var_2.model );
        }

        var_4 = "tag_body";

        if ( isdefined( var_2._id_81C7 ) )
        {
            var_3._id_81C7 = var_2._id_81C7;
            var_3._id_15EE = var_2.origin;
            var_3._id_15E4 = var_2.angles;
            var_4 = var_2._id_81C7;
        }

        if ( isdefined( var_2._id_2DCB ) )
            var_2 thread _id_9DFF( var_3 );

        if ( isdefined( var_2._id_0165 ) )
            var_3._id_0165 = var_2._id_0165;

        if ( isdefined( var_2._id_8260 ) )
            var_3._id_8260 = var_2._id_8260;

        var_3 _meth_8055( self, var_4, var_2.origin, var_2.angles );

        if ( isdefined( var_2._id_0075 ) )
        {
            var_3._id_0075 = var_2._id_0075;
            var_3 _id_0286::_id_87D2( 1 );
        }

        self._id_9DFE[self._id_9DFE.size] = var_3;
    }
}

_id_9DFF( var_0 )
{
    var_0 endon( "death" );
    var_0 _meth_82C3( 1 );
    var_0.health = 8000;
    var_0 waittill( "damage" );
    var_0 _meth_805C();
    var_1 = common_scripts\utility::_id_8FFC();
    var_1.origin = var_0.origin;
    var_1.angles = var_0.angles;
    var_1 _meth_8055( var_0 );
    _func_147( self._id_2DCB, var_1, "tag_origin" );
}

_id_9DFE()
{
    var_0 = _func_18E( self.target, "targetname" );
    var_1 = _id_474E( var_0 );

    if ( _func_194( self ) )
        var_1._id_0186 = self;

    if ( isdefined( self.targetname ) )
    {
        var_2 = _func_18E( self.targetname, "target" );

        if ( _func_194( var_2 ) )
            var_1._id_0186 = var_2;
    }

    if ( isdefined( self._id_0165 ) )
        var_1._id_0165 = self._id_0165;

    if ( isdefined( self._id_8260 ) )
        var_1._id_8260 = self._id_8260;

    if ( isdefined( self._id_81BB ) )
        var_1._id_2DCB = common_scripts\utility::_id_44F5( self._id_81BB );

    if ( !isdefined( var_0._id_9DFE ) )
        var_0._id_9DFE = [];

    if ( isdefined( self._id_829B ) )
        var_1._id_829B = self._id_829B;

    if ( isdefined( self._id_0075 ) )
    {
        _id_0321::_id_7642( self._id_0075 );
        var_1._id_0075 = self._id_0075;
    }

    var_0._id_9DFE[var_0._id_9DFE.size] = var_1;

    if ( !isdefined( self.classname ) )
        return;

    if ( _func_194( self ) )
        return;

    self delete();
}

_id_474E( var_0 )
{
    var_1 = spawnstruct();
    var_2 = "tag_body";

    if ( isdefined( self._id_81C7 ) )
    {
        var_2 = self._id_81C7;
        var_1._id_81C7 = self._id_81C7;
    }

    var_1.origin = self.origin - var_0 gettagorigin( var_2 );

    if ( !isdefined( self.angles ) )
        var_3 = ( 0, 0, 0 );
    else
        var_3 = self.angles;

    var_1.angles = var_3 - var_0 _meth_8181( var_2 );
    var_1.model = self.model;

    if ( isdefined( self._id_8205 ) )
    {
        precachemodel( self._id_8205 );
        var_1.model = self._id_8205;
    }

    if ( isdefined( var_1.targetname ) )
        level._id_947C["targetname"][var_1.targetname] = undefined;

    if ( isdefined( var_1.target ) )
        level._id_947C["target"][var_1.target] = undefined;

    return var_1;
}

_id_063F( var_0 )
{
    var_1 = getentarray( "script_vehicle", "code_classname" );

    if ( isdefined( var_0 ) )
    {
        var_2 = [];

        foreach ( var_4 in var_1 )
        {
            if ( !isdefined( var_4.targetname ) )
                continue;

            if ( var_4.targetname == var_0 )
                var_2 = common_scripts\utility::_id_0F6F( var_2, var_4 );
        }

        var_1 = var_2;
    }

    var_6 = [];

    foreach ( var_4 in var_1 )
    {
        if ( _func_194( var_4 ) )
            var_6[var_6.size] = var_4;
    }

    return var_6;
}

_id_0640( var_0 )
{
    var_1 = _id_063F();
    var_2 = [];

    foreach ( var_4 in var_1 )
    {
        if ( isdefined( var_4._id_82DD ) && var_4._id_82DD == var_0 )
            var_2[var_2.size] = var_4;
    }

    return var_2;
}

_id_5FD5( var_0, var_1 )
{
    for (;;)
    {
        if ( !isdefined( self ) )
            break;

        if ( !isdefined( var_0 ) )
            break;

        var_2 = var_0 gettagorigin( var_1 );
        var_3 = var_0 _meth_8181( var_1 );
        self.origin = var_2;
        self.angles = var_3;
        waitframe();
    }
}

_id_4F9E( var_0 )
{
    self _meth_810F( #animtree );
    _id_4F9F( var_0 );

    if ( !isdefined( self ) )
        return;

    self _meth_813D( var_0["idle"], 0 );
    self _meth_813D( var_0["rot_l"], 0 );
    self _meth_813D( var_0["rot_r"], 0 );
}

_id_4F9F( var_0 )
{
    self endon( "death" );

    for (;;)
    {
        var_1 = self._id_01C4 / 18;

        if ( var_1 <= 0.0001 )
            var_1 = 0.0001;

        var_2 = _func_0A5( 0.3, 0.7 );
        self _meth_8146( var_0["idle"], var_1, 0, var_2 );
        var_2 = _func_0A5( 0.1, 0.8 );
        self _meth_8146( var_0["rot_l"], 1, 0, var_2 );
        var_2 = _func_0A5( 0.1, 0.8 );
        self _meth_8146( var_0["rot_r"], 1, 0, var_2 );
        wait 0.5;
    }
}

_id_A3A6( var_0 )
{
    foreach ( var_2 in self._id_7E77 )
    {
        if ( _func_0C1( var_2 ) )
        {
            var_2 _id_0321::_id_84A1( var_0 );
            continue;
        }

        if ( isdefined( var_2._id_0186 ) )
        {
            var_2._id_0186._id_81AD = var_0;
            continue;
        }
    }
}

_id_A0CD( var_0 )
{
    if ( var_0._id_A0D0 == gettime() )
        return var_0._id_9395;

    var_0._id_A0D0 = gettime();

    if ( var_0._id_9396 )
    {
        var_1 = clamp( 0 - var_0.angles[2], 0 - var_0._id_9398, var_0._id_9398 ) / var_0._id_9398;

        if ( isdefined( var_0._id_5C4C ) && var_0._id_5C4C )
        {
            var_2 = var_0 _meth_828B();
            var_2 = var_2 * -1.0;
            var_1 = var_1 + var_2;

            if ( var_1 != 0 )
            {
                var_3 = 1.0 / _func_0AE( var_1 );

                if ( var_3 < 1 )
                    var_1 = var_1 * var_3;
            }
        }

        var_4 = var_1 - var_0._id_9395;

        if ( var_4 != 0 )
        {
            var_5 = var_0._id_9397 / _func_0AE( var_4 );

            if ( var_5 < 1 )
                var_4 = var_4 * var_5;

            var_0._id_9395 = var_0._id_9395 + var_4;
        }
    }
    else
        var_0._id_9395 = 0;

    return var_0._id_9395;
}

_id_41A5( var_0 )
{
    return common_scripts\utility::_id_46B5( var_0, "targetname" );
}

_id_41A3( var_0 )
{
    var_1 = getentarray( var_0, "targetname" );

    if ( isdefined( var_1 ) && var_1.size > 0 )
        return var_1[randomint( var_1.size )];

    return undefined;
}

_id_41A6( var_0 )
{
    return common_scripts\utility::_id_46B5( var_0, "target" );
}

_id_41A4( var_0 )
{
    return _func_18E( var_0, "target" );
}

_id_41A7( var_0 )
{
    return _func_1DB( var_0, "targetname" );
}

_id_41A8( var_0 )
{
    var_1 = _func_1DB( var_0, "targetname" );
    var_2 = var_1 _meth_8650();
    return var_2 _meth_8650();
}

_id_8518( var_0 )
{
    var_1 = _func_18E( var_0.script_exploder, "script_linkname" );

    if ( !isdefined( var_1 ) )
        return;

    self _meth_8260( var_1 );
    self._id_8519 = 1;
}

_id_299F()
{
    level._id_0F63 = 0;
    self._id_300D = 0;
    thread _id_29A1();

    while ( isdefined( self ) )
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4 );

        if ( !isplayer( var_1 ) )
            continue;

        if ( isdefined( self._id_4B40 ) )
            continue;

        var_4 = _func_117( var_4 );

        switch ( var_4 )
        {
            case "mod_rifle_bullet":
            case "mod_pistol_bullet":
            case "bullet":
                if ( !level._id_0F63 )
                {
                    if ( isdefined( level._id_99AE ) && level._id_99AE > 0 )
                        break;

                    level._id_0F63 = 1;
                    self._id_300D = 1;
                    var_1 _id_0321::_id_2FF7( "invulerable_bullets" );
                    wait 4;
                    level._id_0F63 = 0;

                    if ( isdefined( self ) )
                        self._id_300D = 0;

                    break;
                }
        }
    }
}

_id_29A0()
{
    level._id_0F63 = 0;
    self._id_300D = 0;
    thread _id_29A1();

    while ( isdefined( self ) )
    {
        self waittill( "damage", var_0, var_1, var_2, var_3, var_4 );

        if ( !isplayer( var_1 ) )
            continue;

        if ( isdefined( self._id_4B40 ) )
            continue;

        var_4 = _func_117( var_4 );

        switch ( var_4 )
        {
            case "mod_grenade_splash":
            case "mod_grenade":
            case "mod_rifle_bullet":
            case "mod_pistol_bullet":
            case "bullet":
                if ( !level._id_0F63 )
                {
                    if ( isdefined( level._id_99AE ) && level._id_99AE > 0 )
                        break;

                    level._id_0F63 = 1;
                    self._id_300D = 1;

                    if ( var_4 == "mod_grenade" || var_4 == "mod_grenade_splash" )
                        var_1 _id_0321::_id_2FF7( "invulerable_frags" );
                    else
                        var_1 _id_0321::_id_2FF7( "invulerable_bullets" );

                    wait 4;
                    level._id_0F63 = 0;

                    if ( isdefined( self ) )
                        self._id_300D = 0;

                    break;
                }
        }
    }
}

_id_29A1()
{
    self waittill( "death" );

    if ( self._id_300D )
        level._id_0F63 = 0;
}

_id_2663( var_0 )
{
    var_1 = self getattachsize();
    var_2 = [];

    for ( var_3 = 0; var_3 < var_1; var_3++ )
        var_2[var_3] = _func_117( self getattachmodelname( var_3 ) );

    for ( var_3 = 0; var_3 < var_2.size; var_3++ )
        var_0 attach( var_2[var_3], _func_117( self getattachtagname( var_3 ) ) );
}

_id_5D75( var_0, var_1, var_2 )
{
    var_3 = strtok( var_0, " ", var_1 );
    common_scripts\utility::_id_0F8A( var_3, ::_id_5D76, var_1, var_2 );
}

_id_0B7E( var_0, var_1 )
{
    if ( !_id_0323::_id_4B48() )
        return;

    if ( !isdefined( var_1 ) )
    {
        self notify( "stop_kicking_up_dust" );

        if ( isdefined( level._id_0763 ) && isdefined( level._id_0763[self.classname] ) && isdefined( level._id_0763[self.classname]._id_95BA ) )
        {
            foreach ( var_3 in level._id_0763[self.classname]._id_95BA )
                thread _id_0B7E( var_0, var_3 );

            return;
        }
    }
    else
    {
        self notify( "stop_kicking_up_dust" + var_1 );
        self endon( "stop_kicking_up_dust" + var_1 );
    }

    self endon( "parked" );
    self endon( "death" );
    self endon( "death_finished" );
    self endon( "stop_kicking_up_dust" );
    var_5 = 350;
    var_6 = 2000;

    if ( isdefined( level._id_9D16 ) )
        var_6 = level._id_9D16;

    var_7 = 100 / var_6;
    var_8 = 0.15;
    var_9 = 0.05;
    var_10 = 0.5;
    var_11 = 3;
    var_12 = var_11;
    var_13 = _id_0665();

    if ( var_13 )
        var_10 = 0.15;

    var_14 = undefined;
    var_15 = undefined;
    var_16 = self;

    if ( isdefined( var_0 ) )
        var_16 = var_0;

    var_17 = 30;

    for (;;)
    {
        wait( var_10 );

        if ( isdefined( var_1 ) )
        {
            var_18 = var_16 gettagorigin( var_1 );
            var_19 = var_16 _meth_8181( var_1 );
            var_19 = _func_110( var_19, ( -90, 0, 0 ) );
        }
        else
        {
            var_18 = var_16.origin;
            var_19 = var_16.angles;
        }

        var_20 = anglestoup( var_19 ) * -1;
        var_12++;

        if ( var_12 > var_11 )
        {
            var_12 = var_11;
            var_14 = bullettrace( var_18, var_18 + var_20 * var_6, 0, var_16 );
        }

        if ( var_14["fraction"] == 1 || var_14["fraction"] < var_7 )
            continue;

        var_21 = distance( var_18, var_14["position"] );
        var_22 = _id_43D0( self, var_14, var_20, var_21, var_1 );

        if ( !isdefined( var_22 ) )
            continue;

        if ( !isdefined( var_14 ) )
            continue;

        if ( !isdefined( var_14["position"] ) )
            continue;

        var_10 = ( var_21 - var_5 ) / ( var_6 - var_5 ) * ( var_8 - var_9 ) + var_9;
        var_10 = max( var_10, var_9 );
        var_23 = var_14["position"];
        var_24 = var_14["normal"];
        var_21 = vectordot( var_23 - var_18, var_24 );
        var_25 = var_18 + ( 0, 0, var_21 );
        var_26 = var_23 - var_25;

        if ( var_24[2] < -0.99 )
            continue;

        var_27 = vectortoangles( var_24 );

        if ( _func_0DD( var_27[0] ) > -90 + var_17 )
            var_24 = anglestoforward( ( -90 + var_17, var_27[1], 0 ) );

        if ( length( var_26 ) < 1 )
            var_26 = anglestoforward( var_19 + ( 0, 180, 0 ) );

        if ( _func_0AE( vectordot( vectornormalize( var_26 ), var_24 ) ) > 0.999 )
            continue;

        playfx( var_22, var_23, var_24, var_26 );
    }
}

_id_2AD3( var_0, var_1, var_2 )
{

}

_id_43D0( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = var_1["surfacetype"];
    var_6 = undefined;
    var_7 = vectordot( ( 0, 0, -1 ), var_2 );

    if ( var_7 >= 0.97 )
        var_6 = undefined;
    else if ( var_7 >= 0.92 )
        var_6 = "_bank";
    else
        var_6 = "_bank_lg";

    if ( isdefined( level._id_0763 ) && isdefined( level._id_0763[var_0.classname] ) && isdefined( level._id_0763[var_0.classname]._id_4366 ) )
        var_5 = var_0 [[ level._id_0763[var_0.classname]._id_4366 ]]( var_5, var_4 );

    return _id_43CF( var_0.classname, var_5, var_6 );
}

_id_43CF( var_0, var_1, var_2 )
{
    if ( isdefined( var_2 ) )
    {
        var_3 = var_1 + var_2;

        if ( !isdefined( level._id_0762[var_0][var_3] ) )
            return _id_43BE( var_0, var_1 );
        else
            return level._id_0762[var_0][var_3];
    }

    return _id_43BE( var_0, var_1 );
}

_id_43BE( var_0, var_1, var_2 )
{
    if ( !isdefined( var_2 ) )
        var_2 = "";

    if ( !isdefined( level._id_0762[var_0] ) )
        return undefined;

    if ( var_1 == "none" )
        return undefined;

    if ( !isdefined( level._id_0762[var_0][var_1 + var_2] ) && var_1 != "default" && var_1 != "default_script_model" )
        return _id_43BE( var_0, "default", var_2 );
    else
        return level._id_0762[var_0][var_1 + var_2];

    return undefined;
}

_id_66FE()
{
    return _id_0666() || _id_0665();
}

_id_9D12()
{
    var_0 = self _meth_8283();

    if ( var_0 < 4 )
        return -1;

    var_0 = var_0 * 17.6;
    var_1 = 1 / var_0;
    var_1 = clamp( var_1 * 35, 0.1, 0.3 );

    if ( isdefined( self._id_9D15 ) )
        var_1 = var_1 / self._id_9D15;

    wait( var_1 );
    return var_1;
}

_id_9D11( var_0, var_1 )
{
    var_2 = self _meth_8283();

    if ( var_2 < 1 )
        return 0;

    var_3 = var_2 / self _meth_84BA();
    var_3 = clamp( ( var_3 + 1 ) / 2, 0.5, 1.0 );
    var_4 = self _meth_8250( var_1 );

    if ( var_4 > 0 )
        var_4 = ( var_4 + 1 ) / 2;

    var_5 = var_3 * var_4;
    return var_5;
}

_id_4393( var_0, var_1, var_2, var_3 )
{
    if ( !isdefined( var_0._id_01C8 ) )
    {
        var_4 = -1;
        return var_4;
    }

    if ( 0 )
        var_5 = self _meth_824F( var_2 );
    else
    {
        var_6 = var_0 gettagorigin( var_1 ) + ( 0, 0, 20 );
        var_7 = var_6 + ( 0, 0, -25 );
        var_8 = bullettrace( var_6, var_7, 0, self );

        if ( isdefined( var_8["position"] ) )
            var_5 = var_8["surfacetype"];
        else
            var_5 = "none";
    }

    var_9 = var_0.classname;
    return _id_43BE( var_9, var_5, var_3 );
}

_id_A3D2()
{
    if ( !_id_0323::_id_4B48() )
        return;

    if ( _id_66FE() )
        return;

    if ( isdefined( level._id_A3B6 ) && isdefined( level._id_A3B6[self._id_01C8] ) )
        thread _id_30E8();
    else
        thread _id_30D3();
}

_id_30E8()
{
    self endon( "parked" );
    self endon( "death" );
    self endon( "kill_treads_forever" );

    for (;;)
    {
        var_0 = _id_9D12();

        if ( var_0 == -1 )
        {
            wait 0.1;
            continue;
        }

        var_1 = _id_4393( self, "tag_wheel_back_left", 2 );

        if ( !isdefined( var_1 ) )
            return;

        var_2 = _id_0630();
        var_3 = var_2 _meth_8181( "tag_wheel_back_left" );
        var_4 = anglestoforward( var_3 );
        var_5 = self gettagorigin( "tag_wheel_back_left" );
        var_6 = self gettagorigin( "tag_wheel_back_right" );
        var_5 = ( var_5 + var_6 ) / 2;
        playfx( var_1, var_5, anglestoup( var_3 ), var_4 * var_0 );
        wait 0.1;
    }
}

_id_9D10( var_0 )
{
    var_1 = self _meth_824E( var_0 );
    var_2 = _id_9D11( self, var_0 );

    if ( var_2 <= 0 )
        return 0;

    var_3 = undefined;
    var_4 = undefined;

    if ( isdefined( level._id_0764 ) )
        var_4 = level._id_0764[self.classname];

    if ( isdefined( var_4 ) && var_0 <= var_4 )
        var_3 = _id_4393( self, var_1, var_0, "_front" );
    else
        var_3 = _id_4393( self, var_1, var_0 );

    if ( !isdefined( var_3 ) )
        return 0;

    var_5 = _id_0630();
    var_6 = var_5 _meth_8181( var_1 );
    var_7 = anglestoforward( var_6 );
    var_8 = self gettagorigin( var_1 );
    playfx( var_3, var_8, anglestoup( var_6 ), var_7 * var_2 );
    return 1;
}

_id_30D3()
{
    self endon( "parked" );
    self endon( "death" );
    self endon( "kill_treads_forever" );
    var_0 = [];
    var_1 = 2;

    if ( isdefined( self._id_9D13 ) && self._id_9D13 == 1 )
    {
        var_1 = self _meth_824D();

        for ( var_2 = 0; var_2 < var_1; var_2 = var_2 + 1 )
            var_0[var_2] = var_2;
    }
    else
    {
        var_0[0] = 2;
        var_0[1] = 3;
    }

    var_3 = 0.3;

    if ( isdefined( self._id_9D15 ) )
        var_3 = var_3 / self._id_9D15;

    if ( isdefined( self._id_9D14 ) )
    {
        var_4 = self._id_9D14 * ( self _meth_8283() / self _meth_84BA() );
        var_4 = 1.0 + clamp( var_4, -0.9, 9.0 );
        var_3 = var_3 / var_4;
    }

    common_scripts\utility::_id_0F91( var_0, var_3, var_3, ::_id_9D10, self );
}

_id_33E4( var_0, var_1, var_2, var_3, var_4 )
{
    var_5 = self _meth_8251();

    if ( !isdefined( var_5 ) || !isplayer( var_5 ) )
        return;

    if ( !isdefined( self._id_74AF ) )
        self._id_74AF = [];

    if ( !isdefined( self._id_74AF[var_3] ) )
        self._id_74AF[var_3] = [];

    var_6 = _id_4393( self, var_1, var_2, var_4 );

    if ( !isdefined( var_6 ) )
    {
        foreach ( var_9, var_8 in self._id_74AF[var_3] )
        {
            _func_149( var_9, self, var_3 );
            self._id_74AF[var_3][var_9] = undefined;
        }

        return;
    }

    var_10 = var_0 _meth_8181( var_3 );
    var_11 = anglestoforward( var_10 );
    var_12 = self gettagorigin( var_3 );
    _func_147( var_6, self, var_3 );
    self._id_74AF[var_3][var_6] = 1;
}

_id_A309()
{
    self endon( "parked" );
    self endon( "death" );
    self endon( "kill_treads_forever" );

    if ( !_id_0323::_id_4B48() )
        return;

    if ( _id_66FE() )
        return;

    for (;;)
    {
        var_0 = self _meth_8283();

        if ( var_0 < 35 )
        {
            wait 0.1;
            continue;
        }

        var_1 = self _meth_83BC();
        var_2 = _func_0AE( var_1 ) > 1;
        var_3 = var_1 < 0;
        var_4 = 0.1;
        var_5 = _id_0630();
        var_6 = var_2 && !var_3;
        var_7 = var_2 && var_3;
        var_8 = "_r_slide";
        var_9 = "_l_slide";

        if ( var_7 )
            var_9 = "_l_slide_lg";
        else if ( var_6 )
            var_8 = "_r_slide_lg";

        if ( common_scripts\utility::_id_562E( self._id_9B7E ) )
        {
            var_10 = self.origin + ( 0, 0, 5 );
            var_11 = self.origin - ( 0, 0, 20 );
            var_12 = bullettrace( var_10, var_11, 0, self );

            if ( isdefined( var_12["surfacetype"] ) && ( issubstr( var_12["surfacetype"], "water" ) || issubstr( var_12["surfacetype"], "mud_wet" ) ) )
            {
                var_8 = "_r_water";
                var_9 = "_l_water";
            }
        }

        _id_33E4( var_5, "tag_wheel_front_left", 0, "tag_headlight_left", var_9 );
        wait( var_4 );
        _id_33E4( var_5, "tag_wheel_front_right", 1, "tag_headlight_right", var_8 );
        wait( var_4 );
    }
}

_id_0666()
{
    return isdefined( level._id_4C99 ) && isdefined( level._id_4C99[self._id_01C8] );
}

_id_0665()
{
    return isdefined( level._id_0B91 ) && isdefined( level._id_0B91[self._id_01C8] );
}

_id_56AA()
{
    if ( !isdefined( self._id_8138 ) )
        return 0;

    if ( !self._id_8138 )
        return 0;

    return 1;
}

_id_4B6C()
{
    if ( !_id_0666() && !_id_0665() )
        return 0;

    if ( _id_56AA() )
        return 0;

    return 1;
}

_id_4B6D()
{
    if ( !isdefined( self._id_01C8 ) )
        return 0;

    if ( _id_56AA() )
        return 0;

    if ( self._id_01C8 == "cobra" )
        return 1;

    if ( self._id_01C8 == "cobra_player" )
        return 1;

    if ( self._id_01C8 == "viper" )
        return 1;

    return 0;
}

_id_2FC0()
{
    self endon( "death" );
    var_0 = 0;

    if ( isdefined( self._id_8166 ) && !self._id_8166 )
        var_0 = 1;

    if ( var_0 )
    {
        self._id_3243 = 1;
        return;
    }

    wait( _func_0A3( 1 ) );

    while ( isdefined( self ) )
    {
        if ( self _meth_8283() < 1 )
        {
            if ( !isdefined( self._id_3243 ) )
                self _meth_805F();
            else
            {

            }

            self notify( "speed_zero_path_disconnect" );

            while ( self _meth_8283() < 1 )
                waitframe();
        }

        self _meth_8060();
        wait 1;
    }
}

_id_6156()
{
    var_0 = self.classname;

    if ( isdefined( self._id_824C ) && self._id_824C > 0 )
        return;

    if ( !isdefined( level._id_A372[var_0] ) )
        return;

    var_1 = 0;

    if ( isdefined( self._id_81FD ) )
        var_1 = self._id_81FD;

    var_2 = level._id_A372[var_0];

    if ( !isdefined( var_2 ) )
        return;

    var_3 = isdefined( self._id_0165 ) && self._id_0165 == "onemg";

    foreach ( var_11, var_5 in var_2 )
    {
        var_6 = self _meth_8181( var_5._id_95A6 );
        var_7 = self gettagorigin( var_5._id_95A6 );
        var_8 = _func_110( var_6, ( 0, -1 * var_1, 0 ) );
        var_9 = undefined;

        if ( isdefined( var_5._id_6A1B ) )
            var_9 = var_7 + _func_112( var_5._id_6A1B, var_6 );
        else
            var_9 = var_7;

        var_10 = _func_016( var_5._id_231A, var_9, var_5._id_5135 );
        var_10._id_01D1 = var_5._id_5135;
        var_10.angles = var_8;

        if ( isdefined( var_5._id_9B81 ) && var_5._id_9B81 == 1 )
            var_10 _meth_85A2( self );

        if ( isdefined( var_5._id_3238 ) && var_5._id_3238 == 1 )
            var_10 _meth_85A6( 1 );

        var_10 _meth_808C();

        if ( isdefined( var_5._id_6A1B ) )
            var_10 _meth_8055( self, var_5._id_95A6, var_5._id_6A1B, ( 0, -1 * var_1, 0 ) );
        else
            var_10 _meth_8055( self, var_5._id_95A6, ( 0, 0, 0 ), ( 0, -1 * var_1, 0 ) );

        var_10 setmodel( var_5.model );
        var_10._id_5847 = 1;
        var_10._id_6DB3 = self;
        var_10._id_82B2 = self._id_82B2;
        var_10 makeusable();
        _id_85BC( var_10 );

        if ( isdefined( self._id_8198 ) )
            var_10._id_8198 = self._id_8198;

        if ( isdefined( var_5._id_2D32 ) )
            var_10._id_2D32 = var_5._id_2D32;

        if ( isdefined( var_5._id_2A8A ) )
            var_10._id_2A8A = var_5._id_2A8A;

        if ( isdefined( var_5._id_00FC ) )
            var_10._id_00FC = var_5._id_00FC;

        if ( isdefined( var_5._id_0071 ) )
            var_10 _meth_85A9( var_5._id_0071 );

        if ( isdefined( var_5._id_5C65 ) )
            var_10 _meth_8151( var_5._id_5C65 );

        if ( isdefined( var_5._id_7E85 ) )
            var_10 _meth_8150( var_5._id_7E85 );

        if ( isdefined( var_5._id_9A94 ) )
            var_10 _meth_8152( var_5._id_9A94 );

        if ( isdefined( var_5._id_1B4A ) )
            var_10 _meth_8153( var_5._id_1B4A );

        self._id_615C[var_11] = var_10;
        var_10._id_7594 = _id_02D7::_id_42C5( self, var_11 );

        if ( var_3 )
            break;
    }

    var_12 = _id_02FA::_id_40B2( self._id_00EB, "leftarc" );
    var_13 = _id_02FA::_id_40B2( self._id_0155, "rightarc" );
    var_14 = _id_02FA::_id_40B2( self._id_01B3, "toparc" );
    var_15 = _id_02FA::_id_40B2( self._id_002C, "bottomarc" );
    var_16 = _id_02FA::_id_40B2( self._id_00FC, "maxrange" );
    var_17 = _id_02FA::_id_40B2( self._id_0BA3, "aispread" );
    var_18 = _id_02FA::_id_40B2( self._id_01D8, "yawconvergencetime" );
    var_19 = _id_02FA::_id_40B2( self._id_012E, "pitchconvergencetime" );
    var_20 = _id_02FA::_id_40B2( self._id_94FB, "suppressiontime" );

    foreach ( var_24, var_10 in self._id_615C )
    {
        var_22 = level._id_A372[var_0][var_24]._id_2BD0;

        if ( isdefined( var_22 ) )
            var_10 _id_9F50( var_22 );

        var_10._id_81FA = self._id_81FA;

        if ( isdefined( var_12 ) && isdefined( var_12[var_24] ) )
            var_10 _meth_8151( _func_0AD( var_12[var_24] ) );

        if ( isdefined( var_13 ) && isdefined( var_13[var_24] ) )
            var_10 _meth_8150( _func_0AD( var_13[var_24] ) );

        if ( isdefined( var_14 ) && isdefined( var_14[var_24] ) )
            var_10 _meth_8152( _func_0AD( var_14[var_24] ) );

        if ( isdefined( var_15 ) && isdefined( var_15[var_24] ) )
            var_10 _meth_8153( _func_0AD( var_15[var_24] ) );

        if ( isdefined( var_16 ) && isdefined( var_16[var_24] ) )
            var_10 _meth_85DB( _func_0AD( var_16[var_24] ) );

        if ( isdefined( var_17 ) && isdefined( var_17[var_24] ) )
            var_10 _meth_8105( _func_0AD( var_17[var_24] ) );

        if ( isdefined( var_18 ) && isdefined( var_18[var_24] ) )
            var_10 _meth_812E( _func_0AD( var_18[var_24], "yaw" ) );

        if ( isdefined( var_19 ) && isdefined( var_19[var_24] ) )
            var_10 _meth_812E( _func_0AD( var_19[var_24], "pitch" ) );

        if ( isdefined( var_20 ) && isdefined( var_20[var_24] ) )
            var_10 _meth_8106( _func_0AD( var_20[var_24] ) );

        var_10 _meth_8033( 0 );
        thread _id_031A::_id_89EF( var_10, self );

        if ( isdefined( level._id_A2CC ) && isdefined( level._id_A2CC[self.classname] ) )
        {
            if ( isdefined( var_10._id_7594 ) )
            {
                var_23 = _id_0324::_id_0E2D( self, var_10._id_7594 );

                if ( isdefined( var_23 ) && isdefined( var_23._id_45E6 ) && var_23._id_45E6 )
                    var_10 thread _id_0324::_id_9F24( self, var_10 );

                if ( isdefined( var_23 ) && isdefined( var_23._id_451A ) )
                    thread _id_032F::_id_9F41( var_10, var_10._id_7594 );
            }
        }
    }

    _id_067A( undefined, 1 );
    _id_4A16( self, 0 );
}

_id_4A16( var_0, var_1 )
{
    if ( !isdefined( var_0 ) )
        return;

    var_2 = self;

    if ( isdefined( var_2._id_82C7 ) )
    {
        if ( var_2._id_82C7 == 0 )
            var_0 _id_0679();
        else if ( var_2._id_82C7 == 1 )
            var_0 _id_067A();
        else if ( var_2._id_82C7 == 2 )
            var_0 _id_0678();
    }

    var_0 _id_4A17( var_2, var_1 );
    var_3 = _id_02FA::_id_40B2( var_2._id_82C8, "script_turretmg_multiple", var_1 );

    if ( !isdefined( var_3 ) || var_3.size == 0 )
        return;

    var_4 = [];
    var_5 = [];
    var_6 = [];

    foreach ( var_9, var_8 in var_3 )
    {
        if ( var_8 == 2 )
        {
            var_6[var_6.size] = var_9;
            continue;
        }

        if ( var_8 == 1 )
        {
            var_4[var_4.size] = var_9;
            continue;
        }

        var_5[var_5.size] = var_9;
    }

    if ( isdefined( var_5 ) && var_5.size > 0 )
        var_0 thread _id_0679( var_5 );

    if ( isdefined( var_4 ) && var_4.size > 0 )
        var_0 thread _id_067A( var_4 );

    if ( isdefined( var_6 ) && var_6.size > 0 )
        var_0 thread _id_0678( var_6 );
}

_id_4A17( var_0, var_1 )
{
    if ( !isdefined( var_0._id_82E1 ) || !_id_039B::_id_4B4B() )
        return;

    var_2 = "none";

    if ( var_0._id_82E1 == 0 )
        var_2 = "off";
    else if ( var_0._id_82E1 == 1 )
        var_2 = "on";
    else if ( var_0._id_82E1 == 2 )
        var_2 = "forcedfire";

    if ( var_2 == "on" )
        _id_039B::_id_A3E7();
    else if ( var_2 == "off" )
        _id_039B::_id_A3E6();
}

_id_9F50( var_0 )
{
    self._id_2BD0 = var_0;
}

_id_85BC( var_0 )
{
    switch ( self._id_82B2 )
    {
        case "friendly":
        case "allies":
            var_0 _meth_8130( "allies" );
            break;
        case "enemy":
        case "axis":
            var_0 _meth_8130( "axis" );
            break;
        case "team3":
            var_0 _meth_8130( "team3" );
            break;
        default:
            break;
    }
}

_id_4712( var_0 )
{
    var_1 = -1;
    var_2 = self _meth_824D();
    var_3 = int( var_2 / 2.0 );

    if ( var_3 % 2 != 0 )
        var_3 = var_3 + 1;

    if ( var_3 < var_2 )
        var_1 = var_3;

    if ( isdefined( var_0 ) && var_0 && var_1 + 1 < var_2 )
        var_1 = var_1 + 1;

    return var_1;
}

_id_33E5()
{
    common_scripts\utility::_id_A70A( "death", "suspend_drive_anims" );

    if ( isdefined( self ) )
        self._id_9524 = 1;
}

_id_0E95()
{
    if ( !isdefined( self._id_AA11 ) )
        self._id_AA11 = 1;

    var_0 = self.classname;
    var_1 = 0.05;
    var_2 = _id_4712();
    var_3 = -1;
    var_4 = 0;

    if ( isdefined( level._id_A30D ) && isdefined( level._id_A30D[var_0] ) && level._id_A30D[var_0] == 1 )
    {
        var_4 = 1;
        var_3 = _id_4712( 1 );
    }

    var_5 = -1000000;
    var_6 = -1000000;
    self _meth_810F( #animtree );

    if ( !isdefined( level._id_A30A[var_0] ) )
        return;

    if ( !isdefined( level._id_A30E[var_0] ) )
        var_4 = 0;

    var_7 = level._id_A30C[var_0];
    var_8 = 1.0;

    if ( isdefined( level._id_A30B ) && isdefined( level._id_A30B[var_0] ) )
        var_8 = level._id_A30B[var_0];

    var_9 = self._id_AA11;
    var_10 = self;
    var_11 = level._id_A30A[var_0];
    var_12 = level._id_A30E[var_0];
    thread _id_33E5();

    while ( !isdefined( self._id_9524 ) || self._id_9524 == 0 )
    {
        if ( isdefined( level._id_0E96 ) )
            var_10 = _id_0630();

        if ( !var_7 )
        {
            if ( isdefined( self._id_9524 ) )
            {
                waitframe();

                if ( !isdefined( self ) )
                    return;

                continue;
            }

            var_10 _meth_8146( level._id_A30A[var_0], 1, 0.2, var_8 );
            return;
        }

        var_13 = self _meth_8284( var_2 );
        var_14 = var_13 / var_7;

        if ( var_14 != var_5 )
        {
            var_10 _meth_8146( var_11, 1, var_1, var_14 );
            var_5 = var_14;
        }

        if ( var_4 )
        {
            var_15 = self _meth_8284( var_3 );
            var_16 = var_15 / var_7;

            if ( var_16 != var_6 )
            {
                var_10 _meth_8146( var_12, 1, var_1, var_16 );
                var_6 = var_16;
            }
        }

        wait( var_1 );

        if ( !isdefined( self ) )
            return;
    }
}

_id_880A( var_0, var_1 )
{
    var_2 = [[ var_1 ]]( var_0.targetname );
    var_2._id_2E6C = 0;
}

_id_8756()
{
    foreach ( var_1 in _func_0CB() )
    {
        if ( isdefined( var_1._id_82DC ) )
            level._id_A39C = _id_0F6E( level._id_A39C, var_1._id_82DC, var_1 );
    }

    foreach ( var_1 in _func_0CD() )
    {
        if ( isdefined( var_1._id_82DC ) )
            level._id_A3A0 = _id_0F6E( level._id_A3A0, var_1._id_82DC, var_1 );
    }
}

_id_0F6E( var_0, var_1, var_2 )
{
    if ( !isdefined( var_0[var_1] ) )
        var_0[var_1] = [];

    var_0[var_1][var_0[var_1].size] = var_2;
    return var_0;
}

_id_55C7( var_0 )
{
    return isdefined( var_0.classname ) && var_0.classname == "script_origin";
}

_id_6713()
{
    var_0 = 0;

    if ( isdefined( self.spawnflags ) && self.spawnflags & 1 )
    {
        if ( isdefined( self._id_8144 ) )
            level._id_A2E9[level._id_A2E9.size] = self;

        level._id_A3C1[level._id_A3C1.size] = self;
    }

    if ( isdefined( self._id_82D6 ) && isdefined( self.targetname ) )
    {
        var_1 = undefined;

        if ( isdefined( _id_41A3( self.targetname ) ) )
            var_1 = ::_id_41A4;

        if ( isdefined( _id_41A5( self.targetname ) ) )
            var_1 = ::_id_41A6;

        if ( isdefined( var_1 ) )
        {
            _id_880A( self, var_1 );
            var_0 = 1;
        }
        else
            _id_8845( self );

        level._id_A303 = _id_0F6E( level._id_A303, self._id_82D6, self );

        if ( level._id_A303[self._id_82D6].size > 2 )
        {

        }
    }

    if ( isdefined( self._id_81C6 ) )
    {
        level._id_A31E = _id_0F6E( level._id_A31E, self._id_81C6, self );
        self._id_4001 = 0;
    }

    if ( isdefined( self._id_81A0 ) )
    {
        if ( !isdefined( level._id_3C77[self._id_81A0] ) )
            common_scripts\utility::flag_init( self._id_81A0 );
    }

    if ( isdefined( self._id_819B ) )
    {
        if ( !isdefined( level._id_3C77[self._id_819B] ) )
            common_scripts\utility::flag_init( self._id_819B );
    }

    if ( isdefined( self._id_81A3 ) )
    {
        if ( !isdefined( level._id_3C77[self._id_81A3] ) )
            common_scripts\utility::flag_init( self._id_81A3 );
    }

    if ( isdefined( self._id_82DD ) || isdefined( self._id_82DE ) || isdefined( self._id_81C6 ) || isdefined( self._id_82DA ) )
        var_0 = 1;

    if ( var_0 )
        _id_0957( self );
}

_id_89DE()
{
    level._id_A396 = [];
    var_0 = [];
    var_0 = common_scripts\utility::_id_0F73( _func_1DD(), getentarray( "script_origin", "code_classname" ) );
    var_0 = common_scripts\utility::_id_0F73( var_0, level.struct );
    var_0 = common_scripts\utility::_id_0F73( var_0, getentarray( "trigger_radius", "code_classname" ) );
    var_0 = common_scripts\utility::_id_0F73( var_0, getentarray( "trigger_disk", "code_classname" ) );
    var_0 = common_scripts\utility::_id_0F73( var_0, getentarray( "trigger_multiple", "code_classname" ) );
    var_0 = common_scripts\utility::_id_0F73( var_0, getentarray( "trigger_lookat", "code_classname" ) );
    common_scripts\utility::_id_0FB2( var_0, ::_id_6713 );
}

_id_55C8( var_0 )
{
    if ( !isdefined( var_0.targetname ) )
        return 0;

    return isdefined( common_scripts\utility::_id_46B5( var_0.targetname, "targetname" ) );
}

_id_89F1( var_0 )
{
    var_1 = [];
    level._id_39DA = [];

    foreach ( var_3 in var_0 )
    {
        if ( var_3 _id_2198() )
            continue;
        else
            var_1[var_1.size] = var_3;
    }

    _id_2159();

    foreach ( var_6 in var_1 )
        thread _id_A346( var_6 );
}

_id_2159()
{
    if ( !level._id_39DA.size )
    {
        level._id_39DA = undefined;
        return;
    }

    foreach ( var_1 in level._id_39DA )
    {

    }
}

_id_2198()
{
    if ( isdefined( self._id_82DD ) && !_func_194( self ) )
    {
        level._id_39DA[level._id_39DA.size] = self;
        return 1;
    }

    return _func_194( self );
}

_id_A35D()
{
    var_0 = self.classname;

    if ( !isdefined( level._id_A35D ) || !isdefined( level._id_A35D[var_0] ) )
        wait 2;

    if ( isdefined( self._id_829A ) )
        self.health = self._id_829A;
    else if ( level._id_A35D[var_0] == -1 )
        return;
    else if ( isdefined( level._id_A35F[var_0] ) && isdefined( level._id_A35E[var_0] ) )
        self.health = randomint( level._id_A35E[var_0] - level._id_A35F[var_0] ) + level._id_A35F[var_0];
    else
        self.health = level._id_A35D[var_0];

    if ( isdefined( level._id_2E0D[self.model] ) )
    {
        self.health = 2000;
        self._id_0075 = level._id_2E0D[self.model];
        _id_0286::_id_87D2( 1 );
    }
}

_id_874F( var_0 )
{
    if ( isdefined( self._id_615C ) && self._id_615C.size )
    {
        foreach ( var_2 in self._id_615C )
            var_2._id_8198 = var_0;
    }
}

_id_45B6( var_0 )
{
    var_1 = self _meth_814A( var_0 );
    var_2 = _func_065( var_0 );

    if ( var_1 == 0 )
        return 0;

    return self _meth_814A( var_0 ) / _func_065( var_0 );
}

_id_7EFA()
{
    var_0 = _func_065( _id_0321::_id_4417( "rotors" ) );

    for (;;)
    {
        self _meth_8146( _id_0321::_id_4417( "rotors" ), 1, 0, 1 );
        wait( var_0 );
    }
}

_id_9523()
{
    self _meth_810F( #animtree );
    self notify( "suspend_drive_anims" );
    var_0 = self.model;
    _id_5045();
}

_id_5047()
{
    self _meth_810F( #animtree );

    if ( !isdefined( level._id_A344[self.model] ) )
        return;

    foreach ( var_1 in level._id_A344[self.model] )
        self _meth_8146( var_1 );
}

_id_5045()
{
    var_0 = self.classname;

    if ( isdefined( level._id_A30A[var_0] ) )
        self _meth_813D( level._id_A30A[var_0], 0 );

    if ( isdefined( level._id_A30E[var_0] ) )
        self _meth_813D( level._id_A30E[var_0], 0 );
}

_id_5048()
{
    self _meth_810F( #animtree );

    if ( !isdefined( level._id_A344[self.model] ) )
        return;

    foreach ( var_1 in level._id_A344[self.model] )
        self _meth_813D( var_1, 0.2 );
}

_id_7F4D( var_0, var_1 )
{
    self endon( "death" );
    self endon( "kill_rumble_forever" );
    var_1.radius = self._id_7F4F;

    for (;;)
    {
        var_1 waittill( "trigger" );
        var_2 = self _meth_8283();

        if ( self._id_7F55 == 0 || var_2 == 0 )
        {
            wait 0.1;
            continue;
        }

        self _meth_80A0( var_0._id_7F47 );

        while ( self._id_7F55 && level.player istouching( var_1 ) && var_2 > 0.1 )
        {
            var_3 = 0.5;
            var_4 = _func_0AF( 1.0, var_2 / ( self _meth_84BA() * var_3 ) );
            _func_17F( self._id_7F54 * var_4, self._id_7F4A, self.origin, self._id_7F4F );
            wait( self._id_7F49 + _func_0A3( self._id_7F53 ) );
            var_2 = self _meth_8283();
        }

        self _meth_80A1( var_0._id_7F47 );
    }
}

_id_A3A1()
{
    var_0 = self.classname;
    var_1 = undefined;

    if ( isdefined( self._id_A3A3 ) )
        var_1 = self._id_A3A3;
    else if ( isdefined( level._id_A3A2 ) && isdefined( level._id_A3A2[var_0] ) )
        var_1 = level._id_A3A2;
    else if ( isdefined( level._id_A3A1[var_0] ) )
        var_1 = level._id_A3A1[var_0];

    if ( !isdefined( var_1 ) )
        return;

    var_2 = var_1.radius * 2;
    var_3 = -1 * var_1.radius;
    var_4 = spawn( "trigger_radius", self.origin + ( 0, 0, var_3 ), 0, var_1.radius, var_2 );
    var_4 _meth_8070();
    var_4 _meth_8055( self );
    self._id_7F56 = var_4;

    if ( !isdefined( self._id_7F55 ) )
        self._id_7F55 = 1;

    if ( isdefined( var_1._id_807E ) )
        self._id_7F54 = var_1._id_807E;
    else
        self._id_7F54 = 0.15;

    if ( isdefined( var_1.duration ) )
        self._id_7F4A = var_1.duration;
    else
        self._id_7F4A = 4.5;

    if ( isdefined( var_1.radius ) )
        self._id_7F4F = var_1.radius;
    else
        self._id_7F4F = 600;

    if ( isdefined( var_1._id_162F ) )
        self._id_7F49 = var_1._id_162F;
    else
        self._id_7F49 = 1;

    if ( isdefined( var_1._id_7A47 ) )
        self._id_7F53 = var_1._id_7A47;
    else
        self._id_7F53 = 1;

    thread _id_7F4D( var_1, var_4 );
    common_scripts\utility::_id_A70A( "death", "kill_rumble_forever" );

    if ( isdefined( self ) )
        self _meth_80A1( var_1._id_7F47 );
}

_id_A356()
{
    self notify( "kill_treads_forever" );
}

_id_57E3()
{
    var_0 = self._id_01C8;

    if ( isdefined( level._id_A34F[var_0] ) && level._id_A34F[var_0] )
        return 1;
    else
        return 0;
}

_id_A3AF()
{
    if ( !isdefined( level._id_A3AF[self.classname] ) )
        return;

    if ( getdvar( "950" ) == "1" )
        return;

    self endon( "death" );
    self endon( "stop_vehicle_shoot_shock" );

    for (;;)
    {
        self waittill( "weapon_fired" );

        if ( isdefined( self._id_8B0B ) )
            var_0 = self._id_8B0B;
        else
            var_0 = 400;

        var_1 = distance( self.origin, level.player.origin );

        if ( var_1 > var_0 )
            continue;

        if ( isdefined( level.player._id_3D48 ) && level.player._id_3D48 - gettime() > 200 )
            continue;

        if ( isdefined( self._id_8AEC ) && self._id_8AEC )
            continue;

        if ( isdefined( self._id_8AEE ) )
            var_2 = self._id_8AEE;
        else
        {
            var_3 = var_1 / var_0;
            var_2 = 4 - 3 * var_3;
        }

        level.player _meth_8182( level._id_A3AF[self.classname], var_2 );
    }
}

_id_A3AD()
{
    var_0 = self.classname;

    if ( !isdefined( self._id_82B2 ) && isdefined( level._id_A3C9[var_0] ) )
        self._id_82B2 = level._id_A3C9[var_0];

    level._id_A3FA[self._id_82B2] = common_scripts\utility::_id_0F6F( level._id_A3FA[self._id_82B2], self );
}

_id_A335()
{
    self endon( "death" );
    var_0 = self._id_01C8;

    if ( !common_scripts\utility::_id_3798( "unloaded" ) )
        common_scripts\utility::_id_3799( "unloaded" );
}

_id_43C5( var_0 )
{
    var_1 = _func_1DB( var_0, "targetname" );

    if ( !isdefined( var_1 ) )
        var_1 = _func_18E( var_0, "targetname" );
    else if ( _id_0666() )
    {

    }

    if ( !isdefined( var_1 ) )
    {
        var_2 = common_scripts\utility::_id_46B7( var_0, "targetname" );
        var_3 = [];

        if ( isdefined( var_2 ) )
        {
            foreach ( var_5 in var_2 )
            {
                if ( isdefined( var_5._id_82CD ) )
                    continue;

                var_3[var_3.size] = var_5;
            }
        }

        if ( var_3.size == 1 )
            var_1 = var_3[0];
        else
            var_1 = undefined;
    }

    return var_1;
}

_id_A39B()
{
    if ( !_id_0666() )
    {
        self _meth_8293( 35 );
        return;
    }

    var_0 = undefined;

    if ( isdefined( self._id_2944.target ) )
        var_0 = _id_43C5( self._id_2944.target );

    if ( !isdefined( var_0 ) )
        return;

    _id_0767( var_0 );
}

_id_4B30()
{
    return isdefined( level._id_A31D[self._id_01C8] );
}

_id_486E( var_0 )
{
    if ( !isdefined( self._id_81D0 ) )
        return 0;

    var_0 = _func_117( var_0 );

    if ( !isdefined( var_0 ) || !issubstr( var_0, "grenade" ) )
        return 0;

    if ( self._id_81D0 )
        return 1;
    else
        return 0;
}

_id_1D82( var_0 )
{
    if ( !isdefined( self._id_812F ) )
        return 0;

    var_0 = _func_117( var_0 );

    if ( !isdefined( var_0 ) || !issubstr( var_0, "bullet" ) || issubstr( var_0, "explosive" ) )
        return 0;

    if ( self._id_812F )
        return 1;
    else
        return 0;
}

_id_3957( var_0 )
{
    if ( !isdefined( self._id_8189 ) )
        return 0;

    var_0 = _func_117( var_0 );

    if ( !isdefined( var_0 ) || !issubstr( var_0, "explosive" ) )
        return 0;

    if ( self._id_8189 )
        return 1;
    else
        return 0;
}

_id_A3B2( var_0, var_1 )
{
    return !isdefined( var_0 ) && !_func_279( var_0 ) && self._id_82B2 != "neutral" || _id_1183( var_0 ) || _id_1185( var_0 ) || common_scripts\utility::_id_56C3() || _id_55AC( var_0 ) || _id_1D82( var_1 ) || _id_3957( var_1 ) || _id_486E( var_1 ) || var_1 == "MOD_MELEE";
}

_id_43C2()
{
    var_0 = self _meth_8251();

    if ( isdefined( var_0 ) )
        return var_0;
    else
    {
        foreach ( var_2 in self._id_615C )
        {
            if ( isdefined( var_2 ) )
            {
                var_0 = var_2 _meth_80E2();

                if ( isdefined( var_0 ) )
                    return var_0;
            }
        }
    }
}

_id_3EC8()
{
    self endon( "death" );

    if ( !isdefined( level._id_A08A ) )
        self endon( "stop_friendlyfire_shield" );

    var_0 = self.classname;

    if ( isdefined( level._id_A2E1[var_0] ) && !isdefined( self._id_812F ) )
        self._id_812F = level._id_A2E1[var_0];

    if ( isdefined( level._id_A332[var_0] ) && !isdefined( self._id_81D0 ) )
        self._id_81D0 = level._id_A332[var_0];

    if ( isdefined( self._id_823E ) )
    {
        self._id_823E = 1;
        self._id_1D74 = 5000;
        self.health = 350;
    }
    else
        self._id_823E = 0;

    self._id_4C17 = 20000;
    self.health = self.health + self._id_4C17;
    self._id_2937 = self.health;
    var_1 = undefined;
    var_2 = undefined;

    for ( var_3 = undefined; self.health > 0; var_3 = undefined )
    {
        self waittill( "damage", var_4, var_1, var_5, var_6, var_2, var_7, var_8, var_9, var_10, var_3 );

        foreach ( var_12 in self._id_299C )
            thread [[ var_12 ]]( var_4, var_1, var_5, var_6, var_2, var_7, var_8 );

        if ( isdefined( var_1 ) )
            var_1 _id_02E7::_id_7BD1();

        if ( isdefined( self._id_8147 ) )
        {
            var_14 = _id_43C2();

            if ( isdefined( var_14 ) && isplayer( var_14 ) )
            {
                var_15 = int( var_4 * self._id_8147 );
                var_4 = var_4 - var_15;
                _id_0321::sethealth_notmaxhealth( self.health + var_15 );
            }
        }

        if ( _id_A3B2( var_1, var_2 ) || _id_0664() )
            _id_0321::sethealth_notmaxhealth( self._id_2937 );
        else if ( _id_4B30() )
        {
            _id_7B93( var_1, var_4 );
            self._id_2937 = self.health;
        }
        else if ( _id_4DCA( var_2 ) )
        {
            _id_0321::sethealth_notmaxhealth( self._id_2937 );
            self._id_1D74 = self._id_1D74 - var_4;
        }
        else
            self._id_2937 = self.health;

        if ( _id_0286::_id_4487( var_2 ) == "splash" )
            self._id_7EB6 = 1;
        else
            self._id_7EB6 = undefined;

        if ( self.health < self._id_4C17 && !isdefined( self._id_A3C2 ) )
            break;

        var_4 = undefined;
        var_1 = undefined;
        var_5 = undefined;
        var_6 = undefined;
        var_2 = undefined;
        var_7 = undefined;
        var_8 = undefined;
        var_9 = undefined;
        var_10 = undefined;
    }

    self notify( "death", var_1, var_2, var_3 );
}

_id_4DCA( var_0 )
{
    if ( !self._id_823E )
        return 0;

    if ( self._id_1D74 <= 0 )
        return 0;

    if ( !isdefined( var_0 ) )
        return 0;

    if ( !issubstr( var_0, "BULLET" ) )
        return 0;
    else
        return 1;
}

_id_7B93( var_0, var_1 )
{
    var_2 = anglestoforward( self.angles );
    var_3 = vectornormalize( var_0.origin - self.origin );

    if ( vectordot( var_2, var_3 ) > 0.86 )
        self.health = self.health + int( var_1 * level._id_A31D[self._id_01C8] );
}

_id_0664()
{
    if ( isdefined( self._id_480F ) && self._id_480F )
        return 1;
    else
        return 0;
}

_id_55AC( var_0 )
{
    if ( !isdefined( self._id_80FB ) )
        return 0;

    if ( isdefined( var_0 ) && _func_0C1( var_0 ) && self._id_80FB == 1 )
        return 1;
    else
        return 0;
}

_id_1185( var_0 )
{
    if ( isdefined( self._id_82B2 ) && self._id_82B2 == "allies" && isdefined( var_0 ) && isplayer( var_0 ) )
        return 1;
    else if ( _func_0C1( var_0 ) && var_0.team == self._id_82B2 )
        return 1;
    else
        return 0;
}

_id_1183( var_0 )
{
    if ( isdefined( var_0 ) && isdefined( var_0._id_82B2 ) && isdefined( self._id_82B2 ) && var_0._id_82B2 == self._id_82B2 )
        return 1;

    return 0;
}

_id_A2DF()
{
    return _id_0761();
}

_id_AA12( var_0 )
{
    self._id_AA11 = common_scripts\utility::_id_98E7( var_0 <= 0, 0, 1 );
}

_id_5F90()
{
    if ( isdefined( level._id_5F91 ) )
    {
        thread [[ level._id_5F91 ]]();
        return;
    }

    var_0 = self.model;

    if ( !isdefined( level._id_A2FB[var_0] ) )
        return;

    self endon( "death" );

    for (;;)
    {
        self waittill( "weapon_fired" );
        _func_147( level._id_A2FB[var_0], self, "tag_engine_exhaust" );
        var_1 = self gettagorigin( "tag_flash" );
        var_2 = _func_080( var_1, var_1 + ( 0, 0, -128 ) );
        _func_175( var_2, 192, 100, 1 );
    }
}

_id_74E4()
{
    var_0 = level._id_A317[self.classname];

    if ( !isdefined( var_0 ) )
        return;

    var_1 = 0.2;
    var_2 = undefined;
    var_3 = _id_4712();

    for (;;)
    {
        if ( !isdefined( self ) )
            return;

        if ( !isalive( self ) || _id_5653() )
        {
            if ( isdefined( var_2 ) )
            {
                foreach ( var_5 in var_0._id_35A2 )
                {
                    waitframe();

                    if ( !isdefined( self ) )
                        return;

                    _func_148( var_2, _id_0630(), var_5 );
                }
            }

            return;
        }

        var_7 = var_0._id_359B;
        var_8 = self _meth_8284( var_3 ) / self _meth_84BA();

        if ( isdefined( self._id_38E1 ) )
            var_8 = var_8 * self._id_38E1;

        if ( isdefined( var_0._id_6051 ) && var_8 >= var_0._id_6052 )
            var_7 = var_0._id_6051;
        else if ( isdefined( var_0._id_60BB ) && var_8 >= var_0._id_60BC )
            var_7 = var_0._id_60BB;
        else if ( isdefined( var_0._id_61A7 ) && var_8 >= var_0._id_61A8 )
            var_7 = var_0._id_61A7;

        if ( !isdefined( var_2 ) || var_2 != var_7 )
        {
            foreach ( var_5 in var_0._id_35A2 )
            {
                if ( isdefined( var_2 ) )
                {
                    _func_148( var_2, _id_0630(), var_5 );
                    waitframe();

                    if ( !isdefined( self ) )
                        return;
                }

                _func_147( var_7, _id_0630(), var_5 );
                waitframe();

                if ( !isdefined( self ) )
                    return;
            }

            var_2 = var_7;
        }

        wait( var_1 );
    }
}

_id_74E3()
{
    var_0 = level._id_A316[self.classname];

    if ( !isdefined( var_0 ) )
        return;

    var_1 = 0.25;
    var_2 = undefined;
    var_3 = undefined;
    var_4 = _id_4712();

    for (;;)
    {
        if ( !isdefined( self ) )
            return;

        if ( !isalive( self ) || _id_5653() )
        {
            if ( isdefined( var_2 ) && isdefined( var_3 ) )
                _func_148( var_2, _id_0630(), var_3 );

            return;
        }

        var_5 = var_0._id_359B;
        var_3 = var_0._id_35A1;
        var_6 = self _meth_8284( var_4 ) / self _meth_84BA();

        if ( isdefined( self._id_3784 ) )
            var_6 = var_6 * self._id_3784;

        if ( isdefined( var_0._id_6051 ) && var_6 >= var_0._id_6052 )
            var_5 = var_0._id_6051;
        else if ( isdefined( var_0._id_60BB ) && var_6 >= var_0._id_60BC )
            var_5 = var_0._id_60BB;
        else if ( isdefined( var_0._id_61A7 ) && var_6 >= var_0._id_61A8 )
            var_5 = var_0._id_61A7;

        if ( !isdefined( var_2 ) || var_2 != var_5 )
        {
            if ( isdefined( var_2 ) )
            {
                _func_148( var_2, _id_0630(), var_3 );
                waitframe();

                if ( !isdefined( self ) )
                    return;
            }

            _func_147( var_5, _id_0630(), var_3 );
            var_2 = var_5;
        }

        wait( var_1 );
    }
}

_id_233C( var_0 )
{
    var_1 = self;
    var_2 = level._id_A2EC[var_1.classname];

    foreach ( var_6, var_4 in var_1._id_29C6 )
    {
        var_5 = var_2._id_ACB6[var_6];

        if ( var_4 >= 0 )
        {
            waitframe();

            if ( !isdefined( var_0 ) )
                return;

            _func_148( var_5[var_4], var_0, var_2._id_ACB7[var_6][0] );
            var_1._id_29C6[var_6] = undefined;
        }
    }
}

_id_29C9( var_0, var_1, var_2, var_3, var_4, var_5, var_6 )
{
    waitframe();

    if ( !isdefined( self ) )
        return;

    var_7 = self;
    var_8 = level._id_A2EC[var_7.classname];
    var_9 = _id_0630();
    var_10 = var_7 _id_0323::_id_A320() / var_7 _id_0323::_id_A321();

    if ( isdefined( var_7._id_0F1C ) )
        var_10 = var_10 * var_7._id_0F1C;

    if ( var_8._id_2F3D && var_10 < 0 )
    {
        var_7 _id_233C( var_9 );
        return;
    }

    var_10 = clamp( var_10, 0, 1 );

    if ( !isdefined( var_7._id_29C6 ) )
        var_7._id_29C6 = [];

    var_11 = -1;

    if ( var_0 < var_8._id_29AE )
    {

    }
    else if ( var_0 >= var_8._id_29AF )
        var_11 = var_8._id_ACB7.size - 1;
    else
    {
        var_12 = var_3;
        var_13 = 0;

        for ( var_14 = 0; var_14 < var_8._id_ACB7.size; var_14++ )
        {
            if ( !isdefined( var_8._id_ACB5[var_14] ) )
            {
                var_13 = 1;
                break;
            }

            var_15 = var_8._id_ACB5[var_14];
            var_15 = var_15 * var_15;
            var_16 = var_8._id_ACB7[var_14];

            for ( var_17 = 0; var_17 < var_16.size; var_17++ )
            {
                if ( var_17 == 0 )
                    continue;

                var_18 = var_16[var_17];
                var_19 = var_7 gettagorigin( var_18 );
                var_20 = var_12 - var_19;
                var_21 = _func_0E5( var_20 );

                if ( var_21 < var_15 )
                {
                    var_13 = 1;
                    break;
                }
            }

            if ( var_13 )
                break;
        }

        if ( var_13 )
            var_11 = var_14;
    }

    if ( var_11 >= 0 )
    {
        if ( !isdefined( var_7._id_29C6[var_11] ) )
        {
            if ( var_10 <= var_8._id_ACB4[var_11][0] )
                var_7._id_29C6[var_11] = -1;
        }
    }

    foreach ( var_27, var_23 in var_7._id_29C6 )
    {
        var_24 = var_8._id_ACB6[var_27];
        var_25 = var_8._id_ACB4[var_27];

        for ( var_26 = var_24.size - 1; var_26 >= 0; var_26-- )
        {
            if ( var_10 <= var_25[var_26] )
                break;
        }

        if ( var_26 >= 0 && var_26 != var_23 )
        {
            if ( var_23 >= 0 )
            {
                _func_148( var_24[var_23], var_9, var_8._id_ACB7[var_27][0] );
                waitframe();

                if ( !isdefined( self ) )
                    return;
            }

            _func_147( var_24[var_26], var_9, var_8._id_ACB7[var_27][0] );
            var_7._id_29C6[var_27] = var_26;
        }
    }
}

_id_45DA( var_0 )
{
    var_1 = undefined;
    var_2 = self._id_01C8;

    if ( isdefined( self._id_A3BC ) )
    {
        if ( isdefined( self._id_A3BC._id_3249 ) && self._id_3249 )
            return;
    }

    if ( isdefined( self.target ) )
    {
        var_1 = _func_1DB( self.target, "targetname" );

        if ( !isdefined( var_1 ) )
        {
            var_3 = getentarray( self.target, "targetname" );

            foreach ( var_5 in var_3 )
            {
                if ( var_5._id_003B == "script_origin" )
                {
                    var_1 = var_5;
                    break;
                }
            }
        }

        if ( !isdefined( var_1 ) )
            var_1 = common_scripts\utility::_id_46B5( self.target, "targetname" );
    }

    if ( !isdefined( var_1 ) )
    {
        if ( _id_0666() )
        {
            if ( isdefined( self._id_A340 ) )
                self [[ self._id_A340 ]]();
            else
                self _meth_8280( 60, 20, 10 );
        }

        return;
    }

    self._id_1146 = var_1;

    if ( !_id_0666() )
    {
        self.origin = var_1.origin;

        if ( !isdefined( var_0 ) )
            self _meth_827A( var_1 );
    }
    else if ( isdefined( self._id_018A ) )
        self _meth_8281( self._id_018A, 20 );
    else if ( isdefined( var_1._id_018A ) )
    {
        if ( isdefined( self._id_A340 ) )
            self [[ self._id_A340 ]]( var_1._id_018A, var_1.script_accel, var_1._id_8151 );
        else
        {
            var_7 = 20;
            var_8 = 10;

            if ( isdefined( var_1.script_accel ) )
                var_7 = var_1.script_accel;

            if ( isdefined( var_1._id_8151 ) )
                var_7 = var_1._id_8151;

            self _meth_8281( var_1._id_018A, var_7, var_8 );
        }
    }
    else if ( isdefined( self._id_A340 ) )
        self [[ self._id_A340 ]]();
    else
        self _meth_8280( 60, 20, 10 );

    thread _id_0767( undefined, _id_0666() );
}

_id_0768( var_0 )
{
    var_1 = self._id_A3C4[var_0];
    self._id_A3C4[var_0] = undefined;

    if ( self._id_A3C4.size )
        return;

    self _meth_8293( var_1 );
}

_id_076A( var_0, var_1, var_2 )
{
    if ( !isdefined( self._id_A3C4 ) )
        self._id_A3C4 = [];

    self _meth_8280( 0, var_1, var_2 );
    self._id_A3C4[var_0] = var_1;
}

_id_A034( var_0 )
{
    self endon( "death" );

    if ( isdefined( self._id_3794["prep_unload"] ) && common_scripts\utility::_id_3794( "prep_unload" ) )
        return;

    if ( issubstr( self.classname, "snowmobile" ) )
    {
        while ( self._id_01C4 > 15 )
            waitframe();
    }

    var_1 = _func_0B5( var_0.targetname, "target" );

    if ( isdefined( var_1 ) && self._id_7E77.size )
    {
        foreach ( var_3 in self._id_7E77 )
        {
            if ( _func_0C1( var_3 ) )
                var_3 thread _id_02FC::_id_47F8( var_1 );
        }
    }

    if ( _id_0666() )
    {
        if ( isdefined( self._id_6E52 ) )
        {
            self _meth_8296( 0, 0 );
            _id_A731();
            common_scripts\utility::_id_2CBE( 5, ::_meth_8296, 15, 15 );
        }
        else
        {
            self _meth_824A( 0 );
            _id_A75C( var_0 );
        }
    }
    else if ( !isdefined( self._id_64E9 ) || !self._id_64E9 )
    {
        if ( self _meth_8283() != 0 )
            self _meth_8280( 0, 35 );
    }

    if ( isdefined( var_0._id_0165 ) )
    {
        if ( var_0._id_0165 == "wait_for_flag" )
            common_scripts\utility::_id_3C9F( var_0._id_819A );
    }

    _id_076B( var_0._id_82CA );

    if ( _id_0324::_id_7E7A( var_0._id_82CA ) )
    {
        if ( isdefined( self._id_6E52 ) )
        {
            if ( isdefined( var_0._id_0165 ) )
            {
                if ( var_0._id_0165 == "para_unload_stop" )
                    self waittill( "unloaded" );
            }
        }
        else
            self waittill( "unloaded" );
    }

    if ( isdefined( var_0._id_81A3 ) || isdefined( var_0.script_delay ) )
        return;

    if ( isdefined( self ) )
        thread _id_A39B();
}

_id_6495( var_0 )
{
    var_1 = self.classname;

    if ( !isdefined( self._id_615C ) )
        return;

    if ( self._id_615C.size == 0 )
        return;

    foreach ( var_4, var_3 in self._id_615C )
    {
        var_3 _meth_8057();
        var_3 _meth_8055( var_0, level._id_A372[var_1][var_4]._id_95A6, ( 0, 0, 0 ), ( 0, 0, 0 ) );
    }
}

_id_A380()
{
    self._id_1146 = undefined;
    self notify( "newpath" );
    self _meth_8256( common_scripts\utility::_id_3D5C( self.angles )[1] );
    self _meth_8255( self.origin + ( 0, 0, 4 ), 1 );
}

_id_A731()
{
    var_0 = 4;
    var_1 = 400;
    var_2 = gettime() + var_1;

    while ( isdefined( self ) )
    {
        var_3 = self.origin[2] - self._id_2944.origin[2];

        if ( _func_0AE( var_3 ) <= var_0 )
            return;
        else
            var_2 = gettime() + var_1;

        if ( gettime() > var_2 )
        {
            _func_18B( "Chopper parachute unload: waittill_dropoff_height timed out!" );
            break;
        }

        waitframe();
    }
}

_id_2AAC()
{
    if ( self.health > 0 )
        self._id_7ED6 = 1;
}

_id_2AAB()
{
    self._id_7ED6 = undefined;
    self notify( "deathrolloff" );
}

_id_0679( var_0 )
{
    if ( _id_0666() && _id_4B6D() )
    {
        if ( isdefined( level._id_2213 ) )
        {
            self thread [[ level._id_2214 ]]();
            return;
        }
    }

    if ( !isdefined( self._id_615C ) )
        return;

    foreach ( var_3, var_2 in self._id_615C )
    {
        if ( isdefined( var_0 ) && !common_scripts\utility::_id_0F79( var_0, var_3 ) )
            continue;

        if ( isdefined( var_2._id_8198 ) )
            var_2._id_8198 = 0;

        var_2 notify( "turretstatechange" );
        var_2 _meth_806C( "manual" );
        var_2 animscripts\turret\_turret_ai::_id_9417();
    }

    if ( 0 && !isdefined( var_0 ) )
        _id_039B::_id_A3E6();
}

_id_067A( var_0, var_1 )
{
    if ( !isdefined( var_1 ) )
        var_1 = 0;

    if ( _id_0666() && _id_4B6D() )
    {
        self thread [[ level._id_2215 ]]();
        return;
    }

    if ( !isdefined( self._id_615C ) )
        return;

    foreach ( var_4, var_3 in self._id_615C )
    {
        if ( isdefined( var_0 ) && !common_scripts\utility::_id_0F79( var_0, var_4 ) )
            continue;

        var_3 _meth_805B();

        if ( isdefined( var_3._id_8198 ) )
            var_3._id_8198 = 1;

        if ( isdefined( var_3._id_2BD0 ) )
        {
            if ( var_3._id_2BD0 != "sentry" )
            {
                if ( !var_1 && var_3._id_2BD0 == "manual" )
                    var_3 _meth_806C( "auto_nonai" );
                else
                    var_3 _meth_806C( var_3._id_2BD0 );
            }
        }
        else
            var_3 _meth_806C( "auto_nonai" );

        _id_85BC( var_3 );

        if ( var_3 _meth_806D() == "auto_nonai" )
            var_3 animscripts\turret\_turret_ai::_id_1382( 1 );
    }

    if ( 0 && !isdefined( var_0 ) )
        _id_039B::_id_A3E7();
}

_id_0678( var_0 )
{
    if ( !isdefined( self._id_615C ) )
        return;

    foreach ( var_3, var_2 in self._id_615C )
    {
        if ( isdefined( var_0 ) && !common_scripts\utility::_id_0F79( var_0, var_3 ) )
            continue;

        if ( isdefined( var_2._id_8198 ) )
            var_2._id_8198 = 0;

        var_2 _meth_806C( "manual" );
        var_2 animscripts\turret\_turret_ai::_id_9417();
        var_2 thread _id_02D7::_id_32A9( var_2 _meth_856E() );
    }
}

_id_062A()
{
    if ( common_scripts\utility::_id_56C3() )
        _id_0286::_id_3DED();
    else
    {
        self _meth_805A();
        self _meth_82C3( 0 );
    }
}

_id_43BA()
{
    if ( !isdefined( self._id_82DC ) )
        return [];

    if ( !isdefined( level._id_A39C[self._id_82DC] ) )
        return [];

    return level._id_A39C[self._id_82DC];
}

_id_43BB()
{
    var_0 = [];

    if ( isdefined( self.target ) )
    {
        var_1 = getentarray( self.target, "targetname" );

        foreach ( var_3 in var_1 )
        {
            if ( !issubstr( var_3._id_003B, "actor" ) )
                continue;

            if ( !( var_3.spawnflags & 1 ) )
                continue;

            if ( isdefined( var_3._id_3231 ) )
                continue;

            var_0[var_0.size] = var_3;
        }
    }

    if ( !isdefined( self._id_82DC ) )
        return var_0;

    if ( isdefined( level._id_A3A0[self._id_82DC] ) )
        var_0 = common_scripts\utility::_id_0F73( var_0, level._id_A3A0[self._id_82DC] );

    return var_0;
}

_id_0767( var_0, var_1, var_2 )
{
    if ( _id_0666() )
        _id_A382( var_0, var_1, var_2 );
    else
        _id_A383( var_0 );
}

_id_0676()
{
    self endon( "death" );
    var_0 = 0;
    var_1 = 0;
    var_2 = 0;
    var_3 = self.origin[2] - 10.0;
    var_4 = self.angles[1];

    if ( self _meth_8569( 1 ) == 0 )
        return;

    if ( !isdefined( self ) )
        return;

    for (;;)
    {
        var_1 = _id_564F( self );
        waittillframeend;

        if ( !var_1 )
        {
            if ( var_1 != var_2 && var_0 )
            {
                self _meth_8570();
                var_0 = 0;
            }

            var_3 = self.origin[2];
            var_4 = self.angles[1];
            var_2 = var_1;
            waitframe();
        }
        else
        {
            var_5 = _id_646A( var_3, var_4 );

            if ( var_5 && var_0 )
            {
                self _meth_8570();
                var_0 = 0;
            }
            else if ( !var_5 && !var_0 )
            {
                self _meth_856F();
                var_0 = 1;
            }

            var_3 = self.origin[2];
            var_4 = self.angles[1];
            var_2 = var_1;
            wait 0.5;
        }
    }
}

_id_646A( var_0, var_1 )
{
    return _func_0AE( var_1 - self.angles[1] ) > 1.0 || _func_0AE( var_0 - self.origin[2] ) > 0.05 || self _meth_8283() > 0.01;
}

_id_564F( var_0 )
{
    var_1 = 1;

    if ( !isdefined( var_0 ) )
        var_1 = 0;

    if ( isdefined( var_0._id_366A ) )
        var_1 = var_0._id_366A;
    else if ( isdefined( var_0._id_817D ) )
        var_1 = var_0._id_817D;

    return var_1;
}

_id_0645( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = self;

    if ( isdefined( var_0._id_82DE ) )
        level._id_A3C0[var_0._id_82DE] = common_scripts\utility::_id_0F93( level._id_A3C0[var_0._id_82DE], var_0 );

    var_0 endon( "death" );

    if ( isdefined( var_0._id_4B99 ) )
        return;
    else
        var_0._id_4B99 = 1;

    var_0 common_scripts\utility::script_delay();
    var_0 notify( "start_vehiclepath" );

    if ( var_0 _id_0666() )
        var_0 notify( "start_dynamicpath" );
    else
    {
        var_1 = _func_1DB( var_0.target, "targetname" );

        if ( isdefined( var_1 ) )
            var_0 thread _id_0767( var_1 );

        var_0 _meth_827C();
    }
}

_id_06CD( var_0 )
{
    var_1 = _id_0640( var_0 );
    var_2 = [];

    foreach ( var_4 in var_1 )
        var_2[var_2.size] = _id_0769( var_4 );

    return var_2;
}

_id_0769( var_0 )
{
    if ( !_func_194( var_0 ) )
        return;

    var_1 = var_0 _meth_8225();

    if ( !isdefined( var_0._id_9043 ) )
        var_0._id_9043 = 0;

    var_0._id_9043++;
    var_0._id_A3BB = var_1;
    var_0._id_5B4F = var_1;
    var_0 thread _id_7CC4();
    var_1._id_A3BC = var_0;

    if ( isdefined( var_0._id_9DFE ) )
        var_1._id_9DFE = var_0._id_9DFE;

    thread _id_A346( var_1 );
    var_0 notify( "spawned", var_1 );
    return var_1;
}

_id_5A22( var_0 )
{
    var_0 waittill( "trigger" );
    _id_0321::_id_0F7B( level._id_A357[var_0._id_81E5] );
    level._id_A357[var_0._id_81E5] = [];
}

_id_764C()
{
    var_0 = [];
    var_1 = getentarray( "script_vehicle", "code_classname" );
    level._id_664F = [];
    var_2 = [];
    var_0 = [];

    if ( !isdefined( level._id_A3F5 ) )
        level._id_A3F5 = [];

    foreach ( var_4 in var_1 )
    {
        var_4._id_01C8 = _func_117( var_4._id_01C8 );

        if ( var_4._id_01C8 == "empty" )
            continue;

        if ( isdefined( var_4.spawnflags ) && var_4.spawnflags & 1 )
            var_2[var_2.size] = var_4;

        var_0[var_0.size] = var_4;

        if ( !isdefined( level._id_A3F5[var_4._id_01C8] ) )
            level._id_A3F5[var_4._id_01C8] = [];

        var_5 = "classname: " + var_4.classname;
        _id_7655( var_5, var_4 );
    }

    if ( level._id_664F.size > 0 )
    {
        var_7 = "";

        foreach ( var_10, var_9 in level._id_664F )
            var_7 = var_7 + " [" + ( var_10 + 1 ) + "." + var_9 + "]";

        var_11 = 1000;
        var_7 = getsubstr( var_7, 0, var_11 );
        level waittill( "never" );
    }

    return var_0;
}

_id_7655( var_0, var_1 )
{
    if ( isdefined( level._id_A3F5[var_1._id_01C8][var_1.classname] ) )
        return;

    if ( var_1.classname == "script_vehicle" )
        return;

    var_2 = 0;

    foreach ( var_4 in level._id_664F )
    {
        if ( var_4 == var_0 )
            var_2 = 1;
    }

    if ( !var_2 )
    {
        if ( isdefined( var_1.origin ) )
            var_0 = var_0 + " at origin " + var_1.origin;

        if ( isdefined( var_1.targetname ) )
            var_0 = var_0 + " targetname:" + var_1.targetname;

        if ( isdefined( var_1._id_01C8 ) )
            var_0 = var_0 + " vehicletype:" + var_1._id_01C8;

        level._id_664F[level._id_664F.size] = var_0;
    }
}

_id_8876()
{
    if ( isdefined( level._id_A3AE ) )
        return;

    level._id_A3AE = 1;
    level._id_A2FC = [];
    level._id_A3C0 = [];
    level._id_A39C = [];
    level._id_A2FA = [];
    level._id_A3A0 = [];
    level._id_A31E = [];
    level._id_A2E9 = [];
    level._id_A368 = [];
    level._id_A303 = [];
    level._id_A3C1 = [];
    level._id_A357 = [];
    level._id_4C92 = getentarray( "helicopter_crash_location", "targetname" );
    level._id_4C92 = common_scripts\utility::_id_0F73( level._id_4C92, _id_0321::_id_46B8( "helicopter_crash_location", "targetname" ) );
    level._id_A3FA = [];
    level._id_A3FA["allies"] = [];
    level._id_A3FA["axis"] = [];
    level._id_A3FA["neutral"] = [];
    level._id_A3FA["team3"] = [];

    if ( !isdefined( level._id_A3C9 ) )
        level._id_A3C9 = [];

    if ( !isdefined( level._id_A2F8 ) )
        level._id_A2F8 = [];

    if ( !isdefined( level._id_A2F5 ) )
        level._id_A2F5 = [];

    if ( !isdefined( level._id_A30A ) )
        level._id_A30A = [];

    if ( !isdefined( level._id_A30E ) )
        level._id_A30E = [];

    if ( !isdefined( level._id_116F ) )
        level._id_116F = [];

    if ( !isdefined( level._id_A3F0 ) )
        level._id_A3F0 = [];

    if ( !isdefined( level._id_A3F1 ) )
        level._id_A3F1 = [];

    if ( !isdefined( level._id_A33A ) )
        level._id_A33A = [];

    if ( !isdefined( level._id_A3D9 ) )
        level._id_A3D9 = [];

    if ( !isdefined( level._id_A3A1 ) )
        level._id_A3A1 = [];

    if ( !isdefined( level._id_A3A2 ) )
        level._id_A3A2 = [];

    if ( !isdefined( level._id_A372 ) )
        level._id_A372 = [];

    if ( !isdefined( level._id_A34F ) )
        level._id_A34F = [];

    if ( !isdefined( level._id_A2F0 ) )
        level._id_A2F0 = [];

    if ( !isdefined( level._id_0762 ) )
        level._id_0762 = [];

    if ( !isdefined( level._id_A3E4 ) )
        level._id_A3E4 = [];

    if ( !isdefined( level._id_A2CC ) )
        level._id_A2CC = [];

    if ( !isdefined( level._id_A3E5 ) )
        level._id_A3E5 = [];

    if ( !isdefined( level._id_A317 ) )
        level._id_A317 = [];

    if ( !isdefined( level._id_A316 ) )
        level._id_A316 = [];

    if ( !isdefined( level._id_A2FB ) )
        level._id_A2FB = [];

    if ( !isdefined( level._id_A3AF ) )
        level._id_A3AF = [];

    if ( !isdefined( level._id_A2EC ) )
        level._id_A2EC = [];

    if ( !isdefined( level._id_A341 ) )
        level._id_A341 = [];

    if ( !isdefined( level._id_A31D ) )
        level._id_A31D = [];

    if ( !isdefined( level._id_2E0D ) )
        level._id_2E0D = [];

    if ( !isdefined( level._id_A3E1 ) )
        level._id_A3E1 = [];

    if ( !isdefined( level._id_A332 ) )
        level._id_A332 = [];

    if ( !isdefined( level._id_A2E1 ) )
        level._id_A2E1 = [];

    if ( !isdefined( level._id_A2F3 ) )
        level._id_A2F3 = [];

    if ( !isdefined( level._id_A2EF ) )
        level._id_A2EF = [];

    if ( !isdefined( level._id_A344 ) )
        level._id_A344 = [];

    if ( !isdefined( level._id_4C99 ) )
        level._id_4C99 = [];

    if ( !isdefined( level._id_0B91 ) )
        level._id_0B91 = [];

    if ( !isdefined( level._id_A3B6 ) )
        level._id_A3B6 = [];

    if ( !isdefined( level._id_A2EE ) )
        level._id_A2EE = [];

    setdvarifuninitialized( "vehicle_gun_debug", "-1" );
    _id_0324::_id_875B();
}

_id_8A5C( var_0, var_1 )
{
    return _id_06DE( var_0, var_1 );
}

_id_A361( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = 512;

    var_1 = self.origin + ( 0, 0, var_0 );
    self _meth_8254( 10 );
    _id_8A5C( var_1, 1 );
    self waittill( "goal" );
}

_id_647B( var_0 )
{
    var_1 = _id_2AA4();
    var_1 _meth_8057();
    var_1 _meth_8055( var_0 );
}

_id_627F()
{
    var_0 = self._id_6296;
    var_0 endon( "death" );
    var_0 endon( "stop_model_dummy_death" );

    while ( isdefined( self ) )
    {
        self waittill( "death" );
        waittillframeend;
    }

    var_0 delete();
}

_id_647F( var_0, var_1 )
{
    var_0 _id_5D78( "all", self.classname );
    wait 0.3;
    thread _id_5D75( "all", self.classname );
}

_id_901E( var_0 )
{
    var_1 = [];
    var_2 = getentarray( var_0, "targetname" );
    var_3 = [];

    foreach ( var_5 in var_2 )
    {
        if ( !isdefined( var_5._id_003B ) || var_5._id_003B != "script_vehicle" )
            continue;

        if ( _func_194( var_5 ) )
            var_1[var_1.size] = _id_0769( var_5 );
    }

    return var_1;
}

_id_59FD( var_0 )
{
    if ( !isdefined( level._id_A2EE[var_0] ) )
        return;

    if ( isdefined( self._id_8C83 ) && self._id_8C83 )
        return;

    if ( _func_0C0( level._id_A2EE[var_0] ) )
    {
        if ( isdefined( self._id_766D ) )
            var_1 = self._id_766D;
        else
            var_1 = common_scripts\utility::random( level._id_A2EE[var_0] );

        return _id_59FE( var_1 );
    }

    return _id_59FE( level._id_A2EE[var_0] );
}

_id_59FE( var_0 )
{
    self._id_5A37 = 1;
    var_1 = common_scripts\utility::_id_8FFC();
    self _meth_828F( var_1.origin, var_1.angles, 0, 0 );
    self _meth_828D();
    self notify( "kill_death_anim", var_0 );

    if ( _func_031( var_0 ) )
    {
        self _meth_82C3( 0 );
        var_1 _id_0293::_id_0E79( self, var_0 );
    }
    else
    {
        self _meth_810F( #animtree );
        self _meth_8139( "vehicle_death_anim", var_1.origin, var_1.angles, var_0 );
        self _meth_8254( 30 );
        self _meth_8255( var_1.origin, 1 );
        self _meth_8256( var_1.angles[1] );
        self waittillmatch( "vehicle_death_anim", "end" );
    }

    var_1 delete();
    thread _id_2CC9( 7 );
}

_id_2CC9( var_0 )
{
    wait 7;

    if ( isdefined( self ) )
        self delete();
}

_id_A03D()
{
    if ( !isdefined( self._id_4B49 ) )
        return;

    while ( isdefined( self._id_5D72 ) && self._id_5D72.size )
        waitframe();
}

_id_39F3( var_0, var_1 )
{
    self endon( "death" );
    self endon( "delete_physics_sphere" );

    for (;;)
    {
        var_2 = self.origin;

        if ( isdefined( var_1 ) )
        {
            if ( _func_031( var_1 ) )
            {
                if ( self _meth_8445( var_1 ) != -1 )
                    var_2 = self gettagorigin( var_1 );
            }
            else if ( _func_296( var_1 ) )
            {
                var_2 = _func_112( var_1, self.angles );
                var_2 = var_2 + self.origin;
            }
        }

        if ( self _meth_8283() > 1 )
        {
            var_3 = self _meth_8289();
            var_2 = var_2 + var_3 * 0.1;
            _func_177( var_2, var_0, var_0, ( 0, 0, 0 ) );
        }

        waitframe();
    }
}
