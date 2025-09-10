#!/usr/bin/env python3
import subprocess
import sys

def run_test():
    print("Integratsiya testlari ishga tushmoqda...")
    
    try:
        # Test 1: Yordam menyusi
        result = subprocess.run(["./build/myprogram", "--help"], 
                              capture_output=True, text=True, timeout=10)
        print("Test 1: OK" if result.returncode == 0 else "Test 1: FAIL")
        
        # Test 2: Asosiy funksionalitet
        result = subprocess.run(["./build/myprogram", "input.txt", "output.txt"], 
                              capture_output=True, text=True, timeout=30)
        print("Test 2: OK" if result.returncode == 0 else "Test 2: FAIL")
        
        return 0
    except Exception as e:
        print(f"Test xatosi: {e}")
        return 1

if __name__ == "__main__":
    sys.exit(run_test())