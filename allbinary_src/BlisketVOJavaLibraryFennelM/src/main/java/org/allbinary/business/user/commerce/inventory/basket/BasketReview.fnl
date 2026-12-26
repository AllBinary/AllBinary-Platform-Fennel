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
    (if (rawequal (or (or (and (< (item:getId) id) (- 1)) (and (> (item:getId) id) 1)) 0) 0)
      (do
        (self.items:remove item)))))
(fn BasketReview.adjustItem [self id num]
  (var itemArray (self.items:toArray))
  (var size (or itemArray.n (length itemArray)))
  (for [index 0 (- size 1)]
    (var item (. itemArray (+ index 1)))
    (if (rawequal (or (or (and (< (item:getId) id) (- 1)) (and (> (item:getId) id) 1)) 0) 0)
      (do
        (item:setNumber num)))))
(fn BasketReview.getTotalWeight [self]
  (var weightFloat 0.0)
  (var itemArray (self.items:toArray))
  (var size (or itemArray.n (length itemArray)))
  (for [index 0 (- size 1)]
    (var item (. itemArray (+ index 1)))
    (set weightFloat (+ weightFloat (+ (item:getWeight) 0.0))))
  ((. (require "allbinary_java") "to_string") weightFloat))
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
  (var jf_ret_30 false)
  (var jf_pack_30 nil)
  (var itemArray (self.items:toArray))
  (var size (or itemArray.n (length itemArray)))
  (for [index 0 (- size 1) &until jf_ret_30]
    (var item (. itemArray (+ index 1)))
    (if (rawequal (or (or (and (< (item:getId) id) (- 1)) (and (> (item:getId) id) 1)) 0) 0)
      (do
        (set jf_ret_30 true) (set jf_pack_30 (table.pack (item:getNumber))))))
  (if jf_ret_30 (if jf_pack_30 (table.unpack jf_pack_30 1 jf_pack_30.n))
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

