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
(var LayerPlacementInterface {})
(tset package.loaded "org.allbinary.game.layer.LayerPlacementInterface" LayerPlacementInterface)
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
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set LayerPlacementInterface.__index LayerPlacementInterface)
(set LayerPlacementInterface.className "LayerPlacementInterface")
(set LayerPlacementInterface.javaClassName "org.allbinary.game.layer.LayerPlacementInterface")
(fn LayerPlacementInterface.getWidth [self]
  (error "abstract method getWidth")
  (values))
(fn LayerPlacementInterface.getHeight [self]
  (error "abstract method getHeight")
  (values))
(fn LayerPlacementInterface.getLayerType [self]
  (error "abstract method getLayerType")
  (values))
(fn LayerPlacementInterface.getInstance [self]
  (error "abstract method getInstance")
  (values))
LayerPlacementInterface

