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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(set AdvertisementArea.__index AdvertisementArea)
(set AdvertisementArea.className "AdvertisementArea")
(set AdvertisementArea.javaClassName "org.allbinary.business.advertisement.area.AdvertisementArea")
(set AdvertisementArea.java_implements " AdvertisementAreaInterface ")
(do
  (set AdvertisementArea.java_interfaces (fn []
      [AdvertisementAreaInterface])))
(fn AdvertisementArea._init_fields [self]
  (if (= self.name_f_pAdvertisementArea nil)
    (do
      (set self.name_f_pAdvertisementArea nil)))
  (if (= self.storeName_pAdvertisementArea nil)
    (do
      (set self.storeName_pAdvertisementArea nil)))
  (if (= self.description_pAdvertisementArea nil)
    (do
      (set self.description_pAdvertisementArea nil)))
  (if (= self.advertisementAreaConstraintsInterface_pAdvertisementArea nil)
    (do
      (set self.advertisementAreaConstraintsInterface_pAdvertisementArea nil)))
  (if (= self.campaign_pAdvertisementArea nil)
    (do
      (set self.campaign_pAdvertisementArea nil))))
(fn AdvertisementArea._jinit [self hashMap]
  (AdvertisementArea._init_fields self)
  (set self.name_f_pAdvertisementArea (hashMap:get (. (AdvertisementAreaData.getInstance) "NAME")))
  (set self.storeName_pAdvertisementArea (hashMap:get (. (StoreFrontData.getInstance) "NAME")))
  (set self.description_pAdvertisementArea (hashMap:get (. (AdvertisementAreaData.getInstance) "DESCRIPTION")))
  (var constraintsDomString (hashMap:get (. (AdvertisementAreaData.getInstance) "CONSTRAINTS")))
  (var document (DomDocumentHelper.create constraintsDomString))
  (set self.advertisementAreaConstraintsInterface_pAdvertisementArea (AdvertisementAreaConstraints.new document))
  (set self.campaign_pAdvertisementArea (hashMap:get (. (AdvertisementCampaignData.getInstance) "NAME")))
  self)
(fn AdvertisementArea.new [...]
  (var self (setmetatable {} AdvertisementArea))
  (AdvertisementArea._jinit self ...)
  self)
(fn AdvertisementArea.getName [self]
  self.name_f_pAdvertisementArea)
(fn AdvertisementArea.getStoreName [self]
  self.storeName_pAdvertisementArea)
(fn AdvertisementArea.getDescription [self]
  self.description_pAdvertisementArea)
(fn AdvertisementArea.getConstraints [self]
  self.advertisementAreaConstraintsInterface_pAdvertisementArea)
(fn AdvertisementArea.getCampaign [self]
  self.campaign_pAdvertisementArea)
(fn AdvertisementArea.setName [self name]
  (set self.name_f_pAdvertisementArea name))
(fn AdvertisementArea.setStoreName [self storeName]
  (set self.storeName_pAdvertisementArea storeName))
(fn AdvertisementArea.setDescription [self description]
  (set self.description_pAdvertisementArea description))
(fn AdvertisementArea.setConstraints [self advertisementConstraintsInterface]
  (set self.advertisementAreaConstraintsInterface_pAdvertisementArea self.advertisementAreaConstraintsInterface_pAdvertisementArea))
(fn AdvertisementArea.setCampaign [self campaign]
  (set self.campaign_pAdvertisementArea campaign))
AdvertisementArea

