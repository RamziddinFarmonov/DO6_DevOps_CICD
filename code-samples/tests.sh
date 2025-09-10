#!/bin/bash

APP="./DO"  
TEST_COUNT=0
FAILURES=0

if [ ! -f "$APP" ]; then
  echo "ERROR: Application $APP not found. Run 'make' in code-samples/ first."
  exit 1
fi

run_test() {
  local test_name="$1"
  local args="$2"
  local expected_output="$3"
  local expected_exit_code="$4"

  echo "Running: $test_name"
  ((TEST_COUNT++))
  
  output=$($APP $args 2>&1)
  exit_code=$?
  
  if [ $exit_code -ne $expected_exit_code ]; then
    echo "FAIL: $test_name - Expected exit code $expected_exit_code, got $exit_code"
    ((FAILURES++))
  else
    echo "PASS: Exit code check for $test_name"
  fi
  
  if echo "$output" | grep -q "$expected_output"; then
    echo "PASS: Output check for $test_name"
  else
    echo "FAIL: $test_name - Expected output '$expected_output', got '$output'"
    ((FAILURES++))
  fi
  echo "----------------------------------------"
}

if [ $# -eq 1 ]; then
  case "$1" in
    1)
      run_test "Valid input case 1" "1" "Learning to Linux" 0
      ;;
    2)
      run_test "Valid input case 2" "2" "Learning to work with Network" 0
      ;;
    6)
      run_test "Valid input case 6" "6" "Learning to CI/CD" 0
      ;;
    "invalid_count")
      run_test "Invalid argument count" "" "Bad number of arguments!" 255
      ;;
    "invalid_value")
      run_test "Invalid argument value" "7" "Bad number!" 254
      ;;
    "non_numeric")
      run_test "Non-numeric argument" "abc" "Bad number!" 254
      ;;
    *)
      echo "ERROR: Invalid test case '$1'. Use 1, 2, 6, invalid_count, invalid_value, or non_numeric."
      exit 1
      ;;
  esac
else
  run_test "Valid input case 1" "1" "Learning to Linux" 0
  run_test "Valid input case 2" "2" "Learning to work with Network" 0
  run_test "Valid input case 6" "6" "Learning to CI/CD" 0
  run_test "Invalid argument count" "" "Bad number of arguments!" 255
  run_test "Invalid argument value" "7" "Bad number!" 254
  run_test "Non-numeric argument" "abc" "Bad number!" 254
fi

echo "Summary: Ran $TEST_COUNT tests, $FAILURES failures"
if [ $FAILURES -ne 0 ]; then
  exit 1
fi
exit 0