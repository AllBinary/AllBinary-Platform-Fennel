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
(var LayerPlacer {})
(tset package.loaded "org.allbinary.game.layer.LayerPlacer" LayerPlacer)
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
(var Enumeration (java_lazy "java.util.Enumeration"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var LayerInterfaceFactory (java_lazy "org.allbinary.layer.LayerInterfaceFactory"))
(var LayerInterfaceVisitor (java_lazy "org.allbinary.layer.LayerInterfaceVisitor"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var EnumerationUtil (java_lazy "org.allbinary.util.EnumerationUtil"))
(var LayerPlacementInterface (java_lazy "org.allbinary.game.layer.LayerPlacementInterface"))
(var LayerPlacementType (java_lazy "org.allbinary.game.layer.LayerPlacementType"))
(var LayerPlacementTypeFactory (java_lazy "org.allbinary.game.layer.LayerPlacementTypeFactory"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set LayerPlacer.__index LayerPlacer)
(set LayerPlacer.className "LayerPlacer")
(set LayerPlacer.javaClassName "org.allbinary.game.layer.LayerPlacer")
(fn LayerPlacer._init_fields [self]
  (set self.enumerationUtil (EnumerationUtil.getInstance))
  (if (= self.layerInterfaceVisitor nil)
    (do
      (set self.layerInterfaceVisitor nil)))
  (if (= self.dimension nil)
    (do
      (set self.dimension nil))))
(fn LayerPlacer._jinit [self layerInterfaceVisitor dimension]
  (LayerPlacer._init_fields self)
  (set self.layerInterfaceVisitor layerInterfaceVisitor)
  (set self.dimension dimension)
  self)
(fn LayerPlacer.new [...]
  (var self (setmetatable {} LayerPlacer))
  (LayerPlacer._jinit self ...)
  self)
(fn LayerPlacer.processList [self list_jf]
  (var size (list_jf:size))
  (var layerPlacementInterface nil)
  (for [index 0 (- size 1)]
    (set layerPlacementInterface (. list_jf.objectArray (+ index 1)))
    (self:process layerPlacementInterface)))
(fn LayerPlacer.process [self layerPlacementInterface]
  (var relativePoint (self:getPoint layerPlacementInterface))
  (var layerInterfaceFactory (LayerInterfaceFactory.getInstance))
  (var hashtable (layerPlacementInterface:getInstance))
  (var enumeration (hashtable:keys))
  (var point nil)
  (var layerHashtable nil)
  (var x 0)
  (var y 0)
  (var z 0)
  (var layerInterface nil)
  (while (self.enumerationUtil:hasMoreElements enumeration)
    (set point (self.enumerationUtil:nextElement enumeration))
    (set layerHashtable (hashtable:get point))
    (set x (+ (point:getX) (relativePoint:getX)))
    (set y (+ (point:getY) (relativePoint:getY)))
    (set z (+ (point:getZ) (relativePoint:getZ)))
    (set layerInterface (layerInterfaceFactory:getNexInstance layerHashtable x y z))
    (self.layerInterfaceVisitor:visit layerInterface)))
(fn LayerPlacer.getPoint [self layerPlacementInterface]
  (var pointFactory (PointFactory.getInstance))
  (var layerPlacementType (layerPlacementInterface:getLayerType))
  (if (rawequal layerPlacementType (. (LayerPlacementTypeFactory.getInstance) "MAP"))
    (do
      (var width (layerPlacementInterface:getWidth))
      (var height (layerPlacementInterface:getHeight))
      (var x (/ (- (self.dimension:getX) width) 2))
      (var y (/ (- (self.dimension:getY) height) 2))
      (pointFactory:createXY x y)) (rawequal layerPlacementType (. (LayerPlacementTypeFactory.getInstance) "UP"))
    (do
      (var width (layerPlacementInterface:getWidth))
      (var height (layerPlacementInterface:getHeight))
      (var x (/ (- (self.dimension:getX) width) 2))
      (var y (- height))
      (pointFactory:createXY x y))
    (do
      (error ((. (require "java.lang.Exception") "new") "PlacementType Not Recognized") 0)
      (values))))
LayerPlacer

