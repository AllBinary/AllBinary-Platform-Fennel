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
(var MyRandomFactory (java_lazy "org.allbinary.game.rand.MyRandomFactory"))
(var LockedUtil (java_lazy "org.allbinary.logic.system.security.licensing.LockedUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var AdvertisementProcessorInterface (java_lazy "org.allbinary.business.advertisement.AdvertisementProcessorInterface"))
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
(set Advertisements.__index Advertisements)
(set Advertisements.className "Advertisements")
(set Advertisements.javaClassName "org.allbinary.business.advertisement.Advertisements")
(fn Advertisements._init_fields [self]
  (set self.bannerList (BasicArrayListD.new))
  (set self.pageList (BasicArrayListD.new))
  (set self.myRandomFactory (MyRandomFactory.getInstance)))
(fn Advertisements._jinit [self]
  (Advertisements._init_fields self)
  self)
(fn Advertisements.new []
  (Advertisements._jinit (setmetatable {} Advertisements)))
(fn Advertisements.addPage [self advertisementProcessorInterface]
  (if (not (pick-values 1 (self.pageList:contains advertisementProcessorInterface)))
    (do
      (self.pageList:add advertisementProcessorInterface))))
(fn Advertisements.startRandomPage [self]
  (var size (self.pageList:size))
  (if (> size 0)
    (do
      (var random (self.myRandomFactory:getAbsoluteNextInt size))
      (var advertisementProcessorInterface (. self.pageList.objectArray (+ random 1)))
      (advertisementProcessorInterface:start))))
(fn Advertisements.processRandomPage [self]
  (if (: (LockedUtil.getInstance) "isLocked")
    (do
      (var size (self.pageList:size))
      (if (> size 0)
        (do
          (var random (self.myRandomFactory:getAbsoluteNextInt size))
          (var advertisementProcessorInterface (. self.pageList.objectArray (+ random 1)))
          (advertisementProcessorInterface:process))))))
(fn Advertisements.stopAllPage [self]
  (do
    (var index (self.pageList:size))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (var advertisementProcessorInterface (. self.pageList.objectArray (+ index 1)))
      (advertisementProcessorInterface:stop))))
(fn Advertisements.addBanner [self advertisementProcessorInterface]
  (if (not (pick-values 1 (self.bannerList:contains advertisementProcessorInterface)))
    (do
      (self.bannerList:add advertisementProcessorInterface))))
(fn Advertisements.startAll [self]
  (do
    (var index (self.bannerList:size))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (var advertisementProcessorInterface (. self.bannerList.objectArray (+ index 1)))
      (advertisementProcessorInterface:start))))
(fn Advertisements.stopAllBanner [self]
  (do
    (var index (self.bannerList:size))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (var advertisementProcessorInterface (. self.bannerList.objectArray (+ index 1)))
      (advertisementProcessorInterface:stop))))
(fn Advertisements.getBanner [self index]
  (var advertisementProcessorInterface (. self.bannerList.objectArray (+ index 1)))
  advertisementProcessorInterface)
(fn Advertisements.stopAll [self]
  (self:stopAllBanner)
  (self:stopAllPage)
  (values))
Advertisements

