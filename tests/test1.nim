
import std/unittest

import py_constants
test "stringify":
  check $None == "None"
  check $NotImplemented == "NotImplemented"

test "boolable":
  check if None: false else: true
  check if False: false else: true
  check not compiles(
    if NotImplemented: true else: false
  )

