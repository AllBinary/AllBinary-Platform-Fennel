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
;; package org.allbinary.business.advertisement.area
(var AdvertisementAreaInterface {})
(tset package.loaded "org.allbinary.business.advertisement.area.AdvertisementAreaInterface" AdvertisementAreaInterface)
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
(var AdvertisementAreaConstraintsInterface (java_lazy "org.allbinary.business.advertisement.area.AdvertisementAreaConstraintsInterface"))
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
(set AdvertisementAreaInterface.__index AdvertisementAreaInterface)
(set AdvertisementAreaInterface.className "AdvertisementAreaInterface")
(set AdvertisementAreaInterface.javaClassName "org.allbinary.business.advertisement.area.AdvertisementAreaInterface")
(fn AdvertisementAreaInterface.getName [self]
  (error "abstract method getName")
  (values))
(fn AdvertisementAreaInterface.getStoreName [self]
  (error "abstract method getStoreName")
  (values))
(fn AdvertisementAreaInterface.getDescription [self]
  (error "abstract method getDescription")
  (values))
(fn AdvertisementAreaInterface.getConstraints [self]
  (error "abstract method getConstraints")
  (values))
(fn AdvertisementAreaInterface.getCampaign [self]
  (error "abstract method getCampaign")
  (values))
(fn AdvertisementAreaInterface.setName [self name]
  (error "abstract method setName")
  (values))
(fn AdvertisementAreaInterface.setStoreName [self storeName]
  (error "abstract method setStoreName")
  (values))
(fn AdvertisementAreaInterface.setDescription [self description]
  (error "abstract method setDescription")
  (values))
(fn AdvertisementAreaInterface.setConstraints [self advertisementConstraintsInterface]
  (error "abstract method setConstraints")
  (values))
(fn AdvertisementAreaInterface.setCampaign [self campaign]
  (error "abstract method setCampaign")
  (values))
AdvertisementAreaInterface

