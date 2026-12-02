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
;; package org.allbinary.game.physics.velocity
(var VelocityInterface {})
(tset package.loaded "org.allbinary.game.physics.velocity.VelocityInterface" VelocityInterface)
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
(var BasicVelocityInterface (require "org.allbinary.game.physics.velocity.BasicVelocityInterface"))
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
(set VelocityInterface.__index VelocityInterface)
(set VelocityInterface.className "VelocityInterface")
(set VelocityInterface.javaClassName "org.allbinary.game.physics.velocity.VelocityInterface")
(setmetatable VelocityInterface {"__index" BasicVelocityInterface})
(do
  (set VelocityInterface.java_interfaces (fn []
      [BasicVelocityInterface])))
(fn VelocityInterface.getMaxForwardVelocity [self]
  (error "abstract method getMaxForwardVelocity")
  (values))
(fn VelocityInterface.getMaxReverseVelocity [self]
  (error "abstract method getMaxReverseVelocity")
  (values))
(fn VelocityInterface.limitMaxXYForwardVelocity [self]
  (error "abstract method limitMaxXYForwardVelocity")
  (values))
(fn VelocityInterface.limitMaxXYReverseVelocity [self]
  (error "abstract method limitMaxXYReverseVelocity")
  (values))
(fn VelocityInterface.limitXYToForwardAndReverseMaxVelocity [self]
  (error "abstract method limitXYToForwardAndReverseMaxVelocity")
  (values))
(fn VelocityInterface.limitMaxXYVelocity [self maxVelocity]
  (error "abstract method limitMaxXYVelocity")
  (values))
(fn VelocityInterface.setMaxForwardVelocity [self maxForwardVelocity]
  (error "abstract method setMaxForwardVelocity")
  (values))
(fn VelocityInterface.setMaxReverseVelocity [self maxReverseVelocity]
  (error "abstract method setMaxReverseVelocity")
  (values))
VelocityInterface

