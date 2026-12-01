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
(var PreLogUtil {})
(tset package.loaded "org.allbinary.logic.communication.log.PreLogUtil" PreLogUtil)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogFormatUtil (java_lazy "org.allbinary.logic.communication.log.LogFormatUtil"))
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
(set PreLogUtil.__index PreLogUtil)
(set PreLogUtil.className "PreLogUtil")
(set PreLogUtil.javaClassName "org.allbinary.logic.communication.log.PreLogUtil")
(fn PreLogUtil._jinit [self]
  self)
(fn PreLogUtil.new [...]
  (var self (setmetatable {} PreLogUtil))
  (PreLogUtil._jinit self ...)
  self)
(fn PreLogUtil.put [specialMessage anyType functionName]
  (PreLogUtil.putOE specialMessage anyType functionName (. (NullUtil.getInstance) "NULL_OBJECT"))
  (values))
(fn PreLogUtil.putOE [specialMessage anyType functionName exception]
  (var className (. (CommonStrings.getInstance) "EMPTY"))
  (if (not (rawequal (or (. (getmetatable anyType) "javaClassName") (. (getmetatable anyType) "className")) nil))
    (do
      (set className (tostring (or (. (getmetatable anyType) "javaClassName") (. (getmetatable anyType) "className"))))))
  (var message (: (LogFormatUtil.getInstance) "get" className functionName specialMessage exception))
  (io.write (tostring PreLogUtil.LOG_SUCCESS))
  (print message)
  (values))
(fn PreLogUtil.putS [specialMessage className functionName]
  (PreLogUtil.putSE specialMessage className functionName (. (NullUtil.getInstance) "NULL_OBJECT"))
  (values))
(fn PreLogUtil.putSE [specialMessage className functionName exception]
  (var message (: (LogFormatUtil.getInstance) "get" className functionName specialMessage exception))
  (io.write (tostring PreLogUtil.LOG_SUCCESS))
  (print message)
  (values))
(fn PreLogUtil.getClassName [anyType]
  (or (. (getmetatable anyType) "javaClassName") (. (getmetatable anyType) "className")))
(set PreLogUtil.LOG_SUCCESS "org.allbinary: ")
PreLogUtil

