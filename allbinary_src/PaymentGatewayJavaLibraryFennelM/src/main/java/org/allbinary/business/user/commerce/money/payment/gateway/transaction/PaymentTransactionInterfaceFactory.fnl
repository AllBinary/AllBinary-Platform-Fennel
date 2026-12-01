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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PaymentTransactionInterfaceFactory {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactory" PaymentTransactionInterfaceFactory)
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
(var OrderHistory (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistory"))
(var PaymentType (java_lazy "org.allbinary.business.user.commerce.money.payment.types.PaymentType"))
(var PaymentTypeUtil (java_lazy "org.allbinary.business.user.commerce.money.payment.types.PaymentTypeUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var PaymentTransactionInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterface"))
(var PaymentTransactionInterfaceFactoryInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactoryInterface"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
(set PaymentTransactionInterfaceFactory.__index PaymentTransactionInterfaceFactory)
(set PaymentTransactionInterfaceFactory.className "PaymentTransactionInterfaceFactory")
(set PaymentTransactionInterfaceFactory.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactory")
(fn PaymentTransactionInterfaceFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn PaymentTransactionInterfaceFactory.getInstance []
  PaymentTransactionInterfaceFactory.instance_f)
(set PaymentTransactionInterfaceFactory.getInstance__static PaymentTransactionInterfaceFactory.getInstance)
(fn PaymentTransactionInterfaceFactory._jinit [self]
  (PaymentTransactionInterfaceFactory._init_fields self)
  self)
(fn PaymentTransactionInterfaceFactory.new [...]
  (var self (setmetatable {} PaymentTransactionInterfaceFactory))
  (PaymentTransactionInterfaceFactory._jinit self ...)
  self)
(fn PaymentTransactionInterfaceFactory.getInstance [self orderReview]
  (var (try_ok try_error try_value) (pcall (fn []
      (var gatewayName (orderReview:getPaymentMethod))
      (if (not (rawequal gatewayName nil))
        (do
          (var paymentType (: (PaymentTypeUtil.getInstance) "get" gatewayName))
          (var paymentTransactionInterfaceFactoryInterface (paymentType:getPaymentTransactionInterfaceFactoryInterface))
          (var paymentTransactionInterface (paymentTransactionInterfaceFactoryInterface:getInstance orderReview))
          (do
            (values "__jreturn" paymentTransactionInterface)))
        (do
          (error ((. (require "java.lang.Exception") "new") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Failed to create PaymentTransactionInterface: ") ((. (require "allbinary_java") "to_string") "GatewayName is: "))) ((. (require "allbinary_java") "to_string") gatewayName))) 0)
          (values))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PAYMENTERROR"))
        (do
          (var commonStrings (CommonStrings.getInstance))
          (self.logUtil:put "Failed to generate test data" self commonStrings.GET_INSTANCE e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(set PaymentTransactionInterfaceFactory.getInstance__instance PaymentTransactionInterfaceFactory.getInstance)
(fn PaymentTransactionInterfaceFactory.getInstance [...]
  (if (= (select "#" ...) 0)
    (do
      (PaymentTransactionInterfaceFactory.getInstance__static))
    (do
      (PaymentTransactionInterfaceFactory.getInstance__instance ...))))
(set PaymentTransactionInterfaceFactory.instance_f (PaymentTransactionInterfaceFactory.new))
PaymentTransactionInterfaceFactory

