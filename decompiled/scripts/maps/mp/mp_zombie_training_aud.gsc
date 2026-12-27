// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    _id_0367::_id_8E3E( "train" );
    _id_7BBA();
    thread _id_526E();
}

_id_7BBA()
{
    _id_0378::_id_8DC7( "player_connect_map", ::_id_7248 );
    _id_0378::_id_8DC7( "player_spawned", ::_id_7330 );
    _id_0378::_id_8DC7( "wave_begin", ::_id_A979 );
    _id_0378::_id_8DC7( "wave_end", ::_id_A97A );
    _id_0378::_id_8DC7( "aud_wakeup_submix_start", ::_id_A7B1 );
    _id_0378::_id_8DC7( "aud_pre_flare", ::_id_762F );
    _id_0378::_id_8DC7( "aud_intro_flare", ::_id_5460 );
    _id_0378::_id_8DC7( "training_dist_gunfire", ::_id_9C46 );
    _id_0378::_id_8DC7( "see_massacre", ::_id_8380 );
    _id_0378::_id_8DC7( "corpse_land_stinger", ::_id_2676 );
    _id_0378::_id_8DC7( "aud_german_crawling_foley", ::_id_404B );
    _id_0378::_id_8DC7( "aud_pickup_shovel", ::_id_6FC4 );
    _id_0378::_id_8DC7( "random_growl", ::_id_7A3A );
    _id_0378::_id_8DC7( "ger_search", ::_id_403F );
    _id_0378::_id_8DC7( "ger_combat1", ::_id_403A );
    _id_0378::_id_8DC7( "crawl_beam_buckle", ::_id_2767 );
    _id_0378::_id_8DC7( "crawl_beam_collapse", ::_id_2768 );
    _id_0378::_id_8DC7( "door_open", ::_id_326F );
    _id_0378::_id_8DC7( "door_close", ::_id_3257 );
    _id_0378::_id_8DC7( "ee_complete", ::_id_3577 );
    _id_0378::_id_8DC7( "ee_update", ::_id_3598 );
    _id_0378::_id_8DC7( "uber_battery_pickup", ::_id_9FE2 );
    _id_0378::_id_8DC7( "play_revive_sound", ::_id_718F );
    _id_0378::_id_8DC7( "first_zombie_tree_jumpscare", ::_id_3C61 );
    _id_0378::_id_8DC7( "player_entered_house", ::_id_726F );
    _id_0378::_id_8DC7( "aud_start_player_vox", ::aud_start_player_vox );
    _id_0378::_id_8DC7( "aud_stop_player_vox", ::aud_stop_player_vox );
}

_id_526E()
{

}

_id_A979()
{
    if ( isdefined( self._id_11CB._id_601A ) )
    {
        _id_0380::_id_2893( self._id_11CB._id_601A, 8 );
        self._id_11CB._id_601A = undefined;
    }
}

_id_A97A()
{

}

_id_7248()
{

}

_id_7330()
{
    self _meth_8626( "train_global", 0.25 );
    _id_0366::snd_zmb_set_plr_vox_scare_count_max( 1 );
}

_id_A7B1()
{
    level.player _meth_8626( "wake_up" );
    level._id_11CB._id_A7A5 = _id_0380::_id_2888( "training_intro_fire", undefined, 2 );
    _id_0378::_id_8D14( level._id_11CB._id_A7A5 );
    level._id_11CB._id_A7A6 = _id_0380::_id_2888( "zmb_training_intro_hit" );
    _id_0378::_id_8D14( level._id_11CB._id_A7A6 );
    level._id_11CB._id_A7A7 = _id_0380::_id_2888( "training_intro_tinnitus" );
    _id_0378::_id_8D14( level._id_11CB._id_A7A7 );
}

_id_762F()
{
    wait 17;
    level._id_11CB._id_7A75 = _id_0380::_id_2888( "training_train_fire_ratchets_loud" );
    _id_0378::_id_8D14( level._id_11CB._id_7A75 );
}

_id_5460()
{
    level._id_11CB._id_5460 = _id_0380::_id_2888( "training_intro_flare" );
    _id_0378::_id_8D14( level._id_11CB._id_5460 );
    wait 2;
    level._id_11CB._id_A7A4 = _id_0380::_id_2888( "zmb_training_intro_end" );
    _id_0378::_id_8D14( level._id_11CB._id_A7A4 );
    wait 4;
    level.player _meth_8627( "wake_up" );
}

_id_9C46()
{
    var_0 = _id_0380::_id_2888( "zmb_training_dist_mp40" );
    _id_0378::_id_8D14( var_0 );
    var_1 = _id_0380::_id_2888( "zmb_training_dist_kar98" );
    _id_0378::_id_8D14( var_1 );
}

_id_8380()
{
    self._id_11CB._id_601A = _id_0380::_id_2888( "mus_training" );
    _id_0378::_id_93E2();
}

_id_404B()
{
    var_0 = self;
    wait 6.4;
    level.player _meth_8626( "german_soldiers_encounter", 0.25 );
    _id_0380::_id_6844( "training_dying_soldier_foley", undefined, var_0 );
    wait 1.5;
    _id_0380::_id_6844( "zmb_soldier_death_vox", undefined, var_0 );
    wait 3;
    level.player _meth_8627( "german_soldiers_encounter", 5 );
}

_id_6FC4()
{
    level._id_11CB._id_6FC4 = _id_0380::_id_2888( "training_pickup_shovel" );
    _id_0378::_id_8D14( level._id_11CB._id_6FC4 );
}

_id_2676()
{
    var_0 = self;
    _id_0366::_id_8E34( "training_stinger", var_0 );
}

_id_7A3A( var_0 )
{
    _id_0380::_id_2889( "training_z_growl", undefined, var_0.origin );
}

_id_403F( var_0, var_1 )
{
    _id_0380::_id_2889( "zmb_train_gsld1_heyoverhereiheardsomeone", undefined, var_0.origin, 0, 0.7 );
}

_id_403A( var_0 )
{
    _id_0380::_id_2889( "zmb_train_gsld2_haltoverhere", undefined, var_0.origin, 0, 0.8 );
    wait 1;
    _id_0380::_id_2889( "zmb_training_dist_zombies", undefined, var_0.origin, 0, 1 );
    wait 1.5;
    _id_0380::_id_2889( "zmb_train_gsld1_whatherrstraubsaidtheywer", undefined, var_0.origin, 0, 1 );
    wait 2.5;
    _id_0380::_id_2889( "zmb_train_gsld2_gethelp", undefined, var_0.origin, 0, 0.9 );
    wait 1.5;
    _id_0380::_id_2889( "zmb_train_gsld1_aaaahhhh", undefined, var_0.origin, 0, 0.8 );
    wait 1.5;
    _id_0380::_id_2889( "zmb_train_gsld2_run", undefined, var_0.origin, 0, 0.7 );
}

_id_2767()
{
    level._id_11CB._id_9D3E = _id_0380::_id_2888( "training_tree_collapse_main" );
    _id_0378::_id_8D14( level._id_11CB._id_9D3E );
}

_id_2768()
{

}

_id_326F()
{

}

_id_3257()
{
    level._id_120E = _id_0380::_id_2889( "training_house_door_close", undefined, self.origin );
    _id_0378::_id_8D14( level._id_120E );

    if ( isdefined( level.players ) )
    {
        foreach ( var_1 in level.players )
            var_1 aud_start_player_vox();
    }
}

_id_3577()
{
    _id_0380::_id_2889( "training_pressure", undefined, self.origin );
}

_id_3598()
{
    _id_0380::_id_2889( "training_crow_caw", undefined, self.origin );
}

_id_9FE2()
{
    level._id_9FE3 = _id_0380::_id_6846( "zmb_uber_battery_lp", undefined, self, 0.5, 1.0, 0.5 );
}

_id_718F()
{
    _id_0380::_id_6840( "zmb_uberschnell_heal" );

    if ( isdefined( level._id_9FE3 ) )
    {
        _id_0380::_id_6850( level._id_9FE3, 0.1 );
        level._id_9FE3 = undefined;
    }
}

_id_3C61( var_0, var_1 )
{
    _id_0380::_id_2888( "stinger_round_start_hit", self );
    _id_0380::_id_2888( "training_tree_js_stinger", self );
    wait 0.5;
    _id_0380::_id_2888( "training_tree_js_zobmie_roar", self );
}

_id_726F()
{
    self endon( "death" );
    level endon( "flag_player_reached_exit" );
    self._id_11CB._id_726F = 1;
    var_0 = 0;
    var_1 = 1120;
    var_2 = 1045;
    var_3 = 4;

    for (;;)
    {
        var_4 = _id_0366::_id_8E1A();

        foreach ( var_6 in var_4 )
        {
            var_7 = var_6.origin[2];

            if ( var_7 >= var_1 && level.player.origin[2] < var_2 && var_0 <= var_3 )
            {
                if ( !isdefined( var_6._id_A1C6 ) )
                    var_6._id_A1C6 = _id_0380::_id_288B( "zmb_house_upstairs_fs_lp", undefined, var_6 );

                var_0++;
                continue;
            }

            if ( isdefined( var_6._id_A1C6 ) )
            {
                _id_0380::_id_2893( var_6._id_A1C6, 0.25 );
                var_6._id_A1C6 = undefined;
            }
        }

        var_0 = 0;
        waitframe();
    }
}

aud_start_player_vox()
{
    _id_0378::_id_9266();
    waitframe();
    _id_0378::_id_1BBD();
    _id_0378::set_expletive_chance( 0 );
}

aud_stop_player_vox()
{
    _id_0378::_id_93E2();
}
