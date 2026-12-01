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
;; package org.allbinary.media.image.comparison.motion
(var MotionRectangles {})
(tset package.loaded "org.allbinary.media.image.comparison.motion.MotionRectangles" MotionRectangles)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var ImageComparisonResult (java_lazy "org.allbinary.media.image.comparison.ImageComparisonResult"))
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
(set MotionRectangles.__index MotionRectangles)
(set MotionRectangles.className "MotionRectangles")
(set MotionRectangles.javaClassName "org.allbinary.media.image.comparison.motion.MotionRectangles")
(fn MotionRectangles._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.rectangleVector nil)
    (do
      (set self.rectangleVector nil)))
  (if (= self.imageComparisonResult nil)
    (do
      (set self.imageComparisonResult nil)))
  (set self.MAX_PIXEL_DISTANCE_THRESHOLD 2))
(fn MotionRectangles._jinit [self name imageComparisonResult]
  (MotionRectangles._init_fields self)
  (set self.name_f name)
  (self:setImageComparisonResult imageComparisonResult)
  (self:setVector (BasicArrayListD.new))
  self)
(fn MotionRectangles.new [...]
  (var self (setmetatable {} MotionRectangles))
  (MotionRectangles._jinit self ...)
  self)
(fn MotionRectangles.getVector [self]
  self.rectangleVector)
(fn MotionRectangles.setVector [self rectangleVector]
  (set self.rectangleVector rectangleVector))
(fn MotionRectangles.getName [self]
  self.name_f)
(fn MotionRectangles.getImageComparisonResult [self]
  self.imageComparisonResult)
(fn MotionRectangles.setImageComparisonResult [self imageComparisonResult]
  (set self.imageComparisonResult imageComparisonResult))
MotionRectangles

