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
(var TestInputInterface {})
(tset package.loaded "org.allbinary.game.input.TestInputInterface" TestInputInterface)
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
(var PaintableInterface (require "org.allbinary.graphics.paint.PaintableInterface"))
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
(set TestInputInterface.__index TestInputInterface)
(set TestInputInterface.className "TestInputInterface")
(set TestInputInterface.javaClassName "org.allbinary.game.input.TestInputInterface")
(setmetatable TestInputInterface {"__index" PaintableInterface})
(do
  (set TestInputInterface.java_interfaces (fn []
      [PaintableInterface])))
(fn TestInputInterface.up [self]
  (error "abstract method up")
  (values))
(fn TestInputInterface.down [self]
  (error "abstract method down")
  (values))
(fn TestInputInterface.left [self]
  (error "abstract method left")
  (values))
(fn TestInputInterface.right [self]
  (error "abstract method right")
  (values))
(fn TestInputInterface.strafeLeft [self]
  (error "abstract method strafeLeft")
  (values))
(fn TestInputInterface.strafeRight [self]
  (error "abstract method strafeRight")
  (values))
TestInputInterface

