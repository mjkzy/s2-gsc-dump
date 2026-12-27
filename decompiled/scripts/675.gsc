// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

createfx()
{
    level.func_position_player = ::func_position_player;
    level.func_position_player_get = ::func_position_player_get;
    level._id_3F09 = common_scripts\_fx::_id_5EF5;
    level._id_3F0A = common_scripts\_fx::_id_6B11;
    level._id_3F04 = common_scripts\_fx::create_loopsound;
    level.func_updatefx = common_scripts\_createfx::restart_fx_looper;
    level.func_process_fx_rotater = common_scripts\_createfx::process_fx_rotater;
    level.func_player_speed = ::func_player_speed;
    level._id_3F0F = ::_id_3F0F;
    level.mp_createfx = 0;
    common_scripts\utility::_id_0F71( _func_0CB(), ::delete );
    common_scripts\utility::_id_0F71( _func_0CD(), ::delete );
    var_0 = _func_0CB();
    common_scripts\utility::_id_0F71( var_0, ::delete );
    common_scripts\_createfx::createfx_common();
    thread common_scripts\_createfx::createfxlogic();
    thread common_scripts\_createfx::func_get_level_fx();
    level.player _meth_8113( 0 );
    level.player _meth_8114( 0 );
    level waittill( "eternity" );
}

func_position_player_get( var_0 )
{
    if ( distancesquared( var_0, level.player.origin ) > 4096 )
    {
        setdvar( "createfx_playerpos_x", level.player.origin[0] );
        setdvar( "createfx_playerpos_y", level.player.origin[1] );
        setdvar( "createfx_playerpos_z", level.player.origin[2] );
    }

    return level.player.origin;
}

func_position_player()
{
    var_0 = [];
    var_0[0] = getdvarint( "createfx_playerpos_x" );
    var_0[1] = getdvarint( "createfx_playerpos_y" );
    var_0[2] = getdvarint( "createfx_playerpos_z" );
    level.player setorigin( ( var_0[0], var_0[1], var_0[2] ) );
}

func_player_speed()
{
    _func_0C8( "5502", level._createfx.player_speed );
}

_id_3F0F()
{
    return _func_047();
}
