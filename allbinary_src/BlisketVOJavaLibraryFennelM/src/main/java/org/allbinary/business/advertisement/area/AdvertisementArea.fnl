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
(var AdvertisementArea {})
(tset package.loaded "org.allbinary.business.advertisement.area.AdvertisementArea" AdvertisementArea)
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
(var AdvertisementCampaignData (java_lazy "org.allbinary.business.advertisement.campaign.AdvertisementCampaignData"))
(var StoreFrontData (java_lazy "org.allbinary.business.context.modules.storefront.StoreFrontData"))
(var DomDocumentHelper (java_lazy "org.allbinary.data.tree.dom.document.DomDocumentHelper"))
(var Document (java_lazy "org.w3c.dom.Document"))
(var AdvertisementAreaInterface (require "org.allbinary.business.advertisement.area.AdvertisementAreaInterface"))
(var AdvertisementAreaConstraints (java_lazy "org.allbinary.business.advertisement.area.AdvertisementAreaConstraints"))
(var AdvertisementAreaConstraintsInterface (java_lazy "org.allbinary.business.advertisement.area.AdvertisementAreaConstraintsInterface"))
(var AdvertisementAreaData (java_lazy "org.allbinary.business.advertisement.area.AdvertisementAreaData"))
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
(set AdvertisementArea.__index AdvertisementArea)
(set AdvertisementArea.className "AdvertisementArea")
(set AdvertisementArea.javaClassName "org.allbinary.business.advertisement.area.AdvertisementArea")
(set AdvertisementArea.java_implements " AdvertisementAreaInterface ")
(do
  (set AdvertisementArea.java_interfaces (fn []
      [AdvertisementAreaInterface])))
(fn AdvertisementArea._init_fields [self]
  (if (= self.name_f nil)
    (do
      (set self.name_f nil)))
  (if (= self.storeName nil)
    (do
      (set self.storeName nil)))
  (if (= self.description nil)
    (do
      (set self.description nil)))
  (if (= self.advertisementAreaConstraintsInterface nil)
    (do
      (set self.advertisementAreaConstraintsInterface nil)))
  (if (= self.campaign nil)
    (do
      (set self.campaign nil))))
(fn AdvertisementArea._jinit [self hashMap]
  (AdvertisementArea._init_fields self)
  (set self.name_f (hashMap:get (. (AdvertisementAreaData.getInstance) "NAME")))
  (set self.storeName (hashMap:get (. (StoreFrontData.getInstance) "NAME")))
  (set self.description (hashMap:get (. (AdvertisementAreaData.getInstance) "DESCRIPTION")))
  (var constraintsDomString (hashMap:get (. (AdvertisementAreaData.getInstance) "CONSTRAINTS")))
  (var document (DomDocumentHelper.create constraintsDomString))
  (set self.advertisementAreaConstraintsInterface (AdvertisementAreaConstraints.new document))
  (set self.campaign (hashMap:get (. (AdvertisementCampaignData.getInstance) "NAME")))
  self)
(fn AdvertisementArea.new [...]
  (var self (setmetatable {} AdvertisementArea))
  (AdvertisementArea._jinit self ...)
  self)
(fn AdvertisementArea.getName [self]
  self.name_f)
(fn AdvertisementArea.getStoreName [self]
  self.storeName)
(fn AdvertisementArea.getDescription [self]
  self.description)
(fn AdvertisementArea.getConstraints [self]
  self.advertisementAreaConstraintsInterface)
(fn AdvertisementArea.getCampaign [self]
  self.campaign)
(fn AdvertisementArea.setName [self name]
  (set self.name_f name))
(fn AdvertisementArea.setStoreName [self storeName]
  (set self.storeName storeName))
(fn AdvertisementArea.setDescription [self description]
  (set self.description description))
(fn AdvertisementArea.setConstraints [self advertisementConstraintsInterface]
  (set self.advertisementAreaConstraintsInterface self.advertisementAreaConstraintsInterface))
(fn AdvertisementArea.setCampaign [self campaign]
  (set self.campaign campaign))
AdvertisementArea

