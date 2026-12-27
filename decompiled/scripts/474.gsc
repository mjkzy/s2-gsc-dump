// decompiled by cinnabar https://github.com/mochilovers/cinnabar
// S2 GSC SOURCE
// after gsc-tool by xensik

main()
{
    wait 0;

    if ( isdefined( self ) )
        self delete();
}

codecallback_entityoutofworld()
{
    self endon( "death" );
    waitframe();
    self delete();
}
