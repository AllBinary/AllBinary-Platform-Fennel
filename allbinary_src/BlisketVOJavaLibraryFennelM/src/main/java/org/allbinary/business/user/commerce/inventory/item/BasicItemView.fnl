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
(var BasicItemView {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.BasicItemView" BasicItemView)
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
(var DomNodeInterface (java_lazy "org.allbinary.data.tree.dom.DomNodeInterface"))
(var ModDomHelper (java_lazy "org.allbinary.data.tree.dom.ModDomHelper"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var Node (java_lazy "org.w3c.dom.Node"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var ItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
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
(set BasicItemView.__index BasicItemView)
(set BasicItemView.className "BasicItemView")
(set BasicItemView.javaClassName "org.allbinary.business.user.commerce.inventory.item.BasicItemView")
(set BasicItemView.java_implements " DomNodeInterface ")
(do
  (set BasicItemView.java_interfaces (fn []
      [DomNodeInterface])))
(fn BasicItemView._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.basicItemData (BasicItemData.getInstance))
  (if (= self.itemInterface nil)
    (do
      (set self.itemInterface nil)))
  (if (= self.vector nil)
    (do
      (set self.vector nil))))
(fn BasicItemView._jinit [self itemInterface vector]
  (BasicItemView._init_fields self)
  (set self.itemInterface itemInterface)
  (set self.vector vector)
  self)
(fn BasicItemView.new [...]
  (var self (setmetatable {} BasicItemView))
  (BasicItemView._jinit self ...)
  self)
(fn BasicItemView.toXmlNode [self document]
  (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "PRODUCTSEARCHLOGGING"))
    (do
      (self.logUtil:putF self.commonStrings.START self "toXmlNode")))
  (var hashMap (self.itemInterface:toHashMap))
  (var EMPTY_STRING (. (StringUtil.getInstance) "EMPTY_STRING"))
  (hashMap:put self.basicItemData.IMAGE EMPTY_STRING)
  (var stringUtil (StringUtil.getInstance))
  (var keySet (hashMap:keySet))
  (var node (document:createElement self.basicItemData.ITEM))
  (var nameArray (keySet:toArray))
  (var size2 (or nameArray.n (length nameArray)))
  (for [index 0 (- size2 1)]
    (var name (. nameArray (+ index 1)))
    (var value (hashMap:get name))
    (set value (stringUtil:getNonNull value))
    (node:appendChild (ModDomHelper.createNameValueNodes document name value)))
  (var totalNode (ModDomHelper.createNameValueNodes document self.basicItemData.TOTAL (tostring (self.itemInterface:getTotal))))
  (node:appendChild totalNode)
  (var size (self.vector:size))
  (for [index 0 (- size 1)]
    (var domNodeInterface (self.vector:get index))
    (var customNode (domNodeInterface:toXmlNode document))
    (node:appendChild customNode))
  node)
(fn BasicItemView.toXmlDoc [self]
  nil)
(fn BasicItemView.view [self]
  nil)
BasicItemView

