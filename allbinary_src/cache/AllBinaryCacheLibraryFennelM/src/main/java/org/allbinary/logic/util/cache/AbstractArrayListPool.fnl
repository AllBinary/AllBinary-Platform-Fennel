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
;; package org.allbinary.logic.util.cache
(var AbstractArrayListPool {})
(tset package.loaded "org.allbinary.logic.util.cache.AbstractArrayListPool" AbstractArrayListPool)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var PoolInterface (require "org.allbinary.logic.util.cache.PoolInterface"))
(var CacheableInterface (java_lazy "org.allbinary.logic.util.cache.CacheableInterface"))
(var CacheableInterfaceFactoryInterface (java_lazy "org.allbinary.logic.util.cache.CacheableInterfaceFactoryInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set AbstractArrayListPool.__index AbstractArrayListPool)
(set AbstractArrayListPool.className "AbstractArrayListPool")
(set AbstractArrayListPool.javaClassName "org.allbinary.logic.util.cache.AbstractArrayListPool")
(set AbstractArrayListPool.java_implements " PoolInterface ")
(do
  (set AbstractArrayListPool.java_interfaces (fn []
      [PoolInterface])))
(fn AbstractArrayListPool._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.buffers (BasicArrayListD.new))
  (if (= self.cacheableInterfaceFactoryInterface nil)
    (do
      (set self.cacheableInterfaceFactoryInterface nil))))
(fn AbstractArrayListPool._jinit [self cacheableInterfaceFactoryInterface]
  (AbstractArrayListPool._init_fields self)
  (set self.cacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface)
  self)
(fn AbstractArrayListPool.new [...]
  (var self (setmetatable {} AbstractArrayListPool))
  (AbstractArrayListPool._jinit self ...)
  self)
(fn AbstractArrayListPool.clear [self]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn AbstractArrayListPool.remove [self key]
  (error ((. (require "java.lang.Exception") "new") self.commonStrings.NOT_IMPLEMENTED) 0)
  (values))
(fn AbstractArrayListPool.add [self cacheableInterface]
  (self.buffers:add cacheableInterface)
  (values))
(fn AbstractArrayListPool.addArray [self cacheableInterfaces]
  (for [index 0 (- (or cacheableInterfaces.n (length cacheableInterfaces)) 1)]
    (self.buffers:add (. cacheableInterfaces (+ index 1)))))
AbstractArrayListPool

