./: {*/ -build/ -upstream/} doc{README PACKAGE-README.md history.qbk} \
  legal{LICENSE_1_0.txt COPYING} manifest

# Don't install tests.
#
tests/: install = false
