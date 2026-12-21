use strictures 1;
use Test::More;

$ENV{OBJECT_REMOTE_TEST_LOGGER} = 1;

use Object::Remote;
use Object::Remote::Connector::Local;

$ENV{PERL5LIB} = join(
  ':', ($ENV{PERL5LIB} ? $ENV{PERL5LIB} : ()), qw(lib t/lib)
);

my $asked = 0;
{
  #test _send_without_cygwin_select on every platform
  no warnings 'redefine';
  *Object::Remote::Connector::Local::_cygwin_select_for_write_can_hang = sub { ++$asked };
}
my $connection = Object::Remote->connect('-');
is($asked, 1, 'Connector asked whether select() can hang');

my $remote = ORTestClass->new::on($connection);
isnt($$, $remote->pid, 'Different pid on the other side');

done_testing;
