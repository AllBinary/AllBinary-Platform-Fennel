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
;; package org.allbinary.business.user.commerce.inventory.item
(var ItemView {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.ItemView" ItemView)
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
(var Set (java_lazy "java.util.Set"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var StreetAddressData (java_lazy "org.allbinary.business.user.address.StreetAddressData"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var BasicItemView (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemView"))
(var ItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemData"))
(var OrderItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.OrderItemInterface"))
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
(set ItemView.__index ItemView)
(set ItemView.className "ItemView")
(set ItemView.javaClassName "org.allbinary.business.user.commerce.inventory.item.ItemView")
(fn ItemView._init_fields [self]
  (if (= self.itemInterface_pItemView nil)
    (do
      (set self.itemInterface_pItemView nil)))
  (if (= self.vector_pItemView nil)
    (do
      (set self.vector_pItemView nil))))
(fn ItemView._jinit [self itemInterface vector]
  (ItemView._init_fields self)
  (set self.itemInterface_pItemView itemInterface)
  (set self.vector_pItemView vector)
  self)
(fn ItemView.new [...]
  (var self (setmetatable {} ItemView))
  (ItemView._jinit self ...)
  self)
(fn ItemView.toXmlNode [self document]
  (var hashMap (self.itemInterface_pItemView:toHashMap))
  (var keySet (hashMap:keySet))
  (var node (document:createElement ItemData.ITEM))
  (var basicItemView (BasicItemView.new self.itemInterface_pItemView self.vector_pItemView))
  (node:appendChild (basicItemView:toXmlNode document))
  (var stringUtil (StringUtil.getInstance))
  (var nameArray (keySet:toArray))
  (var size (or nameArray.n (length nameArray)))
  (for [index 0 (- size 1)]
    (var name (. nameArray (+ index 1)))
    (var value (hashMap:get name))
    (set value (stringUtil:getNonNull value))
    (node:appendChild (ModDomHelper.createNameValueNodes document name value)))
  (var shippingAddressNode (document:createElement StreetAddressData.NAME))
  (shippingAddressNode:appendChild (: (self.itemInterface_pItemView:getShippingAddress) "toXmlNode" document))
  node)
ItemView

