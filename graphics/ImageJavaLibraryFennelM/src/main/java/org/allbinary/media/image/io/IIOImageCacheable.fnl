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
;; package org.allbinary.media.image.io
(var IIOImageCacheable {})
(tset package.loaded "org.allbinary.media.image.io.IIOImageCacheable" IIOImageCacheable)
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
(var IIOImage (java_lazy "javax.imageio.IIOImage"))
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
(set IIOImageCacheable.__index IIOImageCacheable)
(set IIOImageCacheable.className "IIOImageCacheable")
(set IIOImageCacheable.javaClassName "org.allbinary.media.image.io.IIOImageCacheable")
(set IIOImageCacheable.java_implements " CacheableInterface ")
(do
  (set IIOImageCacheable.java_interfaces (fn []
      [CacheableInterface])))
(fn IIOImageCacheable._init_fields [self]
  (if (= self.key nil)
    (do
      (set self.key nil)))
  (if (= self.iioImage nil)
    (do
      (set self.iioImage nil))))
(fn IIOImageCacheable._jinit [self key]
  (IIOImageCacheable._init_fields self)
  (set self.key key)
  self)
(fn IIOImageCacheable.new [...]
  (var self (setmetatable {} IIOImageCacheable))
  (IIOImageCacheable._jinit self ...)
  self)
(fn IIOImageCacheable.getKey [self]
  self.key)
(fn IIOImageCacheable.setBufferedImage [self bufferedImage]
  (self:setIioImage (IIOImage.new bufferedImage nil nil))
  (values))
(fn IIOImageCacheable.getIioImage [self]
  self.iioImage)
(fn IIOImageCacheable.setIioImage [self iioImage]
  (set self.iioImage iioImage))
(fn IIOImageCacheable.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append (or (. (getmetatable self) "javaClassName") (. (getmetatable self) "className")))
  (stringBuffer:append " Reusable IIOImage")
  (tostring stringBuffer))
(do
  (set IIOImageCacheable.__tostring (fn [self]
      (self:toString))))
IIOImageCacheable

