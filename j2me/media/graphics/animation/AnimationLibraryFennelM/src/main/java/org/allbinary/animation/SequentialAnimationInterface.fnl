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
;; package org.allbinary.animation
(var SequentialAnimationInterface {})
(tset package.loaded "org.allbinary.animation.SequentialAnimationInterface" SequentialAnimationInterface)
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
(var AnimationInterface (require "org.allbinary.animation.AnimationInterface"))
(var SequenceInterface (require "org.allbinary.animation.SequenceInterface"))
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
(set SequentialAnimationInterface.__index SequentialAnimationInterface)
(set SequentialAnimationInterface.className "SequentialAnimationInterface")
(set SequentialAnimationInterface.javaClassName "org.allbinary.animation.SequentialAnimationInterface")
(setmetatable SequentialAnimationInterface {"__index" AnimationInterface})
(do
  (set SequentialAnimationInterface.java_interfaces (fn []
      [AnimationInterface SequenceInterface])))
(fn SequentialAnimationInterface.getSize [self]
  (error "abstract method getSize")
  (values))
(fn SequentialAnimationInterface.previousFrame [self]
  (error "abstract method previousFrame")
  (values))
SequentialAnimationInterface

