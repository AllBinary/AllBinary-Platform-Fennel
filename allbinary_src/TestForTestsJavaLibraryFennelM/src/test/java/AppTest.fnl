;; Generated Code Do Not Modify
(var AppTest {})
(tset package.loaded "AppTest" AppTest)
(require "java.lang.String")
(fn java_lazy [name]
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (. (require name) key)) "__newindex" (fn [_ key value]
      (tset (require name) key value))}))
(fn java_real [class]
  (var metatable (and (= (type class) "table") (getmetatable class)))
  (if (and metatable (rawget metatable "__jmodule"))
    (do
      (require metatable.__jmodule))
    (do
      class)))
(var Assertions (java_lazy "org.junit.jupiter.api.Assertions"))
(var DisplayName (java_lazy "org.junit.jupiter.api.DisplayName"))
(var Test (java_lazy "org.junit.jupiter.api.Test"))
(fn java_idiv [a b]
  (var q (/ a b))
  (if (< q 0)
    (do
      (math.ceil q))
    (do
      (math.floor q))))
(fn java_int [value]
  (if (= (type value) "string")
    (do
      (var (ok code) (pcall utf8.codepoint value))
      (if (and ok (not= code nil))
        (do
          code)
        (do
          (or (string.byte value) 0))))
    (do
      (if (< value 0)
        (do
          (math.tointeger (math.ceil value)))
        (do
          (math.tointeger (math.floor value)))))))
(set AppTest.__index AppTest)
(set AppTest.className "AppTest")
(set AppTest.javaClassName "AppTest")
(fn AppTest._jinit [self]
  self)
(fn AppTest.new []
  (AppTest._jinit (setmetatable {} AppTest)))
(fn AppTest.testAddition [self]
  (Assertions.assertEquals 2 (+ 1 1))
  (values))
(fn AppTest.testStringEquality [self]
  (var expected "Hello World!")
  (var actual "Hello World!")
  (Assertions.assertEquals expected actual)
  (values))
(fn AppTest.testBooleanAssertions [self]
  (Assertions.assertTrue true)
  (Assertions.assertFalse false)
  (values))
AppTest

