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
;; package org.allbinary.business.user.commerce.money.payment.types
(var TenderTypeFactory {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.types.TenderTypeFactory" TenderTypeFactory)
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
(var TenderType (java_lazy "org.allbinary.business.user.commerce.money.payment.types.TenderType"))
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
(set TenderTypeFactory.__index TenderTypeFactory)
(set TenderTypeFactory.className "TenderTypeFactory")
(set TenderTypeFactory.javaClassName "org.allbinary.business.user.commerce.money.payment.types.TenderTypeFactory")
(fn TenderTypeFactory._init_fields [self]
  (set self.CREDITCARD (TenderType.new "Credit Card"))
  (set self.CHECK (TenderType.new "Check"))
  (set self.ACH (TenderType.new "Ach")))
(fn TenderTypeFactory._jinit [self]
  (TenderTypeFactory._init_fields self)
  self)
(fn TenderTypeFactory.new []
  (TenderTypeFactory._jinit (setmetatable {} TenderTypeFactory)))
(fn TenderTypeFactory.getInstance []
  TenderTypeFactory.instance_f)
(set TenderTypeFactory.instance_f (TenderTypeFactory.new))
TenderTypeFactory

