;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
;; package org.allbinary.game.input
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var SelectedRTSLayersPlayerGameInput {})
(tset package.loaded "org.allbinary.game.input.SelectedRTSLayersPlayerGameInput" SelectedRTSLayersPlayerGameInput)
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
(var Canvas (java_lazy "javax.microedition.lcdui.Canvas"))
(var RTSGameStrings (java_lazy "org.allbinary.game.layer.RTSGameStrings"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var RTSLayerInfoPaintable (java_lazy "org.allbinary.game.layer.RTSLayerInfoPaintable"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var Capital (java_lazy "org.allbinary.game.layer.capital.Capital"))
(var DowngradeSound (java_lazy "org.allbinary.media.audio.DowngradeSound"))
(var UpgradeSound (java_lazy "org.allbinary.media.audio.UpgradeSound"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var GameNotificationEvent (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEvent"))
(var GameNotificationEventHandler (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEventHandler"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var Visitor (java_lazy "org.allbinary.logic.util.visitor.Visitor"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var ErrorSound (java_lazy "org.allbinary.media.audio.ErrorSound"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var PlayerGameInput (require "org.allbinary.game.input.PlayerGameInput"))
(var GameInputProcessor (java_lazy "org.allbinary.game.input.GameInputProcessor"))
(var GameInputProcessorUtil (java_lazy "org.allbinary.game.input.GameInputProcessorUtil"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var RTSPlayerGameInput (java_lazy "org.allbinary.game.input.RTSPlayerGameInput"))
(var SelectRTSLayerVisitorFactoryInterface (java_lazy "org.allbinary.game.input.SelectRTSLayerVisitorFactoryInterface"))
(var SelectedRTSLayersPlayerDowngradeGameInputProcessor (java_lazy "org.allbinary.game.input.SelectedRTSLayersPlayerDowngradeGameInputProcessor"))
(var SelectedRTSLayersPlayerUpgradeGameInputProcessor (java_lazy "org.allbinary.game.input.SelectedRTSLayersPlayerUpgradeGameInputProcessor"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_10 false)
  (var jf_val_10 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_12 jf_val_12
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_19 false)
        (var jf_val_19 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_20 false)
                (while (and (not (or jf_brk_20 jf_ret_19)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_19 true) (set jf_val_19 false)))
                      (when (not jf_ret_19)
                        (set jf_brk_20 true))))
                  (when (not (or jf_brk_20 jf_ret_19))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_19 jf_val_19
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set SelectedRTSLayersPlayerGameInput.__index SelectedRTSLayersPlayerGameInput)
(set SelectedRTSLayersPlayerGameInput.className "SelectedRTSLayersPlayerGameInput")
(set SelectedRTSLayersPlayerGameInput.javaClassName "org.allbinary.game.input.SelectedRTSLayersPlayerGameInput")
(setmetatable SelectedRTSLayersPlayerGameInput {"__index" PlayerGameInput})
(fn SelectedRTSLayersPlayerGameInput._init_fields [self]
  (set self.inputProcessorArray (java_new_array nil (. (InputFactory.getInstance) "MAX")))
  (if (= self.list_pSelectedRTSLayersPlayerGameInput nil)
    (do
      (set self.list_pSelectedRTSLayersPlayerGameInput nil)))
  (set self.isSingleKeyProcessing (or (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_REPEAT_PRESS")) (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_PRESS"))))
  (set self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput (BasicArrayListD.new))
  (set self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput (BasicArrayListD.new))
  (set self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (if (= self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput nil)
    (do
      (set self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput nil)))
  (if (= self.selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput nil)
    (do
      (set self.selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput nil)))
  (if (= self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput nil)
    (do
      (set self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput nil)))
  (if (= self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput nil)
    (do
      (set self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput nil)))
  (if (= self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput nil)
    (do
      (set self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput nil))))
(fn SelectedRTSLayersPlayerGameInput._jinit [self towerInfoPaintable rtsPlayerLayerInterface list_jf playerInputId selectRTSLayerVisitorFactoryInterface]
  (java_super_init PlayerGameInput self list_jf (BasicArrayListD.new) playerInputId)
  (SelectedRTSLayersPlayerGameInput._init_fields self)
  (self:initInputProcessors)
  (set self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput rtsPlayerLayerInterface)
  (set self.list_pSelectedRTSLayersPlayerGameInput list_jf)
  (set self.selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput (selectRTSLayerVisitorFactoryInterface:create self))
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (var basicColorFactory (BasicColorFactory.getInstance))
  (set self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "UPGRADE") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (set self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "NO_MONEY") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (set self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "DOWNGRADE") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  self)
(fn SelectedRTSLayersPlayerGameInput.new [...]
  (var self (setmetatable {} SelectedRTSLayersPlayerGameInput))
  (SelectedRTSLayersPlayerGameInput._jinit self ...)
  self)
(fn SelectedRTSLayersPlayerGameInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  (var geographicMapCompositeInterface allBinaryGameLayerManager)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (values))
(do
  (java_overload SelectedRTSLayersPlayerGameInput "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager")))) "ClassOrInterfaceType:AllBinaryGameLayerManager"))
(fn SelectedRTSLayersPlayerGameInput.isSelected [self rtsLayer]
  (if (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:contains rtsLayer)
    (do
      true)
    (do
      false)))
(do
  (java_overload SelectedRTSLayersPlayerGameInput "isSelected" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer")))) "ClassOrInterfaceType:RTSLayer"))
(fn SelectedRTSLayersPlayerGameInput.upgrade [self]
  (var anyChanged false)
  (for [index (- (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:size) 1) 0 (- 1)]
    (var rtsLayer (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:get index))
    (if (rtsLayer:isUpgradeable)
      (do
        (var capital (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput:getCapital))
        (var upgradeCost (rtsLayer:getUpgradeCost))
        (if (<= upgradeCost (capital:getTotalMoney))
          (do
            (set anyChanged true)
            (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput:add (UpgradeSound.getInstance))
            (rtsLayer:upgrade)
            (capital:removeMoney upgradeCost)
            (if (not (pick-values 1 (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput:implmentsArtificialIntelligenceCompositeInterface)))
              (do
                (: (GameNotificationEventHandler.getInstance) "fireEvent" self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput))))
          (do
            (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput:add (ErrorSound.getInstance))
            (if (not (pick-values 1 (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput:implmentsArtificialIntelligenceCompositeInterface)))
              (do
                (: (GameNotificationEventHandler.getInstance) "fireEvent" self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput))))))))
  (if anyChanged
    (do
      (var rtsPlayerGameInput (pick-values 1 (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput:getPlayerGameInput)))
      (rtsPlayerGameInput:updatePaintable))))
(java_overload SelectedRTSLayersPlayerGameInput "upgrade" 0 nil "")
(fn SelectedRTSLayersPlayerGameInput.downgrade [self]
  (var anyChanged false)
  (do
    (var index (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:size))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (var rtsLayer (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:get index))
      (if (rtsLayer:isDowngradeable)
        (do
          (set anyChanged true)
          (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput:add (DowngradeSound.getInstance))
          (var downgradeCost (rtsLayer:getDowngradeCost))
          (rtsLayer:downgrade)
          (var capital (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput:getCapital))
          (capital:addMoney downgradeCost)
          (if (not (pick-values 1 (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput:implmentsArtificialIntelligenceCompositeInterface)))
            (do
              (: (GameNotificationEventHandler.getInstance) "fireEvent" self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput)))))))
  (if anyChanged
    (do
      (var rtsPlayerGameInput (pick-values 1 (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput:getPlayerGameInput)))
      (rtsPlayerGameInput:updatePaintable))))
(java_overload SelectedRTSLayersPlayerGameInput "downgrade" 0 nil "")
(fn SelectedRTSLayersPlayerGameInput.initInputProcessors [self]
  (tset self.inputProcessorArray (+ Canvas.KEY_NUM1 1) (SelectedRTSLayersPlayerUpgradeGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.KEY_NUM3 1) (SelectedRTSLayersPlayerDowngradeGameInputProcessor.new self))
  (GameInputProcessorUtil.init self.inputProcessorArray)
  (values))
(java_overload SelectedRTSLayersPlayerGameInput "initInputProcessors" 0 nil "")
(fn SelectedRTSLayersPlayerGameInput.processInputKey [self key]
  (if (not (rawequal self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput nil))
    (do
      (: (. self.inputProcessorArray (+ key 1)) "processEvent" (AllBinaryGameLayerManager.getNullInstance) GameKeyEvent.NONE))))
(do
  (java_overload SelectedRTSLayersPlayerGameInput "processInputKey" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn SelectedRTSLayersPlayerGameInput.processInput [self layerManager]
  (var (try_ok try_error try_value) (pcall (fn []
      (var size (self.list_pSelectedRTSLayersPlayerGameInput:size))
      (var key 0)
      (for [index 0 (- size 1)]
        (var gameKeyEvent (self.list_pSelectedRTSLayersPlayerGameInput:get index))
        (set key (gameKeyEvent:getKey))
        (self:processInputKey key))
      (if self.isSingleKeyProcessing
        (do
          (self:clear))
        (do
          (self:update))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.gameInputStrings.PROCESS_INPUT e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload SelectedRTSLayersPlayerGameInput "processInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn SelectedRTSLayersPlayerGameInput.getSelectedBasicArrayList [self]
  self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput)
(java_overload SelectedRTSLayersPlayerGameInput "getSelectedBasicArrayList" 0 nil "")
(fn SelectedRTSLayersPlayerGameInput.addSelectedRTSLayer [self selectedLayer]
  (set self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (if (rawequal selectedLayer (CollidableDestroyableDamageableLayer.getNullInstance))
    (do
      (self:deselectAll)
      (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:clear))
    (do
      (if (not (pick-values 1 (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:contains selectedLayer)))
        (do
          (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:add selectedLayer)))))
  (set self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))
(do
  (java_overload SelectedRTSLayersPlayerGameInput "addSelectedRTSLayer" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer")))) "ClassOrInterfaceType:RTSLayer"))
(fn SelectedRTSLayersPlayerGameInput.setSelectedRTSLayer [self selectedLayer]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Selected Layer: ")
  (if (not (rawequal selectedLayer nil))
    (do
      (stringBuffer:append (selectedLayer:getName))))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "setSelectedRTSLayer")
  (set self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (self.selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput:visit selectedLayer)
  (self:deselectAll)
  (if (> (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:size) 0)
    (do
      (: (self:getPreSelectedRTSLayersList) "clear")
      (var tempList (self:getPreSelectedRTSLayersList))
      (set self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput)
      (set self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput tempList)
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Preselected: ") "append" ((. (require "allbinary_java") "to_string") self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))) self "setSelectedRTSLayer")))
  (if (not (rawequal selectedLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
    (do
      (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:add selectedLayer)))
  (set self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))
(do
  (java_overload SelectedRTSLayersPlayerGameInput "setSelectedRTSLayer" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer")))) "ClassOrInterfaceType:CollidableDestroyableDamageableLayer"))
(fn SelectedRTSLayersPlayerGameInput.getLastSelectedRtsLayer [self]
  (if (self:isAnyRTSLayerSelected)
    (do
      (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:get (- (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:size) 1)))
    (do
      (CollidableDestroyableDamageableLayer.getNullInstance))))
(java_overload SelectedRTSLayersPlayerGameInput "getLastSelectedRtsLayer" 0 nil "")
(fn SelectedRTSLayersPlayerGameInput.selectAllPreselected [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Select all Preselected: ")
  (stringBuffer:append ((. (require "allbinary_java") "to_string") self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "selectAllPreselected")
  (for [index (- (self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:size) 1) 0 (- 1)]
    (var rtsLayer (self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:get index))
    (rtsLayer:select)))
(java_overload SelectedRTSLayersPlayerGameInput "selectAllPreselected" 0 nil "")
(fn SelectedRTSLayersPlayerGameInput.deselectAllPreselected [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Deselect all Preselected: ")
  (stringBuffer:append ((. (require "allbinary_java") "to_string") self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") stringBuffer) self "deselectAllPreselected")
  (for [index (- (self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:size) 1) 0 (- 1)]
    (var rtsLayer (self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:get index))
    (rtsLayer:deselect))
  (self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:clear)
  (values))
(java_overload SelectedRTSLayersPlayerGameInput "deselectAllPreselected" 0 nil "")
(fn SelectedRTSLayersPlayerGameInput.deselectAll [self]
  (for [index (- (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:size) 1) 0 (- 1)]
    (var rtsLayer (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:get index))
    (rtsLayer:deselect)))
(java_overload SelectedRTSLayersPlayerGameInput "deselectAll" 0 nil "")
(fn SelectedRTSLayersPlayerGameInput.isAnyRTSLayerSelected [self]
  (if (rawequal (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput:size) 0)
    (do
      false)
    (do
      true)))
(java_overload SelectedRTSLayersPlayerGameInput "isAnyRTSLayerSelected" 0 nil "")
(fn SelectedRTSLayersPlayerGameInput.getPaintSelectedRTSLayersList [self]
  self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput)
(java_overload SelectedRTSLayersPlayerGameInput "getPaintSelectedRTSLayersList" 0 nil "")
(fn SelectedRTSLayersPlayerGameInput.getPreSelectedRTSLayersList [self]
  self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput)
(java_overload SelectedRTSLayersPlayerGameInput "getPreSelectedRTSLayersList" 0 nil "")
SelectedRTSLayersPlayerGameInput

