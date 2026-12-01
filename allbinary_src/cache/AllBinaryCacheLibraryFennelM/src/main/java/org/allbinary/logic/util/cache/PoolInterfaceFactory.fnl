;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2007 AllBinary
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
(var PoolInterfaceFactory {})
(tset package.loaded "org.allbinary.logic.util.cache.PoolInterfaceFactory" PoolInterfaceFactory)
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
(var CachePolicy (java_lazy "org.allbinary.logic.util.cache.CachePolicy"))
(var CacheableInterfaceFactoryInterface (java_lazy "org.allbinary.logic.util.cache.CacheableInterfaceFactoryInterface"))
(var PoolInterface (java_lazy "org.allbinary.logic.util.cache.PoolInterface"))
(var PoolType (java_lazy "org.allbinary.logic.util.cache.PoolType"))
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
(set PoolInterfaceFactory.__index PoolInterfaceFactory)
(set PoolInterfaceFactory.className "PoolInterfaceFactory")
(set PoolInterfaceFactory.javaClassName "org.allbinary.logic.util.cache.PoolInterfaceFactory")
(fn PoolInterfaceFactory._jinit [self]
  self)
(fn PoolInterfaceFactory.new [...]
  (var self (setmetatable {} PoolInterfaceFactory))
  (PoolInterfaceFactory._jinit self ...)
  self)
(fn PoolInterfaceFactory.getInstance [cacheableInterfaceFactoryInterface poolType cachePolicy]
  (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "No Such PoolType: ") ((. (require "allbinary_java") "to_string") (tostring poolType)))) 0)
  (values))
PoolInterfaceFactory

