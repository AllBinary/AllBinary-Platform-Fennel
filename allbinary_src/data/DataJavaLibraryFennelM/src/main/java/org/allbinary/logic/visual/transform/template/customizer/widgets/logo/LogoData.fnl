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
;; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
(var LogoData {})
(tset package.loaded "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData" LogoData)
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
(set LogoData.__index LogoData)
(set LogoData.className "LogoData")
(set LogoData.javaClassName "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoData")
(fn LogoData._init_fields [self]
  (set self.NAME "LOGO_NAME")
  (set self.IMAGEPATH "LOGO_IMAGE_PATH")
  (set self.IMAGEFILENAME "LOGO_IMAGE_FILE_NAME")
  (set self.IMAGE "LOGO_IMAGE"))
(fn LogoData.getInstance []
  LogoData.instance_f)
(fn LogoData._jinit [self]
  (LogoData._init_fields self)
  self)
(fn LogoData.new [...]
  (var self (setmetatable {} LogoData))
  (LogoData._jinit self ...)
  self)
(set LogoData.instance_f (LogoData.new))
LogoData

