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
;; package org.allbinary.data.tables.user.commerce.inventory.item
(var InventoryEntityInterface {})
(tset package.loaded "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityInterface" InventoryEntityInterface)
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
(var StoreFrontInterface (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontInterface"))
(var ItemInterface (java_lazy "org.allbinary.business.user.commerce.inventory.item.ItemInterface"))
(var MoneyException (java_lazy "org.allbinary.business.user.commerce.money.MoneyException"))
(var BasicDataTableInterface (require "org.allbinary.data.tables.BasicDataTableInterface"))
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
(set InventoryEntityInterface.__index InventoryEntityInterface)
(set InventoryEntityInterface.className "InventoryEntityInterface")
(set InventoryEntityInterface.javaClassName "org.allbinary.data.tables.user.commerce.inventory.item.InventoryEntityInterface")
(setmetatable InventoryEntityInterface {"__index" BasicDataTableInterface})
(do
  (set InventoryEntityInterface.java_interfaces (fn []
      [BasicDataTableInterface])))
(fn InventoryEntityInterface.getItem [self id]
  (error "abstract method getItem")
  (values))
(fn InventoryEntityInterface.getItems [self storeFrontInterface]
  (error "abstract method getItems")
  (values))
(fn InventoryEntityInterface.getWeight [self id]
  (error "abstract method getWeight")
  (values))
(fn InventoryEntityInterface.deleteWhere [self key value]
  (error "abstract method deleteWhere")
  (values))
(fn InventoryEntityInterface.insert [self values_jf]
  (error "abstract method insert")
  (values))
(fn InventoryEntityInterface.update [self updatedValues]
  (error "abstract method update")
  (values))
InventoryEntityInterface

