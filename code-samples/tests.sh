#!/bin/bash

APP="./DO"  
TEST_COUNT=0
FAILURES=0

echo "Integratsiya testlari boshlandi..."
echo "========================================"

if [ ! -f "$APP" ]; then
  echo "ERROR: Application $APP not found. Run 'make' in code-samples/ first."
  exit 1
fi

run_test() {
  local test_name="$1"
  local args="$2"
  local expected_output="$3"
  local expected_exit_code="$4"

  echo "Test: $test_name"
  echo "Arguments: $args"
  ((TEST_COUNT++))
  
  output=$($APP $args 2>&1)
  exit_code=$?
  
  if [ $exit_code -ne $expected_exit_code ]; then
    echo "FAIL: Expected exit code $expected_exit_code, got $exit_code"
    ((FAILURES++))
  else
    echo "PASS: Exit code check"
  fi
  
  if echo "$output" | grep -q "$expected_output"; then
    echo "PASS: Output check"
  else
    echo "FAIL: Expected output '$expected_output', got '$output'"
    ((FAILURES++))
  fi
  echo "----------------------------------------"
}

# Barcha testlarni ishga tushirish
run_test "Valid input case 1" "1" "Learning to Linux" 0
run_test "Valid input case 2" "2" "Learning to work with Network" 0
run_test "Valid input case 6" "6" "Learning to CI/CD" 0
run_test "Invalid argument count" "" "Bad number of arguments!" 255
run_test "Invalid argument value" "7" "Bad number!" 254
run_test "Non-numeric argument" "abc" "Bad number!" 254

echo "========================================"
echo "Integratsiya testlari yakunlandi"
echo "Summary: Ran $TEST_COUNT tests, $FAILURES failures"

if [ $FAILURES -ne 0 ]; then
  echo "❌ Integratsiya testlari muvaffaqiyatsiz tugadi!"
  exit 1
else
  echo "✅ Integratsiya testlari muvaffaqiyatli tugadi!"
  exit 0
fi