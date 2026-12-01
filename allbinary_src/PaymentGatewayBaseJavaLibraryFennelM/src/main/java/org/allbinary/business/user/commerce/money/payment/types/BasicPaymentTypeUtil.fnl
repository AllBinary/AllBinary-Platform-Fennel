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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BasicPaymentTypeUtil {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil" BasicPaymentTypeUtil)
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
(var BasicPaymentType (java_lazy "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentType"))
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
(set BasicPaymentTypeUtil.__index BasicPaymentTypeUtil)
(set BasicPaymentTypeUtil.className "BasicPaymentTypeUtil")
(set BasicPaymentTypeUtil.javaClassName "org.allbinary.business.user.commerce.money.payment.types.BasicPaymentTypeUtil")
(fn BasicPaymentTypeUtil._init_fields [self]
  (set self.paymentTypeVector (BasicArrayListD.new)))
(fn BasicPaymentTypeUtil.getInstance []
  BasicPaymentTypeUtil.instance_f)
(fn BasicPaymentTypeUtil._jinit [self]
  (BasicPaymentTypeUtil._init_fields self)
  self)
(fn BasicPaymentTypeUtil.new [...]
  (var self (setmetatable {} BasicPaymentTypeUtil))
  (BasicPaymentTypeUtil._jinit self ...)
  self)
(fn BasicPaymentTypeUtil.add [self paymentType]
  (self.paymentTypeVector:add paymentType)
  (values))
(fn BasicPaymentTypeUtil.get [self paymentTypeString]
  (var jf_ret_18 false)
  (var jf_val_18 nil)
  (var size (self.paymentTypeVector:size))
  (for [i 0 (- size 1) &until jf_ret_18]
    (var paymentType (self.paymentTypeVector:get i))
    (if (rawequal (: (paymentType:getName) "compareTo" paymentTypeString) 0)
      (do
        (set jf_ret_18 true) (set jf_val_18 paymentType))))
  (if jf_ret_18 jf_val_18
    (do
    (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") "Unknown PaymentType: ") ((. (require "allbinary_java") "to_string") paymentTypeString))) 0)
    (values))))
(fn BasicPaymentTypeUtil.isContain [self paymentType]
  (self.paymentTypeVector:contains paymentType))
(fn BasicPaymentTypeUtil.difference [self a_PaymentTypeVector]
  (var diff (BasicArrayListD.new))
  (var size (self.paymentTypeVector:size))
  (for [i 0 (- size 1)]
    (var paymentType (self.paymentTypeVector:get i))
    (if (not (pick-values 1 (a_PaymentTypeVector:contains paymentType)))
      (do
        (diff:add paymentType))))
  diff)
(set BasicPaymentTypeUtil.instance_f (BasicPaymentTypeUtil.new))
BasicPaymentTypeUtil

