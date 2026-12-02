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
(var MotionRectangle {})
(tset package.loaded "org.allbinary.media.image.comparison.motion.MotionRectangle" MotionRectangle)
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
(var Rectangle (java_lazy "java.awt.Rectangle"))
(var Vector (java_lazy "java.util.Vector"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Cloneable {})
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
(set MotionRectangle.__index MotionRectangle)
(set MotionRectangle.className "MotionRectangle")
(set MotionRectangle.javaClassName "org.allbinary.media.image.comparison.motion.MotionRectangle")
(set MotionRectangle.java_implements " Cloneable ")
(do
  (set MotionRectangle.java_interfaces (fn []
      [Cloneable])))
(fn MotionRectangle._init_fields [self]
  (if (= self.rectangle nil)
    (do
      (set self.rectangle nil)))
  (if (= self.pixelDeltaVector nil)
    (do
      (set self.pixelDeltaVector nil))))
(fn MotionRectangle._jinit [self rectangle]
  (MotionRectangle._init_fields self)
  (self:setRectangle rectangle)
  (self:setPixelDeltaVector (BasicArrayListD.new))
  self)
(fn MotionRectangle.new [...]
  (var self (setmetatable {} MotionRectangle))
  (MotionRectangle._jinit self ...)
  self)
(fn MotionRectangle.getRectangle [self]
  self.rectangle)
(fn MotionRectangle.setRectangle [self rectangle]
  (set self.rectangle rectangle))
(fn MotionRectangle.getPixelDeltaVector [self]
  self.pixelDeltaVector)
(fn MotionRectangle.setPixelDeltaVector [self pixelDeltaVector]
  (set self.pixelDeltaVector pixelDeltaVector))
(fn MotionRectangle.clone [self]
  (var motionRectangle (MotionRectangle.new (: (self:getRectangle) "clone")))
  (motionRectangle:setPixelDeltaVector (: (self:getPixelDeltaVector) "clone"))
  motionRectangle)
MotionRectangle

