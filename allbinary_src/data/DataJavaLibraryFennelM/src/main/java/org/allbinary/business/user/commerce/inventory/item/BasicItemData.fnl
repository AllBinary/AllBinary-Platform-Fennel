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
(var BasicItemData {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.BasicItemData" BasicItemData)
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
(set BasicItemData.__index BasicItemData)
(set BasicItemData.className "BasicItemData")
(set BasicItemData.javaClassName "org.allbinary.business.user.commerce.inventory.item.BasicItemData")
(fn BasicItemData._init_fields [self]
  (set self.ITEM "BASICITEM")
  (set self.TOTAL "BASICITEM_TOTAL")
  (set self.ID "BASICITEM_ID")
  (set self.NUMBER "BASICITEM_NUMBER")
  (set self.INBASKETS "BASICITEM_IN_BASKETS")
  (set self.WEIGHT "BASICITEM_WEIGHT")
  (set self.NEWORUSED "BASICITEM_NEW_OR_USED")
  (set self.SUMMARY "BASICITEM_SUMMARY")
  (set self.DISTRIBUTOR "BASICITEM_DISTRIBUTOR")
  (set self.IDUSEDBYDISTRIBUTOR "BASICITEM_IDUSEDBYDISTRIBUTOR")
  (set self.PRODUCEDBY "BASICITEM_PRODUCEDBY")
  (set self.PRODUCTIONDATE "BASICITEM_PRODUCTIONDATE")
  (set self.STARTPRODUCTIONDATE "BASICITEM_STARTPRODUCTIONDATE")
  (set self.DESCRIPTION "BASICITEM_DESCRIPTION")
  (set self.KEYWORDS "BASICITEM_KEYWORDS")
  (set self.CATEGORY "BASICITEM_CATEGORY")
  (set self.TYPE "BASICITEM_TYPE")
  (set self.IMAGE "BASICITEM_IMG")
  (set self.SMALLIMAGE "BASICITEM_SMALL_IMG")
  (set self.MEDIUMIMAGE "BASICITEM_MEDIUM_IMG")
  (set self.LARGEIMAGE "BASICITEM_LARGE_IMG")
  (set self.PRICE "BASICITEM_PRICE")
  (set self.COMMENT "BASICITEM_COMMENT")
  (set self.CUSTOMS "BASICITEM_CUSTOMS")
  (set self.DOWNLOADS "BASICITEM_DOWNLOADS")
  (set self.GROUPS "BASICITEM_GROUPS")
  (set self.OPTIONS "BASICITEM_OPTIONS")
  (set self.PERMISSIONS "BASICITEM_PERMISSIONS")
  (set self.SPECIALS "BASICITEM_SPECIALS"))
(fn BasicItemData._jinit [self]
  (BasicItemData._init_fields self)
  self)
(fn BasicItemData.new []
  (BasicItemData._jinit (setmetatable {} BasicItemData)))
(fn BasicItemData.getInstance []
  BasicItemData.instance_f)
(set BasicItemData.instance_f (BasicItemData.new))
BasicItemData

