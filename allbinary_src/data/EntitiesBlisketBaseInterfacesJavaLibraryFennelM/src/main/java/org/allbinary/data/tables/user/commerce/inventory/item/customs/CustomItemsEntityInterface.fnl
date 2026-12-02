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
;; package org.allbinary.data.tables.user.commerce.inventory.item.customs
(var CustomItemsEntityInterface {})
(tset package.loaded "org.allbinary.data.tables.user.commerce.inventory.item.customs.CustomItemsEntityInterface" CustomItemsEntityInterface)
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
(set CustomItemsEntityInterface.__index CustomItemsEntityInterface)
(set CustomItemsEntityInterface.className "CustomItemsEntityInterface")
(set CustomItemsEntityInterface.javaClassName "org.allbinary.data.tables.user.commerce.inventory.item.customs.CustomItemsEntityInterface")
(setmetatable CustomItemsEntityInterface {"__index" BasicDataTableInterface})
(do
  (set CustomItemsEntityInterface.java_interfaces (fn []
      [BasicDataTableInterface])))
(fn CustomItemsEntityInterface.delete [self value]
  (error "abstract method delete")
  (values))
(fn CustomItemsEntityInterface.insert [self values_jf]
  (error "abstract method insert")
  (values))
(fn CustomItemsEntityInterface.update [self updatedValues]
  (error "abstract method update")
  (values))
CustomItemsEntityInterface

