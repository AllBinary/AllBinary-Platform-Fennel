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
(var JsType (java_lazy "jsinterop.annotations.JsType"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var PlayN (java_lazy "playn.core.PlayN"))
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
  (var className (PreLogUtil.getClassName anyType))
  (if (rawequal className nil)
    (do
      (set className (. (CommonStrings.getInstance) "EMPTY"))))
  (set className (tostring (: (: (: (StringMaker.new) "append" className) "append" (. (CommonSeps.getInstance) "FORWARD_SLASH")) "append" (: (StringUtil.getInstance) "toString" anyType))))
  (var message (: (LogFormatUtil.getInstance) "getS" className functionName specialMessage))
  (: (: (PlayN.getInstance) "log") "debug" (.. ((. (require "allbinary_java") "to_string") PreLogUtil.LOG_SUCCESS) ((. (require "allbinary_java") "to_string") message)))
  (values))
(fn PreLogUtil.putOE [specialMessage anyType functionName exception]
  (var className (PreLogUtil.getClassName anyType))
  (if (rawequal className nil)
    (do
      (set className (. (CommonStrings.getInstance) "EMPTY"))))
  (set className (tostring (: (: (: (StringMaker.new) "append" className) "append" (. (CommonSeps.getInstance) "FORWARD_SLASH")) "append" (: (StringUtil.getInstance) "toString" anyType))))
  (var message (: (LogFormatUtil.getInstance) "get" className functionName specialMessage exception))
  (: (: (PlayN.getInstance) "log") "error" (.. ((. (require "allbinary_java") "to_string") PreLogUtil.LOG_SUCCESS) ((. (require "allbinary_java") "to_string") message)) exception)
  (values))
(fn PreLogUtil.putS [specialMessage className functionName]
  (var message (: (LogFormatUtil.getInstance) "getS" className functionName specialMessage))
  (: (: (PlayN.getInstance) "log") "debug" (.. ((. (require "allbinary_java") "to_string") PreLogUtil.LOG_SUCCESS) ((. (require "allbinary_java") "to_string") message)))
  (values))
(fn PreLogUtil.putSE [specialMessage className functionName exception]
  (var message (: (LogFormatUtil.getInstance) "get" className functionName specialMessage exception))
  (: (: (PlayN.getInstance) "log") "error" (.. ((. (require "allbinary_java") "to_string") PreLogUtil.LOG_SUCCESS) ((. (require "allbinary_java") "to_string") message)) exception)
  (values))
(fn PreLogUtil.getClassName [anyType]
  (error ((. (require "java.lang.UnsupportedOperationException") "new") "native method PreLogUtil.getClassName has a parameter or result type the Lua JNI runtime does not pass"))
  (values))
(set PreLogUtil.LOG_SUCCESS "org.allbinary: ")
PreLogUtil

