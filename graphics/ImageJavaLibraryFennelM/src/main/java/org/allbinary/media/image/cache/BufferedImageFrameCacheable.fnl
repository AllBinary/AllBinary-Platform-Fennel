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
(var BufferedImageFrameCacheable {})
(tset package.loaded "org.allbinary.media.image.cache.BufferedImageFrameCacheable" BufferedImageFrameCacheable)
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
(set BufferedImageFrameCacheable.__index BufferedImageFrameCacheable)
(set BufferedImageFrameCacheable.className "BufferedImageFrameCacheable")
(set BufferedImageFrameCacheable.javaClassName "org.allbinary.media.image.cache.BufferedImageFrameCacheable")
(set BufferedImageFrameCacheable.java_implements " CacheableInterface ")
(do
  (set BufferedImageFrameCacheable.java_interfaces (fn []
      [CacheableInterface])))
(fn BufferedImageFrameCacheable._init_fields [self]
  (if (= self.frame nil)
    (do
      (set self.frame nil)))
  (if (= self.bufferedImage nil)
    (do
      (set self.bufferedImage nil))))
(fn BufferedImageFrameCacheable._jinit [self bufferedImage frame]
  (BufferedImageFrameCacheable._init_fields self)
  (set self.frame frame)
  (self:setBufferedImage bufferedImage)
  self)
(fn BufferedImageFrameCacheable.new [...]
  (var self (setmetatable {} BufferedImageFrameCacheable))
  (BufferedImageFrameCacheable._jinit self ...)
  self)
(fn BufferedImageFrameCacheable.getKey [self]
  self.frame)
(fn BufferedImageFrameCacheable.getBufferedImage [self]
  self.bufferedImage)
(fn BufferedImageFrameCacheable.setBufferedImage [self bufferedImage]
  (set self.bufferedImage bufferedImage))
(fn BufferedImageFrameCacheable.getFrame [self]
  self.frame)
(fn BufferedImageFrameCacheable.setFrame [self frame]
  (set self.frame frame))
(fn BufferedImageFrameCacheable.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
  (stringBuffer:append " Frame: ")
  (stringBuffer:appendlong (self:getFrame))
  (tostring stringBuffer))
(do
  (set BufferedImageFrameCacheable.__tostring (fn [self]
      (self:toString))))
BufferedImageFrameCacheable

