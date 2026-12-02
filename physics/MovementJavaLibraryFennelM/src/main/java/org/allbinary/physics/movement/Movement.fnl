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
;; package org.allbinary.physics.movement
(var Movement {})
(tset package.loaded "org.allbinary.physics.movement.Movement" Movement)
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
(var AllBinaryGameLayer (java_lazy "org.allbinary.game.layer.AllBinaryGameLayer"))
(var BasicDecimal (java_lazy "org.allbinary.logic.math.BasicDecimal"))
(var MovementInterface (require "org.allbinary.physics.movement.MovementInterface"))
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
(set Movement.__index Movement)
(set Movement.className "Movement")
(set Movement.javaClassName "org.allbinary.physics.movement.Movement")
(set Movement.java_implements " MovementInterface ")
(do
  (set Movement.java_interfaces (fn []
      [MovementInterface])))
(fn Movement._jinit [self]
  self)
(fn Movement.new [...]
  (var self (setmetatable {} Movement))
  (Movement._jinit self ...)
  self)
(fn Movement.init [self speedBasicDecimal angle otherAngle] nil)
(fn Movement.process [self layer] nil)
(fn Movement.stop [self] nil)
Movement

