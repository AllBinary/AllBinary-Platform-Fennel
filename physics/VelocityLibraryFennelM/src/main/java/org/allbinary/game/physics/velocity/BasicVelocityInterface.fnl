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
(var BasicVelocityInterface {})
(tset package.loaded "org.allbinary.game.physics.velocity.BasicVelocityInterface" BasicVelocityInterface)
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
(var Direction (java_lazy "org.allbinary.direction.Direction"))
(var BasicDecimal (java_lazy "org.allbinary.logic.math.BasicDecimal"))
(var Angle (java_lazy "org.allbinary.math.Angle"))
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
(set BasicVelocityInterface.__index BasicVelocityInterface)
(set BasicVelocityInterface.className "BasicVelocityInterface")
(set BasicVelocityInterface.javaClassName "org.allbinary.game.physics.velocity.BasicVelocityInterface")
(fn BasicVelocityInterface.getVelocityXBasicDecimalP [self]
  (error "abstract method getVelocityXBasicDecimalP")
  (values))
(fn BasicVelocityInterface.getVelocityYBasicDecimalP [self]
  (error "abstract method getVelocityYBasicDecimalP")
  (values))
(fn BasicVelocityInterface.zero [self]
  (error "abstract method zero")
  (values))
(fn BasicVelocityInterface.setVelocityWithBigDecimalAndDirection [self magnitudeBasicDecimal direction otherDirection]
  (error "abstract method setVelocityWithBigDecimalAndDirection")
  (values))
(fn BasicVelocityInterface.addVelocityWithBigDecimalAndDirection [self magnitudeBasicDecimal direction otherDirection]
  (error "abstract method addVelocityWithBigDecimalAndDirection")
  (values))
(fn BasicVelocityInterface.setVelocityWithDirection [self magnitude direction otherDirection]
  (error "abstract method setVelocityWithDirection")
  (values))
(fn BasicVelocityInterface.addVelocityWithDirection [self magnitude direction otherDirection]
  (error "abstract method addVelocityWithDirection")
  (values))
(fn BasicVelocityInterface.setVelocityWithBigDecimal [self magnitudeBasicDecimal angle otherAngle]
  (error "abstract method setVelocityWithBigDecimal")
  (values))
(fn BasicVelocityInterface.addVelocityWithBigDecimal [self magnitudeBasicDecimal angle otherAngle]
  (error "abstract method addVelocityWithBigDecimal")
  (values))
(fn BasicVelocityInterface.setVelocity [self magnitude angle otherAngle]
  (error "abstract method setVelocity")
  (values))
(fn BasicVelocityInterface.addVelocity [self magnitude angle otherAngle]
  (error "abstract method addVelocity")
  (values))
(fn BasicVelocityInterface.addVelocityi [self magnitude angle otherAngle]
  (error "abstract method addVelocityi")
  (values))
BasicVelocityInterface

