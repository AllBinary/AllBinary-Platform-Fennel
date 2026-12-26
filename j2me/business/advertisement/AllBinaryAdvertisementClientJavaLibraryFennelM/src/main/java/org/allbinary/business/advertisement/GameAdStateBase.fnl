;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
(var GameAdStateBase {})
(tset package.loaded "org.allbinary.business.advertisement.GameAdStateBase" GameAdStateBase)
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
(var GameType (java_lazy "org.allbinary.game.GameType"))
(var GameState (java_lazy "org.allbinary.game.state.GameState"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var AdConfiguration (java_lazy "org.allbinary.business.advertisement.AdConfiguration"))
(var Advertisements (java_lazy "org.allbinary.business.advertisement.Advertisements"))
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
(set GameAdStateBase.__index GameAdStateBase)
(set GameAdStateBase.className "GameAdStateBase")
(set GameAdStateBase.javaClassName "org.allbinary.business.advertisement.GameAdStateBase")
(fn GameAdStateBase._init_fields [self]
  (if (= self.adConfigurationP nil)
    (do
      (set self.adConfigurationP nil)))
  (set self.advertisementsP (Advertisements.new))
  (if (= self.okayToShowAdsP nil)
    (do
      (set self.okayToShowAdsP false))))
(fn GameAdStateBase._jinit [self adConfiguration]
  (GameAdStateBase._init_fields self)
  (set self.adConfigurationP adConfiguration)
  self)
(fn GameAdStateBase.new [...]
  (var self (setmetatable {} GameAdStateBase))
  (GameAdStateBase._jinit self ...)
  self)
(fn GameAdStateBase.initViewArray [self viewArray] nil)
(fn GameAdStateBase.onStart [self anyType]
  (self:init)
  (values))
(fn GameAdStateBase.init [self] nil)
(fn GameAdStateBase.isShowingAtLocation [self location]
  false)
(fn GameAdStateBase.isShowingAt [self]
  false)
(fn GameAdStateBase.show [self] nil)
(fn GameAdStateBase.hide [self] nil)
(fn GameAdStateBase.onEvent [self eventObject]
  (ForcedLogUtil.log (. (EventStrings.getInstance) "PERFORMANCE_MESSAGE") self)
  (values))
(fn GameAdStateBase.processAdState [self gameState gameType] nil)
(fn GameAdStateBase.processPageAdState [self] nil)
(fn GameAdStateBase.playingAdState [self] nil)
(fn GameAdStateBase.playingAdStateWH [self width height] nil)
(fn GameAdStateBase.notPlayingAdState [self] nil)
(fn GameAdStateBase.setGameIsReady [self gameIsReady] nil)
(fn GameAdStateBase.isGameIsReady [self]
  false)
(fn GameAdStateBase.getAdvertisements [self]
  self.advertisementsP)
(fn GameAdStateBase.getAdConfiguration [self]
  self.adConfigurationP)
(fn GameAdStateBase.isOkayToShowPageAd [self]
  false)
(fn GameAdStateBase.setOkayToShowAds [self okayToShowAds]
  (set self.okayToShowAdsP okayToShowAds))
(fn GameAdStateBase.isOkayToShowAds [self]
  self.okayToShowAdsP)
(fn GameAdStateBase.isEnabled [self]
  false)
GameAdStateBase

