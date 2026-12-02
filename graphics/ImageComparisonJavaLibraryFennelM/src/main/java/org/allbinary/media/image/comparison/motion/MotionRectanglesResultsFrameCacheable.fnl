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
(var MotionRectanglesResultsFrameCacheable {})
(tset package.loaded "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable" MotionRectanglesResultsFrameCacheable)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CacheableInterface (java_lazy "org.allbinary.logic.util.cache.CacheableInterface"))
(var MotionRectangles (java_lazy "org.allbinary.media.image.comparison.motion.MotionRectangles"))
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
(set MotionRectanglesResultsFrameCacheable.__index MotionRectanglesResultsFrameCacheable)
(set MotionRectanglesResultsFrameCacheable.className "MotionRectanglesResultsFrameCacheable")
(set MotionRectanglesResultsFrameCacheable.javaClassName "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable")
(set MotionRectanglesResultsFrameCacheable.java_implements " CacheableInterface ")
(do
  (set MotionRectanglesResultsFrameCacheable.java_interfaces (fn []
      [CacheableInterface])))
(fn MotionRectanglesResultsFrameCacheable._init_fields [self]
  (if (= self.motionRectangles nil)
    (do
      (set self.motionRectangles nil)))
  (if (= self.frame nil)
    (do
      (set self.frame nil))))
(fn MotionRectanglesResultsFrameCacheable._jinit [self motionRectangles frame]
  (MotionRectanglesResultsFrameCacheable._init_fields self)
  (set self.frame frame)
  (self:setMotionRectangles motionRectangles)
  self)
(fn MotionRectanglesResultsFrameCacheable.new [...]
  (var self (setmetatable {} MotionRectanglesResultsFrameCacheable))
  (MotionRectanglesResultsFrameCacheable._jinit self ...)
  self)
(fn MotionRectanglesResultsFrameCacheable.getKey [self]
  self.frame)
(fn MotionRectanglesResultsFrameCacheable.getMotionRectangles [self]
  self.motionRectangles)
(fn MotionRectanglesResultsFrameCacheable.setMotionRectangles [self motionRectangles]
  (set self.motionRectangles motionRectangles))
(fn MotionRectanglesResultsFrameCacheable.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
  (stringBuffer:append " Frame: ")
  (stringBuffer:append (tostring (self:getKey)))
  (tostring stringBuffer))
(do
  (set MotionRectanglesResultsFrameCacheable.__tostring (fn [self]
      (self:toString))))
MotionRectanglesResultsFrameCacheable

