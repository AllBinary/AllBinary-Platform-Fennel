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
;; package org.allbinary.business.user.commerce.money.payment.gateway.transaction
(var PaymentTransactionInterfaceRequestFactory {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory" PaymentTransactionInterfaceRequestFactory)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PageContext (java_lazy "javax.servlet.jsp.PageContext"))
(var StoreFrontFactory (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontFactory"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var StreetAddress (java_lazy "org.allbinary.business.user.address.StreetAddress"))
(var Basket (java_lazy "org.allbinary.business.user.commerce.inventory.basket.Basket"))
(var OrderHistory (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistory"))
(var OrderInterface (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderInterface"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var Payment (java_lazy "org.allbinary.business.user.commerce.money.payment.Payment"))
(var PaymentData (java_lazy "org.allbinary.business.user.commerce.money.payment.PaymentData"))
(var PaymentGatewayData (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData"))
(var TenderTypeFactory (java_lazy "org.allbinary.business.user.commerce.money.payment.types.TenderTypeFactory"))
(var TransactionTypeFactory (java_lazy "org.allbinary.business.user.commerce.money.payment.types.TransactionTypeFactory"))
(var OrderIdGenerator (java_lazy "org.allbinary.data.generator.OrderIdGenerator"))
(var OrderHistoryEntityFactory (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory"))
(var OrderHistoryEntityInterface (java_lazy "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityInterface"))
(var WeblisketSession (java_lazy "org.allbinary.logic.communication.http.request.session.WeblisketSession"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var TransformInfoHttpInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GLOBALS2 (java_lazy "org.allbinary.globals.GLOBALS2"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var PaymentTransactionInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface"))
(var PaymentTransactionInterfaceFactory (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactory"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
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
(set PaymentTransactionInterfaceRequestFactory.__index PaymentTransactionInterfaceRequestFactory)
(set PaymentTransactionInterfaceRequestFactory.className "PaymentTransactionInterfaceRequestFactory")
(set PaymentTransactionInterfaceRequestFactory.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceRequestFactory")
(fn PaymentTransactionInterfaceRequestFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance)))
(fn PaymentTransactionInterfaceRequestFactory.getInstance []
  PaymentTransactionInterfaceRequestFactory.instance_f)
(set PaymentTransactionInterfaceRequestFactory.getInstance__static PaymentTransactionInterfaceRequestFactory.getInstance)
(fn PaymentTransactionInterfaceRequestFactory._jinit [self]
  (PaymentTransactionInterfaceRequestFactory._init_fields self)
  self)
(fn PaymentTransactionInterfaceRequestFactory.new [...]
  (var self (setmetatable {} PaymentTransactionInterfaceRequestFactory))
  (PaymentTransactionInterfaceRequestFactory._jinit self ...)
  self)
(fn PaymentTransactionInterfaceRequestFactory.getInstance [self transformInfoInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var httpTransformInfoInterface transformInfoInterface)
      (var pageContext (httpTransformInfoInterface:getPageContext))
      (var httpServletRequest (pageContext:getRequest))
      (var command (httpServletRequest:getParameter GLOBALS2.ADMINCOMMAND))
      (if (and (not (rawequal command nil)) (rawequal (or (or (and (< command GLOBALS2.AUTHORIZEFORMEVALBODYONERROR) (- 1)) (and (> command GLOBALS2.AUTHORIZEFORMEVALBODYONERROR) 1)) 0) 0))
        (do
          (do
            (values "__jreturn" (self:generateFromTestData transformInfoInterface))))
        (do
          (var propertiesHashMap (httpTransformInfoInterface:getPropertiesHashMap))
          (var weblisketSession (WeblisketSession.new propertiesHashMap pageContext))
          (var storeFrontInterface (StoreFrontFactory.getInstance (weblisketSession:getStoreName)))
          (var order (weblisketSession:getOrder))
          (var orderId (order:getId))
          (var orderHistoryEntityInterface (OrderHistoryEntityFactory.getInstance))
          (var orderReview (orderHistoryEntityInterface:getOrder orderId))
          (var orderPaymentInfo (orderReview:getPaymentInfo))
          (orderPaymentInfo:setTransactionType ((. (require "allbinary_java") "to_string") (. (TransactionTypeFactory.getInstance) "SALE")))
          (orderPaymentInfo:setTenderType ((. (require "allbinary_java") "to_string") (. (TenderTypeFactory.getInstance) "CREDITCARD")))
          (orderReview:setPaymentInfo orderPaymentInfo)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENT"))
            (do
              (self.logUtil:putF (orderReview:getId) self "getPaymentTransactionInterface()")))
          (var paymentTransactionInterface (: (PaymentTransactionInterfaceFactory.getInstance) "getInstance" orderReview))
          (do
            (values "__jreturn" paymentTransactionInterface)))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENTERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "getPaymentTransactionInterface()" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set PaymentTransactionInterfaceRequestFactory.getInstance__instance PaymentTransactionInterfaceRequestFactory.getInstance)
(fn PaymentTransactionInterfaceRequestFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (PaymentTransactionInterfaceRequestFactory.getInstance__static))
    (do
      (PaymentTransactionInterfaceRequestFactory.getInstance__instance ...))))
(fn PaymentTransactionInterfaceRequestFactory.generateFromTestData [self transformInfoInterface]
  (var (try_ok try_error try_value) (pcall (fn []
      (var httpTransformInfoInterface transformInfoInterface)
      (var propertiesHashMap (httpTransformInfoInterface:getPropertiesHashMap))
      (var pageContext (httpTransformInfoInterface:getPageContext))
      (var weblisketSession (WeblisketSession.new propertiesHashMap pageContext))
      (var storeFrontInterface (StoreFrontFactory.getInstance (weblisketSession:getStoreName)))
      (var httpServletRequest (pageContext:getRequest))
      (var gatewayName (weblisketSession:getPaymentMethod))
      (if (: (StringValidationUtil.getInstance) "isEmpty" gatewayName)
        (do
          (set gatewayName (httpServletRequest:getParameter ((. (require "allbinary_java") "to_string") PaymentGatewayData.NAME)))))
      (var transactionType (httpServletRequest:getParameter PaymentData.TRANSACTIONTYPE))
      (var tenderType (httpServletRequest:getParameter PaymentData.TENDERTYPE))
      (var payment (Payment.new))
      (payment:setTransactionType transactionType)
      (payment:setTenderType tenderType)
      (var orderReview (OrderHistory.new (Basket.new)))
      (orderReview:setStoreName (storeFrontInterface:getName))
      (orderReview:setPaymentMethod gatewayName)
      (orderReview:setUserName "testing")
      (var orderId (httpServletRequest:getParameter "orderNumber"))
      (if (or (rawequal orderId nil) (rawequal (or (or (and (< orderId (. (StringUtil.getInstance) "EMPTY_STRING")) (- 1)) (and (> orderId (. (StringUtil.getInstance) "EMPTY_STRING")) 1)) 0) 0))
        (do
          (set orderId (: (OrderIdGenerator.new) "getNext"))
          (orderReview:setId orderId)
          (var account (httpServletRequest:getParameter "account"))
          (var expirationDate (httpServletRequest:getParameter "expirationDate"))
          (var checkNumber (httpServletRequest:getParameter "checkNumber"))
          (var driversLicense (httpServletRequest:getParameter "driversLicense"))
          (var magneticInkCheckReader (httpServletRequest:getParameter "magneticInkCheckReader"))
          (var aba (httpServletRequest:getParameter "aba"))
          (var accountType (httpServletRequest:getParameter "accountType"))
          (var name (httpServletRequest:getParameter "name"))
          (payment:setName name)
          (payment:setNumber account)
          (payment:setExpiration expirationDate)
          (payment:setCheckNumber checkNumber)
          (payment:setDriversLicense driversLicense)
          (payment:setMagneticInkCheckReader magneticInkCheckReader)
          (payment:setAba aba)
          (payment:setAccountType accountType)
          (var street (httpServletRequest:getParameter "street"))
          (var city (httpServletRequest:getParameter "city"))
          (var state (httpServletRequest:getParameter "state"))
          (var zip (httpServletRequest:getParameter "zip"))
          (var streetAddress (StreetAddress.new))
          (streetAddress:setName name)
          (streetAddress:setStreet street)
          (streetAddress:setCity city)
          (streetAddress:setState state)
          (streetAddress:setCode zip)
          (var email (httpServletRequest:getParameter "email"))
          (var amount (httpServletRequest:getParameter "amount"))
          (orderReview:setTotal (Money.new amount))
          (orderReview:setBillingAddress streetAddress))
        (do
          (orderReview:setId orderId)))
      (orderReview:setPaymentInfo payment)
      (var paymentTransactionInterface (: (PaymentTransactionInterfaceFactory.getInstance) "getInstance" orderReview))
      (do
        (values "__jreturn" paymentTransactionInterface)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENTERROR"))
            (do
              (self.logUtil:put self.commonStrings.EXCEPTION self "generatePaymentTransactionInterfaceFromTestData()" e)))
          (error e 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set PaymentTransactionInterfaceRequestFactory.instance_f (PaymentTransactionInterfaceRequestFactory.new))
PaymentTransactionInterfaceRequestFactory

