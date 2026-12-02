;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2011 AllBinary
;; 
;; By agreeing to this license you and any business entity you represent are
;; legally bound to the AllBinary Open License Version 1 legal agreement.
;; 
;; You may obtain the AllBinary Open License Version 1 legal agreement from
;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;; 
;; Created By: Travis Berthelot
;; 
;; Generated Code Do Not Modify
;; package org.allbinary.game.input
(var TestInputExample {})
(tset package.loaded "org.allbinary.game.input.TestInputExample" TestInputExample)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var TestInputInterface (require "org.allbinary.game.input.TestInputInterface"))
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
(set TestInputExample.__index TestInputExample)
(set TestInputExample.className "TestInputExample")
(set TestInputExample.javaClassName "org.allbinary.game.input.TestInputExample")
(set TestInputExample.java_implements " TestInputInterface ")
(do
  (set TestInputExample.java_interfaces (fn []
      [TestInputInterface])))
(fn TestInputExample._init_fields [self]
  (if (= self.testValue nil)
    (do
      (set self.testValue 0))))
(fn TestInputExample._jinit [self]
  (TestInputExample._init_fields self)
  self)
(fn TestInputExample.new []
  (TestInputExample._jinit (setmetatable {} TestInputExample)))
(fn TestInputExample.up [self] nil)
(fn TestInputExample.down [self] nil)
(fn TestInputExample.left [self]
  (set self.testValue (+ self.testValue 1)))
(fn TestInputExample.right [self]
  (set self.testValue (- self.testValue 1)))
(fn TestInputExample.strafeLeft [self] nil)
(fn TestInputExample.strafeRight [self] nil)
(fn TestInputExample.paint [self graphics] nil)
(fn TestInputExample.paintThreed [self graphics] nil)
TestInputExample

