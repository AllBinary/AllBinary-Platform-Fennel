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
;; package org.allbinary.media.image.cache
(var BufferedImageCacheable {})
(tset package.loaded "org.allbinary.media.image.cache.BufferedImageCacheable" BufferedImageCacheable)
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
(var BufferedImage (java_lazy "java.awt.image.BufferedImage"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CacheableInterface (java_lazy "org.allbinary.logic.util.cache.CacheableInterface"))
(var BufferedImageInfo (java_lazy "org.allbinary.media.image.cache.BufferedImageInfo"))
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
(set BufferedImageCacheable.__index BufferedImageCacheable)
(set BufferedImageCacheable.className "BufferedImageCacheable")
(set BufferedImageCacheable.javaClassName "org.allbinary.media.image.cache.BufferedImageCacheable")
(set BufferedImageCacheable.java_implements " CacheableInterface ")
(do
  (set BufferedImageCacheable.java_interfaces (fn []
      [CacheableInterface])))
(fn BufferedImageCacheable._init_fields [self]
  (if (= self.key nil)
    (do
      (set self.key nil)))
  (if (= self.bufferedImage nil)
    (do
      (set self.bufferedImage nil))))
(fn BufferedImageCacheable._jinit [self key]
  (BufferedImageCacheable._init_fields self)
  (set self.key key)
  (self:setBufferedImage (BufferedImage.new (key:getWidth) (key:getHeight) (key:getType)))
  self)
(fn BufferedImageCacheable.new [...]
  (var self (setmetatable {} BufferedImageCacheable))
  (BufferedImageCacheable._jinit self ...)
  self)
(fn BufferedImageCacheable.getKey [self]
  self.key)
(fn BufferedImageCacheable.getBufferedImage [self]
  self.bufferedImage)
(fn BufferedImageCacheable.setBufferedImage [self bufferedImage]
  (set self.bufferedImage bufferedImage))
(fn BufferedImageCacheable.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
  (stringBuffer:append " ")
  (stringBuffer:append (tostring (self:getKey)))
  (tostring stringBuffer))
(do
  (set BufferedImageCacheable.__tostring (fn [self]
      (self:toString))))
BufferedImageCacheable

