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
(var ColorCacheFactory {})
(tset package.loaded "org.allbinary.graphics.color.ColorCacheFactory" ColorCacheFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AutomaticCacheInterface (java_lazy "org.allbinary.logic.util.cache.AutomaticCacheInterface"))
(var AutomaticCacheInterfaceFactory (java_lazy "org.allbinary.logic.util.cache.AutomaticCacheInterfaceFactory"))
(var CachePolicyFactory (java_lazy "org.allbinary.logic.util.cache.CachePolicyFactory"))
(var CacheTypeFactory (java_lazy "org.allbinary.logic.util.cache.CacheTypeFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ColorCacheableFactory (java_lazy "org.allbinary.graphics.color.ColorCacheableFactory"))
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
(set ColorCacheFactory.__index ColorCacheFactory)
(set ColorCacheFactory.className "ColorCacheFactory")
(set ColorCacheFactory.javaClassName "org.allbinary.graphics.color.ColorCacheFactory")
(fn ColorCacheFactory._jinit [self]
  self)
(fn ColorCacheFactory.new [...]
  (var self (setmetatable {} ColorCacheFactory))
  (ColorCacheFactory._jinit self ...)
  self)
(fn ColorCacheFactory.getInstance []
  ColorCacheFactory.cacheInterface)
(set ColorCacheFactory.cacheInterface nil)
(do
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (var STATIC_BLOCK "Static Block")
  (var (try_ok try_error try_value) (pcall (fn []
      (logUtil:putF commonStrings.START ColorCacheFactory STATIC_BLOCK)
      (set ColorCacheFactory.cacheInterface (AutomaticCacheInterfaceFactory.getInstance (ColorCacheableFactory.new) (. (CacheTypeFactory.getInstance) "CACHE") (. (CachePolicyFactory.getInstance) "THIRTY_MINUTES_TEN_THOUSAND_MAX")))
      (logUtil:putF commonStrings.END ColorCacheFactory STATIC_BLOCK)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (logUtil:put commonStrings.EXCEPTION ColorCacheFactory STATIC_BLOCK e))))
ColorCacheFactory

