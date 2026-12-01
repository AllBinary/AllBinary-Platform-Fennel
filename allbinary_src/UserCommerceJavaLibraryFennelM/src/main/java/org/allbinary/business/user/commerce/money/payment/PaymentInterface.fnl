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
;; package org.allbinary.business.user.commerce.money.payment
(var PaymentInterface {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.PaymentInterface" PaymentInterface)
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
(set PaymentInterface.__index PaymentInterface)
(set PaymentInterface.className "PaymentInterface")
(set PaymentInterface.javaClassName "org.allbinary.business.user.commerce.money.payment.PaymentInterface")
(fn PaymentInterface.setName [self value]
  (error "abstract method setName")
  (values))
(fn PaymentInterface.setType [self value]
  (error "abstract method setType")
  (values))
(fn PaymentInterface.setExpiration [self value]
  (error "abstract method setExpiration")
  (values))
(fn PaymentInterface.setNumber [self value]
  (error "abstract method setNumber")
  (values))
(fn PaymentInterface.getId [self]
  (error "abstract method getId")
  (values))
(fn PaymentInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn PaymentInterface.getType [self]
  (error "abstract method getType")
  (values))
(fn PaymentInterface.getExpiration [self]
  (error "abstract method getExpiration")
  (values))
(fn PaymentInterface.getEncryption [self]
  (error "abstract method getEncryption")
  (values))
(fn PaymentInterface.getNumber [self]
  (error "abstract method getNumber")
  (values))
(fn PaymentInterface.getLastFour [self]
  (error "abstract method getLastFour")
  (values))
(fn PaymentInterface.isDefault [self]
  (error "abstract method isDefault")
  (values))
PaymentInterface

