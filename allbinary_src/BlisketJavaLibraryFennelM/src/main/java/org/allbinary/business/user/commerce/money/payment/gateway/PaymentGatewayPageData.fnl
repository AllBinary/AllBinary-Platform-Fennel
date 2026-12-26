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
;; package org.allbinary.business.user.commerce.money.payment.gateway
(var PaymentGatewayPageData {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPageData" PaymentGatewayPageData)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set PaymentGatewayPageData.__index PaymentGatewayPageData)
(set PaymentGatewayPageData.className "PaymentGatewayPageData")
(set PaymentGatewayPageData.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPageData")
(fn PaymentGatewayPageData._init_fields [self]
  (if (= self.MAKEPAYMENT nil)
    (do
      (set self.MAKEPAYMENT nil)))
  (if (= self.CHECKOUT nil)
    (do
      (set self.CHECKOUT nil)))
  (if (= self.SHIPPING nil)
    (do
      (set self.SHIPPING nil)))
  (if (= self.SHIPPINGADDRESS nil)
    (do
      (set self.SHIPPINGADDRESS nil)))
  (if (= self.SHIPPINGADDRESSACTION nil)
    (do
      (set self.SHIPPINGADDRESSACTION nil)))
  (if (= self.BILLINGADDRESS nil)
    (do
      (set self.BILLINGADDRESS nil)))
  (if (= self.PAYMENT nil)
    (do
      (set self.PAYMENT nil)))
  (if (= self.AUTHORIZE nil)
    (do
      (set self.AUTHORIZE nil)))
  (if (= self.FINISH nil)
    (do
      (set self.FINISH nil))))
(fn PaymentGatewayPageData._jinit [self location paymentMethod]
  (PaymentGatewayPageData._init_fields self)
  (var paymentMethodString (.. ((. (require "allbinary_java") "to_string") PaymentGatewayPageData.NAME) ((. (require "allbinary_java") "to_string") paymentMethod)))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append location)
  (stringBuffer:append "MakePayment")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.MAKEPAYMENT ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "Checkout")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.CHECKOUT ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "Shipping")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.SHIPPING ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "ShippingAddress")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.SHIPPINGADDRESS ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "ShippingAddressAction")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.SHIPPINGADDRESSACTION ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "BillingAddress")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.BILLINGADDRESS ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "Payment")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.PAYMENT ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "Authorize")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.AUTHORIZE ((. (require "allbinary_java") "to_string") stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "PaymentFinish")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.FINISH ((. (require "allbinary_java") "to_string") stringBuffer))
  self)
(fn PaymentGatewayPageData.new [...]
  (var self (setmetatable {} PaymentGatewayPageData))
  (PaymentGatewayPageData._jinit self ...)
  self)
(set PaymentGatewayPageData.EXTENSION ".jsp")
(set PaymentGatewayPageData.NAME (. (StringUtil.getInstance) "EMPTY_STRING"))
(set PaymentGatewayPageData.FORWARDMAKEPAYMENT "MakePayment.jsp")
(set PaymentGatewayPageData.PAYMENTOPTIONS (.. "PaymentOptions" ((. (require "allbinary_java") "to_string") PaymentGatewayPageData.EXTENSION)))
(set PaymentGatewayPageData.STARTCHECKOUT (.. "StartCheckout" ((. (require "allbinary_java") "to_string") PaymentGatewayPageData.EXTENSION)))
PaymentGatewayPageData

