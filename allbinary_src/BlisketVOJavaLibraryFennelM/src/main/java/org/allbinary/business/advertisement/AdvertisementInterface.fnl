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
(var AdvertisementInterface {})
(tset package.loaded "org.allbinary.business.advertisement.AdvertisementInterface" AdvertisementInterface)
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
(set AdvertisementInterface.__index AdvertisementInterface)
(set AdvertisementInterface.className "AdvertisementInterface")
(set AdvertisementInterface.javaClassName "org.allbinary.business.advertisement.AdvertisementInterface")
(fn AdvertisementInterface.getArtist [self]
  (error "abstract method getArtist")
  (values))
(fn AdvertisementInterface.getArtistLink [self]
  (error "abstract method getArtistLink")
  (values))
(fn AdvertisementInterface.getTitle [self]
  (error "abstract method getTitle")
  (values))
(fn AdvertisementInterface.getDateAdded [self]
  (error "abstract method getDateAdded")
  (values))
(fn AdvertisementInterface.getDirectory [self]
  (error "abstract method getDirectory")
  (values))
(fn AdvertisementInterface.getFramedLink [self]
  (error "abstract method getFramedLink")
  (values))
(fn AdvertisementInterface.getListPrice [self]
  (error "abstract method getListPrice")
  (values))
(fn AdvertisementInterface.getOurPrice [self]
  (error "abstract method getOurPrice")
  (values))
(fn AdvertisementInterface.getRank [self]
  (error "abstract method getRank")
  (values))
(fn AdvertisementInterface.getImage [self]
  (error "abstract method getImage")
  (values))
(fn AdvertisementInterface.getProduct [self]
  (error "abstract method getProduct")
  (values))
(fn AdvertisementInterface.getThumbnail [self]
  (error "abstract method getThumbnail")
  (values))
(fn AdvertisementInterface.getDisplayInBrowserContraintsInterface [self]
  (error "abstract method getDisplayInBrowserContraintsInterface")
  (values))
(fn AdvertisementInterface.setArtist [self artist]
  (error "abstract method setArtist")
  (values))
(fn AdvertisementInterface.setArtistLink [self artistLink]
  (error "abstract method setArtistLink")
  (values))
(fn AdvertisementInterface.setTitle [self title]
  (error "abstract method setTitle")
  (values))
(fn AdvertisementInterface.setDateAdded [self dateAdded]
  (error "abstract method setDateAdded")
  (values))
(fn AdvertisementInterface.setDirectory [self directory]
  (error "abstract method setDirectory")
  (values))
(fn AdvertisementInterface.setFramedLink [self framedLink]
  (error "abstract method setFramedLink")
  (values))
(fn AdvertisementInterface.setRank [self rank]
  (error "abstract method setRank")
  (values))
(fn AdvertisementInterface.setImage [self AdvertisementImageInterface]
  (error "abstract method setImage")
  (values))
(fn AdvertisementInterface.setProduct [self AdvertisementProductInterface]
  (error "abstract method setProduct")
  (values))
(fn AdvertisementInterface.setThumbnail [self AdvertisementThumbnailInterface]
  (error "abstract method setThumbnail")
  (values))
AdvertisementInterface

