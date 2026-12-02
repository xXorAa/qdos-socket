#!/usr/bin/perl
use Net::NNTP;

#Get three days news (just in case you thought the BASIC version was hard)

$nntp = Net::NNTP->new("trespassersw");
$nntp->reader();
$now = time - 24*3600*3;
$news = $nntp->newnews($now, "maus.sys.ql.int");
foreach $f (@$news)
{
  $art = $nntp->article($f);
  print @$art,"\n";
}
$nntp->quit();
