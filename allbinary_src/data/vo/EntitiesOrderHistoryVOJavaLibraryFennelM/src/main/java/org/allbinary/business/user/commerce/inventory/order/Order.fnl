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
;; package org.allbinary.business.user.commerce.inventory.order
(var Order {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.order.Order" Order)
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
(var Serializable (java_lazy "java.io.Serializable"))
(var HashMap (java_lazy "java.util.HashMap"))
(var Set (java_lazy "java.util.Set"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var EntryData (java_lazy "org.allbinary.business.entry.EntryData"))
(var BasketInterface (java_lazy "org.allbinary.business.user.commerce.inventory.basket.BasketInterface"))
(var PaymentData (java_lazy "org.allbinary.business.user.commerce.money.payment.PaymentData"))
(var ShippingMethodData (java_lazy "org.allbinary.business.user.commerce.shipping.ShippingMethodData"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var OrderInterface (require "org.allbinary.business.user.commerce.inventory.order.OrderInterface"))
(var OrderData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderData"))
(var OrderHistoryData (java_lazy "org.allbinary.business.user.commerce.inventory.order.OrderHistoryData"))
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
(set Order.__index Order)
(set Order.className "Order")
(set Order.javaClassName "org.allbinary.business.user.commerce.inventory.order.Order")
(set Order.java_implements " OrderInterface Serializable ")
(do
  (set Order.java_interfaces (fn []
      [OrderInterface Serializable])))
(fn Order._init_fields [self]
  (if (= self.basket nil)
    (do
      (set self.basket nil)))
  (if (= self.paymentMethod nil)
    (do
      (set self.paymentMethod nil)))
  (if (= self.shippingType nil)
    (do
      (set self.shippingType nil)))
  (if (= self.storeName nil)
    (do
      (set self.storeName nil)))
  (if (= self.special nil)
    (do
      (set self.special nil)))
  (if (= self.id nil)
    (do
      (set self.id nil)))
  (if (= self.userComment nil)
    (do
      (set self.userComment nil)))
  (if (= self.userCancelComment nil)
    (do
      (set self.userCancelComment nil)))
  (if (= self.storeComment nil)
    (do
      (set self.storeComment nil)))
  (if (= self.storeCancelComment nil)
    (do
      (set self.storeCancelComment nil))))
(fn Order._jinit [self ...]
  (var count (select "#" ...))
  (if (= count 1)
    (do
      (Order._new1 self ...)) (= count 6)
    (do
      (Order._new6 self ...))
    (do
      (error (.. "No constructor of Order takes " (.. count " arguments")))
      (values))))
(fn Order.new [...]
  (var self (setmetatable {} Order))
  (Order._jinit self ...)
  self)
(fn Order._new1 [self basket]
  (Order._init_fields self)
  (set self.basket basket)
  (set self.id nil)
  (set self.shippingType (. (StringUtil.getInstance) "EMPTY_STRING"))
  self)
(fn Order._new6 [self storeName basket id shippingType special paymentMethod]
  (Order._init_fields self)
  (set self.storeName storeName)
  (set self.basket basket)
  (set self.id id)
  (set self.shippingType shippingType)
  (set self.special special)
  (set self.paymentMethod paymentMethod)
  self)
(fn Order.isIdValid [self]
  (if (or (or (or (rawequal (self:getId) nil) (rawequal (: (self:getId) "compareTo" (. (StringUtil.getInstance) "EMPTY_STRING")) 0)) (> (: (self:getId) "length") OrderHistoryData.MAXIDLEN)) (not (pick-values 1 (: (StringValidationUtil.getInstance) "isNumber" (self:getId)))))
    (do
      false)
    (do
      true)))
(fn Order.isValid [self]
  true)
(fn Order.getIdValidationInfo [self]
  (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (if (or (or (or (rawequal (self:getId) nil) (rawequal (: (self:getId) "compareTo" EMPTY_STRING) 0)) (> (: (self:getId) "length") OrderHistoryData.MAXIDLEN)) (not (pick-values 1 (: (StringValidationUtil.getInstance) "isNumber" (self:getId)))))
    (do
      (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "Please enter a valid order Id < ") ((. (require "allbinary_java") "to_string") OrderHistoryData.MAXIDLEN))) ((. (require "allbinary_java") "to_string") " digits in length.<br>")))
    (do
      EMPTY_STRING)))
(fn Order.setShippingMethod [self shippingType]
  (set self.shippingType shippingType))
(fn Order.setPaymentMethod [self value]
  (set self.paymentMethod value))
(fn Order.setSpecial [self special]
  (set self.special special))
(fn Order.setId [self value]
  (set self.id value))
(fn Order.setStoreName [self value]
  (set self.storeName value))
(fn Order.setUserComments [self value]
  (set self.userComment value))
(fn Order.setUserCancelComments [self value]
  (set self.userCancelComment value))
(fn Order.setStoreComments [self value]
  (set self.storeComment value))
(fn Order.setStoreCancelComments [self value]
  (set self.storeCancelComment value))
(fn Order.getBasket [self]
  self.basket)
(fn Order.getShippingMethod [self]
  self.shippingType)
(fn Order.getPaymentMethod [self]
  self.paymentMethod)
(fn Order.getSpecial [self]
  self.special)
(fn Order.getId [self]
  self.id)
(fn Order.getStoreName [self]
  self.storeName)
(fn Order.getUserComments [self]
  self.userComment)
(fn Order.getUserCancelComments [self]
  self.userCancelComment)
(fn Order.getStoreComments [self]
  self.storeComment)
(fn Order.getStoreCancelComments [self]
  self.storeCancelComment)
(fn Order.reviewOrder [self paymentMethod]
  "Create your own Order.reviewOrder")
(fn Order.viewOrder [self paymentMethod]
  "Create your own Order.viewOrder")
(fn Order.emailOrder [self userName paymentMethod storeFrontInterface]
  "Create your own Order.emailOrder")
(fn Order.toHashMapOrder [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put PaymentData.METHOD self.paymentMethod)
  (hashMap:put ShippingMethodData.NAME self.shippingType)
  (hashMap:put (. (StoreFrontData.getInstance) "NAME") self.storeName)
  (hashMap:put (. (EntryData.getInstance) "SPECIAL") self.special)
  (hashMap:put OrderData.ID self.id)
  (hashMap:put OrderData.CUSTOMERCOMMENT self.userComment)
  (hashMap:put OrderData.CUSTOMERCANCELCOMMENT self.userCancelComment)
  (hashMap:put OrderData.STORECOMMENT self.storeComment)
  (hashMap:put OrderData.STORECANCELCOMMENT self.storeCancelComment)
  hashMap)
(fn Order.toXmlNode [self document]
  (var hashMap (self:toHashMapOrder))
  (var keySet (hashMap:keySet))
  (var keyArray (keySet:toArray))
  (var size (or keyArray.n (length keyArray)))
  (var node (document:createElement OrderData.ORDER))
  (for [i 0 (- size 1)]
    (var name (. keyArray (+ i 1)))
    (var value (hashMap:get name))
    (set value (: (StringUtil.getInstance) "getNonNull" value))
    (node:appendChild (ModDomHelper.createNameValueNodes document name value)))
  node)
Order

