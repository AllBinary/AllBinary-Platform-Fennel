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
;; package org.allbinary.data.tables.user.commerce.money.payment
(var PaymentEntityInterface {})
(tset package.loaded "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityInterface" PaymentEntityInterface)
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
(var PaymentInterface (java_lazy "org.allbinary.business.user.commerce.money.payment.PaymentInterface"))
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
(set PaymentEntityInterface.__index PaymentEntityInterface)
(set PaymentEntityInterface.className "PaymentEntityInterface")
(set PaymentEntityInterface.javaClassName "org.allbinary.data.tables.user.commerce.money.payment.PaymentEntityInterface")
(setmetatable PaymentEntityInterface {"__index" BasicDataTableInterface})
(do
  (set PaymentEntityInterface.java_interfaces (fn []
      [BasicDataTableInterface])))
(fn PaymentEntityInterface.getLastId [self userName]
  (error "abstract method getLastId")
  (values))
(fn PaymentEntityInterface.setDefault [self userName index]
  (error "abstract method setDefault")
  (values))
(fn PaymentEntityInterface.getDefault [self userName]
  (error "abstract method getDefault")
  (values))
(fn PaymentEntityInterface.get [self userName]
  (error "abstract method get")
  (values))
(fn PaymentEntityInterface.add [self userName paymentInterface]
  (error "abstract method add")
  (values))
(fn PaymentEntityInterface.remove [self userName index]
  (error "abstract method remove")
  (values))
(fn PaymentEntityInterface.insert [self values_jf]
  (error "abstract method insert")
  (values))
PaymentEntityInterface

