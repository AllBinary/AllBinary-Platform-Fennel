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
;; package org.allbinary.business.context.modules.storefront
(var StoreFrontView {})
(tset package.loaded "org.allbinary.business.context.modules.storefront.StoreFrontView" StoreFrontView)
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
(var BasketData (java_lazy "org.allbinary.business.user.commerce.inventory.basket.BasketData"))
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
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
(set StoreFrontView.__index StoreFrontView)
(set StoreFrontView.className "StoreFrontView")
(set StoreFrontView.javaClassName "org.allbinary.business.context.modules.storefront.StoreFrontView")
(set StoreFrontView.java_implements " DomNodeInterface ")
(do
  (set StoreFrontView.java_interfaces (fn []
      [DomNodeInterface])))
(fn StoreFrontView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.storeFrontInterface_pStoreFrontView nil)
    (do
      (set self.storeFrontInterface_pStoreFrontView nil))))
(fn StoreFrontView._jinit [self storeFrontInterface]
  (StoreFrontView._init_fields self)
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "VIEW"))
    (do
      (var commonStrings (CommonStrings.getInstance))
      (self.logUtil:putF (.. "Constructing: StoreFrontView for: " ((. (require "allbinary_java") "to_string") (storeFrontInterface:getName))) self commonStrings.GET_INSTANCE)))
  (set self.storeFrontInterface_pStoreFrontView storeFrontInterface)
  self)
(fn StoreFrontView.new [...]
  (var self (setmetatable {} StoreFrontView))
  (StoreFrontView._jinit self ...)
  self)
(fn StoreFrontView.toXmlNode [self document]
  (var hashMap (self.storeFrontInterface_pStoreFrontView:toHashMap))
  (var storeFrontData (StoreFrontData.getInstance))
  (hashMap:put storeFrontData.CURRENTHOMEHOSTNAME (self.storeFrontInterface_pStoreFrontView:getCurrentHomeHostName))
  (hashMap:put storeFrontData.CURRENTHOMEHOSTNAMEPATH (self.storeFrontInterface_pStoreFrontView:getCurrentHomeHostNamePath))
  (hashMap:put storeFrontData.CURRENTHOSTNAME (self.storeFrontInterface_pStoreFrontView:getCurrentHostName))
  (hashMap:put storeFrontData.CURRENTHOSTNAMEPATH (self.storeFrontInterface_pStoreFrontView:getCurrentHostNamePath))
  (hashMap:put BasketData.NAME (self.storeFrontInterface_pStoreFrontView:getBasketName))
  (var node (ModDomHelper.createNameValueNodes document storeFrontData.NAME hashMap))
  node)
StoreFrontView

