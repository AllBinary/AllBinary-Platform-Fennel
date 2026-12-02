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
;; package org.allbinary.business.advertisement
(var Advertisement {})
(tset package.loaded "org.allbinary.business.advertisement.Advertisement" Advertisement)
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
(var AdvertisementImageInterface (java_lazy "org.allbinary.business.advertisement.image.AdvertisementImageInterface"))
(var AdvertisementProductInterface (java_lazy "org.allbinary.business.advertisement.product.AdvertisementProductInterface"))
(var AdvertisementThumbnailInterface (java_lazy "org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var DisplayInBrowserContraintsInterface (java_lazy "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface"))
(var AdvertisementInterface (require "org.allbinary.business.advertisement.AdvertisementInterface"))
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
(set Advertisement.__index Advertisement)
(set Advertisement.className "Advertisement")
(set Advertisement.javaClassName "org.allbinary.business.advertisement.Advertisement")
(set Advertisement.java_implements " AdvertisementInterface ")
(do
  (set Advertisement.java_interfaces (fn []
      [AdvertisementInterface])))
(fn Advertisement._init_fields [self]
  (if (= self.artist nil)
    (do
      (set self.artist nil)))
  (if (= self.artistLink nil)
    (do
      (set self.artistLink nil)))
  (if (= self.title nil)
    (do
      (set self.title nil)))
  (if (= self.dateAdded nil)
    (do
      (set self.dateAdded nil)))
  (if (= self.directory nil)
    (do
      (set self.directory nil)))
  (if (= self.framedLink nil)
    (do
      (set self.framedLink nil)))
  (if (= self.rank nil)
    (do
      (set self.rank 0)))
  (if (= self.listPrice nil)
    (do
      (set self.listPrice nil)))
  (if (= self.ourPrice nil)
    (do
      (set self.ourPrice nil)))
  (if (= self.image nil)
    (do
      (set self.image nil)))
  (if (= self.product nil)
    (do
      (set self.product nil)))
  (if (= self.thumbnail nil)
    (do
      (set self.thumbnail nil)))
  (if (= self.displayInBrowserContraintsInterface nil)
    (do
      (set self.displayInBrowserContraintsInterface nil))))
(fn Advertisement._jinit [self]
  (Advertisement._init_fields self)
  (set self.displayInBrowserContraintsInterface nil)
  self)
(fn Advertisement.new [...]
  (var self (setmetatable {} Advertisement))
  (Advertisement._jinit self ...)
  self)
(fn Advertisement.getArtist [self]
  self.artist)
(fn Advertisement.setArtist [self artist]
  (set self.artist artist))
(fn Advertisement.getArtistLink [self]
  self.artistLink)
(fn Advertisement.setArtistLink [self artistLink]
  (set self.artistLink artistLink))
(fn Advertisement.getTitle [self]
  self.title)
(fn Advertisement.setTitle [self title]
  (set self.title title))
(fn Advertisement.getDateAdded [self]
  self.dateAdded)
(fn Advertisement.setDateAdded [self dateAdded]
  (set self.dateAdded dateAdded))
(fn Advertisement.getDirectory [self]
  self.directory)
(fn Advertisement.setDirectory [self directory]
  (set self.directory directory))
(fn Advertisement.getFramedLink [self]
  self.framedLink)
(fn Advertisement.setFramedLink [self framedLink]
  (set self.framedLink framedLink))
(fn Advertisement.getListPrice [self]
  self.listPrice)
(fn Advertisement.setListPrice [self listPrice]
  (set self.listPrice listPrice))
(fn Advertisement.getOurPrice [self]
  self.ourPrice)
(fn Advertisement.setOurPrice [self ourPrice]
  (set self.ourPrice ourPrice))
(fn Advertisement.getRank [self]
  self.rank)
(fn Advertisement.setRank [self rank]
  (set self.rank rank))
(fn Advertisement.getImage [self]
  self.image)
(fn Advertisement.setImage [self image]
  (set self.image image))
(fn Advertisement.getProduct [self]
  self.product)
(fn Advertisement.setProduct [self product]
  (set self.product product))
(fn Advertisement.getThumbnail [self]
  self.thumbnail)
(fn Advertisement.setThumbnail [self thumbnail]
  (set self.thumbnail thumbnail))
(fn Advertisement.getDisplayInBrowserContraintsInterface [self]
  self.displayInBrowserContraintsInterface)
Advertisement

