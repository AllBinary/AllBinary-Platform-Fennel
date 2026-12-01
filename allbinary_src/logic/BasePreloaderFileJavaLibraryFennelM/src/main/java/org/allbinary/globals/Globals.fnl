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
;; package org.allbinary.globals
(var Globals {})
(tset package.loaded "org.allbinary.globals.Globals" Globals)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var WebappClassLoaderInfo (java_lazy "org.allbinary.logic.system.loader.WebappClassLoaderInfo"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AppUrlGlobals (java_lazy "org.allbinary.globals.AppUrlGlobals"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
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
(set Globals.__index Globals)
(set Globals.className "Globals")
(set Globals.javaClassName "org.allbinary.globals.Globals")
(fn Globals._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn Globals.getInstance []
  Globals.instance_f)
(fn Globals._jinit [self]
  (Globals._init_fields self)
  self)
(fn Globals.new [...]
  (var self (setmetatable {} Globals))
  (Globals._jinit self ...)
  self)
(fn Globals.init [self classLoader pathString]
  (var commonStrings (CommonStrings.getInstance))
  (var appUrlGlobals (AppUrlGlobals.new))
  (appUrlGlobals:setWebappPath pathString)
  (URLGLOBALS.init appUrlGlobals)
  (WebappClassLoaderInfo.setLoader classLoader)
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Setting Up AllBinary System Configuration Args: ")
  (stringBuffer:append pathString)
  (stringBuffer:append " ClassLoader: ")
  (stringBuffer:append (or (. (getmetatable classLoader) "javaClassName") (. (getmetatable classLoader) "className")))
  (self.logUtil:putF (tostring stringBuffer) self commonStrings.INIT)
  (var stringValidationUtil (StringValidationUtil.getInstance))
  (if (stringValidationUtil:isEmpty pathString)
    (do
      (stringBuffer:delete 0 (: stringBuffer "length"))
      (stringBuffer:append "No Path Provided. Using Process Path: ")
      (stringBuffer:append pathString)
      (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
      (stringBuffer:append (. (CommonSeps.getInstance) "EQUALS"))
      (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
      (stringBuffer:append (URLGLOBALS.getWebappPath))
      (self.logUtil:putF (tostring stringBuffer) self commonStrings.INIT)))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append "Webapp Path Set To: ")
  (stringBuffer:append (URLGLOBALS.getWebappPath))
  (self.logUtil:putF (tostring stringBuffer) self commonStrings.INIT)
  (values))
(set Globals.instance_f (Globals.new))
Globals

