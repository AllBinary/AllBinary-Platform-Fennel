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
;; package org.allbinary.game.layer.pickup
(var PickedUpLayerTypeFactory {})
(tset package.loaded "org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory" PickedUpLayerTypeFactory)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var PickedUpLayerType (java_lazy "org.allbinary.game.layer.pickup.PickedUpLayerType"))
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
(set PickedUpLayerTypeFactory.__index PickedUpLayerTypeFactory)
(set PickedUpLayerTypeFactory.className "PickedUpLayerTypeFactory")
(set PickedUpLayerTypeFactory.javaClassName "org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory")
(fn PickedUpLayerTypeFactory._init_fields [self]
  (set self.NONE (PickedUpLayerType.new (. (StringUtil.getInstance) "NULL_STRING")))
  (set self.BEAM (PickedUpLayerType.new "BEAM"))
  (set self.MINE (PickedUpLayerType.new "MINE"))
  (set self.PROJECTILE (PickedUpLayerType.new "PROJECTILE"))
  (set self.ENHANCEMENT (PickedUpLayerType.new "Enhancement"))
  (set self.MORPH (PickedUpLayerType.new "Morph"))
  (set self.PART (PickedUpLayerType.new "Part"))
  (set self.HEAL (PickedUpLayerType.new "Heal"))
  (set self.LIFE (PickedUpLayerType.new "Life"))
  (set self.POINTS (PickedUpLayerType.new "Points")))
(fn PickedUpLayerTypeFactory._jinit [self]
  (PickedUpLayerTypeFactory._init_fields self)
  self)
(fn PickedUpLayerTypeFactory.new []
  (PickedUpLayerTypeFactory._jinit (setmetatable {} PickedUpLayerTypeFactory)))
(fn PickedUpLayerTypeFactory.getInstance []
  PickedUpLayerTypeFactory.instance_f)
(set PickedUpLayerTypeFactory.instance_f (PickedUpLayerTypeFactory.new))
PickedUpLayerTypeFactory

