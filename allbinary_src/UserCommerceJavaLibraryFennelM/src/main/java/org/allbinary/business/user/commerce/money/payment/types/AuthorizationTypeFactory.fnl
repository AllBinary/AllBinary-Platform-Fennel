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
;; package org.allbinary.business.user.commerce.money.payment.types
(var AuthorizationTypeFactory {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.types.AuthorizationTypeFactory" AuthorizationTypeFactory)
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
(var AuthorizationType (java_lazy "org.allbinary.business.user.commerce.money.payment.types.AuthorizationType"))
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
(set AuthorizationTypeFactory.__index AuthorizationTypeFactory)
(set AuthorizationTypeFactory.className "AuthorizationTypeFactory")
(set AuthorizationTypeFactory.javaClassName "org.allbinary.business.user.commerce.money.payment.types.AuthorizationTypeFactory")
(fn AuthorizationTypeFactory._init_fields [self]
  (set self.NONE (AuthorizationType.new "None"))
  (set self.VOICE (AuthorizationType.new "Voice"))
  (set self.RETINAL (AuthorizationType.new "Retinal"))
  (set self.IMAGE (AuthorizationType.new "Image"))
  (set self.DNA (AuthorizationType.new "DNA"))
  (set self.PRINT (AuthorizationType.new "Print"))
  (set self.CHIP (AuthorizationType.new "Chip")))
(fn AuthorizationTypeFactory._jinit [self]
  (AuthorizationTypeFactory._init_fields self)
  self)
(fn AuthorizationTypeFactory.new []
  (AuthorizationTypeFactory._jinit (setmetatable {} AuthorizationTypeFactory)))
(fn AuthorizationTypeFactory.getInstance []
  AuthorizationTypeFactory.instance_f)
(set AuthorizationTypeFactory.instance_f (AuthorizationTypeFactory.new))
AuthorizationTypeFactory

