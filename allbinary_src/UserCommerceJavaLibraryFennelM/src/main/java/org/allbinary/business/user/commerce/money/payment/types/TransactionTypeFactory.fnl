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
(var TransactionTypeFactory {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.types.TransactionTypeFactory" TransactionTypeFactory)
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
(var TransactionType (java_lazy "org.allbinary.business.user.commerce.money.payment.types.TransactionType"))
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
(set TransactionTypeFactory.__index TransactionTypeFactory)
(set TransactionTypeFactory.className "TransactionTypeFactory")
(set TransactionTypeFactory.javaClassName "org.allbinary.business.user.commerce.money.payment.types.TransactionTypeFactory")
(fn TransactionTypeFactory._init_fields [self]
  (set self.SALE (TransactionType.new "Sale"))
  (set self.CREDIT (TransactionType.new "Credit"))
  (set self.AUTHORIZATION (TransactionType.new "Authorization"))
  (set self.DELAYEDCAPTURE (TransactionType.new "Delayed Capture"))
  (set self.VOID (TransactionType.new "Void"))
  (set self.INQUIRY (TransactionType.new "Inquiry")))
(fn TransactionTypeFactory._jinit [self]
  (TransactionTypeFactory._init_fields self)
  self)
(fn TransactionTypeFactory.new []
  (TransactionTypeFactory._jinit (setmetatable {} TransactionTypeFactory)))
(fn TransactionTypeFactory.getInstance []
  TransactionTypeFactory.instance_f)
(set TransactionTypeFactory.instance_f (TransactionTypeFactory.new))
TransactionTypeFactory

