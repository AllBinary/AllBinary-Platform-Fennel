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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set LayerPlacer.__index LayerPlacer)
(set LayerPlacer.className "LayerPlacer")
(set LayerPlacer.javaClassName "org.allbinary.game.layer.LayerPlacer")
(fn LayerPlacer._init_fields [self]
  (set self.enumerationUtil_pLayerPlacer (EnumerationUtil.getInstance))
  (if (= self.layerInterfaceVisitor nil)
    (do
      (set self.layerInterfaceVisitor nil)))
  (if (= self.dimension_pLayerPlacer nil)
    (do
      (set self.dimension_pLayerPlacer nil))))
(fn LayerPlacer._jinit [self layerInterfaceVisitor dimension]
  (LayerPlacer._init_fields self)
  (set self.layerInterfaceVisitor layerInterfaceVisitor)
  (set self.dimension_pLayerPlacer dimension)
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
  (while (self.enumerationUtil_pLayerPlacer:hasMoreElements enumeration)
    (set point (self.enumerationUtil_pLayerPlacer:nextElement enumeration))
    (set layerHashtable (hashtable:get point))
    (set x (- (band (+ (+ (point:getX) (relativePoint:getX)) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (set y (- (band (+ (+ (point:getY) (relativePoint:getY)) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (set z (- (band (+ (+ (point:getZ) (relativePoint:getZ)) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (set layerInterface (layerInterfaceFactory:getNexInstance layerHashtable x y z))
    (self.layerInterfaceVisitor:visit layerInterface)))
(fn LayerPlacer.getPoint [self layerPlacementInterface]
  (var pointFactory (PointFactory.getInstance))
  (var layerPlacementType (layerPlacementInterface:getLayerType))
  (if (rawequal layerPlacementType (. (LayerPlacementTypeFactory.getInstance) "MAP"))
    (do
      (var width (layerPlacementInterface:getWidth))
      (var height (layerPlacementInterface:getHeight))
      (var x (pick-values 1 (java_idiv (- (band (+ (- (self.dimension_pLayerPlacer:getX) width) 0x80000000) 0xFFFFFFFF) 0x80000000) 2)))
      (var y (pick-values 1 (java_idiv (- (band (+ (- (self.dimension_pLayerPlacer:getY) height) 0x80000000) 0xFFFFFFFF) 0x80000000) 2)))
      (pointFactory:createXY x y)) (rawequal layerPlacementType (. (LayerPlacementTypeFactory.getInstance) "UP"))
    (do
      (var width (layerPlacementInterface:getWidth))
      (var height (layerPlacementInterface:getHeight))
      (var x (pick-values 1 (java_idiv (- (band (+ (- (self.dimension_pLayerPlacer:getX) width) 0x80000000) 0xFFFFFFFF) 0x80000000) 2)))
      (var y (- (band (+ (- height) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (pointFactory:createXY x y))
    (do
      (error ((. (require "java.lang.Exception") "new") "PlacementType Not Recognized") 0)
      (values))))
LayerPlacer

