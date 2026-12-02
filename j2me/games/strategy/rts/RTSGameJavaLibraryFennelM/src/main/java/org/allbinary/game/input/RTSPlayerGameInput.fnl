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
(var RTSPlayerGameInput {})
(tset package.loaded "org.allbinary.game.input.RTSPlayerGameInput" RTSPlayerGameInput)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var RTSFormInput (java_lazy "org.allbinary.game.input.form.RTSFormInput"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var RTSLayerInfoPaintable (java_lazy "org.allbinary.game.layer.RTSLayerInfoPaintable"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var NullRTSFormInputFactory (java_lazy "org.allbinary.game.input.form.NullRTSFormInputFactory"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var NullRTSLayer (java_lazy "org.allbinary.game.layer.NullRTSLayer"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var DisplayChangeEvent (java_lazy "org.allbinary.graphics.displayable.event.DisplayChangeEvent"))
(var MotionGestureEvent (java_lazy "org.allbinary.input.motion.gesture.observer.MotionGestureEvent"))
(var AllBinaryLayer (java_lazy "org.allbinary.layer.AllBinaryLayer"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var SecondaryPlayerQueueFactory (java_lazy "org.allbinary.media.audio.SecondaryPlayerQueueFactory"))
(var SelectSound (java_lazy "org.allbinary.media.audio.SelectSound"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var SimpleGeographicMapCellPositionFactory (java_lazy "org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var PlayerGameInput (require "org.allbinary.game.input.PlayerGameInput"))
(var GameInputProcessor (java_lazy "org.allbinary.game.input.GameInputProcessor"))
(var GameInputProcessorUtil (java_lazy "org.allbinary.game.input.GameInputProcessorUtil"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var LayerPositionFinderInterface (java_lazy "org.allbinary.game.input.LayerPositionFinderInterface"))
(var RTSPlayerFireGameInputProcessor (java_lazy "org.allbinary.game.input.RTSPlayerFireGameInputProcessor"))
(var RTSPlayerLeftGameInputProcessor (java_lazy "org.allbinary.game.input.RTSPlayerLeftGameInputProcessor"))
(var RTSPlayerRightGameInputProcessor (java_lazy "org.allbinary.game.input.RTSPlayerRightGameInputProcessor"))
(var ScrollMapPlayerGameInput (java_lazy "org.allbinary.game.input.ScrollMapPlayerGameInput"))
(var SelectRTSLayerVisitorFactoryInterface (java_lazy "org.allbinary.game.input.SelectRTSLayerVisitorFactoryInterface"))
(var SelectedRTSLayersPlayerGameInput (java_lazy "org.allbinary.game.input.SelectedRTSLayersPlayerGameInput"))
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
(set RTSPlayerGameInput.__index RTSPlayerGameInput)
(set RTSPlayerGameInput.className "RTSPlayerGameInput")
(set RTSPlayerGameInput.javaClassName "org.allbinary.game.input.RTSPlayerGameInput")
(setmetatable RTSPlayerGameInput {"__index" PlayerGameInput})
(fn RTSPlayerGameInput._init_fields [self]
  (set self.inputProcessorArray (java_new_array nil (. (InputFactory.getInstance) "MAX")))
  (set self.removeInputProcessorArray (java_new_array nil (. (InputFactory.getInstance) "MAX")))
  (if (= self.inputList nil)
    (do
      (set self.inputList nil)))
  (set self.isSingleKeyProcessing (or (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_REPEAT_PRESS")) (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_PRESS"))))
  (if (= self.gameCanvas nil)
    (do
      (set self.gameCanvas nil)))
  (set self.motionGestureInputList (BasicArrayListD.new))
  (if (= self.scrollPlayerGameInput nil)
    (do
      (set self.scrollPlayerGameInput nil)))
  (if (= self.selectedRTSLayerPlayerGameInput nil)
    (do
      (set self.selectedRTSLayerPlayerGameInput nil)))
  (if (= self.towerInfoPaintable nil)
    (do
      (set self.towerInfoPaintable nil)))
  (if (= self.rtsPlayerLayerInterface nil)
    (do
      (set self.rtsPlayerLayerInterface nil)))
  (if (= self.layerPositionFinderInterface nil)
    (do
      (set self.layerPositionFinderInterface nil)))
  (set self.selectedRtsFormInput (NullRTSFormInputFactory.getInstance)))
(fn RTSPlayerGameInput._jinit [self gameCanvas inputList playerInputId towerInfoPaintable rtsPlayerLayerInterface layerPositionFinderInterface selectRTSLayerVisitorFactoryInterface]
  (java_super_init PlayerGameInput self inputList (BasicArrayListD.new) playerInputId)
  (RTSPlayerGameInput._init_fields self)
  (self:initInputProcessors)
  (set self.gameCanvas gameCanvas)
  (set self.inputList inputList)
  (set self.towerInfoPaintable towerInfoPaintable)
  (set self.rtsPlayerLayerInterface rtsPlayerLayerInterface)
  (set self.selectedRTSLayerPlayerGameInput (SelectedRTSLayersPlayerGameInput.new (self:getRTSLayerInfoPaintable) (self:getRtsPlayerLayerInterface) self.inputList playerInputId selectRTSLayerVisitorFactoryInterface))
  (if (not (rawequal self.rtsPlayerLayerInterface NullRTSLayer.NULL_RTS_LAYER))
    (do
      (self:setSelectedRtsFormInput (self.rtsPlayerLayerInterface:getRTSFormInput))))
  (var geographicMapCompositeInterface (self.gameCanvas:getLayerManager))
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (set self.scrollPlayerGameInput (ScrollMapPlayerGameInput.new geographicMapInterface self.inputList playerInputId))
  (set self.layerPositionFinderInterface layerPositionFinderInterface)
  self)
(fn RTSPlayerGameInput.new [...]
  (var self (setmetatable {} RTSPlayerGameInput))
  (RTSPlayerGameInput._jinit self ...)
  self)
(fn RTSPlayerGameInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  (self.selectedRTSLayerPlayerGameInput:setAllBinaryGameLayerManager allBinaryGameLayerManager)
  (if (not (rawequal self.selectedRtsFormInput (NullRTSFormInputFactory.getInstance)))
    (do
      (self.selectedRtsFormInput:setAllBinaryGameLayerManager allBinaryGameLayerManager))))
(do
  (java_overload RTSPlayerGameInput "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))))))
(fn RTSPlayerGameInput.onDisplayChangeEvent [self displayChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "onDisplayChangeEvent")
      (: (self:getRTSLayerInfoPaintable) "update")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "onDisplayChangeEvent" e))))
(do
  (java_overload RTSPlayerGameInput "onDisplayChangeEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DisplayChangeEvent"))))))
(fn RTSPlayerGameInput.left [self]
  (: (self.rtsPlayerLayerInterface:getCurrentScrollSelectionForm) "processInputKey" Canvas.LEFT)
  (values))
(java_overload RTSPlayerGameInput "left" 0)
(fn RTSPlayerGameInput.right [self]
  (: (self.rtsPlayerLayerInterface:getCurrentScrollSelectionForm) "processInputKey" Canvas.RIGHT)
  (values))
(java_overload RTSPlayerGameInput "right" 0)
(fn RTSPlayerGameInput.initInputProcessors [self]
  (tset self.inputProcessorArray (+ Canvas.LEFT 1) (RTSPlayerLeftGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.KEY_NUM0 1) (. self.inputProcessorArray (+ Canvas.LEFT 1)))
  (tset self.inputProcessorArray (+ Canvas.RIGHT 1) (RTSPlayerRightGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.KEY_POUND 1) (. self.inputProcessorArray (+ Canvas.RIGHT 1)))
  (tset self.removeInputProcessorArray (+ Canvas.KEY_NUM1 1) (RTSPlayerFireGameInputProcessor.new self))
  (tset self.removeInputProcessorArray (+ Canvas.KEY_NUM3 1) (. self.removeInputProcessorArray (+ Canvas.KEY_NUM1 1)))
  (tset self.removeInputProcessorArray (+ Canvas.KEY_NUM3 1) (. self.removeInputProcessorArray (+ Canvas.KEY_NUM1 1)))
  (tset self.removeInputProcessorArray (+ Canvas.LEFT 1) (. self.removeInputProcessorArray (+ Canvas.KEY_NUM1 1)))
  (tset self.removeInputProcessorArray (+ Canvas.RIGHT 1) (. self.removeInputProcessorArray (+ Canvas.KEY_NUM1 1)))
  (tset self.removeInputProcessorArray (+ Canvas.KEY_NUM0 1) (. self.removeInputProcessorArray (+ Canvas.KEY_NUM1 1)))
  (tset self.removeInputProcessorArray (+ Canvas.KEY_POUND 1) (. self.removeInputProcessorArray (+ Canvas.KEY_NUM1 1)))
  (GameInputProcessorUtil.init self.inputProcessorArray)
  (GameInputProcessorUtil.init self.removeInputProcessorArray)
  (values))
(java_overload RTSPlayerGameInput "initInputProcessors" 0)
(fn RTSPlayerGameInput.processInput [self layerManager]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:processMotionInput layerManager)
      (var size (self.inputList:size))
      (var key 0)
      (for [index 0 (- size 1)]
        (var gameKeyEvent (self.inputList:get index))
        (set key (gameKeyEvent:getKey))
        (: (self:getScrollPlayerGameInput) "processInputKey" key)
        (: (self:getSelectedBuildingPlayerGameInput) "processInputKey" key)
        (: (. self.inputProcessorArray (+ key 1)) "processEvent" layerManager gameKeyEvent)
        (: (. self.removeInputProcessorArray (+ key 1)) "processEvent" layerManager gameKeyEvent))
      (if (self:isIsSingleKeyProcessing)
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
  (java_overload RTSPlayerGameInput "processInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn RTSPlayerGameInput.processMotionInput [self layerManager] nil)
(do
  (java_overload RTSPlayerGameInput "processMotionInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn RTSPlayerGameInput.select [self motionGestureEvent]
  (var point (motionGestureEvent:getCurrentPoint))
  (var geographicMapCompositeInterface (self.gameCanvas:getLayerManager))
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (var allBinaryTiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (var x (+ (point:getX) (allBinaryTiledLayer:getXP)))
  (var y (+ (point:getY) (allBinaryTiledLayer:getYP)))
  (var geographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow x y))
  (if (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (: (SecondaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
      (var layer (self.layerPositionFinderInterface:getLayerInterface geographicMapCellPosition))
      (if (rawequal layer AllBinaryLayer.NULL_ALLBINARY_LAYER)
        (do
          (set layer (CollidableDestroyableDamageableLayer.getNullInstance)))
        (do
          (set geographicMapCellPosition (geographicMapInterface:getCellPositionAtXY (layer:getXP) (layer:getYP)))))
      (var foundRTSLayer layer)
      (self:setSelectedRTSLayer foundRTSLayer geographicMapCellPosition))
    (do
      (var commonLabels (CommonLabels.getInstance))
      (self.logUtil:putF (tostring (: (: (: (: (: (StringMaker.new) "append" "Off Of Map -") "append" commonLabels.WIDTH_LABEL) "appendint" (java_int (allBinaryTiledLayer:getWidth))) "append" commonLabels.HEIGHT_LABEL) "appendint" (java_int (allBinaryTiledLayer:getHeight)))) self "select"))))
(do
  (java_overload RTSPlayerGameInput "select" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MotionGestureEvent"))))))
(fn RTSPlayerGameInput.setSelectedRTSLayer [self rtsLayer geographicMapCellPosition]
  (: (self:getSelectedBuildingPlayerGameInput) "setSelectedRTSLayer" rtsLayer)
  (values))
(do
  (java_overload RTSPlayerGameInput "setSelectedRTSLayer" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))))))
(fn RTSPlayerGameInput.paint [self graphics]
  (var geographicMapCellPosition (: (self:getSelectedRtsFormInput) "getSelectedGeographicCellPosition"))
  (var geographicMapCompositeInterface (self.gameCanvas:getLayerManager))
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (var allBinaryTiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (graphics:setColor ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "GREEN") "intValue"))
  (var list_jf (: (self:getSelectedBuildingPlayerGameInput) "getPaintSelectedRTSLayersList"))
  (var width 0)
  (var height 0)
  (if (> (list_jf:size) 0)
    (do
      (for [index (- (list_jf:size) 1) 0 (- 1)]
        (var rtsLayer (list_jf:get index))
        (set width (rtsLayer:getWidth))
        (set height (rtsLayer:getHeight))
        (graphics:drawRect (- (rtsLayer:getXP) (allBinaryTiledLayer:getXP)) (- (rtsLayer:getYP) (allBinaryTiledLayer:getYP)) width height))) (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (var point (geographicMapCellPosition:getPoint))
      (set width (allBinaryTiledLayer:getCellWidth))
      (set height (allBinaryTiledLayer:getCellHeight))
      (graphics:drawRect (- (point:getX) (allBinaryTiledLayer:getXP)) (- (point:getY) (allBinaryTiledLayer:getYP)) width height))))
(do
  (java_overload RTSPlayerGameInput "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn RTSPlayerGameInput.updatePaintable [self] nil)
(java_overload RTSPlayerGameInput "updatePaintable" 0)
(fn RTSPlayerGameInput.getSelectedBuildingPlayerGameInput [self]
  self.selectedRTSLayerPlayerGameInput)
(java_overload RTSPlayerGameInput "getSelectedBuildingPlayerGameInput" 0)
(fn RTSPlayerGameInput.getSelectedRtsFormInput [self]
  self.selectedRtsFormInput)
(java_overload RTSPlayerGameInput "getSelectedRtsFormInput" 0)
(fn RTSPlayerGameInput.setSelectedRtsFormInput [self selectedRtsFormInput]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "RTSFormInput: ") "append" (: (StringUtil.getInstance) "toString" selectedRtsFormInput))) self "setSelectedRtsFormInput")
  (set self.selectedRtsFormInput selectedRtsFormInput))
(do
  (java_overload RTSPlayerGameInput "setSelectedRtsFormInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSFormInput"))))))
(fn RTSPlayerGameInput.getRtsPlayerLayerInterface [self]
  self.rtsPlayerLayerInterface)
(java_overload RTSPlayerGameInput "getRtsPlayerLayerInterface" 0)
(fn RTSPlayerGameInput.getRTSLayerInfoPaintable [self]
  self.towerInfoPaintable)
(java_overload RTSPlayerGameInput "getRTSLayerInfoPaintable" 0)
(fn RTSPlayerGameInput.getMotionGestureInputList [self]
  self.motionGestureInputList)
(java_overload RTSPlayerGameInput "getMotionGestureInputList" 0)
(fn RTSPlayerGameInput.getGameCanvas [self]
  self.gameCanvas)
(java_overload RTSPlayerGameInput "getGameCanvas" 0)
(fn RTSPlayerGameInput.isIsSingleKeyProcessing [self]
  self.isSingleKeyProcessing)
(java_overload RTSPlayerGameInput "isIsSingleKeyProcessing" 0)
(fn RTSPlayerGameInput.getScrollPlayerGameInput [self]
  self.scrollPlayerGameInput)
(java_overload RTSPlayerGameInput "getScrollPlayerGameInput" 0)
RTSPlayerGameInput

