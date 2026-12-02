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
(var BufferedImageCacheableFactory {})
(tset package.loaded "org.allbinary.media.image.cache.BufferedImageCacheableFactory" BufferedImageCacheableFactory)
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
(var CacheableInterface (java_lazy "org.allbinary.logic.util.cache.CacheableInterface"))
(var CacheableInterfaceFactoryInterface (java_lazy "org.allbinary.logic.util.cache.CacheableInterfaceFactoryInterface"))
(var BufferedImageCacheable (java_lazy "org.allbinary.media.image.cache.BufferedImageCacheable"))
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
(set BufferedImageCacheableFactory.__index BufferedImageCacheableFactory)
(set BufferedImageCacheableFactory.className "BufferedImageCacheableFactory")
(set BufferedImageCacheableFactory.javaClassName "org.allbinary.media.image.cache.BufferedImageCacheableFactory")
(set BufferedImageCacheableFactory.java_implements " CacheableInterfaceFactoryInterface ")
(do
  (set BufferedImageCacheableFactory.java_interfaces (fn []
      [CacheableInterfaceFactoryInterface])))
(fn BufferedImageCacheableFactory._jinit [self]
  self)
(fn BufferedImageCacheableFactory.new [...]
  (var self (setmetatable {} BufferedImageCacheableFactory))
  (BufferedImageCacheableFactory._jinit self ...)
  self)
(fn BufferedImageCacheableFactory.getInstance [self key]
  (BufferedImageCacheable.new key))
BufferedImageCacheableFactory

