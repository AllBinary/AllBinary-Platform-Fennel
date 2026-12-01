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
;; package org.allbinary.game.layer
(var LayerPlacementTypeFactory {})
(tset package.loaded "org.allbinary.game.layer.LayerPlacementTypeFactory" LayerPlacementTypeFactory)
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
(var DirectionFactory (java_lazy "org.allbinary.direction.DirectionFactory"))
(var LayerPlacementType (java_lazy "org.allbinary.game.layer.LayerPlacementType"))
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
(set LayerPlacementTypeFactory.__index LayerPlacementTypeFactory)
(set LayerPlacementTypeFactory.className "LayerPlacementTypeFactory")
(set LayerPlacementTypeFactory.javaClassName "org.allbinary.game.layer.LayerPlacementTypeFactory")
(fn LayerPlacementTypeFactory._init_fields [self]
  (set self.MAP (LayerPlacementType.new (. (require "java.lang.Integer") "MAX_VALUE")))
  (set self.LEFT (LayerPlacementType.new (: (. (DirectionFactory.getInstance) "LEFT") "getValue")))
  (set self.DOWN (LayerPlacementType.new (: (. (DirectionFactory.getInstance) "DOWN") "getValue")))
  (set self.UP (LayerPlacementType.new (: (. (DirectionFactory.getInstance) "UP") "getValue")))
  (set self.RIGHT (LayerPlacementType.new (: (. (DirectionFactory.getInstance) "RIGHT") "getValue"))))
(fn LayerPlacementTypeFactory._jinit [self]
  (LayerPlacementTypeFactory._init_fields self)
  self)
(fn LayerPlacementTypeFactory.new []
  (LayerPlacementTypeFactory._jinit (setmetatable {} LayerPlacementTypeFactory)))
(fn LayerPlacementTypeFactory.getInstance []
  LayerPlacementTypeFactory.instance_f)
(set LayerPlacementTypeFactory.instance_f (LayerPlacementTypeFactory.new))
LayerPlacementTypeFactory

