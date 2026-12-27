// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

_id_060D()
{
    level._id_060B = [];

    for ( var_0 = 0; var_0 < 3; var_0++ )
        _func_032( "ui_dpad_ability_actionslot" + var_0, 0 );

    level._id_060F = [];
    level._id_060F["airstrike"] = 1;
    level._id_060F["bouncingbetty_sp"] = 2;
    level._id_060F["m1a1_mine_sp"] = 3;
    level._id_060F["t43_mine_sp"] = 4;
    level._id_060F["papers"] = 5;
    setdvar( "reset_dpad_abilities_ui", 0 );
    level.player thread dpad_abilities_watch_for_player_death();
    level.player thread dpad_abilities_monitor_player_respawn();
}

_id_060C( var_0, var_1 )
{
    for ( var_2 = 0; var_2 < 3; var_2++ )
    {
        if ( !isdefined( level._id_060B[var_2] ) || level._id_060B[var_2] == var_0 )
        {
            level._id_060B[var_2] = var_0;
            _func_032( "ui_dpad_ability_icon_index" + var_2, level._id_060F[var_1] );
            _func_032( "ui_dpad_ability_actionslot" + var_2, var_0 );
            return;
        }
    }
}

_id_060E( var_0 )
{
    if ( isdefined( level._id_060B ) )
    {
        for ( var_1 = 0; var_1 < 3; var_1++ )
        {
            if ( isdefined( level._id_060B[var_1] ) && level._id_060B[var_1] == var_0 )
            {
                _func_032( "ui_dpad_ability_actionslot" + var_1, 0 );
                level._id_060B[var_1] = undefined;
            }
        }
    }
}

dpad_abilities_watch_for_player_death()
{
    for (;;)
    {
        self waittill( "death" );
        setdvar( "reset_dpad_abilities_ui", 1 );
    }
}

dpad_abilities_monitor_player_respawn()
{
    setdvar( "ui_force_update_alt_state", 0 );

    for (;;)
    {
        var_0 = getdvarint( "reset_dpad_abilities_ui" ) == 1 && level.player.health > 0;
        var_1 = _func_078();

        if ( var_0 || var_1 )
        {
            if ( var_0 )
                setdvar( "reset_dpad_abilities_ui", 0 );

            weap_hud_update_alternate_fire_modes();

            if ( var_1 )
                wait 2.0;
        }

        waitframe();
    }
}

weap_hud_update_alternate_fire_modes()
{
    var_0 = self getcurrentweapon();

    if ( issubstr( var_0, "rifle_grenade" ) )
    {
        setdvar( "ui_force_update_alt_state", 1 );
        var_1 = "";

        if ( !_id_0321::_id_5670( var_0 ) )
            var_1 = "alt+" + var_0;
        else
            var_1 = var_0;

        _func_032( "ui_show_rifle_grenade_ability_prompt", 1 );
        var_2 = issubstr( var_0, "alt+" );

        if ( var_2 )
            _func_032( "ui_rifle_grenade_state", 1 );
        else
            _func_032( "ui_rifle_grenade_state", 0 );
    }
    else
    {
        _func_032( "ui_show_rifle_grenade_ability_prompt", 0 );
        _func_032( "ui_rifle_grenade_state", -1 );
    }

    if ( issubstr( var_0, "dragon_breath" ) )
    {
        setdvar( "ui_force_update_alt_state", 2 );
        _func_032( "ui_show_shotgun_ability_prompt", 1 );
        var_2 = issubstr( var_0, "alt+" );

        if ( var_2 )
        {
            _func_032( "ui_shotgun_ability_state", 1 );
            return;
        }

        _func_032( "ui_shotgun_ability_state", 0 );
        return;
    }
    else
    {
        _func_032( "ui_show_shotgun_ability_prompt", 0 );
        _func_032( "ui_shotgun_ability_state", -1 );
    }
}
