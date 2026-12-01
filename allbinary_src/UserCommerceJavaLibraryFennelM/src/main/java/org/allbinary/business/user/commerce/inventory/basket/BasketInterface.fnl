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
;; package org.allbinary.business.user.commerce.inventory.basket
(var BasketInterface {})
(tset package.loaded "org.allbinary.business.user.commerce.inventory.basket.BasketInterface" BasketInterface)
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
(var Set (java_lazy "java.util.Set"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var MoneyException (java_lazy "org.allbinary.business.user.commerce.money.MoneyException"))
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
(set BasketInterface.__index BasketInterface)
(set BasketInterface.className "BasketInterface")
(set BasketInterface.javaClassName "org.allbinary.business.user.commerce.inventory.basket.BasketInterface")
(fn BasketInterface.addItem [self id num]
  (error "abstract method addItem")
  (values))
(fn BasketInterface.removeItem [self id]
  (error "abstract method removeItem")
  (values))
(fn BasketInterface.adjustItem [self id num]
  (error "abstract method adjustItem")
  (values))
(fn BasketInterface.getTotalWeight [self]
  (error "abstract method getTotalWeight")
  (values))
(fn BasketInterface.getNumberOfItems [self]
  (error "abstract method getNumberOfItems")
  (values))
(fn BasketInterface.getIds [self]
  (error "abstract method getIds")
  (values))
(fn BasketInterface.getItems [self]
  (error "abstract method getItems")
  (values))
(fn BasketInterface.getNumberOf [self product]
  (error "abstract method getNumberOf")
  (values))
(fn BasketInterface.getSubTotal [self]
  (error "abstract method getSubTotal")
  (values))
BasketInterface

