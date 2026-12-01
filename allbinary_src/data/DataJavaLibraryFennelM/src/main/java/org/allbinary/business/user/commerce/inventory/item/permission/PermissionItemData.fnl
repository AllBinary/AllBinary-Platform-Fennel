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
;; package org.allbinary.business.user.commerce.inventory.item.permission
(var PermissionItemData {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData" PermissionItemData)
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
(set PermissionItemData.__index PermissionItemData)
(set PermissionItemData.className "PermissionItemData")
(set PermissionItemData.javaClassName "org.allbinary.business.user.commerce.inventory.item.permission.PermissionItemData")
(fn PermissionItemData._jinit [self]
  self)
(fn PermissionItemData.new []
  (PermissionItemData._jinit (setmetatable {} PermissionItemData)))
(set PermissionItemData.WHO "PERMISSIONSITEM_WHO")
(set PermissionItemData.WHAT "PERMISSIONSITEM_WHAT")
(set PermissionItemData.TYPE "PERMISSIONSITEM_TYPE")
(set PermissionItemData.START_TIME "PERMISSIONSITEM_START_TIME")
(set PermissionItemData.END_TIME "PERMISSIONSITEM_END_TIME")
(set PermissionItemData.REMOTE_ADDR "PERMISSIONSITEM_REMOTE_ADDR")
PermissionItemData

