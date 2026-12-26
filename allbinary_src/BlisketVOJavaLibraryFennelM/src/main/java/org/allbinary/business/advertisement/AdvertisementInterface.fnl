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

