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
(var AdvertisementCampaigns {})
(tset package.loaded "org.allbinary.business.advertisement.campaign.AdvertisementCampaigns" AdvertisementCampaigns)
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
(var AdvertisementInterface (java_lazy "org.allbinary.business.advertisement.AdvertisementInterface"))
(var AdvertisementsInterface (java_lazy "org.allbinary.business.advertisement.AdvertisementsInterface"))
(var AdvertisementSearchInterface (java_lazy "org.allbinary.business.advertisement.search.AdvertisementSearchInterface"))
(var AdvertisementCampaignsInterface (require "org.allbinary.business.advertisement.campaign.AdvertisementCampaignsInterface"))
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
(set AdvertisementCampaigns.__index AdvertisementCampaigns)
(set AdvertisementCampaigns.className "AdvertisementCampaigns")
(set AdvertisementCampaigns.javaClassName "org.allbinary.business.advertisement.campaign.AdvertisementCampaigns")
(set AdvertisementCampaigns.java_implements " AdvertisementCampaignsInterface ")
(do
  (set AdvertisementCampaigns.java_interfaces (fn []
      [AdvertisementCampaignsInterface])))
(fn AdvertisementCampaigns._init_fields [self]
  (if (= self.advertisementsVector nil)
    (do
      (set self.advertisementsVector nil))))
(fn AdvertisementCampaigns._jinit [self vector]
  (AdvertisementCampaigns._init_fields self)
  (set self.advertisementsVector self.advertisementsVector)
  self)
(fn AdvertisementCampaigns.new [...]
  (var self (setmetatable {} AdvertisementCampaigns))
  (AdvertisementCampaigns._jinit self ...)
  self)
(fn AdvertisementCampaigns.add [self advertisementInterface]
  (self.advertisementsVector:add advertisementInterface)
  (values))
(fn AdvertisementCampaigns.get [self index]
  (self.advertisementsVector:get index))
(fn AdvertisementCampaigns.size [self]
  (self.advertisementsVector:size))
(fn AdvertisementCampaigns.isEnabled [self]
  true)
(fn AdvertisementCampaigns.search [self advertisementSearchInterface]
  nil)
AdvertisementCampaigns

