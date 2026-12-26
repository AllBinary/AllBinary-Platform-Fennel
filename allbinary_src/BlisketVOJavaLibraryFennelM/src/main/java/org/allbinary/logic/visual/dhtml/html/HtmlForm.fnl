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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set HtmlForm.__index HtmlForm)
(set HtmlForm.className "HtmlForm")
(set HtmlForm.javaClassName "org.allbinary.logic.visual.dhtml.html.HtmlForm")
(fn HtmlForm._init_fields [self]
  (set self.FORMBEGIN_pHtmlForm "<form ")
  (set self.END_pHtmlForm ">")
  (set self.FORMEND_pHtmlForm "</form>")
  (set self.ACTION_pHtmlForm "ACTION=\"")
  (set self.GET_pHtmlForm "GET\"")
  (set self.POST_pHtmlForm "POST\"")
  (set self.METHODS_pHtmlForm [self.GET_pHtmlForm self.POST_pHtmlForm])
  (set self.METHOD_pHtmlForm "METHOD=\"")
  (if (= self.method_f_pHtmlForm nil)
    (do
      (set self.method_f_pHtmlForm nil)))
  (if (= self.action_pHtmlForm nil)
    (do
      (set self.action_pHtmlForm nil)))
  (if (= self.inputs nil)
    (do
      (set self.inputs nil))))
(fn HtmlForm._jinit [self action]
  (HtmlForm._init_fields self)
  (set self.action_pHtmlForm action)
  (set self.inputs (BasicArrayListD.new))
  self)
(fn HtmlForm.new [...]
  (var self (setmetatable {} HtmlForm))
  (HtmlForm._jinit self ...)
  self)
(fn HtmlForm.setPost [self]
  (set self.method_f_pHtmlForm self.POST_pHtmlForm))
(fn HtmlForm.setGet [self]
  (set self.method_f_pHtmlForm self.GET_pHtmlForm))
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
  (set result self.FORMBEGIN_pHtmlForm)
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") self.METHOD_pHtmlForm)))
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") self.method_f_pHtmlForm)))
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") "\" ")))
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") self.ACTION_pHtmlForm)))
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") self.action_pHtmlForm)))
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") "\" ")))
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") self.END_pHtmlForm)))
  (for [i 0 (- inputSize 1)]
    (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") (pick-values 1 ((. (require "allbinary_java") "to_string") (. inputArray (+ i 1)))))))
    (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") " "))))
  (set result (.. ((. (require "allbinary_java") "to_string") result) ((. (require "allbinary_java") "to_string") self.FORMEND_pHtmlForm)))
  result)
(do
  (set HtmlForm.__tostring (fn [self]
      (self:toString))))
HtmlForm

