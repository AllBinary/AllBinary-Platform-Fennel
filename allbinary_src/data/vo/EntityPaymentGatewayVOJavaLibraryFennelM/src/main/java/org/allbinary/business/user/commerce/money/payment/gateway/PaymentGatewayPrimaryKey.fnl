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
(var PaymentGatewayPrimaryKey {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey" PaymentGatewayPrimaryKey)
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
(var StoreFront (java_lazy "org.allbinary.business.context.modules.storefront.StoreFront"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var Serializable (java_lazy "java.io.Serializable"))
(var PaymentGateway (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGateway"))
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
(set PaymentGatewayPrimaryKey.__index PaymentGatewayPrimaryKey)
(set PaymentGatewayPrimaryKey.className "PaymentGatewayPrimaryKey")
(set PaymentGatewayPrimaryKey.javaClassName "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayPrimaryKey")
(set PaymentGatewayPrimaryKey.java_implements " Serializable ")
(do
  (set PaymentGatewayPrimaryKey.java_interfaces (fn []
      [Serializable])))
(fn PaymentGatewayPrimaryKey._init_fields [self]
  (if (= self.storeName nil)
    (do
      (set self.storeName nil)))
  (if (= self.name_f nil)
    (do
      (set self.name_f nil))))
(fn PaymentGatewayPrimaryKey._jinit [self storeName gatewayName]
  (PaymentGatewayPrimaryKey._init_fields self)
  (self:setStoreName storeName)
  (self:setName gatewayName)
  self)
(fn PaymentGatewayPrimaryKey.new [...]
  (var self (setmetatable {} PaymentGatewayPrimaryKey))
  (PaymentGatewayPrimaryKey._jinit self ...)
  self)
(fn PaymentGatewayPrimaryKey.getStoreName [self]
  self.storeName)
(fn PaymentGatewayPrimaryKey.setStoreName [self storeName]
  (set self.storeName storeName))
(fn PaymentGatewayPrimaryKey.getName [self]
  self.name_f)
(fn PaymentGatewayPrimaryKey.setName [self name]
  (set self.name_f name))
(fn PaymentGatewayPrimaryKey.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append PaymentGatewayPrimaryKey.javaClassName)
  (stringBuffer:append StoreFront.javaClassName)
  (stringBuffer:append " =")
  (stringBuffer:append (self:getStoreName))
  (stringBuffer:append (. (CommonSeps.getInstance) "SPACE"))
  (stringBuffer:append PaymentGateway.javaClassName)
  (stringBuffer:append "=")
  (stringBuffer:append (self:getName))
  (tostring stringBuffer))
(do
  (set PaymentGatewayPrimaryKey.__tostring (fn [self]
      (self:toString))))
PaymentGatewayPrimaryKey

