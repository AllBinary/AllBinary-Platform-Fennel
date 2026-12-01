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
;; package org.allbinary.logic.visual.dhtml.style
(var StyleData {})
(tset package.loaded "org.allbinary.logic.visual.dhtml.style.StyleData" StyleData)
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
(set StyleData.__index StyleData)
(set StyleData.className "StyleData")
(set StyleData.javaClassName "org.allbinary.logic.visual.dhtml.style.StyleData")
(fn StyleData._init_fields [self]
  (set self.NAME "STYLE_NAME")
  (set self.NAMEMAXLEN 255))
(fn StyleData.getInstance []
  StyleData.instance_f)
(fn StyleData._jinit [self]
  (StyleData._init_fields self)
  self)
(fn StyleData.new [...]
  (var self (setmetatable {} StyleData))
  (StyleData._jinit self ...)
  self)
(set StyleData.instance_f (StyleData.new))
StyleData

