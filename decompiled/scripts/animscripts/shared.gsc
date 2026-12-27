// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_5327()
{
    level._effect["dog_bite_blood2"] = loadfx( "vfx/blood/blood_hit_knife" );
    level._effect["blood_small"] = loadfx( "vfx/blood/blood_hit_knife" );
    level._effect["blood_medium"] = loadfx( "vfx/weaponimpact/flesh_impact_head_fatal_exit" );
    level._effect["blood_large"] = loadfx( "vfx/weaponimpact/flesh_impact_body_fatal_exit_unattached" );
    level._effect["blood_drip"] = loadfx( "vfx/blood/blood_drip_sml_runner" );
    level._effect["mouth_spit"] = loadfx( "vfx/blood/punch_mouth_blood_spit" );
    level._effect["pistol_flash"] = loadfx( "vfx/muzzleflash/generic_pistol_flash_wv" );
    level._effect["deathfx_bloodpool_generic"] = loadfx( "vfx/weaponimpact/deathfx_bloodpool_generic" );
    level._effect["crawling_death_blood_smear"] = loadfx( "vfx/blood/blood_smear_decal" );
    level._effect["sniper_glint"] = loadfx( "vfx/lensflare/sniper_glint" );
    level._effect["bloody_death_impact"] = loadfx( "vfx/weaponimpact/flesh_impact_body_fatal_exit_unattached" );
}

_id_A25E()
{
    return self._id_01D0 == self._id_8C3C && self._id_01D0 != "none";
}

_id_0B59( var_0 )
{
    if ( isdefined( self._id_01D1[var_0] ) )
        return 1;

    return 0;
}

_id_0B58( var_0 )
{
    if ( isdefined( self._id_01D1[var_0] ) && self._id_01D1[var_0]._id_7588 != "none" )
        return 1;

    return 0;
}

_id_7008( var_0, var_1, var_2 )
{
    self notify( "weapon_position_change" );
    var_3 = self._id_01D1[var_0]._id_7588;

    if ( var_1 != "none" && self._id_0794._id_A9E5[var_1] == var_0 )
        return;

    _id_2E3F();

    if ( var_3 != "none" )
        _id_2E47( var_0 );

    if ( var_1 == "none" )
    {
        _id_A0E1();
        return;
    }

    if ( self._id_0794._id_A9E5[var_1] != "none" )
        _id_2E47( self._id_0794._id_A9E5[var_1] );
    else if ( isdefined( self._id_01D1["none"] ) )
        self._id_01D1["none"]._id_7588 = "none";

    if ( !isdefined( var_2 ) )
        var_2 = 1;

    if ( var_2 && ( var_1 == "left" || var_1 == "right" ) )
    {
        _id_115C( var_0, var_1 );
        self._id_01D0 = var_0;
        self._id_5C11 = gettime();
    }
    else
        _id_115C( var_0, var_1 );

    _id_A0E1();
}

_id_2E47( var_0 )
{
    self._id_0794._id_A9E5[self._id_01D1[var_0]._id_7588] = "none";
    self._id_01D1[var_0]._id_7588 = "none";
}

_id_115C( var_0, var_1 )
{
    self._id_01D1[var_0]._id_7588 = var_1;
    self._id_0794._id_A9E5[var_1] = var_0;

    if ( self._id_0794._id_A9E6[var_1] != "none" )
    {
        self notify( "end_weapon_drop_" + var_1 );
        self._id_0794._id_A9E6[var_1] = "none";
    }
}

_id_4731( var_0 )
{
    var_1 = self._id_0794._id_A9E5[var_0];

    if ( var_1 == "none" )
        return self._id_0794._id_A9E6[var_0];

    return var_1;
}

_id_2E3F()
{
    var_0 = [];
    var_0[var_0.size] = "right";
    var_0[var_0.size] = "left";
    var_0[var_0.size] = "chest";
    var_0[var_0.size] = "back";
    self _meth_80A5();

    foreach ( var_2 in var_0 )
    {
        var_3 = _id_4731( var_2 );

        if ( var_3 == "none" )
            continue;

        if ( _func_1A9( var_3 ) == "riotshield" && isdefined( self._id_8AFF ) )
        {
            if ( isdefined( self._id_8AFC ) && self._id_8AFC )
            {
                _func_147( common_scripts\utility::_id_44F5( "riot_shield_dmg" ), self, "TAG_BRASS" );
                self._id_8AFC = undefined;
            }
        }
    }

    self _meth_82E0();
}

_id_A0E1()
{
    var_0 = [];
    var_1 = [];
    var_2 = [];
    var_0[var_0.size] = "right";
    var_0[var_0.size] = "left";
    var_0[var_0.size] = "chest";
    var_0[var_0.size] = "back";

    foreach ( var_4 in var_0 )
    {
        var_1[var_1.size] = _id_4731( var_4 );
        var_2[var_2.size] = _id_46BC( var_4 );
    }

    self _meth_82E0( var_1[0], var_2[0], var_1[1], var_2[1], var_1[2], var_2[2], var_1[3], var_2[3] );

    foreach ( var_4 in var_0 )
    {
        var_7 = _id_4731( var_4 );

        if ( var_7 == "none" )
            continue;

        if ( self._id_01D1[var_7]._id_A1FF && !self._id_01D1[var_7]._id_4B5C )
            self _meth_8050( "tag_clip" );
    }
}

_id_A12C()
{

}

_id_1F81()
{

}

_id_46BC( var_0 )
{
    switch ( var_0 )
    {
        case "chest":
            return "tag_weapon_chest";
        case "back":
            return "tag_stowed_back";
        case "left":
            return "tag_weapon_left";
        case "right":
            return "tag_weapon_right";
        case "hand":
            return "tag_inhand";
        default:
            break;
    }
}

_id_3490( var_0 )
{
    if ( !isdefined( var_0 ) )
        var_0 = self._id_01D0;

    if ( !isdefined( var_0 ) )
        return;

    if ( var_0 == "none" )
        return;

    _id_2E3F();

    if ( !self._id_0082 )
        return;

    var_1 = self._id_01D1[var_0]._id_7588;

    if ( var_1 != "none" )
        thread _id_34B9( var_0, var_1 );

    _id_2E47( var_0 );

    if ( var_0 == self._id_01D0 )
        self._id_01D0 = "none";

    _id_A0E1();
}

_id_3491()
{
    if ( !self._id_0082 )
        return "none";

    var_0 = [];
    var_0[var_0.size] = "left";
    var_0[var_0.size] = "right";
    var_0[var_0.size] = "chest";
    var_0[var_0.size] = "back";
    _id_2E3F();

    foreach ( var_2 in var_0 )
    {
        var_3 = self._id_0794._id_A9E5[var_2];

        if ( var_3 == "none" )
            continue;

        self._id_01D1[var_3]._id_7588 = "none";
        self._id_0794._id_A9E5[var_2] = "none";

        if ( self._id_0082 )
            thread _id_34B9( var_3, var_2 );
    }

    self._id_01D0 = "none";
    _id_A0E1();
}

_id_34B9( var_0, var_1 )
{
    if ( self _meth_81E0() )
        return "none";

    self._id_0794._id_A9E6[var_1] = var_0;
    var_2 = var_0;

    if ( issubstr( _func_117( var_2 ), "rpg" ) )
        var_2 = "rpg_player";

    if ( issubstr( _func_117( var_2 ), "mahem" ) )
        var_2 = "iw5_mahemplayer_sp+mahemscopebase";

    self _meth_81BE( var_2, var_1, 0 );
    self endon( "end_weapon_drop_" + var_1 );
    waitframe();

    if ( !isdefined( self ) )
        return;

    _id_2E3F();
    self._id_0794._id_A9E6[var_1] = "none";
    _id_A0E1();
}

_id_3222( var_0, var_1, var_2, var_3 )
{
    for (;;)
    {
        self waittill( var_0, var_4 );

        if ( !isdefined( var_4 ) )
            var_4 = "undefined";

        var_5 = animscripts\notetracks::_id_4AD9( var_4, var_0, var_1, undefined, var_3 );

        if ( isdefined( var_5 ) )
            return var_5;
    }
}

_id_4637( var_0, var_1, var_2 )
{
    if ( !isdefined( var_1 ) )
    {
        if ( !isdefined( var_2 ) )
            return 0;

        return _id_4407( var_2 );
    }

    if ( !isdefined( self._id_8B20 ) )
        self._id_8B20 = ( 0, 0, 0 );

    var_3 = var_1.origin + self._id_8B20 * var_0;
    return _id_4407( var_3 );
}

_id_4408()
{

}

_id_4406()
{
    var_0 = _id_4609();

    if ( self._id_015D == "cover_crouch" && isdefined( self._id_0794._id_2706 ) && self._id_0794._id_2706 == "lean" )
        var_0 = var_0 - anim._id_2705;

    return var_0;
}

_id_4609()
{

}

_id_4683()
{
    if ( isdefined( self._id_A21D ) )
    {
        var_0 = self _meth_81B5();
        return ( var_0[0], var_0[1], self geteye()[2] );
    }

    if ( isdefined( self._id_A21C ) && self._id_A21C )
    {
        if ( self _meth_8445( "tag_flash" ) != -1 )
        {
            var_1 = self gettagorigin( "tag_flash" );

            if ( isdefined( var_1 ) )
                return var_1;
        }
    }

    return ( self.origin[0], self.origin[1], self geteye()[2] );
}

_id_4682()
{
    var_0 = undefined;

    if ( isdefined( self._id_8B1F ) )
        var_0 = self._id_8B1F _meth_8091();

    if ( !isdefined( var_0 ) && isdefined( self._id_0088 ) )
        var_0 = self._id_0088 _meth_8091();

    return var_0;
}

_id_4407( var_0 )
{

}

_id_7A2E( var_0 )
{

}

_id_7A2F( var_0 )
{

}

_id_2B6C()
{

}

_id_2B6D()
{
    var_0 = self._id_1D83;

    if ( weaponclass( self._id_01D0 ) == "mg" )
    {
        var_1 = _func_0A3( 10 );

        if ( var_1 < 3 )
            var_0 = _func_0A4( 2, 6 );
        else if ( var_1 < 8 )
            var_0 = _func_0A4( 6, 12 );
        else
            var_0 = _func_0A4( 12, 20 );
    }

    return var_0;
}

_id_4ABC( var_0 )
{

}

_id_7D5A( var_0, var_1 )
{
    self notify( "clip_detached" );
    self endon( "clip_detached" );
    common_scripts\utility::_id_A70A( "killanimscript", "abort_reload" );

    if ( !isdefined( self ) )
        return;

    if ( isdefined( var_1 ) )
        self detach( var_0, var_1 );

    if ( isalive( self ) )
    {
        if ( self._id_01D0 != "none" && self._id_01D1[self._id_01D0]._id_7588 != "none" )
            self _meth_8053( "tag_clip" );

        self._id_01D1[self._id_01D0]._id_4B5C = 1;
    }
    else if ( isdefined( var_1 ) )
        _id_3494( var_0, var_1 );
}

_id_3494( var_0, var_1 )
{
    var_2 = spawn( "script_model", self gettagorigin( var_1 ) );
    var_2 setmodel( var_0 );
    var_2.angles = self _meth_8181( var_1 );
    var_2 _meth_82C5( var_2.origin, ( 0, 0, 0 ) );
    wait 10;

    if ( isdefined( var_2 ) )
        var_2 delete();
}

_id_64D4( var_0, var_1 )
{
    self endon( "killanimscript" );
    var_2 = var_0.origin;
    var_3 = distancesquared( self.origin, var_2 );

    if ( var_3 < 1 )
    {
        self _meth_81C3( var_2 );
        return;
    }

    if ( var_3 > 256 && !self _meth_81BF( var_2, !self._id_019E ) )
        return;

    self._id_00DF = 1;
    var_4 = distance( self.origin, var_2 );
    var_5 = int( var_1 * 20 );

    for ( var_6 = 0; var_6 < var_5; var_6++ )
    {
        var_2 = var_0.origin;
        var_7 = self.origin - var_2;
        var_7 = vectornormalize( var_7 );
        var_8 = var_2 + var_7 * var_4;
        var_9 = var_8 + ( var_2 - var_8 ) * ( ( var_6 + 1 ) / var_5 );
        self _meth_81C3( var_9 );
        waitframe();
    }

    self._id_00DF = 0;
}

_id_7E34()
{
    return 1;
}

_id_74C0( var_0, var_1, var_2 )
{

}

_id_99A9( var_0 )
{
    self endon( "killanimscript" );
    _id_7008( self._id_835A, "right" );
    _id_02BA::_id_2EE8();
}

_id_7F37()
{
    var_0 = _id_7F39();

    if ( var_0 == 0 )
        return;

    self endon( "death" );

    for (;;)
    {
        level waittill( "an_enemy_shot", var_1 );

        if ( var_1 != self )
            continue;

        if ( !isdefined( var_1._id_0088 ) )
            continue;

        if ( var_1._id_0088 != level.player )
            continue;

        if ( isdefined( level._id_2827 ) && level._id_2827 == 0 )
            continue;

        thread _id_7F38();
        var_0--;

        if ( var_0 <= 0 )
            return;
    }
}

_id_7F39()
{
    var_0 = _id_0321::_id_448F();

    switch ( var_0 )
    {
        case "gimp":
        case "easy":
            return 2;
        case "difficult":
        case "hard":
        case "medium":
            return 1;
        case "fu":
            return 0;
    }

    return 2;
}

_id_7F38()
{
    var_0 = _func_197( level.player, 5000, 800 );
    wait 4.0;
    _func_199( var_0 );
}

_id_70C6( var_0, var_1 )
{
    if ( !isdefined( self ) )
        return;

    if ( isdefined( self._id_8C84 ) )
        return;

    var_2 = self gettagorigin( "j_SpineUpper" );
    var_3 = self _meth_8181( "j_SpineUpper" );
    var_4 = anglestoforward( var_3 );
    var_5 = anglestoup( var_3 );
    var_6 = anglestoright( var_3 );
    var_2 = var_2 + var_4 * -8.5 + var_5 * 5 + var_6 * 0;
    var_7 = bullettrace( var_2 + ( 0, 0, 30 ), var_2 - ( 0, 0, 100 ), 0, undefined );

    if ( var_7["normal"][2] > 0.9 )
        playfx( level._effect["deathfx_bloodpool_generic"], var_2 );
}

_id_351A()
{
    self endon( "death" );
    self notify( "stop_dyingCrawlBloodSmear" );
    self endon( "stop_dyingCrawlBloodSmear" );

    if ( isdefined( self._id_0794 ) && isdefined( self._id_0794._id_7587 ) && self._id_0794._id_7587 != "prone" )
    {
        for (;;)
        {
            self waittill( "falling", var_0 );

            if ( issubstr( var_0, "bodyfall" ) )
                break;
        }
    }

    var_1 = "J_SpineLower";
    var_2 = "tag_origin";
    var_3 = 0.25;
    var_4 = level._effect["crawling_death_blood_smear"];

    if ( isdefined( self._id_0794 ) && isdefined( self._id_0794._id_276A ) )
        var_3 = self._id_0794._id_276A;

    if ( isdefined( self._id_0794 ) && isdefined( self._id_0794._id_2769 ) )
        var_4 = level._effect[self._id_0794._id_2769];

    while ( var_3 )
    {
        var_5 = self gettagorigin( var_1 );
        var_6 = self _meth_8181( var_2 );
        var_7 = anglestoright( var_6 );
        var_8 = anglestoforward( ( 270, 0, 0 ) );
        var_9 = bullettrace( var_5 + ( 0, 0, 1 ), var_5 - ( 0, 0, 10 ), 0, self, 0, 0, 0, 0, 0, 0, 0 );
        var_10 = var_9["surfacetype"];

        if ( isdefined( var_10 ) && ( var_10 == "snow" || var_10 == "snow_hard" ) )
            var_11 = 0;
        else
            playfx( var_4, var_5, var_8, var_7 );

        wait( var_3 );
    }
}
