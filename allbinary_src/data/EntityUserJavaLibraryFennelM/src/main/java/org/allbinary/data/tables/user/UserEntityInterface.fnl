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
;; package org.allbinary.data.tables.user
(var UserEntityInterface {})
(tset package.loaded "org.allbinary.data.tables.user.UserEntityInterface" UserEntityInterface)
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
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(var UserRole (java_lazy "org.allbinary.business.user.role.UserRole"))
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
(set UserEntityInterface.__index UserEntityInterface)
(set UserEntityInterface.className "UserEntityInterface")
(set UserEntityInterface.javaClassName "org.allbinary.data.tables.user.UserEntityInterface")
(setmetatable UserEntityInterface {"__index" BasicDataTableInterface})
(do
  (set UserEntityInterface.java_interfaces (fn []
      [BasicDataTableInterface])))
(fn UserEntityInterface.getAdministrators [self]
  (error "abstract method getAdministrators")
  (values))
(fn UserEntityInterface.getStoreManagers [self storeFrontInterface]
  (error "abstract method getStoreManagers")
  (values))
(fn UserEntityInterface.getCustomers [self]
  (error "abstract method getCustomers")
  (values))
(fn UserEntityInterface.getUsersWithRole [self userRole]
  (error "abstract method getUsersWithRole")
  (values))
(fn UserEntityInterface.getUsers [self storeFrontInterface]
  (error "abstract method getUsers")
  (values))
(fn UserEntityInterface.getUser [self userName]
  (error "abstract method getUser")
  (values))
(fn UserEntityInterface.login [self userName password]
  (error "abstract method login")
  (values))
(fn UserEntityInterface.deleteWhere [self key value]
  (error "abstract method deleteWhere")
  (values))
(fn UserEntityInterface.insert [self values_jf]
  (error "abstract method insert")
  (values))
(fn UserEntityInterface.update [self userName updatedValues]
  (error "abstract method update")
  (values))
UserEntityInterface

