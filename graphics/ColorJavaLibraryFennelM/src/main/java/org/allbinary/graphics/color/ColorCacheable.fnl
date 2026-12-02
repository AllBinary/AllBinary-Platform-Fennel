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
;; package org.allbinary.graphics.color
(var ColorCacheable {})
(tset package.loaded "org.allbinary.graphics.color.ColorCacheable" ColorCacheable)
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
(var Color (java_lazy "java.awt.Color"))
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
(set ColorCacheable.__index ColorCacheable)
(set ColorCacheable.className "ColorCacheable")
(set ColorCacheable.javaClassName "org.allbinary.graphics.color.ColorCacheable")
(set ColorCacheable.java_implements " CacheableInterface ")
(do
  (set ColorCacheable.java_interfaces (fn []
      [CacheableInterface])))
(fn ColorCacheable._init_fields [self]
  (if (= self.key nil)
    (do
      (set self.key nil)))
  (if (= self.color nil)
    (do
      (set self.color nil))))
(fn ColorCacheable._jinit [self key]
  (ColorCacheable._init_fields self)
  (set self.key key)
  (set self.color (Color.new ((. (require "allbinary_java") "number_value") key "intValue")))
  self)
(fn ColorCacheable.new [...]
  (var self (setmetatable {} ColorCacheable))
  (ColorCacheable._jinit self ...)
  self)
(fn ColorCacheable.getKey [self]
  self.key)
(fn ColorCacheable.getColor [self]
  self.color)
(fn ColorCacheable.setColor [self color]
  (set self.color color))
ColorCacheable

