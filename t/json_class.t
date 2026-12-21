# Tests that the first connection chooses the first module of
# @Object::Remote::Connection::JSON_CLASSES that loads, that later
# connections keep that choice, and that remote objects survive a round trip
# with each of the modules.
use strictures 1;
no warnings 'once';
use Test::More;

use Object::Remote;

$ENV{PERL5LIB} = join(
  ':', ($ENV{PERL5LIB} ? $ENV{PERL5LIB} : ()), qw(lib t/lib)
);

sub check_round_trip_with {
  my ($json_class, @json_classes) = @_;
  subtest "a connection uses $json_class with (@json_classes)" => sub {
    plan skip_all => "$json_class is not installed"
      unless eval "require $json_class; 1";
    local @Object::Remote::Connection::JSON_CLASSES = @json_classes;
    local $Object::Remote::Connection::JSON_CLASS;
    my $connection = Object::Remote->connect('-');
    isa_ok($connection->_json, $json_class, 'the JSON object');
    my $george = ORTestObjects->new::on($connection, { name => 'George' });
    my $george_again = $george->give_back;
    is($george->{remote}, $george_again->{remote}, 'objects appear to be the same');
    is($george_again->name, 'George', 'the returned object has the same name');
  };
}

check_round_trip_with('Cpanel::JSON::XS', qw(Cpanel::JSON::XS JSON::XS JSON::PP));
check_round_trip_with('JSON::XS', qw(Not::Installed::JSON JSON::XS JSON::PP));
check_round_trip_with('JSON::PP', qw(Not::Installed::JSON JSON::PP));

subtest 'a later connection uses the JSON module that the first one chose' => sub {
  local @Object::Remote::Connection::JSON_CLASSES = qw(JSON::PP);
  local $Object::Remote::Connection::JSON_CLASS;
  Object::Remote->connect('-')->_json;
  @Object::Remote::Connection::JSON_CLASSES = qw(Not::Installed::JSON);
  isa_ok(Object::Remote->connect('-')->_json, 'JSON::PP', 'the JSON object');
};

done_testing;
