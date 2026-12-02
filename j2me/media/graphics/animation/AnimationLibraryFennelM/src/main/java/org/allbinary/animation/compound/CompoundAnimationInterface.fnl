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
;; package org.allbinary.animation.compound
(var CompoundAnimationInterface {})
(tset package.loaded "org.allbinary.animation.compound.CompoundAnimationInterface" CompoundAnimationInterface)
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
(var IndexedAnimation (java_lazy "org.allbinary.animation.IndexedAnimation"))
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
(set CompoundAnimationInterface.__index CompoundAnimationInterface)
(set CompoundAnimationInterface.className "CompoundAnimationInterface")
(set CompoundAnimationInterface.javaClassName "org.allbinary.animation.compound.CompoundAnimationInterface")
(setmetatable CompoundAnimationInterface {"__index" AnimationInterface})
(do
  (set CompoundAnimationInterface.java_interfaces (fn []
      [AnimationInterface])))
(fn CompoundAnimationInterface.nextAnimation [self]
  (error "abstract method nextAnimation")
  (values))
(fn CompoundAnimationInterface.previousAnimation [self]
  (error "abstract method previousAnimation")
  (values))
(fn CompoundAnimationInterface.setAnimation [self index]
  (error "abstract method setAnimation")
  (values))
(fn CompoundAnimationInterface.getCurrentAnimation [self]
  (error "abstract method getCurrentAnimation")
  (values))
CompoundAnimationInterface

