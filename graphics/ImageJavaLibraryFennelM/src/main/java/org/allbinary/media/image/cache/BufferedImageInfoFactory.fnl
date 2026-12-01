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
(var BufferedImageInfoFactory {})
(tset package.loaded "org.allbinary.media.image.cache.BufferedImageInfoFactory" BufferedImageInfoFactory)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set BufferedImageInfoFactory.__index BufferedImageInfoFactory)
(set BufferedImageInfoFactory.className "BufferedImageInfoFactory")
(set BufferedImageInfoFactory.javaClassName "org.allbinary.media.image.cache.BufferedImageInfoFactory")
(fn BufferedImageInfoFactory._jinit [self]
  self)
(fn BufferedImageInfoFactory.new [...]
  (var self (setmetatable {} BufferedImageInfoFactory))
  (BufferedImageInfoFactory._jinit self ...)
  self)
(fn BufferedImageInfoFactory.getInstance [width height type]
  (var stringbuffer (StringMaker.new))
  (stringbuffer:appendint width)
  (stringbuffer:appendint height)
  (stringbuffer:appendint type)
  (var key (tostring stringbuffer))
  (var bufferedImageInfo (BufferedImageInfoFactory.hashMap:get key))
  (if (rawequal bufferedImageInfo nil)
    (do
      (set bufferedImageInfo (BufferedImageInfo.new width height type))
      (BufferedImageInfoFactory.hashMap:put key bufferedImageInfo)))
  bufferedImageInfo)
(set BufferedImageInfoFactory.hashMap (: (StdUtil.getInstance) "createHashMap"))
BufferedImageInfoFactory

