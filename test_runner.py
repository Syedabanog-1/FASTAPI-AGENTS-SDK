#!/usr/bin/env python3
"""
Test script to understand the correct API for the Runner class
"""
from agents import Runner

# Let's inspect the Runner class to understand its API
print("Runner class methods and attributes:")
print([method for method in dir(Runner) if not method.startswith('_')])

# Let's try to get the signature of the run_sync method
import inspect

try:
    sig = inspect.signature(Runner.run_sync)
    print(f"\nRunner.run_sync signature: {sig}")
except Exception as e:
    print(f"Could not get signature for run_sync: {e}")

try:
    sig = inspect.signature(Runner.run)
    print(f"Runner.run signature: {sig}")
except Exception as e:
    print(f"Could not get signature for run: {e}")

# Let's also check if Runner needs to be instantiated
print(f"\nRunner is callable: {callable(Runner)}")

# Try to create an instance to see what happens
try:
    runner_instance = Runner()
    print(f"Runner instance methods: {[method for method in dir(runner_instance) if not method.startswith('_')]}")
    
    sig = inspect.signature(runner_instance.run_sync)
    print(f"Instance run_sync signature: {sig}")
    
    sig = inspect.signature(runner_instance.run)
    print(f"Instance run signature: {sig}")
except Exception as e:
    print(f"Error creating Runner instance: {e}")