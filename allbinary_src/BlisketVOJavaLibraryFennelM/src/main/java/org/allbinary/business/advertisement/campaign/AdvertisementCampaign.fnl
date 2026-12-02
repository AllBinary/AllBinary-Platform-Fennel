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
;; package org.allbinary.business.advertisement.campaign
(var AdvertisementCampaign {})
(tset package.loaded "org.allbinary.business.advertisement.campaign.AdvertisementCampaign" AdvertisementCampaign)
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
(var DynamicObjectData (java_lazy "org.allbinary.business.DynamicObjectData"))
(var AdvertisementsInterface (java_lazy "org.allbinary.business.advertisement.AdvertisementsInterface"))
(var AdvertisementSearchInterface (java_lazy "org.allbinary.business.advertisement.search.AdvertisementSearchInterface"))
(var AdvertisementCampaignInterface (require "org.allbinary.business.advertisement.campaign.AdvertisementCampaignInterface"))
(var AdvertisementCampaignData (java_lazy "org.allbinary.business.advertisement.campaign.AdvertisementCampaignData"))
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
(set AdvertisementCampaign.__index AdvertisementCampaign)
(set AdvertisementCampaign.className "AdvertisementCampaign")
(set AdvertisementCampaign.javaClassName "org.allbinary.business.advertisement.campaign.AdvertisementCampaign")
(set AdvertisementCampaign.java_implements " AdvertisementCampaignInterface ")
(do
  (set AdvertisementCampaign.java_interfaces (fn []
      [AdvertisementCampaignInterface])))
(fn AdvertisementCampaign._init_fields [self]
  (if (= self.hashMap nil)
    (do
      (set self.hashMap nil))))
(fn AdvertisementCampaign._jinit [self hashMap]
  (AdvertisementCampaign._init_fields self)
  (set self.hashMap hashMap)
  self)
(fn AdvertisementCampaign.new [...]
  (var self (setmetatable {} AdvertisementCampaign))
  (AdvertisementCampaign._jinit self ...)
  self)
(fn AdvertisementCampaign.getComponent [self]
  nil)
(fn AdvertisementCampaign.getName [self]
  (self.hashMap:get (. (AdvertisementCampaignData.getInstance) "NAME")))
(fn AdvertisementCampaign.setComponentName [self name]
  (self.hashMap:put DynamicObjectData.NAME name)
  (values))
(fn AdvertisementCampaign.setName [self name]
  (self.hashMap:put (. (AdvertisementCampaignData.getInstance) "NAME") name)
  (values))
(fn AdvertisementCampaign.search [self advertisementSearchInterface]
  nil)
AdvertisementCampaign

