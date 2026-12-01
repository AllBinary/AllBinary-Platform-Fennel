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
;; package org.allbinary.logic.io
(var InputOutputTypeData {})
(tset package.loaded "org.allbinary.logic.io.InputOutputTypeData" InputOutputTypeData)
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
(set InputOutputTypeData.__index InputOutputTypeData)
(set InputOutputTypeData.className "InputOutputTypeData")
(set InputOutputTypeData.javaClassName "org.allbinary.logic.io.InputOutputTypeData")
(fn InputOutputTypeData._init_fields [self]
  (set self.NAME "INPUT_OUTPUT_TYPE_NAME")
  (set self.FILE "INPUT_OUTPUT_TYPE_FILE")
  (set self.RESPONSE "INPUT_OUTPUT_TYPE_RESPONSE")
  (set self.DB "INPUT_OUTPUT_TYPE_DB")
  (set self.JSP "jsp")
  (set self.JSP_FRAGMENT "jspf")
  (set self.PHP "php")
  (set self.ASP "asp")
  (set self.PL "pl")
  (set self.DEFAULT self.JSP)
  (set self.DEFAULT_FRAGMENT self.JSP_FRAGMENT))
(fn InputOutputTypeData.getInstance []
  InputOutputTypeData.instance_f)
(fn InputOutputTypeData._jinit [self]
  (InputOutputTypeData._init_fields self)
  self)
(fn InputOutputTypeData.new [...]
  (var self (setmetatable {} InputOutputTypeData))
  (InputOutputTypeData._jinit self ...)
  self)
(set InputOutputTypeData.instance_f (InputOutputTypeData.new))
InputOutputTypeData

