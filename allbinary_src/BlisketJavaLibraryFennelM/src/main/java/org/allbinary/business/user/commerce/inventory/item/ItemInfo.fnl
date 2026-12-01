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
(var ItemInfo {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.ItemInfo" ItemInfo)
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
(set ItemInfo.__index ItemInfo)
(set ItemInfo.className "ItemInfo")
(set ItemInfo.javaClassName "org.allbinary.business.user.commerce.inventory.item.ItemInfo")
(fn ItemInfo._init_fields [self]
  (if (= self.type nil)
    (do
      (set self.type nil)))
  (if (= self.view nil)
    (do
      (set self.view nil)))
  (if (= self.data nil)
    (do
      (set self.data nil)))
  (if (= self.creationDate nil)
    (do
      (set self.creationDate nil)))
  (if (= self.lastModified nil)
    (do
      (set self.lastModified nil))))
(fn ItemInfo._jinit [self]
  (ItemInfo._init_fields self)
  self)
(fn ItemInfo.new [...]
  (var self (setmetatable {} ItemInfo))
  (ItemInfo._jinit self ...)
  self)
ItemInfo

