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
;; package org.allbinary.game.layer.special
(var AnalogInputBuilder {})
(tset package.loaded "org.allbinary.game.layer.special.AnalogInputBuilder" AnalogInputBuilder)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var GameInputProcessor (java_lazy "org.allbinary.game.input.GameInputProcessor"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var Special1GameInputProcessor (java_lazy "org.allbinary.game.layer.special.Special1GameInputProcessor"))
(var Special3GameInputProcessor (java_lazy "org.allbinary.game.layer.special.Special3GameInputProcessor"))
(var SpecialAnalogDownGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialAnalogDownGameInputProcessor"))
(var SpecialAnalogLeftGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialAnalogLeftGameInputProcessor"))
(var SpecialAnalogLeftTriggerGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialAnalogLeftTriggerGameInputProcessor"))
(var SpecialAnalogRightGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialAnalogRightGameInputProcessor"))
(var SpecialAnalogRightTriggerGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialAnalogRightTriggerGameInputProcessor"))
(var SpecialAnalogUpGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialAnalogUpGameInputProcessor"))
(var SpecialDownGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialDownGameInputProcessor"))
(var SpecialLeftGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialLeftGameInputProcessor"))
(var SpecialRightGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialRightGameInputProcessor"))
(var SpecialUpGameInputProcessor (java_lazy "org.allbinary.game.layer.special.SpecialUpGameInputProcessor"))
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
(set AnalogInputBuilder.__index AnalogInputBuilder)
(set AnalogInputBuilder.className "AnalogInputBuilder")
(set AnalogInputBuilder.javaClassName "org.allbinary.game.layer.special.AnalogInputBuilder")
(fn AnalogInputBuilder._jinit [self]
  self)
(fn AnalogInputBuilder.new []
  (AnalogInputBuilder._jinit (setmetatable {} AnalogInputBuilder)))
(fn AnalogInputBuilder.getInstance []
  AnalogInputBuilder.instance_f)
(fn AnalogInputBuilder.disable [self inputProcessorArray collidableDestroyableDamageableLayer]
  (tset inputProcessorArray (+ Canvas.UP 1) (SpecialUpGameInputProcessor.new collidableDestroyableDamageableLayer))
  (tset inputProcessorArray (+ Canvas.DOWN 1) (SpecialDownGameInputProcessor.new collidableDestroyableDamageableLayer))
  (tset inputProcessorArray (+ Canvas.RIGHT 1) (SpecialRightGameInputProcessor.new collidableDestroyableDamageableLayer))
  (tset inputProcessorArray (+ Canvas.LEFT 1) (SpecialLeftGameInputProcessor.new collidableDestroyableDamageableLayer))
  (tset inputProcessorArray (+ Canvas.KEY_NUM0 1) (Special1GameInputProcessor.new collidableDestroyableDamageableLayer))
  (tset inputProcessorArray (+ Canvas.KEY_NUM5 1) (Special3GameInputProcessor.new collidableDestroyableDamageableLayer)))
(fn AnalogInputBuilder.enable [self inputProcessorArray collidableDestroyableDamageableLayer]
  (tset inputProcessorArray (+ Canvas.UP 1) (SpecialAnalogUpGameInputProcessor.new collidableDestroyableDamageableLayer))
  (tset inputProcessorArray (+ Canvas.DOWN 1) (SpecialAnalogDownGameInputProcessor.new collidableDestroyableDamageableLayer))
  (tset inputProcessorArray (+ Canvas.RIGHT 1) (SpecialAnalogRightGameInputProcessor.new collidableDestroyableDamageableLayer))
  (tset inputProcessorArray (+ Canvas.LEFT 1) (SpecialAnalogLeftGameInputProcessor.new collidableDestroyableDamageableLayer))
  (tset inputProcessorArray (+ Canvas.KEY_NUM0 1) (SpecialAnalogLeftTriggerGameInputProcessor.new collidableDestroyableDamageableLayer))
  (tset inputProcessorArray (+ Canvas.KEY_NUM5 1) (SpecialAnalogRightTriggerGameInputProcessor.new collidableDestroyableDamageableLayer)))
(set AnalogInputBuilder.instance_f (AnalogInputBuilder.new))
AnalogInputBuilder

