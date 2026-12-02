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
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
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
(set SelectedRTSLayersPlayerGameInput.__index SelectedRTSLayersPlayerGameInput)
(set SelectedRTSLayersPlayerGameInput.className "SelectedRTSLayersPlayerGameInput")
(set SelectedRTSLayersPlayerGameInput.javaClassName "org.allbinary.game.input.SelectedRTSLayersPlayerGameInput")
(setmetatable SelectedRTSLayersPlayerGameInput {"__index" PlayerGameInput})
(fn SelectedRTSLayersPlayerGameInput._init_fields [self]
  (set self.inputProcessorArray (java_new_array nil (. (InputFactory.getInstance) "MAX")))
  (if (= (. self "list") nil)
    (do
      (tset self "list" nil)))
  (set self.isSingleKeyProcessing (or (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_REPEAT_PRESS")) (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_PRESS"))))
  (set self.selectedRTSLayersList (BasicArrayListD.new))
  (set self.preSelectedRTSLayersList (BasicArrayListD.new))
  (set self.paintSelectedRTSLayersList (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (if (= self.rtsPlayerLayerInterface nil)
    (do
      (set self.rtsPlayerLayerInterface nil)))
  (if (= self.selectRTSLayerVisitorInterface nil)
    (do
      (set self.selectRTSLayerVisitorInterface nil)))
  (if (= self.upgradeGameNotificationEvent nil)
    (do
      (set self.upgradeGameNotificationEvent nil)))
  (if (= self.noMoneyGameNotificationEvent nil)
    (do
      (set self.noMoneyGameNotificationEvent nil)))
  (if (= self.downgradeGameNotificationEvent nil)
    (do
      (set self.downgradeGameNotificationEvent nil))))
(fn SelectedRTSLayersPlayerGameInput._jinit [self towerInfoPaintable rtsPlayerLayerInterface list_jf playerInputId selectRTSLayerVisitorFactoryInterface]
  (java_super_init PlayerGameInput self list_jf (BasicArrayListD.new) playerInputId)
  (SelectedRTSLayersPlayerGameInput._init_fields self)
  (self:initInputProcessors)
  (set self.rtsPlayerLayerInterface rtsPlayerLayerInterface)
  (tset self "list" list_jf)
  (set self.selectRTSLayerVisitorInterface (selectRTSLayerVisitorFactoryInterface:create self))
  (var smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
  (var basicColorFactory (BasicColorFactory.getInstance))
  (set self.upgradeGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "UPGRADE") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (set self.noMoneyGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "NO_MONEY") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (set self.downgradeGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "DOWNGRADE") (smallIntegerSingletonFactory:getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  self)
(fn SelectedRTSLayersPlayerGameInput.new [...]
  (var self (setmetatable {} SelectedRTSLayersPlayerGameInput))
  (SelectedRTSLayersPlayerGameInput._jinit self ...)
  self)
(fn SelectedRTSLayersPlayerGameInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  (var geographicMapCompositeInterface allBinaryGameLayerManager)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (self.upgradeGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.noMoneyGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (self.downgradeGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (values))
(do
  (java_overload SelectedRTSLayersPlayerGameInput "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))))))
(fn SelectedRTSLayersPlayerGameInput.isSelected [self rtsLayer]
  (if (self.selectedRTSLayersList:contains rtsLayer)
    (do
      true)
    (do
      false)))
(do
  (java_overload SelectedRTSLayersPlayerGameInput "isSelected" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))))))
(fn SelectedRTSLayersPlayerGameInput.upgrade [self]
  (var anyChanged false)
  (for [index (- (self.selectedRTSLayersList:size) 1) 0 (- 1)]
    (var rtsLayer (self.selectedRTSLayersList:get index))
    (if (rtsLayer:isUpgradeable)
      (do
        (var capital (self.rtsPlayerLayerInterface:getCapital))
        (var upgradeCost (rtsLayer:getUpgradeCost))
        (if (<= upgradeCost (capital:getTotalMoney))
          (do
            (set anyChanged true)
            (self.rtsPlayerLayerInterface:add (UpgradeSound.getInstance))
            (rtsLayer:upgrade)
            (capital:removeMoney upgradeCost)
            (if (not (pick-values 1 (self.rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
              (do
                (: (GameNotificationEventHandler.getInstance) "fireEvent" self.upgradeGameNotificationEvent))))
          (do
            (self.rtsPlayerLayerInterface:add (ErrorSound.getInstance))
            (if (not (pick-values 1 (self.rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
              (do
                (: (GameNotificationEventHandler.getInstance) "fireEvent" self.noMoneyGameNotificationEvent))))))))
  (if anyChanged
    (do
      (var rtsPlayerGameInput (pick-values 1 (self.rtsPlayerLayerInterface:getPlayerGameInput)))
      (rtsPlayerGameInput:updatePaintable))))
(java_overload SelectedRTSLayersPlayerGameInput "upgrade" 0)
(fn SelectedRTSLayersPlayerGameInput.downgrade [self]
  (var anyChanged false)
  (do
    (var index (self.selectedRTSLayersList:size))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (var rtsLayer (self.selectedRTSLayersList:get index))
      (if (rtsLayer:isDowngradeable)
        (do
          (set anyChanged true)
          (self.rtsPlayerLayerInterface:add (DowngradeSound.getInstance))
          (var downgradeCost (rtsLayer:getDowngradeCost))
          (rtsLayer:downgrade)
          (var capital (self.rtsPlayerLayerInterface:getCapital))
          (capital:addMoney downgradeCost)
          (if (not (pick-values 1 (self.rtsPlayerLayerInterface:implmentsArtificialIntelligenceCompositeInterface)))
            (do
              (: (GameNotificationEventHandler.getInstance) "fireEvent" self.downgradeGameNotificationEvent)))))))
  (if anyChanged
    (do
      (var rtsPlayerGameInput (pick-values 1 (self.rtsPlayerLayerInterface:getPlayerGameInput)))
      (rtsPlayerGameInput:updatePaintable))))
(java_overload SelectedRTSLayersPlayerGameInput "downgrade" 0)
(fn SelectedRTSLayersPlayerGameInput.initInputProcessors [self]
  (tset self.inputProcessorArray (+ Canvas.KEY_NUM1 1) (SelectedRTSLayersPlayerUpgradeGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.KEY_NUM3 1) (SelectedRTSLayersPlayerDowngradeGameInputProcessor.new self))
  (GameInputProcessorUtil.init self.inputProcessorArray)
  (values))
(java_overload SelectedRTSLayersPlayerGameInput "initInputProcessors" 0)
(fn SelectedRTSLayersPlayerGameInput.processInputKey [self key]
  (if (not (rawequal self.selectedRTSLayersList nil))
    (do
      (: (. self.inputProcessorArray (+ key 1)) "processEvent" (AllBinaryGameLayerManager.getNullInstance) GameKeyEvent.NONE))))
(do
  (java_overload SelectedRTSLayersPlayerGameInput "processInputKey" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn SelectedRTSLayersPlayerGameInput.processInput [self layerManager]
  (var (try_ok try_error try_value) (pcall (fn []
      (var size (: (. self "list") "size"))
      (var key 0)
      (for [index 0 (- size 1)]
        (var gameKeyEvent (: (. self "list") "get" index))
        (set key (gameKeyEvent:getKey))
        (self:processInputKey key))
      (if self.isSingleKeyProcessing
        (do
          (self:clear))
        (do
          (self:update))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.gameInputStrings.PROCESS_INPUT e))))
(do
  (java_overload SelectedRTSLayersPlayerGameInput "processInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn SelectedRTSLayersPlayerGameInput.getSelectedBasicArrayList [self]
  self.selectedRTSLayersList)
(java_overload SelectedRTSLayersPlayerGameInput "getSelectedBasicArrayList" 0)
(fn SelectedRTSLayersPlayerGameInput.addSelectedRTSLayer [self selectedLayer]
  (set self.paintSelectedRTSLayersList (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (if (rawequal selectedLayer (CollidableDestroyableDamageableLayer.getNullInstance))
    (do
      (self:deselectAll)
      (self.selectedRTSLayersList:clear))
    (do
      (if (not (pick-values 1 (self.selectedRTSLayersList:contains selectedLayer)))
        (do
          (self.selectedRTSLayersList:add selectedLayer)))))
  (set self.paintSelectedRTSLayersList self.selectedRTSLayersList))
(do
  (java_overload SelectedRTSLayersPlayerGameInput "addSelectedRTSLayer" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))))))
(fn SelectedRTSLayersPlayerGameInput.setSelectedRTSLayer [self selectedLayer]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Selected Layer: ")
  (if (not (rawequal selectedLayer nil))
    (do
      (stringBuffer:append (selectedLayer:getName))))
  (self.logUtil:putF (tostring stringBuffer) self "setSelectedRTSLayer")
  (set self.paintSelectedRTSLayersList (: (BasicArrayListUtil.getInstance) "getImmutableInstance"))
  (self.selectRTSLayerVisitorInterface:visit selectedLayer)
  (self:deselectAll)
  (if (> (self.selectedRTSLayersList:size) 0)
    (do
      (: (self:getPreSelectedRTSLayersList) "clear")
      (var tempList (self:getPreSelectedRTSLayersList))
      (set self.preSelectedRTSLayersList self.selectedRTSLayersList)
      (set self.selectedRTSLayersList tempList)
      (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Preselected: ") "append" (tostring self.preSelectedRTSLayersList))) self "setSelectedRTSLayer")))
  (if (not (rawequal selectedLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
    (do
      (self.selectedRTSLayersList:add selectedLayer)))
  (set self.paintSelectedRTSLayersList self.selectedRTSLayersList))
(do
  (java_overload SelectedRTSLayersPlayerGameInput "setSelectedRTSLayer" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))))))
(fn SelectedRTSLayersPlayerGameInput.getLastSelectedRtsLayer [self]
  (if (self:isAnyRTSLayerSelected)
    (do
      (self.selectedRTSLayersList:get (- (self.selectedRTSLayersList:size) 1)))
    (do
      (CollidableDestroyableDamageableLayer.getNullInstance))))
(java_overload SelectedRTSLayersPlayerGameInput "getLastSelectedRtsLayer" 0)
(fn SelectedRTSLayersPlayerGameInput.selectAllPreselected [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Select all Preselected: ")
  (stringBuffer:append (tostring self.preSelectedRTSLayersList))
  (self.logUtil:putF (tostring stringBuffer) self "selectAllPreselected")
  (for [index (- (self.preSelectedRTSLayersList:size) 1) 0 (- 1)]
    (var rtsLayer (self.preSelectedRTSLayersList:get index))
    (rtsLayer:select)))
(java_overload SelectedRTSLayersPlayerGameInput "selectAllPreselected" 0)
(fn SelectedRTSLayersPlayerGameInput.deselectAllPreselected [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "Deselect all Preselected: ")
  (stringBuffer:append (tostring self.preSelectedRTSLayersList))
  (self.logUtil:putF (tostring stringBuffer) self "deselectAllPreselected")
  (for [index (- (self.preSelectedRTSLayersList:size) 1) 0 (- 1)]
    (var rtsLayer (self.preSelectedRTSLayersList:get index))
    (rtsLayer:deselect))
  (self.preSelectedRTSLayersList:clear)
  (values))
(java_overload SelectedRTSLayersPlayerGameInput "deselectAllPreselected" 0)
(fn SelectedRTSLayersPlayerGameInput.deselectAll [self]
  (for [index (- (self.selectedRTSLayersList:size) 1) 0 (- 1)]
    (var rtsLayer (self.selectedRTSLayersList:get index))
    (rtsLayer:deselect)))
(java_overload SelectedRTSLayersPlayerGameInput "deselectAll" 0)
(fn SelectedRTSLayersPlayerGameInput.isAnyRTSLayerSelected [self]
  (if (rawequal (self.selectedRTSLayersList:size) 0)
    (do
      false)
    (do
      true)))
(java_overload SelectedRTSLayersPlayerGameInput "isAnyRTSLayerSelected" 0)
(fn SelectedRTSLayersPlayerGameInput.getPaintSelectedRTSLayersList [self]
  self.paintSelectedRTSLayersList)
(java_overload SelectedRTSLayersPlayerGameInput "getPaintSelectedRTSLayersList" 0)
(fn SelectedRTSLayersPlayerGameInput.getPreSelectedRTSLayersList [self]
  self.preSelectedRTSLayersList)
(java_overload SelectedRTSLayersPlayerGameInput "getPreSelectedRTSLayersList" 0)
SelectedRTSLayersPlayerGameInput

