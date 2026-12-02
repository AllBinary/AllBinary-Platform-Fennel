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
;; package org.allbinary.business.advertisement.product
(var AdvertisementProduct {})
(tset package.loaded "org.allbinary.business.advertisement.product.AdvertisementProduct" AdvertisementProduct)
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
(var TwoDimensionalConstraintInterface (java_lazy "org.allbinary.logic.control.contraints.size.TwoDimensionalConstraintInterface"))
(var AdvertisementProductInterface (require "org.allbinary.business.advertisement.product.AdvertisementProductInterface"))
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
(set AdvertisementProduct.__index AdvertisementProduct)
(set AdvertisementProduct.className "AdvertisementProduct")
(set AdvertisementProduct.javaClassName "org.allbinary.business.advertisement.product.AdvertisementProduct")
(set AdvertisementProduct.java_implements " AdvertisementProductInterface ")
(do
  (set AdvertisementProduct.java_interfaces (fn []
      [AdvertisementProductInterface])))
(fn AdvertisementProduct._init_fields [self]
  (if (= self.type nil)
    (do
      (set self.type nil)))
  (if (= self.link nil)
    (do
      (set self.link nil)))
  (if (= self.number nil)
    (do
      (set self.number 0)))
  (if (= self.constraint nil)
    (do
      (set self.constraint nil))))
(fn AdvertisementProduct._jinit [self]
  (AdvertisementProduct._init_fields self)
  self)
(fn AdvertisementProduct.new [...]
  (var self (setmetatable {} AdvertisementProduct))
  (AdvertisementProduct._jinit self ...)
  self)
(fn AdvertisementProduct.getType [self]
  self.type)
(fn AdvertisementProduct.getLink [self]
  self.link)
(fn AdvertisementProduct.getNumber [self]
  self.number)
(fn AdvertisementProduct.getTwoDimensionalConstraint [self]
  self.constraint)
AdvertisementProduct

