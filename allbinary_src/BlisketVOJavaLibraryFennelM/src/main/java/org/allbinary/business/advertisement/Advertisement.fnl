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
(var AdvertisementImageInterface (java_lazy "org.allbinary.business.advertisement.image.AdvertisementImageInterface"))
(var AdvertisementProductInterface (java_lazy "org.allbinary.business.advertisement.product.AdvertisementProductInterface"))
(var AdvertisementThumbnailInterface (java_lazy "org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface"))
(var Money (java_lazy "org.allbinary.business.user.commerce.money.Money"))
(var DisplayInBrowserContraintsInterface (java_lazy "org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface"))
(var AdvertisementInterface (require "org.allbinary.business.advertisement.AdvertisementInterface"))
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
(set Advertisement.__index Advertisement)
(set Advertisement.className "Advertisement")
(set Advertisement.javaClassName "org.allbinary.business.advertisement.Advertisement")
(set Advertisement.java_implements " AdvertisementInterface ")
(do
  (set Advertisement.java_interfaces (fn []
      [AdvertisementInterface])))
(fn Advertisement._init_fields [self]
  (if (= self.artist_pAdvertisement nil)
    (do
      (set self.artist_pAdvertisement nil)))
  (if (= self.artistLink_pAdvertisement nil)
    (do
      (set self.artistLink_pAdvertisement nil)))
  (if (= self.title_pAdvertisement nil)
    (do
      (set self.title_pAdvertisement nil)))
  (if (= self.dateAdded_pAdvertisement nil)
    (do
      (set self.dateAdded_pAdvertisement nil)))
  (if (= self.directory_pAdvertisement nil)
    (do
      (set self.directory_pAdvertisement nil)))
  (if (= self.framedLink_pAdvertisement nil)
    (do
      (set self.framedLink_pAdvertisement nil)))
  (if (= self.rank_pAdvertisement nil)
    (do
      (set self.rank_pAdvertisement 0)))
  (if (= self.listPrice_pAdvertisement nil)
    (do
      (set self.listPrice_pAdvertisement nil)))
  (if (= self.ourPrice_pAdvertisement nil)
    (do
      (set self.ourPrice_pAdvertisement nil)))
  (if (= self.image_pAdvertisement nil)
    (do
      (set self.image_pAdvertisement nil)))
  (if (= self.product_pAdvertisement nil)
    (do
      (set self.product_pAdvertisement nil)))
  (if (= self.thumbnail_pAdvertisement nil)
    (do
      (set self.thumbnail_pAdvertisement nil)))
  (if (= self.displayInBrowserContraintsInterface_pAdvertisement nil)
    (do
      (set self.displayInBrowserContraintsInterface_pAdvertisement nil))))
(fn Advertisement._jinit [self]
  (Advertisement._init_fields self)
  (set self.displayInBrowserContraintsInterface_pAdvertisement nil)
  self)
(fn Advertisement.new [...]
  (var self (setmetatable {} Advertisement))
  (Advertisement._jinit self ...)
  self)
(fn Advertisement.getArtist [self]
  self.artist_pAdvertisement)
(fn Advertisement.setArtist [self artist]
  (set self.artist_pAdvertisement artist))
(fn Advertisement.getArtistLink [self]
  self.artistLink_pAdvertisement)
(fn Advertisement.setArtistLink [self artistLink]
  (set self.artistLink_pAdvertisement artistLink))
(fn Advertisement.getTitle [self]
  self.title_pAdvertisement)
(fn Advertisement.setTitle [self title]
  (set self.title_pAdvertisement title))
(fn Advertisement.getDateAdded [self]
  self.dateAdded_pAdvertisement)
(fn Advertisement.setDateAdded [self dateAdded]
  (set self.dateAdded_pAdvertisement dateAdded))
(fn Advertisement.getDirectory [self]
  self.directory_pAdvertisement)
(fn Advertisement.setDirectory [self directory]
  (set self.directory_pAdvertisement directory))
(fn Advertisement.getFramedLink [self]
  self.framedLink_pAdvertisement)
(fn Advertisement.setFramedLink [self framedLink]
  (set self.framedLink_pAdvertisement framedLink))
(fn Advertisement.getListPrice [self]
  self.listPrice_pAdvertisement)
(fn Advertisement.setListPrice [self listPrice]
  (set self.listPrice_pAdvertisement listPrice))
(fn Advertisement.getOurPrice [self]
  self.ourPrice_pAdvertisement)
(fn Advertisement.setOurPrice [self ourPrice]
  (set self.ourPrice_pAdvertisement ourPrice))
(fn Advertisement.getRank [self]
  self.rank_pAdvertisement)
(fn Advertisement.setRank [self rank]
  (set self.rank_pAdvertisement rank))
(fn Advertisement.getImage [self]
  self.image_pAdvertisement)
(fn Advertisement.setImage [self image]
  (set self.image_pAdvertisement image))
(fn Advertisement.getProduct [self]
  self.product_pAdvertisement)
(fn Advertisement.setProduct [self product]
  (set self.product_pAdvertisement product))
(fn Advertisement.getThumbnail [self]
  self.thumbnail_pAdvertisement)
(fn Advertisement.setThumbnail [self thumbnail]
  (set self.thumbnail_pAdvertisement thumbnail))
(fn Advertisement.getDisplayInBrowserContraintsInterface [self]
  self.displayInBrowserContraintsInterface_pAdvertisement)
Advertisement

