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
;; package org.allbinary.servlet
(var BlisketServletUtil {})
(tset package.loaded "org.allbinary.servlet.BlisketServletUtil" BlisketServletUtil)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var AppUrlGlobals (java_lazy "org.allbinary.globals.AppUrlGlobals"))
(var URLGLOBALS (java_lazy "org.allbinary.globals.URLGLOBALS"))
(var AbPathData (java_lazy "org.allbinary.logic.io.path.AbPathData"))
(var WebappClassLoaderInfo (java_lazy "org.allbinary.logic.system.loader.WebappClassLoaderInfo"))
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
(set BlisketServletUtil.__index BlisketServletUtil)
(set BlisketServletUtil.className "BlisketServletUtil")
(set BlisketServletUtil.javaClassName "org.allbinary.servlet.BlisketServletUtil")
(fn BlisketServletUtil._jinit [self]
  self)
(fn BlisketServletUtil.new []
  (BlisketServletUtil._jinit (setmetatable {} BlisketServletUtil)))
(fn BlisketServletUtil.getInstance []
  BlisketServletUtil.instance_f)
(fn BlisketServletUtil.init [self request]
  (var urlGlobals (AppUrlGlobals.new))
  (urlGlobals:setWebappPath (: (request:getServletContext) "getRealPath" (. (AbPathData.getInstance) "SEPARATOR")))
  (URLGLOBALS.init urlGlobals)
  (WebappClassLoaderInfo.setLoader ((. (require "java.lang.ClassLoader") "getSystemClassLoader")))
  (values))
(set BlisketServletUtil.instance_f (BlisketServletUtil.new))
BlisketServletUtil

