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
(set RTSPlayerGameInput.__index RTSPlayerGameInput)
(set RTSPlayerGameInput.className "RTSPlayerGameInput")
(set RTSPlayerGameInput.javaClassName "org.allbinary.game.input.RTSPlayerGameInput")
(setmetatable RTSPlayerGameInput {"__index" PlayerGameInput})
(fn RTSPlayerGameInput._init_fields [self]
  (set self.inputProcessorArray (java_new_array nil (. (InputFactory.getInstance) "MAX")))
  (set self.removeInputProcessorArray (java_new_array nil (. (InputFactory.getInstance) "MAX")))
  (if (= self.inputList_pRTSPlayerGameInput nil)
    (do
      (set self.inputList_pRTSPlayerGameInput nil)))
  (set self.isSingleKeyProcessing_pRTSPlayerGameInput (or (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_REPEAT_PRESS")) (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_PRESS"))))
  (if (= self.gameCanvas_pRTSPlayerGameInput nil)
    (do
      (set self.gameCanvas_pRTSPlayerGameInput nil)))
  (set self.motionGestureInputList_pRTSPlayerGameInput (BasicArrayListD.new))
  (if (= self.scrollPlayerGameInput_pRTSPlayerGameInput nil)
    (do
      (set self.scrollPlayerGameInput_pRTSPlayerGameInput nil)))
  (if (= self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput nil)
    (do
      (set self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput nil)))
  (if (= self.towerInfoPaintable_pRTSPlayerGameInput nil)
    (do
      (set self.towerInfoPaintable_pRTSPlayerGameInput nil)))
  (if (= self.rtsPlayerLayerInterface_pRTSPlayerGameInput nil)
    (do
      (set self.rtsPlayerLayerInterface_pRTSPlayerGameInput nil)))
  (if (= self.layerPositionFinderInterface_pRTSPlayerGameInput nil)
    (do
      (set self.layerPositionFinderInterface_pRTSPlayerGameInput nil)))
  (set self.selectedRtsFormInput_pRTSPlayerGameInput (NullRTSFormInputFactory.getInstance)))
(fn RTSPlayerGameInput._jinit [self gameCanvas inputList playerInputId towerInfoPaintable rtsPlayerLayerInterface layerPositionFinderInterface selectRTSLayerVisitorFactoryInterface]
  (java_super_init PlayerGameInput self inputList (BasicArrayListD.new) playerInputId)
  (RTSPlayerGameInput._init_fields self)
  (self:initInputProcessors)
  (set self.gameCanvas_pRTSPlayerGameInput gameCanvas)
  (set self.inputList_pRTSPlayerGameInput inputList)
  (set self.towerInfoPaintable_pRTSPlayerGameInput towerInfoPaintable)
  (set self.rtsPlayerLayerInterface_pRTSPlayerGameInput rtsPlayerLayerInterface)
  (set self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput (SelectedRTSLayersPlayerGameInput.new (self:getRTSLayerInfoPaintable) (self:getRtsPlayerLayerInterface) self.inputList_pRTSPlayerGameInput playerInputId selectRTSLayerVisitorFactoryInterface))
  (if (not (rawequal self.rtsPlayerLayerInterface_pRTSPlayerGameInput NullRTSLayer.NULL_RTS_LAYER))
    (do
      (self:setSelectedRtsFormInput (self.rtsPlayerLayerInterface_pRTSPlayerGameInput:getRTSFormInput))))
  (var geographicMapCompositeInterface (self.gameCanvas_pRTSPlayerGameInput:getLayerManager))
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (set self.scrollPlayerGameInput_pRTSPlayerGameInput (ScrollMapPlayerGameInput.new geographicMapInterface self.inputList_pRTSPlayerGameInput playerInputId))
  (set self.layerPositionFinderInterface_pRTSPlayerGameInput layerPositionFinderInterface)
  self)
(fn RTSPlayerGameInput.new [...]
  (var self (setmetatable {} RTSPlayerGameInput))
  (RTSPlayerGameInput._jinit self ...)
  self)
(fn RTSPlayerGameInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  (self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput:setAllBinaryGameLayerManager allBinaryGameLayerManager)
  (if (not (rawequal self.selectedRtsFormInput_pRTSPlayerGameInput (NullRTSFormInputFactory.getInstance)))
    (do
      (self.selectedRtsFormInput_pRTSPlayerGameInput:setAllBinaryGameLayerManager allBinaryGameLayerManager))))
(do
  (java_overload RTSPlayerGameInput "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager")))) "ClassOrInterfaceType:AllBinaryGameLayerManager"))
(fn RTSPlayerGameInput.onDisplayChangeEvent [self displayChangeEvent]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self "onDisplayChangeEvent")
      (: (self:getRTSLayerInfoPaintable) "update")
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "onDisplayChangeEvent" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload RTSPlayerGameInput "onDisplayChangeEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "DisplayChangeEvent")))) "ClassOrInterfaceType:DisplayChangeEvent"))
(fn RTSPlayerGameInput.left [self]
  (: (self.rtsPlayerLayerInterface_pRTSPlayerGameInput:getCurrentScrollSelectionForm) "processInputKey" Canvas.LEFT)
  (values))
(java_overload RTSPlayerGameInput "left" 0 nil "")
(fn RTSPlayerGameInput.right [self]
  (: (self.rtsPlayerLayerInterface_pRTSPlayerGameInput:getCurrentScrollSelectionForm) "processInputKey" Canvas.RIGHT)
  (values))
(java_overload RTSPlayerGameInput "right" 0 nil "")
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
(java_overload RTSPlayerGameInput "initInputProcessors" 0 nil "")
(fn RTSPlayerGameInput.processInput [self layerManager]
  (var (try_ok try_error try_value) (pcall (fn []
      (self:processMotionInput layerManager)
      (var size (self.inputList_pRTSPlayerGameInput:size))
      (var key 0)
      (for [index 0 (- size 1)]
        (var gameKeyEvent (self.inputList_pRTSPlayerGameInput:get index))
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
  (java_overload RTSPlayerGameInput "processInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn RTSPlayerGameInput.processMotionInput [self layerManager] nil)
(do
  (java_overload RTSPlayerGameInput "processMotionInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn RTSPlayerGameInput.select [self motionGestureEvent]
  (var point (motionGestureEvent:getCurrentPoint))
  (var geographicMapCompositeInterface (self.gameCanvas_pRTSPlayerGameInput:getLayerManager))
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (var allBinaryTiledLayer (geographicMapInterface:getAllBinaryTiledLayer))
  (var x (- (band (+ (+ (point:getX) (allBinaryTiledLayer:getXP)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var y (- (band (+ (+ (point:getY) (allBinaryTiledLayer:getYP)) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var geographicMapCellPosition (geographicMapInterface:getCellPositionAtXYNoThrow x y))
  (if (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (: (SecondaryPlayerQueueFactory.getInstance) "add" (SelectSound.getInstance))
      (var layer (self.layerPositionFinderInterface_pRTSPlayerGameInput:getLayerInterface geographicMapCellPosition))
      (if (rawequal layer AllBinaryLayer.NULL_ALLBINARY_LAYER)
        (do
          (set layer (CollidableDestroyableDamageableLayer.getNullInstance)))
        (do
          (set geographicMapCellPosition (geographicMapInterface:getCellPositionAtXY (layer:getXP) (layer:getYP)))))
      (var foundRTSLayer layer)
      (self:setSelectedRTSLayer foundRTSLayer geographicMapCellPosition))
    (do
      (var commonLabels (CommonLabels.getInstance))
      (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (: (StringMaker.new) "append" "Off Of Map -") "append" commonLabels.WIDTH_LABEL) "appendint" (allBinaryTiledLayer:getWidth)) "append" commonLabels.HEIGHT_LABEL) "appendint" (allBinaryTiledLayer:getHeight))) self "select"))))
(do
  (java_overload RTSPlayerGameInput "select" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MotionGestureEvent")))) "ClassOrInterfaceType:MotionGestureEvent"))
(fn RTSPlayerGameInput.setSelectedRTSLayer [self rtsLayer geographicMapCellPosition]
  (: (self:getSelectedBuildingPlayerGameInput) "setSelectedRTSLayer" rtsLayer)
  (values))
(do
  (java_overload RTSPlayerGameInput "setSelectedRTSLayer" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition")))) "ClassOrInterfaceType:CollidableDestroyableDamageableLayer,ClassOrInterfaceType:GeographicMapCellPosition"))
(fn RTSPlayerGameInput.paint [self graphics]
  (var geographicMapCellPosition (: (self:getSelectedRtsFormInput) "getSelectedGeographicCellPosition"))
  (var geographicMapCompositeInterface (self.gameCanvas_pRTSPlayerGameInput:getLayerManager))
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
        (graphics:drawRect (- (band (+ (- (rtsLayer:getXP) (allBinaryTiledLayer:getXP)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (rtsLayer:getYP) (allBinaryTiledLayer:getYP)) 0x80000000) 0xFFFFFFFF) 0x80000000) width height))) (not (rawequal geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (do
      (var point (geographicMapCellPosition:getPoint))
      (set width (allBinaryTiledLayer:getCellWidth))
      (set height (allBinaryTiledLayer:getCellHeight))
      (graphics:drawRect (- (band (+ (- (point:getX) (allBinaryTiledLayer:getXP)) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- (point:getY) (allBinaryTiledLayer:getYP)) 0x80000000) 0xFFFFFFFF) 0x80000000) width height))))
(do
  (java_overload RTSPlayerGameInput "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn RTSPlayerGameInput.updatePaintable [self] nil)
(java_overload RTSPlayerGameInput "updatePaintable" 0 nil "")
(fn RTSPlayerGameInput.getSelectedBuildingPlayerGameInput [self]
  self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput)
(java_overload RTSPlayerGameInput "getSelectedBuildingPlayerGameInput" 0 nil "")
(fn RTSPlayerGameInput.getSelectedRtsFormInput [self]
  self.selectedRtsFormInput_pRTSPlayerGameInput)
(java_overload RTSPlayerGameInput "getSelectedRtsFormInput" 0 nil "")
(fn RTSPlayerGameInput.setSelectedRtsFormInput [self selectedRtsFormInput]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "RTSFormInput: ") "append" (: (StringUtil.getInstance) "toString" selectedRtsFormInput))) self "setSelectedRtsFormInput")
  (set self.selectedRtsFormInput_pRTSPlayerGameInput selectedRtsFormInput))
(do
  (java_overload RTSPlayerGameInput "setSelectedRtsFormInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSFormInput")))) "ClassOrInterfaceType:RTSFormInput"))
(fn RTSPlayerGameInput.getRtsPlayerLayerInterface [self]
  self.rtsPlayerLayerInterface_pRTSPlayerGameInput)
(java_overload RTSPlayerGameInput "getRtsPlayerLayerInterface" 0 nil "")
(fn RTSPlayerGameInput.getRTSLayerInfoPaintable [self]
  self.towerInfoPaintable_pRTSPlayerGameInput)
(java_overload RTSPlayerGameInput "getRTSLayerInfoPaintable" 0 nil "")
(fn RTSPlayerGameInput.getMotionGestureInputList [self]
  self.motionGestureInputList_pRTSPlayerGameInput)
(java_overload RTSPlayerGameInput "getMotionGestureInputList" 0 nil "")
(fn RTSPlayerGameInput.getGameCanvas [self]
  self.gameCanvas_pRTSPlayerGameInput)
(java_overload RTSPlayerGameInput "getGameCanvas" 0 nil "")
(fn RTSPlayerGameInput.isIsSingleKeyProcessing [self]
  self.isSingleKeyProcessing_pRTSPlayerGameInput)
(java_overload RTSPlayerGameInput "isIsSingleKeyProcessing" 0 nil "")
(fn RTSPlayerGameInput.getScrollPlayerGameInput [self]
  self.scrollPlayerGameInput_pRTSPlayerGameInput)
(java_overload RTSPlayerGameInput "getScrollPlayerGameInput" 0 nil "")
RTSPlayerGameInput

