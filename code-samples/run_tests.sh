#!/bin/bash
echo "Integratsiya testlari ishga tushmoqda..."

# Dasturni test qilish
./build/myprogram --help
./build/myprogram --version

# Turli test senariylari
echo "Test 1: Asosiy ishlash" > test_results.txt
./build/myprogram input1.txt output1.txt && echo "Test 1: OK" >> test_results.txt || echo "Test 1: FAIL" >> test_results.txt

echo "Test 2: Xato parametrlar" >> test_results.txt
./build/myprogram --invalid-param 2>> test_results.txt && echo "Test 2: FAIL" >> test_results.txt || echo "Test 2: OK" >> test_results.txt

# Test natijalarini tekshirish
if grep -q "FAIL" test_results.txt; then
    exit 1
else
    exit 0
fi