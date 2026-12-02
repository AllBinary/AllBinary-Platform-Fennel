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
;; package org.allbinary.business.user.commerce.shipping
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ShippingMethods {})
(tset package.loaded "org.allbinary.business.user.commerce.shipping.ShippingMethods" ShippingMethods)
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
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var ShippingInterface (java_lazy "org.allbinary.business.user.commerce.shipping.modules.ShippingInterface"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var ShippingMethodsInterface (require "org.allbinary.business.user.commerce.shipping.ShippingMethodsInterface"))
(var ShippingMethodsFactory (java_lazy "org.allbinary.business.user.commerce.shipping.ShippingMethodsFactory"))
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
(set ShippingMethods.__index ShippingMethods)
(set ShippingMethods.className "ShippingMethods")
(set ShippingMethods.javaClassName "org.allbinary.business.user.commerce.shipping.ShippingMethods")
(set ShippingMethods.java_implements " ShippingMethodsInterface ")
(do
  (set ShippingMethods.java_interfaces (fn []
      [ShippingMethodsInterface])))
(fn ShippingMethods._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.shippingVector nil)
    (do
      (set self.shippingVector nil)))
  (if (= self.defaultShippingMethodInterface nil)
    (do
      (set self.defaultShippingMethodInterface nil))))
(fn ShippingMethods._jinit [self abeClientInformation storeFrontInterface]
  (ShippingMethods._init_fields self)
  (set self.defaultShippingMethodInterface (: (ShippingMethodsFactory.new abeClientInformation storeFrontInterface) "getDefaultInstance"))
  (set self.shippingVector (: (ShippingMethodsFactory.new abeClientInformation storeFrontInterface) "getInstance"))
  self)
(fn ShippingMethods.new [...]
  (var self (setmetatable {} ShippingMethods))
  (ShippingMethods._jinit self ...)
  self)
(fn ShippingMethods.get [self]
  self.shippingVector)
(fn ShippingMethods.getShippingInterface [self name]
  (var jf_ret_19 false)
  (var jf_val_19 nil)
  (var shipping nil)
  (var size (self.shippingVector:size))
  (for [index 0 (- size 1) &until jf_ret_19]
    (set shipping (self.shippingVector:get index))
    (if (rawequal (or (or (and (< name (shipping:getName)) (- 1)) (and (> name (shipping:getName)) 1)) 0) 0)
      (do
        (set jf_ret_19 true) (set jf_val_19 shipping))))
  (if jf_ret_19 jf_val_19
    (do
    (var error (.. ((. (require "allbinary_java") "to_string") "Error Finding Shipping: ") ((. (require "allbinary_java") "to_string") name)))
    (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "SHIPPINGERROR"))
      (do
        (self.logUtil:putF self.commonStrings.EXCEPTION self "getShippingInterface(String name)")))
    (error ((. (require "java.lang.Exception") "new") error) 0)
    (values))))
(fn ShippingMethods.getDefault [self]
  self.defaultShippingMethodInterface)
ShippingMethods

