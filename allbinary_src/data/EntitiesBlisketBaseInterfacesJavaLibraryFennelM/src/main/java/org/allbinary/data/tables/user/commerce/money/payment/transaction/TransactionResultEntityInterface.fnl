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
;; package org.allbinary.data.tables.user.commerce.money.payment.transaction
(var TransactionResultEntityInterface {})
(tset package.loaded "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityInterface" TransactionResultEntityInterface)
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
(var TransactionResultInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.gateway.transaction.TransactionResultInterface"))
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
(set TransactionResultEntityInterface.__index TransactionResultEntityInterface)
(set TransactionResultEntityInterface.className "TransactionResultEntityInterface")
(set TransactionResultEntityInterface.javaClassName "org.allbinary.data.tables.user.commerce.money.payment.transaction.TransactionResultEntityInterface")
(setmetatable TransactionResultEntityInterface {"__index" BasicDataTableInterface})
(do
  (set TransactionResultEntityInterface.java_interfaces (fn []
      [BasicDataTableInterface])))
(fn TransactionResultEntityInterface.getTransactionResultInterface [self orderNumber]
  (error "abstract method getTransactionResultInterface")
  (values))
(fn TransactionResultEntityInterface.remove [self userName orderNumber]
  (error "abstract method remove")
  (values))
(fn TransactionResultEntityInterface.add [self userName orderNumber resultInterface]
  (error "abstract method add")
  (values))
TransactionResultEntityInterface

