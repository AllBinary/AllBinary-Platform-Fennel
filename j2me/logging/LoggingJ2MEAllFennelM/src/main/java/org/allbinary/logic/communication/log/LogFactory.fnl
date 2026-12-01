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
;; package org.allbinary.logic.communication.log
(var LogFactory {})
(tset package.loaded "org.allbinary.logic.communication.log.LogFactory" LogFactory)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Log (java_lazy "org.allbinary.logic.communication.log.Log"))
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
(set LogFactory.__index LogFactory)
(set LogFactory.className "LogFactory")
(set LogFactory.javaClassName "org.allbinary.logic.communication.log.LogFactory")
(fn LogFactory._jinit [self]
  self)
(fn LogFactory.new []
  (LogFactory._jinit (setmetatable {} LogFactory)))
(fn LogFactory.getInstanceD []
  (var stringUtil (StringUtil.getInstance))
  (var nullUtil (NullUtil.getInstance))
  (Log.new stringUtil.EMPTY_STRING nullUtil.NULL_OBJECT stringUtil.EMPTY_STRING nullUtil.NULL_OBJECT))
(fn LogFactory.getInstanceNoF [specialMessage anyType exception]
  (Log.new specialMessage anyType (. (StringUtil.getInstance) "EMPTY_STRING") exception))
(fn LogFactory.getInstance [specialMessage anyType functionName exception]
  (Log.new specialMessage anyType functionName exception))
(fn LogFactory.getInstanceF [specialMessage anyType functionName]
  (var nullUtil (NullUtil.getInstance))
  (Log.new specialMessage anyType functionName nullUtil.NULL_OBJECT))
LogFactory

