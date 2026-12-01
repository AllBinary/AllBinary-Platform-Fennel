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
;; package views.generic.inventory
(var InventoryColumnUtil {})
(tset package.loaded "views.generic.inventory.InventoryColumnUtil" InventoryColumnUtil)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicItemData (java_lazy "org.allbinary.business.user.commerce.inventory.item.BasicItemData"))
(var InventoryEntity (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntity"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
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
(set InventoryColumnUtil.__index InventoryColumnUtil)
(set InventoryColumnUtil.className "InventoryColumnUtil")
(set InventoryColumnUtil.javaClassName "views.generic.inventory.InventoryColumnUtil")
(fn InventoryColumnUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.basicItemData (BasicItemData.getInstance)))
(fn InventoryColumnUtil._jinit [self]
  (InventoryColumnUtil._init_fields self)
  self)
(fn InventoryColumnUtil.new []
  (InventoryColumnUtil._jinit (setmetatable {} InventoryColumnUtil)))
(fn InventoryColumnUtil.getInstance []
  InventoryColumnUtil.instance_f)
(fn InventoryColumnUtil.getColumnWhereLike [self inventoryEntity category column]
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Start Category: ") ((. (require "allbinary_java") "to_string") category)) self "getKeywords")
  (var keywords (BasicArrayListD.new))
  (var vectorOfHashMaps (inventoryEntity:getAllRows))
  (var size (vectorOfHashMaps:size))
  (for [index 0 (- size 1)]
    (var hashMap (vectorOfHashMaps:get index))
    (var categoryName (hashMap:get self.basicItemData.CATEGORY))
    (if (and (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" categoryName))) (= (string.sub categoryName 1 (length category)) category))
      (do
        (keywords:add (hashMap:get column)))))
  keywords)
(set InventoryColumnUtil.instance_f (InventoryColumnUtil.new))
InventoryColumnUtil

