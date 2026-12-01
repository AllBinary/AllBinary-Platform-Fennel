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
(var BasicLayerPlacement {})
(tset package.loaded "org.allbinary.game.layer.BasicLayerPlacement" BasicLayerPlacement)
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
(set BasicLayerPlacement.__index BasicLayerPlacement)
(set BasicLayerPlacement.className "BasicLayerPlacement")
(set BasicLayerPlacement.javaClassName "org.allbinary.game.layer.BasicLayerPlacement")
(fn BasicLayerPlacement._init_fields [self]
  (if (= self.layerType nil)
    (do
      (set self.layerType nil)))
  (if (= self.width nil)
    (do
      (set self.width 0)))
  (if (= self.height nil)
    (do
      (set self.height 0))))
(fn BasicLayerPlacement._jinit [self layerType width height]
  (BasicLayerPlacement._init_fields self)
  (set self.layerType layerType)
  (set self.width width)
  (set self.height height)
  self)
(fn BasicLayerPlacement.new [...]
  (var self (setmetatable {} BasicLayerPlacement))
  (BasicLayerPlacement._jinit self ...)
  self)
(fn BasicLayerPlacement.getWidth [self]
  self.width)
(fn BasicLayerPlacement.getHeight [self]
  self.height)
(fn BasicLayerPlacement.getLayerType [self]
  self.layerType)
(fn BasicLayerPlacement.setLayerType [self layerType]
  (set self.layerType layerType))
BasicLayerPlacement

