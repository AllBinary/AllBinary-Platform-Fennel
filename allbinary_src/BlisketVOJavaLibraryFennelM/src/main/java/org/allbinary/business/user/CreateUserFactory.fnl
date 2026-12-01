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
;; package org.allbinary.business.user
(var CreateUserFactory {})
(tset package.loaded "org.allbinary.business.user.CreateUserFactory" CreateUserFactory)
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
(var UserRole (java_lazy "org.allbinary.business.user.role.UserRole"))
(var UserRoleB (java_lazy "org.allbinary.business.user.role.UserRoleB"))
(var UserRoleData (java_lazy "org.allbinary.business.user.role.UserRoleData"))
(var StringValidationUtil (java_lazy "org.allbinary.logic.string.StringValidationUtil"))
(var UserInterface (java_lazy "org.allbinary.business.user.UserInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set CreateUserFactory.__index CreateUserFactory)
(set CreateUserFactory.className "CreateUserFactory")
(set CreateUserFactory.javaClassName "org.allbinary.business.user.CreateUserFactory")
(fn CreateUserFactory._jinit [self]
  self)
(fn CreateUserFactory.new [...]
  (var self (setmetatable {} CreateUserFactory))
  (CreateUserFactory._jinit self ...)
  self)
(fn CreateUserFactory.getInstance [hashMap]
  (if (not (rawequal hashMap nil))
    (do
      (var roleString (hashMap:get (tostring UserRoleData.NAME)))
      (if (not (pick-values 1 (: (StringValidationUtil.getInstance) "isEmpty" roleString)))
        (do
          (var role (UserRoleB.getRole roleString))
          (: (role:getUserFactory) "getInstance" hashMap))
        (do
          (error ((. (require "java.lang.Exception") "new") "No Role Specified") 0)
          (values))))
    (do
      (error ((. (require "java.lang.Exception") "new") "Null HashMap") 0)
      (values))))
CreateUserFactory

