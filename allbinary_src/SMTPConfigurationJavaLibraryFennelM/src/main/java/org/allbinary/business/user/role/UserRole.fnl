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
(var UserRole {})
(tset package.loaded "org.allbinary.business.user.role.UserRole" UserRole)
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
(var Serializable (java_lazy "java.io.Serializable"))
(var UserFactoryInterface (java_lazy "org.allbinary.business.user.UserFactoryInterface"))
(var BasicUserRole (java_lazy "org.allbinary.business.user.role.BasicUserRole"))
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
(set UserRole.__index UserRole)
(set UserRole.className "UserRole")
(set UserRole.javaClassName "org.allbinary.business.user.role.UserRole")
(set UserRole.java_implements " Serializable ")
(do
  (set UserRole.java_interfaces (fn []
      [Serializable])))
(fn UserRole._init_fields [self]
  (if (= self.basicUserRole nil)
    (do
      (set self.basicUserRole nil)))
  (if (= self.userFactoryInterface nil)
    (do
      (set self.userFactoryInterface nil))))
(fn UserRole._jinit [self aBasicUserRole aUserFactoryInterface]
  (UserRole._init_fields self)
  (set self.basicUserRole aBasicUserRole)
  (set self.userFactoryInterface aUserFactoryInterface)
  self)
(fn UserRole.new [...]
  (var self (setmetatable {} UserRole))
  (UserRole._jinit self ...)
  self)
(fn UserRole.toString [self]
  (tostring self.basicUserRole))
(do
  (set UserRole.__tostring (fn [self]
      (self:toString))))
(fn UserRole.getBasicUserRole [self]
  self.basicUserRole)
(fn UserRole.getUserFactory [self]
  self.userFactoryInterface)
(fn UserRole.getSessionTimeout [self]
  (self.basicUserRole:getSessionTimeout))
(fn UserRole.getSessionInactivityTimeout [self]
  (self.basicUserRole:getSessionInactivityTimeout))
UserRole

