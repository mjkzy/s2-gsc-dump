// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5368( var_0 )
{
    self._id_01D1[var_0] = spawnstruct();
    self._id_01D1[var_0]._id_7588 = "none";
    self._id_01D1[var_0]._id_4B5C = 1;

    if ( _func_0D0( var_0 ) != "" )
        self._id_01D1[var_0]._id_A1FF = 1;
    else
        self._id_01D1[var_0]._id_A1FF = 0;
}

_id_5853( var_0 )
{
    return isdefined( self._id_01D1[var_0] );
}

_id_8693()
{
    anim._id_2705 = 55;
    anim._id_0B76 = 10;
    anim._id_0B74 = 4096;
    anim._id_0B75 = 45;
    anim._id_0B73 = 20;
    anim._id_6DF6 = 25;
    anim._id_6DF4 = anim._id_0B74;
    anim._id_6DF5 = anim._id_0B75;
    anim._id_6DE9 = 30;
    anim._id_6075 = 65;
    anim._id_6074 = 65;
}

_id_38C6()
{

}

#using_animtree("generic_human");

main()
{
    self._id_0794 = spawnstruct();
    self._id_0794._id_5B0D = 0;
    self.primaryweapon = self._id_01D0;
    _id_3C6A();

    if ( !isdefined( self.primaryweapon ) || self.primaryweapon == "" )
        self.primaryweapon = "none";

    if ( self._id_835A == "" )
        self._id_835A = "none";

    if ( self._id_8C3C == "" )
        self._id_8C3C = "none";

    _id_5368( self.primaryweapon );
    _id_5368( self._id_835A );
    _id_5368( self._id_8C3C );
    self _meth_816F();
    self._id_0794._id_A9E5["left"] = "none";
    self._id_0794._id_A9E5["right"] = "none";
    self._id_0794._id_A9E5["chest"] = "none";
    self._id_0794._id_A9E5["back"] = "none";
    self._id_0794._id_A9E6["left"] = "none";
    self._id_0794._id_A9E6["right"] = "none";
    self._id_0794._id_A9E6["chest"] = "none";
    self._id_0794._id_A9E6["back"] = "none";
    self._id_5C10 = self._id_01D0;
    self._id_7EDC = %animscript_root;
    thread _id_1711();
    self._id_0794._id_7EBB = 3;
    self._id_0794._id_7EBC = 1;
    self._id_0794._id_7587 = "stand";
    self._id_0794._id_486F = "stand";
    self._id_0794._id_64B0 = "stop";
    self._id_0794._id_931A = "stop";
    self._id_0794._id_90C5 = "none";
    self._id_0794._id_48E8 = "none";
    self._id_0794._id_76E5 = -1;
    self._id_0082 = 1;
    self._id_61FF = 750;
    self._id_0794._id_6650 = 0;
    self._id_0794._id_252B = gettime();
    self._id_0794._id_5B97 = gettime();
    self._id_0794._id_94F8 = 0;
    self._id_0794._id_2F8D = !self _meth_8138();
    self._id_0794._id_5EBD = 0;
    self._id_0794._id_6DED = 0;
    self._id_0794._id_5BDA = 0;
    self._id_0794._id_66C2 = 0;
    self._id_0794._id_7AB9 = 0.8;

    if ( self.team != "allies" )
        self._id_4B36 = 1;

    self._id_0794._id_75F1 = undefined;
    self._id_0794._id_915E = "stand";
    self._id_059B = 0;
    self._id_066D = 0;
    thread _id_376F();
    self._id_15F2 = 1;
    self._id_0794._id_6259 = 0;
    self._id_0794._id_6718 = 0;
    self._id_0794._id_6259 = 0;
    self._id_0794._id_625B = 0;
    self._id_0794._id_2F95 = 0;
    self._id_0859 = 1;
    self._id_2128 = 0;
    self._id_8C4A = 0;
    self._id_8C49 = 1;
    self._id_6649 = 1;
    self._id_2BD7 = 55;
    self._id_0794._id_66CF = 0;

    if ( !isdefined( self._id_81B1 ) )
        self._id_81B1 = 0;

    _id_8A4E();
    self._id_5B96 = 0;
    self._id_2534 = 0;
    self._id_94F5 = 0;
    self._id_94F7 = 0;

    if ( self.team == "allies" )
        self._id_94FA = 0.5;
    else
        self._id_94FA = 0.0;

    if ( self.team == "allies" )
        self._id_7A49 = 0;
    else
        self._id_7A49 = 256;

    self._id_0DB1 = 8000;
    self._id_0DB2 = 0;
    self._id_38CE = [];
    self._id_38CE["corner"] = 1;
    self._id_38CE["cover_crouch"] = 1;
    self._id_38CE["stop"] = 1;
    self._id_38CE["stop_immediate"] = 1;
    self._id_38CE["move"] = 1;
    self._id_38CE["exposed"] = 1;
    self._id_38CE["corner_normal"] = 1;
    var_0 = getarraykeys( self._id_38CE );

    for ( var_1 = 0; var_1 < var_0.size; var_1++ )
        common_scripts\utility::_id_23B8( var_0[var_1] );

    self._id_7AA4 = 0;
    thread _id_86D3();
    self._id_8B89 = 0;

    if ( !isdefined( level._id_2F8F ) )
        thread _id_6AE3();
}

_id_86D3()
{
    self endon( "death" );

    if ( !isdefined( level._id_5DF3 ) )
        level waittill( "loadout complete" );

    _id_02DF::_id_4238();
}

_id_7570()
{
    for (;;)
    {
        if ( self _meth_81C9( "stand" ) )
        {
            var_0[0] = "stand allowed";
            var_1[0] = ( 0, 1, 0 );
        }
        else
        {
            var_0[0] = "stand not allowed";
            var_1[0] = ( 1, 0, 0 );
        }

        if ( self _meth_81C9( "crouch" ) )
        {
            var_0[1] = "crouch allowed";
            var_1[1] = ( 0, 1, 0 );
        }
        else
        {
            var_0[1] = "crouch not allowed";
            var_1[1] = ( 1, 0, 0 );
        }

        if ( self _meth_81C9( "prone" ) )
        {
            var_0[2] = "prone allowed";
            var_1[2] = ( 0, 1, 0 );
        }
        else
        {
            var_0[2] = "prone not allowed";
            var_1[2] = ( 1, 0, 0 );
        }

        var_2 = self _meth_8091() + ( 0, 0, 30 );
        var_3 = ( 0, 0, -10 );

        for ( var_4 = 0; var_4 < var_0.size; var_4++ )
            var_5 = ( var_2[0] + var_3[0] * var_4, var_2[1] + var_3[1] * var_4, var_2[2] + var_3[2] * var_4 );

        waitframe();
    }
}

_id_8A4E()
{
    if ( !isdefined( self._id_0ED0 ) || !isdefined( self._id_64BA ) )
        _id_8413();
}

_id_8413()
{
    self._id_0ED0 = 0.9 + _func_0A3( 0.2 );
    self._id_64DF = 0.9 + _func_0A3( 0.2 );
    self._id_64BA = 1;
    self._id_8C3E = 1.35;
}

_id_5134( var_0, var_1, var_2, var_3 )
{
    anim waittill( "new exceptions" );
}

_id_35F8( var_0, var_1, var_2, var_3 )
{

}

_id_376F()
{

}

_id_536A()
{
    level._id_AA2C[0] = -36.8552;
    level._id_AA2C[1] = -27.0095;
    level._id_AA2C[2] = -15.5981;
    level._id_AA2C[3] = -4.37769;
    level._id_AA2C[4] = 17.7776;
    level._id_AA2C[5] = 59.8499;
    level._id_AA2C[6] = 104.808;
    level._id_AA2C[7] = 152.325;
    level._id_AA2C[8] = 201.052;
    level._id_AA2C[9] = 250.244;
    level._id_AA2C[10] = 298.971;
    level._id_AA2C[11] = 330.681;
}

_id_3C6A()
{
    if ( isdefined( anim._id_67E7 ) )
        return;

    anim._id_67E7 = 1;
    anim._id_A20B = 0;
    _id_02D2::_id_51F5();
    level.player._id_5521 = 0;
    level._id_66C1 = randomint( 3 );
    level._id_5BCD = 100;
    anim._id_2BC3 = ::_id_35F8;
    _id_52A8();
    setdvar( "scr_expDeathMayMoveCheck", "on" );
    _id_02DF::_id_8970();
    anim._id_0EBE = 0;
    anim._id_252F = 10000;
    anim._id_2530 = 6000;
    _id_52C3();
    _id_528F();

    if ( !isdefined( anim._id_6C19 ) )
    {
        anim._id_6C1B = animscripts\notetracks::_id_749E;
        anim._id_6C19 = animscripts\notetracks::_id_749D;
    }

    if ( !isdefined( anim._id_6C1A ) )
        anim._id_6C1A = [];

    if ( !isdefined( anim._id_6C1C ) )
        anim._id_6C1C = [];

    anim._id_3BC7["scripted"] = animscripts\notetracks::_id_3BD0;
    anim._id_3BC7["cover_right"] = animscripts\notetracks::_id_8B23;
    anim._id_3BC7["cover_left"] = animscripts\notetracks::_id_8B23;
    anim._id_3BC7["cover_crouch"] = animscripts\notetracks::_id_8B23;
    anim._id_3BC7["cover_stand"] = animscripts\notetracks::_id_8B23;
    anim._id_3BC7["move"] = animscripts\notetracks::_id_8B23;
    animscripts\notetracks::_id_7BF0();

    if ( !isdefined( level._id_3C77 ) )
        common_scripts\utility::_id_51D1();

    _id_02BA::_id_8724();
    level._id_6DE8 = undefined;
    animscripts\face::_id_5314();
    anim._id_14FD = [];
    anim._id_14FA = 0;
    anim.player = getentarray( "player", "classname" )[0];
    _id_5297();
    _id_536A();
    _id_52A7();
    _id_8693();
    anim._id_5B7D = -100000;
    _id_8A3D();
    thread _id_0BA5();
}

_id_52A8()
{

}

_id_5297()
{

}

_id_52A7()
{
    anim._id_6887 = _func_0A4( 0, 15 );
    anim._id_6886 = _func_0A4( 0, 10 );
    anim._id_66BD = gettime() + _func_0A4( 0, 20000 );
    anim._id_66BE = gettime() + _func_0A4( 0, 10000 );
    anim._id_66BC = gettime() + _func_0A4( 0, 15000 );
}

_id_52C3()
{
    for ( var_0 = 0; var_0 < level.players.size; var_0++ )
    {
        var_1 = level.players[var_0];
        var_1._id_4870["fraggrenade"] = _func_0A4( 1000, 20000 );
        var_1._id_4870["flash_grenade"] = _func_0A4( 1000, 20000 );
        var_1._id_4870["grenade_frag_usa"] = _func_0A4( 0, 20000 );
        var_1._id_4870["grenade_frag_ger"] = _func_0A4( 0, 20000 );
        var_1._id_4870["double_grenade"] = _func_0A4( 1000, 60000 );
        var_1._id_4870["grenade_smoke_usa"] = _func_0A4( 10000, 20000 );
        var_1._id_4870["microwave_grenade"] = _func_0A4( 1000, 20000 );
        var_1._id_6890 = 0;
        var_1._id_5BA0 = -1000000;
        var_1._id_5B9E = -1000000;
        var_1 thread _id_86D5();
    }

    anim._id_4870["AI_fraggrenade"] = _func_0A4( 0, 20000 );
    anim._id_4870["AI_grenade_frag_usa"] = _func_0A4( 0, 20000 );
    anim._id_4870["AI_grenade_frag_ger"] = _func_0A4( 0, 20000 );
    anim._id_4870["AI_flash_grenade"] = _func_0A4( 0, 20000 );
    anim._id_4870["AI_grenade_smoke_usa"] = _func_0A4( 0, 20000 );
    anim._id_4870["AI_microwave_grenade"] = _func_0A4( 0, 20000 );
}

_id_528F()
{
    level._id_5B6D = [];
    level._id_5B6D["axis"] = 0;
    level._id_5B6D["allies"] = 0;
    level._id_5B6D["team3"] = 0;
    level._id_5B6D["neutral"] = 0;
    level._id_5B6B = [];
    level._id_5B6B["axis"] = ( 0, 0, 0 );
    level._id_5B6B["allies"] = ( 0, 0, 0 );
    level._id_5B6B["team3"] = ( 0, 0, 0 );
    level._id_5B6B["neutral"] = ( 0, 0, 0 );
    level._id_5B6C = [];
    level._id_5B6C["axis"] = ( 0, 0, 0 );
    level._id_5B6C["allies"] = ( 0, 0, 0 );
    level._id_5B6C["team3"] = ( 0, 0, 0 );
    level._id_5B6C["neutral"] = ( 0, 0, 0 );
    level._id_5B6A = [];
    level._id_0A17 = [];
    level._id_0A17["axis"] = 0;
    level._id_0A17["allies"] = 0;
    level._id_0A17["team3"] = 0;
    level._id_0A17["neutral"] = 0;
    level._id_0A19 = 30000;
    level._id_0A18 = 3;
}

_id_0BA5()
{
    var_0 = 0;
    var_1 = 3;

    for (;;)
    {
        var_2 = _func_0CB();

        if ( var_2.size == 0 )
        {
            waitframe();
            var_0 = 0;
            continue;
        }

        for ( var_3 = 0; var_3 < var_2.size; var_3++ )
        {
            if ( !isdefined( var_2[var_3] ) )
                continue;

            var_2[var_3] notify( "do_slow_things" );
            var_0++;

            if ( var_0 == var_1 )
            {
                waitframe();
                var_0 = 0;
            }
        }
    }
}

_id_86D5()
{
    waittillframeend;

    if ( isdefined( self._id_489A._id_73EF ) )
    {
        var_0 = int( self._id_489A._id_73EF * 0.7 );

        if ( var_0 < 1 )
            var_0 = 1;

        self._id_4870["fraggrenade"] = _func_0A4( 0, var_0 );
        self._id_4870["flash_grenade"] = _func_0A4( 0, var_0 );
        self._id_4870["microwave_grenade"] = _func_0A4( 0, var_0 );
    }

    if ( isdefined( self._id_489A._id_73DB ) )
    {
        var_0 = int( self._id_489A._id_73DB );
        var_1 = int( var_0 / 2 );

        if ( var_0 <= var_1 )
            var_0 = var_1 + 1;

        self._id_4870["double_grenade"] = _func_0A4( var_1, var_0 );
    }
}

_id_1711()
{
    if ( isdefined( level._id_2F8A ) )
        return;

    self endon( "death" );

    for (;;)
    {
        self waittill( "grenade_fire", var_0, var_1 );
        var_0 thread _id_0321::_id_485C();
    }
}

_id_8A3D()
{
    anim._id_7A4C = 60;
    anim._id_7A4B = [];

    for ( var_0 = 0; var_0 < anim._id_7A4C; var_0++ )
        anim._id_7A4B[var_0] = var_0;

    for ( var_0 = 0; var_0 < anim._id_7A4C; var_0++ )
    {
        var_1 = randomint( anim._id_7A4C );
        var_2 = anim._id_7A4B[var_0];
        anim._id_7A4B[var_0] = anim._id_7A4B[var_1];
        anim._id_7A4B[var_1] = var_2;
    }
}

_id_6AE3()
{
    if ( isdefined( level._id_2FA3 ) )
        return;

    self waittill( "death" );

    if ( !isdefined( self ) )
    {

    }
}
