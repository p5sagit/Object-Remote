use strictures 1;
use Test::More;

$ENV{OBJECT_REMOTE_TEST_LOGGER} = 1;

use Object::Remote;
use Object::Remote::Connector::Local;

#lib goes first so the remote perl can't pick up an installed Object::Remote
$ENV{PERL5LIB} = join(
  ':', qw(lib t/lib), ($ENV{PERL5LIB} ? $ENV{PERL5LIB} : ())
);

my $text = Object::Remote::Connector::Local->new(skip_fatnode => 1)->fatnode_text;
cmp_ok(length($text), '<', 1000, 'Startup code has no fat node');

#the default "perl" from PATH may be another perl without our dependencies
my $connection = Object::Remote->connect(
  '-', skip_fatnode => 1, perl_command => [$^X, '-']
);
my $remote = ORTestClass->new::on($connection);
isnt($$, $remote->pid, 'Different pid on the other side');
is($remote->increment, 1, 'Increment to 1');

done_testing;
