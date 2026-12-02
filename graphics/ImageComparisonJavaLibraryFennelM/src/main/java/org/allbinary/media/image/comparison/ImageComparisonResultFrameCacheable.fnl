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
;; package org.allbinary.media.image.comparison
(var ImageComparisonResultFrameCacheable {})
(tset package.loaded "org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable" ImageComparisonResultFrameCacheable)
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
(set ImageComparisonResultFrameCacheable.__index ImageComparisonResultFrameCacheable)
(set ImageComparisonResultFrameCacheable.className "ImageComparisonResultFrameCacheable")
(set ImageComparisonResultFrameCacheable.javaClassName "org.allbinary.media.image.comparison.ImageComparisonResultFrameCacheable")
(set ImageComparisonResultFrameCacheable.java_implements " CacheableInterface ")
(do
  (set ImageComparisonResultFrameCacheable.java_interfaces (fn []
      [CacheableInterface])))
(fn ImageComparisonResultFrameCacheable._init_fields [self]
  (if (= self.frame nil)
    (do
      (set self.frame nil)))
  (if (= self.imageComparisonResult nil)
    (do
      (set self.imageComparisonResult nil))))
(fn ImageComparisonResultFrameCacheable._jinit [self imageComparisonResult frame]
  (ImageComparisonResultFrameCacheable._init_fields self)
  (self:setImageComparisonResult imageComparisonResult)
  (set self.frame frame)
  self)
(fn ImageComparisonResultFrameCacheable.new [...]
  (var self (setmetatable {} ImageComparisonResultFrameCacheable))
  (ImageComparisonResultFrameCacheable._jinit self ...)
  self)
(fn ImageComparisonResultFrameCacheable.getKey [self]
  self.frame)
(fn ImageComparisonResultFrameCacheable.getFrame [self]
  self.frame)
(fn ImageComparisonResultFrameCacheable.setFrame [self frame]
  (set self.frame frame))
(fn ImageComparisonResultFrameCacheable.getImageComparisonResult [self]
  self.imageComparisonResult)
(fn ImageComparisonResultFrameCacheable.setImageComparisonResult [self imageComparisonResult]
  (set self.imageComparisonResult imageComparisonResult))
(fn ImageComparisonResultFrameCacheable.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
  (stringBuffer:append " Frame: ")
  (stringBuffer:appendlong (self:getFrame))
  (tostring stringBuffer))
(do
  (set ImageComparisonResultFrameCacheable.__tostring (fn [self]
      (self:toString))))
ImageComparisonResultFrameCacheable

