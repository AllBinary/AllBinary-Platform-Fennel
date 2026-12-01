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
(set ItemView.__index ItemView)
(set ItemView.className "ItemView")
(set ItemView.javaClassName "org.allbinary.business.user.commerce.inventory.item.ItemView")
(fn ItemView._init_fields [self]
  (if (= self.itemInterface nil)
    (do
      (set self.itemInterface nil)))
  (if (= self.vector nil)
    (do
      (set self.vector nil))))
(fn ItemView._jinit [self itemInterface vector]
  (ItemView._init_fields self)
  (set self.itemInterface itemInterface)
  (set self.vector vector)
  self)
(fn ItemView.new [...]
  (var self (setmetatable {} ItemView))
  (ItemView._jinit self ...)
  self)
(fn ItemView.toXmlNode [self document]
  (var hashMap (self.itemInterface:toHashMap))
  (var keySet (hashMap:keySet))
  (var node (document:createElement ItemData.ITEM))
  (var basicItemView (BasicItemView.new self.itemInterface self.vector))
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
  (shippingAddressNode:appendChild (: (self.itemInterface:getShippingAddress) "toXmlNode" document))
  node)
ItemView

