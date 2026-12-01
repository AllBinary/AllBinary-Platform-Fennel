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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
  (set self.MAKEPAYMENT (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "Checkout")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.CHECKOUT (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "Shipping")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.SHIPPING (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "ShippingAddress")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.SHIPPINGADDRESS (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "ShippingAddressAction")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.SHIPPINGADDRESSACTION (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "BillingAddress")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.BILLINGADDRESS (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "Payment")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.PAYMENT (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "Authorize")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.AUTHORIZE (tostring stringBuffer))
  (stringBuffer:delete 0 (: stringBuffer "length"))
  (stringBuffer:append paymentMethodString)
  (stringBuffer:append "PaymentFinish")
  (stringBuffer:append PaymentGatewayPageData.EXTENSION)
  (set self.FINISH (tostring stringBuffer))
  self)
(fn PaymentGatewayPageData.new [...]
  (var self (setmetatable {} PaymentGatewayPageData))
  (PaymentGatewayPageData._jinit self ...)
  self)
(set PaymentGatewayPageData.EXTENSION ".jsp")
(set PaymentGatewayPageData.NAME (. (StringUtil.getInstance) "EMPTY_STRING"))
(set PaymentGatewayPageData.FORWARDMAKEPAYMENT "MakePayment.jsp")
(set PaymentGatewayPageData.PAYMENTOPTIONS (.. ((. (require "allbinary_java") "to_string") "PaymentOptions") ((. (require "allbinary_java") "to_string") PaymentGatewayPageData.EXTENSION)))
(set PaymentGatewayPageData.STARTCHECKOUT (.. ((. (require "allbinary_java") "to_string") "StartCheckout") ((. (require "allbinary_java") "to_string") PaymentGatewayPageData.EXTENSION)))
PaymentGatewayPageData

