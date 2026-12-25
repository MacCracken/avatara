#!/bin/sh
echo "=== avatara tests ==="
cyrius deps 2>/dev/null
cyrius build src/main.cyr build/avatara_test && ./build/avatara_test
echo "exit: $?"
echo ""
echo "=== integration tests ==="
cyrius test tests/avatara.tcyr
echo "exit: $?"
echo ""
echo "=== JSON tests ==="
cyrius test tests/json.tcyr
echo "exit: $?"
echo ""
echo "=== kept memory tests ==="
cyrius test tests/kept_scope.tcyr tests/kept_reset.tcyr
echo "exit: $?"
echo ""
echo "=== refused allocation tests ==="
cyrius test tests/oom.tcyr
echo "exit: $?"
