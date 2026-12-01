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
(var PaymentData {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.PaymentData" PaymentData)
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
(set PaymentData.__index PaymentData)
(set PaymentData.className "PaymentData")
(set PaymentData.javaClassName "org.allbinary.business.user.commerce.money.payment.PaymentData")
(fn PaymentData._jinit [self]
  self)
(fn PaymentData.new []
  (PaymentData._jinit (setmetatable {} PaymentData)))
(set PaymentData.MIN 4)
(set PaymentData.MAX 19)
(set PaymentData.ADDNEW "Add New Payment")
(set PaymentData.VIEW "View Payment")
(set PaymentData.SELECT "Select Payment")
(set PaymentData.CHANGE "Change Payment")
(set PaymentData.PAYMENT "PAYMENT")
(set PaymentData.METHOD "PAYMENT_METHOD")
(set PaymentData.ID "PAYMENT_ID")
(set PaymentData.NUMBER "PAYMENT_NUMBER")
(set PaymentData.NAME "PAYMENT_NAME")
(set PaymentData.TYPE "PAYMENT_TYPE")
(set PaymentData.EXPIRATION "PAYMENT_EXPIRATION")
(set PaymentData.TENDERTYPE "PAYMENT_TENDERTYPE")
(set PaymentData.TRANSACTIONTYPE "PAYMENT_TRANSACTIONTYPE")
(set PaymentData.ABA "PAYMENT_ABA")
(set PaymentData.ACCOUNT "PAYMENT_ACCOUNT")
(set PaymentData.ACCOUNTTYPE "PAYMENT_ACCOUNTTYPE")
(set PaymentData.AUTHORIZATIONCODE "PAYMENT_AUTHORIZATIONCODE")
(set PaymentData.CHECKNUMBER "PAYMENT_CHECKNUMBER")
(set PaymentData.CHECKTYPE "PAYMENT_CHECKTYPE")
(set PaymentData.DRIVERSLICENSE "PAYMENT_DRIVERSLICENSE")
(set PaymentData.MAGNETICINKCHECKREADER "PAYMENT_MAGNETICINKCHECKREADER")
PaymentData

