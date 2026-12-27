// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    setdvar( "2893", 7 );
}

onplayerspawned()
{
    level endon( "game_ended" );

    for (;;)
    {
        level waittill( "player_spawned", var_0 );

        if ( !isdefined( level._id_A4B5 ) )
        {
            level._id_A4B5["intensity"] = 0.1;
            level._id_A4B5["falloff"] = 1.2;
            level._id_A4B5["scaleX"] = 1;
            level._id_A4B5["scaleY"] = 1;
            level._id_A4B5["squareAspectRatio"] = 0;
        }

        if ( isdefined( level._id_A4B5 ) )
        {
            var_0 _meth_806B( level._id_A4B5["intensity"], level._id_A4B5["falloff"], level._id_A4B5["scaleX"], level._id_A4B5["scaleY"], level._id_A4B5["squareAspectRatio"] );
            var_0 _meth_866F( level._id_6465["velocityscaler"], level._id_6465["cameraRotationInfluence"], level._id_6465["cameraTranslationInfluence"] );
        }

        if ( isdefined( level._id_6465 ) )
            var_0 _meth_866F( level._id_6465["velocityscaler"], level._id_6465["cameraRotationInfluence"], level._id_6465["cameraTranslationInfluence"] );
    }
}
