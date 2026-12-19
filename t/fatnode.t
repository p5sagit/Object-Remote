use strict;
use warnings;

use strictures 1;
use Test::More;
use Config;

plan tests => 4;

# Take Object::Remote out of PERL5LIB, where test harnesses put it, so that
# perl can only find it through -I.
local $ENV{PERL5LIB} = join $Config{path_sep},
  grep !-e "$_/Object/Remote.pm",
  split /\Q$Config{path_sep}\E/, $ENV{PERL5LIB} || '';

require Object::Remote::FatNode;
my $data =  do {
    no warnings 'once';
    $Object::Remote::FatNode::DATA;
};

ok $data !~ m|MODULELOADER_HOOK|mx,'MODULELOADER_HOOK should not be in the fatpack.';

my $has_modules = qr|^\$fatpacked\{"Object/Remote/Node\.pm"\}|m;

$TODO = 'FatNode.pm quotes -I paths with single quotes, which do not work on Windows'
  if $^O eq 'MSWin32';
ok $data =~ $has_modules,
  'Modules that perl can only find through -I should be in the fatpack.';
undef $TODO;

SKIP: {
  skip 'windows-only path tests', 2
    if $^O ne 'MSWin32';

  (my $lib = $INC{'Object/Remote/FatNode.pm'}) =~ s|/Object/Remote/FatNode\.pm$||;

  ok fatnode_with_perl5lib("$lib\\") =~ $has_modules,
    "a path in INC that ends in a backslash does not break FatNode";

  $TODO = 'FatNode.pm quotes -I paths with single quotes, which do not work on Windows';
  ok fatnode_with_perl5lib('a"b', $lib) =~ $has_modules,
    "a path in INC with a double quote does not break FatNode";
  undef $TODO;
}

sub fatnode_with_perl5lib {
  local $ENV{PERL5LIB} = join $Config{path_sep}, @_, $ENV{PERL5LIB};
  return scalar qx{"$^X" -MObject::Remote::FatNode -e "print \$Object::Remote::FatNode::DATA"};
}
