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
(var TransactionType {})
(tset package.loaded "org.allbinary.business.user.commerce.money.payment.types.TransactionType" TransactionType)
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
(set TransactionType.__index TransactionType)
(set TransactionType.className "TransactionType")
(set TransactionType.javaClassName "org.allbinary.business.user.commerce.money.payment.types.TransactionType")
(fn TransactionType._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil))))
(fn TransactionType._jinit [self name]
  (TransactionType._init_fields self)
  (set self.name_f name)
  self)
(fn TransactionType.new [...]
  (var self (setmetatable {} TransactionType))
  (TransactionType._jinit self ...)
  self)
(fn TransactionType.isEqual [self transactionType]
  (if (rawequal (or (or (and (< (tostring self) (tostring transactionType)) (- 1)) (and (> (tostring self) (tostring transactionType)) 1)) 0) 0)
    (do
      true)
    (do
      false)))
(fn TransactionType.toString [self]
  self.name_f)
(do
  (set TransactionType.__tostring (fn [self]
      (self:toString))))
TransactionType

