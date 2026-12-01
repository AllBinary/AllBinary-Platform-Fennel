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
;; package org.allbinary.business.user.commerce.inventory.basket
(var BasketReview {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.basket.BasketReview" BasketReview)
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
(var HashSet (java_lazy "java.util.HashSet"))
(var Set (java_lazy "java.util.Set"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Item (java_lazy "org.allbinary.business.user.commerce.inventory.item.Item"))
(var ItemView (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemView"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var BasketData (java_lazy "org.allbinary.business.user.commerce.inventory.basket.BasketData"))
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
(set BasketReview.__index BasketReview)
(set BasketReview.className "BasketReview")
(set BasketReview.javaClassName "org.allbinary.business.user.commerce.inventory.basket.BasketReview")
(fn BasketReview._init_fields [self]
  (set self.items (BasicArrayListD.new)))
(fn BasketReview._jinit [self]
  (BasketReview._init_fields self)
  self)
(fn BasketReview.new [...]
  (var self (setmetatable {} BasketReview))
  (BasketReview._jinit self ...)
  self)
(fn BasketReview.isValid [self]
  true)
(fn BasketReview.addItem [self item]
  (self.items:add item)
  (values))
(fn BasketReview.getItems [self]
  self.items)
(fn BasketReview.removeItem [self id]
  (var itemArray (self.items:toArray))
  (var size (or itemArray.n (length itemArray)))
  (for [index 0 (- size 1)]
    (var item (. itemArray (+ index 1)))
    (if (rawequal (: (item:getId) "compareTo" id) 0)
      (do
        (self.items:remove item)))))
(fn BasketReview.adjustItem [self id num]
  (var itemArray (self.items:toArray))
  (var size (or itemArray.n (length itemArray)))
  (for [index 0 (- size 1)]
    (var item (. itemArray (+ index 1)))
    (if (rawequal (: (item:getId) "compareTo" id) 0)
      (do
        (item:setNumber num)))))
(fn BasketReview.getTotalWeight [self]
  (var weightFloat 0.0)
  (var itemArray (self.items:toArray))
  (var size (or itemArray.n (length itemArray)))
  (for [index 0 (- size 1)]
    (var item (. itemArray (+ index 1)))
    (set weightFloat (+ weightFloat (+ (item:getWeight) 0.0))))
  (tostring weightFloat))
(fn BasketReview.getNumberOfItems [self]
  (self.items:size))
(fn BasketReview.getIds [self]
  (var idSet (HashSet.new))
  (var itemArray (self.items:toArray))
  (var size (or itemArray.n (length itemArray)))
  (for [index 0 (- size 1)]
    (var item (. itemArray (+ index 1)))
    (idSet:add (item:getId)))
  idSet)
(fn BasketReview.getNumberOf [self id]
  (var jf_ret_23 false)
  (var jf_pack_23 nil)
  (var itemArray (self.items:toArray))
  (var size (or itemArray.n (length itemArray)))
  (for [index 0 (- size 1) &until jf_ret_23]
    (var item (. itemArray (+ index 1)))
    (if (rawequal (: (item:getId) "compareTo" id) 0)
      (do
        (set jf_ret_23 true) (set jf_pack_23 (table.pack (item:getNumber))))))
  (if jf_ret_23 (if jf_pack_23 (table.unpack jf_pack_23 1 jf_pack_23.n))
    (do
    0)))
(fn BasketReview.toXmlNode [self document]
  (var node (document:createElement BasketData.BASKET))
  (var itemArray (self.items:toArray))
  (var size (or itemArray.n (length itemArray)))
  (for [index 0 (- size 1)]
    (var item (. itemArray (+ index 1)))
    (node:appendChild (: (ItemView.new item (BasicArrayListD.new)) "toXmlNode" document)))
  node)
BasketReview

