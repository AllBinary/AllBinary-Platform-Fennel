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
;; package org.allbinary.data.tables.user.commerce.inventory.item.permissions
(var PermissionItemsEntityFactory {})
(tset package.loaded "org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory" PermissionItemsEntityFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var LogConfigTypeFactory (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"))
(var LogConfigTypes (java_lazy "org.allbinary.logic.communication.log.config.type.LogConfigTypes"))
(var PermissionItemsEntity (java_lazy "org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntity"))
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
(set PermissionItemsEntityFactory.__index PermissionItemsEntityFactory)
(set PermissionItemsEntityFactory.className "PermissionItemsEntityFactory")
(set PermissionItemsEntityFactory.javaClassName "org.allbinary.data.tables.user.commerce.inventory.item.permissions.PermissionItemsEntityFactory")
(fn PermissionItemsEntityFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn PermissionItemsEntityFactory.getInstance []
  PermissionItemsEntityFactory.instance_f)
(fn PermissionItemsEntityFactory._jinit [self]
  (PermissionItemsEntityFactory._init_fields self)
  self)
(fn PermissionItemsEntityFactory.new [...]
  (var self (setmetatable {} PermissionItemsEntityFactory))
  (PermissionItemsEntityFactory._jinit self ...)
  self)
(fn PermissionItemsEntityFactory.getPermissionItemsEntityInstance []
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (PermissionItemsEntity.new))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (if (LogConfigTypes.LOGGING:contains (. (LogConfigTypeFactory.getInstance) "ENTITYFACTORYERROR"))
        (do
          (logUtil:put commonStrings.EXCEPTION "PermissionItemsEntityFactory" commonStrings.GET_INSTANCE e)))
      nil)
    (do
      (if (and try_ok (= try_error "__jreturn"))
        (do
          try_value)
        (values)))))
(set PermissionItemsEntityFactory.instance_f (PermissionItemsEntityFactory.new))
PermissionItemsEntityFactory

