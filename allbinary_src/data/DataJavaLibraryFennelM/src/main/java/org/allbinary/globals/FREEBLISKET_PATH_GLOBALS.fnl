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
(var FREEBLISKET_PATH_GLOBALS {})
(tset package.loaded "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS" FREEBLISKET_PATH_GLOBALS)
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
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var PATH_GLOBALS (java_lazy "org.allbinary.globals.PATH_GLOBALS"))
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
(set FREEBLISKET_PATH_GLOBALS.__index FREEBLISKET_PATH_GLOBALS)
(set FREEBLISKET_PATH_GLOBALS.className "FREEBLISKET_PATH_GLOBALS")
(set FREEBLISKET_PATH_GLOBALS.javaClassName "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS")
(fn FREEBLISKET_PATH_GLOBALS._init_fields [self]
  (if (= self.INSTALLPATH nil)
    (do
      (set self.INSTALLPATH nil)))
  (if (= self.XSLPATH nil)
    (do
      (set self.XSLPATH nil)))
  (set self.TEMPLATEPATH (.. ((. (require "allbinary_java") "to_string") "template") ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR"))))
  (set self.STYLEPATH (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") self.TEMPLATEPATH) ((. (require "allbinary_java") "to_string") "style"))) ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR"))))
  (set self.THEMEPATH (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") self.STYLEPATH) ((. (require "allbinary_java") "to_string") "theme"))) ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR"))))
  (set self.DBINITPATH (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (. (PATH_GLOBALS.getInstance) "INIT_PATH")) ((. (require "allbinary_java") "to_string") "db"))) ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR"))))
  (set self.LINEDATAPATH (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (. (PATH_GLOBALS.getInstance) "INIT_PATH")) ((. (require "allbinary_java") "to_string") "lineData"))) ((. (require "allbinary_java") "to_string") (. (AbPathData.getInstance) "SEPARATOR"))))
  (if (= self.CONFIGURATIONPATH nil)
    (do
      (set self.CONFIGURATIONPATH nil)))
  (if (= self.USERCONFIGURATIONPATH nil)
    (do
      (set self.USERCONFIGURATIONPATH nil)))
  (if (= self.CONTEXTCONFIGURATIONPATH nil)
    (do
      (set self.CONTEXTCONFIGURATIONPATH nil)))
  (set self.LICENSEERRORPAGE "LicensingError.jsp")
  (set self.ERRORPAGE "Error.jsp"))
(fn FREEBLISKET_PATH_GLOBALS.getInstance []
  FREEBLISKET_PATH_GLOBALS.instance_f)
(fn FREEBLISKET_PATH_GLOBALS._jinit [self]
  (FREEBLISKET_PATH_GLOBALS._init_fields self)
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "install")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (set self.INSTALLPATH (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append (. (PATH_GLOBALS.getInstance) "INIT_PATH"))
  (stringBuffer:append "views")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (set self.XSLPATH (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.XSLPATH)
  (stringBuffer:append "configuration")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (set self.CONFIGURATIONPATH (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.CONFIGURATIONPATH)
  (stringBuffer:append "user")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (set self.USERCONFIGURATIONPATH (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append self.CONFIGURATIONPATH)
  (stringBuffer:append "context")
  (stringBuffer:append (. (AbPathData.getInstance) "SEPARATOR"))
  (set self.CONTEXTCONFIGURATIONPATH (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  self)
(fn FREEBLISKET_PATH_GLOBALS.new [...]
  (var self (setmetatable {} FREEBLISKET_PATH_GLOBALS))
  (FREEBLISKET_PATH_GLOBALS._jinit self ...)
  self)
(set FREEBLISKET_PATH_GLOBALS.instance_f (FREEBLISKET_PATH_GLOBALS.new))
FREEBLISKET_PATH_GLOBALS

