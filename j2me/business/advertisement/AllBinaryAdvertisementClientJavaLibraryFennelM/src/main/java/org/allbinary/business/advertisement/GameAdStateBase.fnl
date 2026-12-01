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
(var GameType (java_lazy "org.allbinary.game.GameType"))
(var GameState (java_lazy "org.allbinary.game.state.GameState"))
(var ForcedLogUtil (java_lazy "org.allbinary.logic.communication.log.ForcedLogUtil"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var EventStrings (java_lazy "org.allbinary.logic.util.event.EventStrings"))
(var AdConfiguration (java_lazy "org.allbinary.business.advertisement.AdConfiguration"))
(var Advertisements (java_lazy "org.allbinary.business.advertisement.Advertisements"))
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

