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
(var URLGLOBALS {})
(tset package.loaded "org.allbinary.globals.URLGLOBALS" URLGLOBALS)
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
(var AppUrlGlobals (java_lazy "org.allbinary.globals.AppUrlGlobals"))
(var UrlGlobalsInterface (java_lazy "org.allbinary.globals.UrlGlobalsInterface"))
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
(set URLGLOBALS.__index URLGLOBALS)
(set URLGLOBALS.className "URLGLOBALS")
(set URLGLOBALS.javaClassName "org.allbinary.globals.URLGLOBALS")
(fn URLGLOBALS._jinit [self]
  self)
(fn URLGLOBALS.new []
  (URLGLOBALS._jinit (setmetatable {} URLGLOBALS)))
(fn URLGLOBALS.init [urlGlobalsInterface]
  (set URLGLOBALS.urlGlobalsInterface urlGlobalsInterface))
(fn URLGLOBALS.isTestingMode []
  (URLGLOBALS.urlGlobalsInterface:isTestingMode))
(fn URLGLOBALS.getWebappPath []
  (URLGLOBALS.urlGlobalsInterface:getWebappPath))
(fn URLGLOBALS.getTestHtmlPath []
  (URLGLOBALS.urlGlobalsInterface:getTestHtmlPath))
(fn URLGLOBALS.getMainPath []
  (URLGLOBALS.urlGlobalsInterface:getMainPath))
(set URLGLOBALS.urlGlobalsInterface AppUrlGlobals.NULL_APP_URL_GLOBALS)
URLGLOBALS

