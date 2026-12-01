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
;; package org.allbinary.business.user.role
(var StoreRoleFactory {})
(tset package.loaded "org.allbinary.business.user.role.StoreRoleFactory" StoreRoleFactory)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicUserRoleFactory (java_lazy "org.allbinary.business.user.role.BasicUserRoleFactory"))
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
(set StoreRoleFactory.__index StoreRoleFactory)
(set StoreRoleFactory.className "StoreRoleFactory")
(set StoreRoleFactory.javaClassName "org.allbinary.business.user.role.StoreRoleFactory")
(fn StoreRoleFactory._init_fields [self]
  (set self.roles (BasicArrayListD.new))
  (set self.subscriberRoles (BasicArrayListD.new))
  (set self.wholesaleRoles (BasicArrayListD.new)))
(fn StoreRoleFactory.getInstance []
  StoreRoleFactory.instance_f)
(fn StoreRoleFactory._jinit [self]
  (StoreRoleFactory._init_fields self)
  (var basicUserRoleFactory (BasicUserRoleFactory.getInstance))
  (self.roles:add basicUserRoleFactory.CUSTOMER)
  (self.roles:add basicUserRoleFactory.SUBSCRIBERCUSTOMER)
  (self.roles:add basicUserRoleFactory.WHOLESALECUSTOMER)
  (self.subscriberRoles:add basicUserRoleFactory.SUBSCRIBERCUSTOMER)
  (self.wholesaleRoles:add basicUserRoleFactory.WHOLESALECUSTOMER)
  self)
(fn StoreRoleFactory.new [...]
  (var self (setmetatable {} StoreRoleFactory))
  (StoreRoleFactory._jinit self ...)
  self)
(fn StoreRoleFactory.getRoles [self]
  self.roles)
(fn StoreRoleFactory.getSubscriberRoles [self]
  self.subscriberRoles)
(fn StoreRoleFactory.getWholesaleRoles [self]
  self.wholesaleRoles)
(set StoreRoleFactory.instance_f (StoreRoleFactory.new))
StoreRoleFactory

