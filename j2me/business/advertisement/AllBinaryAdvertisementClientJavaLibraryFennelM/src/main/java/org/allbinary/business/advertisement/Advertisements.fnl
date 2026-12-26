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
(var Advertisements {})
(tset package.loaded "org.allbinary.business.advertisement.Advertisements" Advertisements)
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
(var MyRandomFactory (java_lazy "org.allbinary.game.rand.MyRandomFactory"))
(var LockedUtil (java_lazy "org.allbinary.logic.system.security.licensing.LockedUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AdvertisementProcessorInterface (java_lazy "org.allbinary.business.advertisement.AdvertisementProcessorInterface"))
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
(set Advertisements.__index Advertisements)
(set Advertisements.className "Advertisements")
(set Advertisements.javaClassName "org.allbinary.business.advertisement.Advertisements")
(fn Advertisements._init_fields [self]
  (set self.bannerList_pAdvertisements (BasicArrayListD.new))
  (set self.pageList_pAdvertisements (BasicArrayListD.new))
  (set self.myRandomFactory_pAdvertisements (MyRandomFactory.getInstance)))
(fn Advertisements._jinit [self]
  (Advertisements._init_fields self)
  self)
(fn Advertisements.new []
  (Advertisements._jinit (setmetatable {} Advertisements)))
(fn Advertisements.addPage [self advertisementProcessorInterface]
  (if (not (pick-values 1 (self.pageList_pAdvertisements:contains advertisementProcessorInterface)))
    (do
      (self.pageList_pAdvertisements:add advertisementProcessorInterface))))
(fn Advertisements.startRandomPage [self]
  (var size (self.pageList_pAdvertisements:size))
  (if (> size 0)
    (do
      (var random (self.myRandomFactory_pAdvertisements:getAbsoluteNextInt size))
      (var advertisementProcessorInterface (. self.pageList_pAdvertisements.objectArray (+ random 1)))
      (advertisementProcessorInterface:start))))
(fn Advertisements.processRandomPage [self]
  (if (: (LockedUtil.getInstance) "isLocked")
    (do
      (var size (self.pageList_pAdvertisements:size))
      (if (> size 0)
        (do
          (var random (self.myRandomFactory_pAdvertisements:getAbsoluteNextInt size))
          (var advertisementProcessorInterface (. self.pageList_pAdvertisements.objectArray (+ random 1)))
          (advertisementProcessorInterface:process))))))
(fn Advertisements.stopAllPage [self]
  (do
    (var index (self.pageList_pAdvertisements:size))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (var advertisementProcessorInterface (. self.pageList_pAdvertisements.objectArray (+ index 1)))
      (advertisementProcessorInterface:stop))))
(fn Advertisements.addBanner [self advertisementProcessorInterface]
  (if (not (pick-values 1 (self.bannerList_pAdvertisements:contains advertisementProcessorInterface)))
    (do
      (self.bannerList_pAdvertisements:add advertisementProcessorInterface))))
(fn Advertisements.startAll [self]
  (do
    (var index (self.bannerList_pAdvertisements:size))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (var advertisementProcessorInterface (. self.bannerList_pAdvertisements.objectArray (+ index 1)))
      (advertisementProcessorInterface:start))))
(fn Advertisements.stopAllBanner [self]
  (do
    (var index (self.bannerList_pAdvertisements:size))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (var advertisementProcessorInterface (. self.bannerList_pAdvertisements.objectArray (+ index 1)))
      (advertisementProcessorInterface:stop))))
(fn Advertisements.getBanner [self index]
  (var advertisementProcessorInterface (. self.bannerList_pAdvertisements.objectArray (+ index 1)))
  advertisementProcessorInterface)
(fn Advertisements.stopAll [self]
  (self:stopAllBanner)
  (self:stopAllPage)
  (values))
Advertisements

