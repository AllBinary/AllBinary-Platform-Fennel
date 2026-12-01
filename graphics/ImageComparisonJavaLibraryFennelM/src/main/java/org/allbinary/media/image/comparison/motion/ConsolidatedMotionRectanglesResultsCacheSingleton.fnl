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
(var ConsolidatedMotionRectanglesResultsCacheSingleton {})
(tset package.loaded "org.allbinary.media.image.comparison.motion.ConsolidatedMotionRectanglesResultsCacheSingleton" ConsolidatedMotionRectanglesResultsCacheSingleton)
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
(var CacheInterface (java_lazy "org.allbinary.logic.util.cache.CacheInterface"))
(var CacheInterfaceFactory (java_lazy "org.allbinary.logic.util.cache.CacheInterfaceFactory"))
(var CachePolicyFactory (java_lazy "org.allbinary.logic.util.cache.CachePolicyFactory"))
(var CacheTypeFactory (java_lazy "org.allbinary.logic.util.cache.CacheTypeFactory"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set ConsolidatedMotionRectanglesResultsCacheSingleton.__index ConsolidatedMotionRectanglesResultsCacheSingleton)
(set ConsolidatedMotionRectanglesResultsCacheSingleton.className "ConsolidatedMotionRectanglesResultsCacheSingleton")
(set ConsolidatedMotionRectanglesResultsCacheSingleton.javaClassName "org.allbinary.media.image.comparison.motion.ConsolidatedMotionRectanglesResultsCacheSingleton")
(fn ConsolidatedMotionRectanglesResultsCacheSingleton._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn ConsolidatedMotionRectanglesResultsCacheSingleton._jinit [self]
  (ConsolidatedMotionRectanglesResultsCacheSingleton._init_fields self)
  self)
(fn ConsolidatedMotionRectanglesResultsCacheSingleton.new [...]
  (var self (setmetatable {} ConsolidatedMotionRectanglesResultsCacheSingleton))
  (ConsolidatedMotionRectanglesResultsCacheSingleton._jinit self ...)
  self)
(fn ConsolidatedMotionRectanglesResultsCacheSingleton.getInstance []
  ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface)
(set ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface nil)
(do
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (var STATIC_BLOCK "Static Block")
  (var instance "MotionRectanglesResultsCacheSingleton")
  (var (try_ok try_error try_value) (pcall (fn []
      (logUtil:putF commonStrings.START instance STATIC_BLOCK)
      (set ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface (CacheInterfaceFactory.getInstance (. (CacheTypeFactory.getInstance) "CACHE") (. (CachePolicyFactory.getInstance) "ONE_MINUTE_FIVE_MAX")))
      (logUtil:putF commonStrings.END instance STATIC_BLOCK)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (logUtil:put commonStrings.EXCEPTION instance STATIC_BLOCK e))))
ConsolidatedMotionRectanglesResultsCacheSingleton

