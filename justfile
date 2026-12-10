mkdir-build:
    mkdir -p build

build: mkdir-build
    krb build bin/main.krb -o build/krb-json

# Run the tests
test *args:
    ./scripts/tests.sh {{ args }}

# Update the test snapshots
test-update *args:
    ./scripts/tests.sh --update {{ args }}

# Create a new E2E test: just new-test tests/run/dir/name.krb
new-test +paths:
    ./scripts/new-test.sh {{ paths }}

find-tests *args:
    ./scripts/find-test.sh {{ args }}

find-tests-valid:
    just -q find-tests 0

find-tests-invalid:
    just -q find-tests 0 -n
