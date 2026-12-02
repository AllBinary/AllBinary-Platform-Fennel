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
(var PaymentGatewayView {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayView" PaymentGatewayView)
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
(var HashMap (java_lazy "java.util.HashMap"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var PaymentGatewayData (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayData"))
(var PaymentGatewayInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterface"))
(var PaymentGatewayMapping (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayMapping"))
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
(set PaymentGatewayView.__index PaymentGatewayView)
(set PaymentGatewayView.className "PaymentGatewayView")
(set PaymentGatewayView.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayView")
(set PaymentGatewayView.java_implements " DomNodeInterface ")
(do
  (set PaymentGatewayView.java_interfaces (fn []
      [DomNodeInterface])))
(fn PaymentGatewayView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.paymentGatewayInterface nil)
    (do
      (set self.paymentGatewayInterface nil))))
(fn PaymentGatewayView._jinit [self paymentGatewayInterface]
  (PaymentGatewayView._init_fields self)
  (set self.paymentGatewayInterface paymentGatewayInterface)
  self)
(fn PaymentGatewayView.new [...]
  (var self (setmetatable {} PaymentGatewayView))
  (PaymentGatewayView._jinit self ...)
  self)
(fn PaymentGatewayView.getPaymentGatewayInterface [self]
  self.paymentGatewayInterface)
(fn PaymentGatewayView.toHashMap [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  hashMap)
(fn PaymentGatewayView.toXmlNode [self document]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
        (do
          (self.logUtil:putF self.commonStrings.START self "toXmlNode")))
      (var hashMap (: (PaymentGatewayMapping.new self.paymentGatewayInterface) "toHashMap"))
      (hashMap:putAll (self:toHashMap))
      (var paymentGatewayNode (ModDomHelper.createNodeWithValueNodes document (tostring PaymentGatewayData.NAME) hashMap))
      (do
        (values "__jreturn" paymentGatewayNode)))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "XSLLOGGINGERROR"))
        (do
          (self.logUtil:put self.commonStrings.EXCEPTION self "toXmlNode" e)))
      (error e 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
PaymentGatewayView

