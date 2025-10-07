#!/usr/bin/perl
use strict;
use warnings;
use CGI;
use JSON;
use File::Path qw(make_path);

my $cgi = CGI->new;
print $cgi->header('application/json');

my $input = do { local $/; <STDIN> };
my $data = decode_json($input);

my $name = $data->{name} // '';
my $tasks = $data->{tasks} // '';

if ($name eq '' or $tasks eq '') {
    print encode_json({ status => 'error', message => 'Missing name or tasks' });
    exit;
}

my ($sec,$min,$hour,$mday,$mon,$year) = localtime();
$year += 1900;
$mon += 1;
my $dateFolder = sprintf("%04d-%02d-%02d", $year, $mon, $mday);

my $dir = "e:/configDailyStatus/$dateFolder";
make_path($dir) unless -d $dir;

my $file = "$dir/$name.txt";
open my $fh, '>', $file or do {
    print encode_json({ status => 'error', message => "Cannot write file" });
    exit;
};
print $fh $tasks;
close $fh;

print encode_json({ status => 'success', message => 'Saved' });
