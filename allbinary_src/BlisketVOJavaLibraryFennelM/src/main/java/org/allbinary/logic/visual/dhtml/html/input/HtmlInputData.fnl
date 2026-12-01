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
;; package org.allbinary.logic.visual.dhtml.html.input
(var HtmlInputData {})
(tset package.loaded "org.allbinary.logic.visual.dhtml.html.input.HtmlInputData" HtmlInputData)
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
(set HtmlInputData.__index HtmlInputData)
(set HtmlInputData.className "HtmlInputData")
(set HtmlInputData.javaClassName "org.allbinary.logic.visual.dhtml.html.input.HtmlInputData")
(fn HtmlInputData._init_fields [self]
  (set self.TEXT "text")
  (set self.RADIO "radio")
  (set self.CHECKBOX "checkbox")
  (set self.HIDDEN "hidden")
  (set self.IMAGE "image")
  (set self.PASSWORD "password")
  (set self.RESET "reset")
  (set self.SUBMIT "submit")
  (set self.TYPES [self.TEXT self.RADIO self.CHECKBOX self.HIDDEN self.IMAGE self.PASSWORD self.RADIO self.RESET self.SUBMIT]))
(fn HtmlInputData._jinit [self]
  (HtmlInputData._init_fields self)
  self)
(fn HtmlInputData.new []
  (HtmlInputData._jinit (setmetatable {} HtmlInputData)))
(fn HtmlInputData.getInstance []
  HtmlInputData.instance_f)
(set HtmlInputData.instance_f (HtmlInputData.new))
HtmlInputData

