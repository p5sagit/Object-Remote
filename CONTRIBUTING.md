# Contributing

Thank you for considering a contribution to Object::Remote. This file says
how to work with the source code, and what a pull request should bring along.

## Contact

Questions, bug reports and patches are welcome in any of these places:

 * GitHub: [p5sagit/Object-Remote](https://github.com/p5sagit/Object-Remote)
 * RT (web): [Object-Remote on rt.cpan.org](https://rt.cpan.org/Public/Dist/Display.html?Name=Object-Remote)
 * RT (email): [bug-Object-Remote@rt.cpan.org](mailto:bug-Object-Remote@rt.cpan.org)
 * IRC: #web-simple on irc.perl.org

## Testing

The prerequisites, including those of the author tests in `xt`, can be
installed with cpanm:

    cpanm --installdeps --with-develop .

The tests then run with the usual ExtUtils::MakeMaker steps:

    perl Makefile.PL
    make test

In a git checkout, `Makefile.PL` clones
[Distar](https://github.com/p5sagit/Distar) into the folder `Distar` the
first time it runs, to manage the distribution. That run needs `git` and
network access.

The tests can also be run directly, without building:

    prove -l t xt
    prove -lv t/basic.t

They use Object::Remote's own event loop. With
`OBJECT_REMOTE_LOOP=IO::Async::Loop` in the environment they use IO::Async
instead. The documentation lists the tests that fail with that loop, under
"KNOWN ISSUES".

## Pull Requests

Pull requests can be submitted on
[GitHub](https://github.com/p5sagit/Object-Remote), against the `master`
branch. One that holds a single change is the easiest to review. Where it
applies, a pull request should:

 * come with tests that fail without the change
 * add a line to the top of `Changes` that tells users what is different, in
   the style of the lines below it
 * document new options and methods in the POD
 * run on perl 5.10, the oldest perl that Object::Remote supports
 * follow the style of the code around the change

Object::Remote sends its own code and the code of its prerequisites to the
remote perl, so that nothing has to be installed there. A runtime prerequisite
therefore has to work as pure Perl. Please ask before adding one.

## Continuous Integration

GitHub Actions tests every push and every pull request on Linux, with each
perl from 5.10 to the current development version, and on Cygwin. It runs the
tests in `xt` on the newest stable perl. The results show up in the pull
request.

## Use of AI Tools

AI tools such as LLMs may help with a contribution, as long as a person stays
in charge of it. Whatever wrote it, the contribution is yours, and you answer
for all of it.

 * **Understand what you submit.** Read, build and test all of it yourself
   before you submit it. You should be able to explain every part of it in
   your own words during review, and to maintain it afterwards. Don't pass a
   reviewer's questions to the tool and post its answer.

 * **Write for human readers.** Pull request texts, commit messages, comments
   and documentation have to be short, plain and clear. Text from an LLM
   rarely is by itself, so give your tool
   [this writing style prompt](https://gist.github.com/wchristian/a368f0b7e5c10da53778627410f57660),
   or one of your own that does the same, and still read the result yourself.
   A contribution with long, repetitive or vague text may be declined for that
   alone.

 * **Disclose the use.** Start the pull request text with a line that says
   which tool was used and what you did yourself, such as "Disclosure: Claude
   wrote this, and I reviewed, edited and tested it." Commits that a tool
   wrote most of get a `Co-Authored-By:` trailer that names it.

 * **Keep a person between the tool and the project.** Issues, pull requests
   and comments are only posted after a person has read and approved them.
   Agents that post on their own are not welcome.

 * **Check that you may contribute it.** Object::Remote is distributed under
   the same terms as Perl itself, and what you submit has to be yours to offer
   under them. That includes code that a tool reproduced from somewhere else.

These rules follow the
[AI Tool Policy of Electron](https://github.com/electron/governance/blob/main/policy/ai.md),
which explains the reasons at more length.
