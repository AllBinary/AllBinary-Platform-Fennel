;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.logic.control.validate
(var Validation {})
(tset package.loaded "org.allbinary.logic.control.validate.Validation" Validation)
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
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var ValidationInterface (require "org.allbinary.logic.control.validate.ValidationInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set Validation.__index Validation)
(set Validation.className "Validation")
(set Validation.javaClassName "org.allbinary.logic.control.validate.Validation")
(set Validation.java_implements " ValidationInterface ")
(do
  (set Validation.java_interfaces (fn []
      [ValidationInterface])))
(fn Validation._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance)))
(fn Validation._jinit [self]
  (Validation._init_fields self)
  self)
(fn Validation.new []
  (Validation._jinit (setmetatable {} Validation)))
(fn Validation.isValid [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn Validation.toValidationInfoNode [self document]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn Validation.toValidationInfoDoc [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn Validation.validationInfo [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
Validation

