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
;; package org.allbinary.logic.visual.dhtml.html
(var HtmlForm {})
(tset package.loaded "org.allbinary.logic.visual.dhtml.html.HtmlForm" HtmlForm)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var HtmlInput (java_lazy "org.allbinary.logic.visual.dhtml.html.input.HtmlInput"))
(var HtmlTable (java_lazy "org.allbinary.logic.visual.dhtml.html.table.HtmlTable"))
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
(set HtmlForm.__index HtmlForm)
(set HtmlForm.className "HtmlForm")
(set HtmlForm.javaClassName "org.allbinary.logic.visual.dhtml.html.HtmlForm")
(fn HtmlForm._init_fields [self]
  (set self.FORMBEGIN "<form ")
  (set self.END ">")
  (set self.FORMEND "</form>")
  (set self.ACTION "ACTION=\"")
  (set self.GET "GET\"")
  (set self.POST "POST\"")
  (set self.METHODS [self.GET self.POST])
  (set self.METHOD "METHOD=\"")
  (if (= self.method_f nil)
    (do
      (set self.method_f nil)))
  (if (= self.action nil)
    (do
      (set self.action nil)))
  (if (= self.inputs nil)
    (do
      (set self.inputs nil))))
(fn HtmlForm._jinit [self action]
  (HtmlForm._init_fields self)
  (set self.action action)
  (set self.inputs (BasicArrayListD.new))
  self)
(fn HtmlForm.new [...]
  (var self (setmetatable {} HtmlForm))
  (HtmlForm._jinit self ...)
  self)
(fn HtmlForm.setPost [self]
  (set self.method_f self.POST))
(fn HtmlForm.setGet [self]
  (set self.method_f self.GET))
(fn HtmlForm.addInput [self htmlInput]
  (self.inputs:add htmlInput)
  (values))
(fn HtmlForm.addTable [self htmlTable]
  (self.inputs:add htmlTable)
  (values))
(fn HtmlForm.toString [self]
  (var stringUtil (StringUtil.getInstance))
  (var result stringUtil.EMPTY_STRING)
  (var inputArray (self.inputs:toArray))
  (var inputSize (or inputArray.n (length inputArray)))
  (set result self.FORMBEGIN)
  (set result (.. result (tostring self.METHOD)))
  (set result (.. result (tostring self.method_f)))
  (set result (.. result (tostring "\" ")))
  (set result (.. result (tostring self.ACTION)))
  (set result (.. result (tostring self.action)))
  (set result (.. result (tostring "\" ")))
  (set result (.. result (tostring self.END)))
  (for [i 0 (- inputSize 1)]
    (set result (.. result (tostring (tostring (. inputArray (+ i 1))))))
    (set result (.. result (tostring " "))))
  (set result (.. result (tostring self.FORMEND)))
  result)
(do
  (set HtmlForm.__tostring (fn [self]
      (self:toString))))
HtmlForm

