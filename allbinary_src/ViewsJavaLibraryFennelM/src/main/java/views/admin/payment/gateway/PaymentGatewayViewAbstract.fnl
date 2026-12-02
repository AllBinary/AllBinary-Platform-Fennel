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
;; package views.admin.payment.gateway
(var PaymentGatewayViewAbstract {})
(tset package.loaded "views.admin.payment.gateway.PaymentGatewayViewAbstract" PaymentGatewayViewAbstract)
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
(var HttpServletRequest (java_lazy "javax.servlet.http.HttpServletRequest"))
(var PaymentGatewayData (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData"))
(var PaymentGatewayPrimaryKey (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey"))
(var TransformInfoHttpComposite (require "org.allbinary.logic.visual.transform.info.TransformInfoHttpComposite"))
(var TransformInfoInterface (java_lazy "org.allbinary.logic.visual.transform.info.TransformInfoInterface"))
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
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set PaymentGatewayViewAbstract.__index PaymentGatewayViewAbstract)
(set PaymentGatewayViewAbstract.className "PaymentGatewayViewAbstract")
(set PaymentGatewayViewAbstract.javaClassName "views.admin.payment.gateway.PaymentGatewayViewAbstract")
(setmetatable PaymentGatewayViewAbstract {"__index" TransformInfoHttpComposite})
(fn PaymentGatewayViewAbstract._init_fields [self]
  (if (= self.paymentGatewayPrimaryKey nil)
    (do
      (set self.paymentGatewayPrimaryKey nil))))
(fn PaymentGatewayViewAbstract._jinit [self transformInfoInterface]
  (java_super_init TransformInfoHttpComposite self transformInfoInterface)
  (PaymentGatewayViewAbstract._init_fields self)
  (self:getFormData (: (self:getPageContext) "getRequest"))
  self)
(fn PaymentGatewayViewAbstract.new [...]
  (var self (setmetatable {} PaymentGatewayViewAbstract))
  (PaymentGatewayViewAbstract._jinit self ...)
  self)
(fn PaymentGatewayViewAbstract.getFormData [self request]
  (var storeName (: (self:getWeblisketSession) "getStoreName"))
  (var gatewayName (request:getParameter (tostring PaymentGatewayData.NAME)))
  (self:setPaymentGatewayPrimaryKey (PaymentGatewayPrimaryKey.new storeName gatewayName))
  (values))
(do
  (java_overload PaymentGatewayViewAbstract "getFormData" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HttpServletRequest"))))))
(fn PaymentGatewayViewAbstract.getPaymentGatewayPrimaryKey [self]
  self.paymentGatewayPrimaryKey)
(java_overload PaymentGatewayViewAbstract "getPaymentGatewayPrimaryKey" 0)
(fn PaymentGatewayViewAbstract.setPaymentGatewayPrimaryKey [self paymentGatewayPrimaryKey]
  (set self.paymentGatewayPrimaryKey paymentGatewayPrimaryKey))
(do
  (java_overload PaymentGatewayViewAbstract "setPaymentGatewayPrimaryKey" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PaymentGatewayPrimaryKey"))))))
PaymentGatewayViewAbstract

