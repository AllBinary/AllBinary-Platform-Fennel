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
;; package org.allbinary.math
(var LayerDistanceUtil {})
(tset package.loaded "org.allbinary.math.LayerDistanceUtil" LayerDistanceUtil)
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
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var MathUtil (java_lazy "org.allbinary.logic.math.MathUtil"))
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
(set LayerDistanceUtil.__index LayerDistanceUtil)
(set LayerDistanceUtil.className "LayerDistanceUtil")
(set LayerDistanceUtil.javaClassName "org.allbinary.math.LayerDistanceUtil")
(fn LayerDistanceUtil._init_fields [self]
  (set self.mathUtil (MathUtil.getInstance)))
(fn LayerDistanceUtil._jinit [self]
  (LayerDistanceUtil._init_fields self)
  self)
(fn LayerDistanceUtil.new []
  (LayerDistanceUtil._jinit (setmetatable {} LayerDistanceUtil)))
(fn LayerDistanceUtil.getInstance []
  LayerDistanceUtil.instance_f)
(fn LayerDistanceUtil.getDistance [self layerInterface layerInterface2]
  (var dx (- (+ (layerInterface:getXP) (layerInterface:getHalfWidth)) (+ (layerInterface2:getXP) (layerInterface2:getHalfWidth))))
  (var dy (- (+ (layerInterface:getYP) (layerInterface:getHalfHeight)) (+ (layerInterface2:getYP) (layerInterface2:getHalfHeight))))
  (java_int (self.mathUtil:sqrt (+ (* dx dx) (* dy dy)))))
(fn LayerDistanceUtil.getDistance3D [self layerInterface layerInterface2]
  (var dx (- (+ (layerInterface:getXP) (layerInterface:getHalfWidth)) (+ (layerInterface2:getXP) (layerInterface2:getHalfWidth))))
  (var dy (- (+ (layerInterface:getYP) (layerInterface:getHalfHeight)) (+ (layerInterface2:getYP) (layerInterface2:getHalfHeight))))
  (var dz (- (+ (layerInterface:getZP) (layerInterface:getHalfDepth)) (+ (layerInterface2:getZP) (layerInterface2:getHalfDepth))))
  (java_int (self.mathUtil:sqrt (+ (+ (* dx dx) (* dy dy)) (* dz dz)))))
(fn LayerDistanceUtil.getDistanceAt [self layerInterface point]
  (var dx (- (layerInterface:getXP) (point:getX)))
  (var dy (- (layerInterface:getYP) (point:getY)))
  (java_int (self.mathUtil:sqrt (+ (* dx dx) (* dy dy)))))
(set LayerDistanceUtil.instance_f (LayerDistanceUtil.new))
LayerDistanceUtil

