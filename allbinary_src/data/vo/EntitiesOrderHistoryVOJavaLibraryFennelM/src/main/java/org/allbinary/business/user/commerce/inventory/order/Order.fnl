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
(set Order.__index Order)
(set Order.className "Order")
(set Order.javaClassName "org.allbinary.business.user.commerce.inventory.order.Order")
(set Order.java_implements " OrderInterface Serializable ")
(do
  (set Order.java_interfaces (fn []
      [OrderInterface Serializable])))
(fn Order._init_fields [self]
  (if (= self.basket_pOrder nil)
    (do
      (set self.basket_pOrder nil)))
  (if (= self.paymentMethod_pOrder nil)
    (do
      (set self.paymentMethod_pOrder nil)))
  (if (= self.shippingType_pOrder nil)
    (do
      (set self.shippingType_pOrder nil)))
  (if (= self.storeName_pOrder nil)
    (do
      (set self.storeName_pOrder nil)))
  (if (= self.special_pOrder nil)
    (do
      (set self.special_pOrder nil)))
  (if (= self.id_pOrder nil)
    (do
      (set self.id_pOrder nil)))
  (if (= self.userComment_pOrder nil)
    (do
      (set self.userComment_pOrder nil)))
  (if (= self.userCancelComment_pOrder nil)
    (do
      (set self.userCancelComment_pOrder nil)))
  (if (= self.storeComment_pOrder nil)
    (do
      (set self.storeComment_pOrder nil)))
  (if (= self.storeCancelComment_pOrder nil)
    (do
      (set self.storeCancelComment_pOrder nil))))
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
  (set self.basket_pOrder basket)
  (set self.id_pOrder nil)
  (set self.shippingType_pOrder (. (StringUtil.getInstance) "EMPTY_STRING"))
  self)
(fn Order._new6 [self storeName basket id shippingType special paymentMethod]
  (Order._init_fields self)
  (set self.storeName_pOrder storeName)
  (set self.basket_pOrder basket)
  (set self.id_pOrder id)
  (set self.shippingType_pOrder shippingType)
  (set self.special_pOrder special)
  (set self.paymentMethod_pOrder paymentMethod)
  self)
(fn Order.isIdValid [self]
  (if (or (or (or (rawequal (self:getId) nil) (rawequal (or (or (and (< (self:getId) (. (StringUtil.getInstance) "EMPTY_STRING")) (- 1)) (and (> (self:getId) (. (StringUtil.getInstance) "EMPTY_STRING")) 1)) 0) 0)) (> (length (self:getId)) OrderHistoryData.MAXIDLEN)) (not (pick-values 1 (: (StringValidationUtil.getInstance) "isNumber" (self:getId)))))
    (do
      false)
    (do
      true)))
(fn Order.isValid [self]
  true)
(fn Order.getIdValidationInfo [self]
  (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (if (or (or (or (rawequal (self:getId) nil) (rawequal (or (or (and (< (self:getId) EMPTY_STRING) (- 1)) (and (> (self:getId) EMPTY_STRING) 1)) 0) 0)) (> (length (self:getId)) OrderHistoryData.MAXIDLEN)) (not (pick-values 1 (: (StringValidationUtil.getInstance) "isNumber" (self:getId)))))
    (do
      (.. "Please enter a valid order Id < " (.. ((. (require "allbinary_java") "to_string") OrderHistoryData.MAXIDLEN) " digits in length.<br>")))
    (do
      EMPTY_STRING)))
(fn Order.setShippingMethod [self shippingType]
  (set self.shippingType_pOrder shippingType))
(fn Order.setPaymentMethod [self value]
  (set self.paymentMethod_pOrder value))
(fn Order.setSpecial [self special]
  (set self.special_pOrder special))
(fn Order.setId [self value]
  (set self.id_pOrder value))
(fn Order.setStoreName [self value]
  (set self.storeName_pOrder value))
(fn Order.setUserComments [self value]
  (set self.userComment_pOrder value))
(fn Order.setUserCancelComments [self value]
  (set self.userCancelComment_pOrder value))
(fn Order.setStoreComments [self value]
  (set self.storeComment_pOrder value))
(fn Order.setStoreCancelComments [self value]
  (set self.storeCancelComment_pOrder value))
(fn Order.getBasket [self]
  self.basket_pOrder)
(fn Order.getShippingMethod [self]
  self.shippingType_pOrder)
(fn Order.getPaymentMethod [self]
  self.paymentMethod_pOrder)
(fn Order.getSpecial [self]
  self.special_pOrder)
(fn Order.getId [self]
  self.id_pOrder)
(fn Order.getStoreName [self]
  self.storeName_pOrder)
(fn Order.getUserComments [self]
  self.userComment_pOrder)
(fn Order.getUserCancelComments [self]
  self.userCancelComment_pOrder)
(fn Order.getStoreComments [self]
  self.storeComment_pOrder)
(fn Order.getStoreCancelComments [self]
  self.storeCancelComment_pOrder)
(fn Order.reviewOrder [self paymentMethod]
  "Create your own Order.reviewOrder")
(fn Order.viewOrder [self paymentMethod]
  "Create your own Order.viewOrder")
(fn Order.emailOrder [self userName paymentMethod storeFrontInterface]
  "Create your own Order.emailOrder")
(fn Order.toHashMapOrder [self]
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (hashMap:put PaymentData.METHOD self.paymentMethod_pOrder)
  (hashMap:put ShippingMethodData.NAME self.shippingType_pOrder)
  (hashMap:put (. (StoreFrontData.getInstance) "NAME") self.storeName_pOrder)
  (hashMap:put (. (EntryData.getInstance) "SPECIAL") self.special_pOrder)
  (hashMap:put OrderData.ID self.id_pOrder)
  (hashMap:put OrderData.CUSTOMERCOMMENT self.userComment_pOrder)
  (hashMap:put OrderData.CUSTOMERCANCELCOMMENT self.userCancelComment_pOrder)
  (hashMap:put OrderData.STORECOMMENT self.storeComment_pOrder)
  (hashMap:put OrderData.STORECANCELCOMMENT self.storeCancelComment_pOrder)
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

