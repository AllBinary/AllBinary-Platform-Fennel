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
(var HumanRTSPlayerGameInput {})
(tset package.loaded "org.allbinary.game.input.HumanRTSPlayerGameInput" HumanRTSPlayerGameInput)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var RTSFormInput (java_lazy "org.allbinary.game.input.form.RTSFormInput"))
(var MultiSelectPaintable (java_lazy "org.allbinary.game.layer.MultiSelectPaintable"))
(var RTSGameStrings (java_lazy "org.allbinary.game.layer.RTSGameStrings"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var RTSLayerInfoPaintable (java_lazy "org.allbinary.game.layer.RTSLayerInfoPaintable"))
(var RTSPlayerLayerInterface (java_lazy "org.allbinary.game.layer.RTSPlayerLayerInterface"))
(var GameStateFactory (java_lazy "org.allbinary.game.state.GameStateFactory"))
(var EndLevelNoBuildingSelectedTouchButtonsBuilder (java_lazy "org.allbinary.input.motion.button.EndLevelNoBuildingSelectedTouchButtonsBuilder"))
(var EndLevelTouchButtonsBuilder (java_lazy "org.allbinary.input.motion.button.EndLevelTouchButtonsBuilder"))
(var NoBuildingSelectedTouchButtonsBuilder (java_lazy "org.allbinary.input.motion.button.NoBuildingSelectedTouchButtonsBuilder"))
(var RTSTouchButtonsBuilder (java_lazy "org.allbinary.input.motion.button.RTSTouchButtonsBuilder"))
(var SelectBuildingSound (java_lazy "org.allbinary.media.audio.SelectBuildingSound"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var BooleanFactory (java_lazy "org.allbinary.logic.java.bool.BooleanFactory"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var GameNotificationEvent (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEvent"))
(var GameNotificationEventHandler (java_lazy "org.allbinary.game.layer.hud.event.GameNotificationEventHandler"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var PointFactory (java_lazy "org.allbinary.graphics.PointFactory"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var ScrollSelectionForm (java_lazy "org.allbinary.graphics.form.ScrollSelectionForm"))
(var ABCustomItem (java_lazy "org.allbinary.graphics.form.item.ABCustomItem"))
(var NullInitUpdatePaintable (java_lazy "org.allbinary.graphics.paint.NullInitUpdatePaintable"))
(var TouchButtonsBuilderFactory (java_lazy "org.allbinary.input.motion.button.TouchButtonsBuilderFactory"))
(var MotionGestureInput (java_lazy "org.allbinary.input.motion.gesture.MotionGestureInput"))
(var TouchMotionGestureFactory (java_lazy "org.allbinary.input.motion.gesture.TouchMotionGestureFactory"))
(var BaseMotionGestureEventListener (java_lazy "org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener"))
(var BasicMotionGesturesHandler (java_lazy "org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler"))
(var MotionGestureEvent (java_lazy "org.allbinary.input.motion.gesture.observer.MotionGestureEvent"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var SmallIntegerSingletonFactory (java_lazy "org.allbinary.logic.math.SmallIntegerSingletonFactory"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var RectangleCollisionUtil (java_lazy "org.allbinary.math.RectangleCollisionUtil"))
(var ErrorSound (java_lazy "org.allbinary.media.audio.ErrorSound"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var GeographicMapCellPosition (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCellPosition"))
(var GeographicMapCompositeInterface (java_lazy "org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
(var RTSPlayerGameInput (require "org.allbinary.game.input.RTSPlayerGameInput"))
(var LayerPositionFinderInterface (java_lazy "org.allbinary.game.input.LayerPositionFinderInterface"))
(var SelectRTSLayerVisitorFactoryInterface (java_lazy "org.allbinary.game.input.SelectRTSLayerVisitorFactoryInterface"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(fn java_super [class name count]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_17) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_17 true) (set jf_val_17 method)))
    (when (not jf_ret_17)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_17 true) (set jf_val_17 method)))
      (when (not jf_ret_17)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_17 jf_val_17
    (do
    (. class name))))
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
(set HumanRTSPlayerGameInput.__index HumanRTSPlayerGameInput)
(set HumanRTSPlayerGameInput.className "HumanRTSPlayerGameInput")
(set HumanRTSPlayerGameInput.javaClassName "org.allbinary.game.input.HumanRTSPlayerGameInput")
(setmetatable HumanRTSPlayerGameInput {"__index" RTSPlayerGameInput})
(set HumanRTSPlayerGameInput.java_implements " BaseMotionGestureEventListener ")
(do
  (set HumanRTSPlayerGameInput.java_interfaces (fn []
      [BaseMotionGestureEventListener])))
(fn HumanRTSPlayerGameInput._init_fields [self]
  (set self.isDragging false)
  (set self.gameStateFactory (GameStateFactory.getInstance))
  (set self.rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
  (set self.touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
  (set self.PRESSED self.touchMotionGestureFactory.PRESSED)
  (set self.RELEASED self.touchMotionGestureFactory.RELEASED)
  (if (= self.touchButtonsBuilderFactory nil)
    (do
      (set self.touchButtonsBuilderFactory nil)))
  (if (= self.notYoursGameNotificationEvent nil)
    (do
      (set self.notYoursGameNotificationEvent nil)))
  (set self.selectedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance))
  (set self.startPoint (. (PointFactory.getInstance) "ZERO_ZERO"))
  (set self.endPoint (. (PointFactory.getInstance) "ZERO_ZERO"))
  (set self.POSSIBLE "Possible: ")
  (set self.AT "At: ")
  (set self.METHOD "makeSelection")
  (set self.ADDING "Adding: ")
  (set self.SPACE (. (CommonSeps.getInstance) "SPACE"))
  (set self.multiSelectPaintable (MultiSelectPaintable.new)))
(fn HumanRTSPlayerGameInput._jinit [self gameCanvas inputList playerInputId towerInfoPaintable rtsPlayerLayerInterface layerPositionFinderInterface selectRTSLayerVisitorFactoryInterface touchButtonsBuilderFactory]
  (java_super_init RTSPlayerGameInput self gameCanvas inputList playerInputId towerInfoPaintable rtsPlayerLayerInterface layerPositionFinderInterface selectRTSLayerVisitorFactoryInterface)
  (HumanRTSPlayerGameInput._init_fields self)
  (set self.touchButtonsBuilderFactory touchButtonsBuilderFactory)
  (var basicColorFactory (BasicColorFactory.getInstance))
  (set self.notYoursGameNotificationEvent (GameNotificationEvent.new self (. (RTSGameStrings.getInstance) "NOT_YOURS") (: (SmallIntegerSingletonFactory.getInstance) "getAt" 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) "FALSE")))
  (: (BasicMotionGesturesHandler.getInstance) "addListenerInterface" self)
  self)
(fn HumanRTSPlayerGameInput.new [...]
  (var self (setmetatable {} HumanRTSPlayerGameInput))
  (HumanRTSPlayerGameInput._jinit self ...)
  self)
(fn HumanRTSPlayerGameInput.setAllBinaryGameLayerManager [self allBinaryGameLayerManager]
  (var geographicMapCompositeInterface allBinaryGameLayerManager)
  (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
  (self.notYoursGameNotificationEvent:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
  (values))
(do
  (java_overload HumanRTSPlayerGameInput "setAllBinaryGameLayerManager" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameLayerManager"))))))
(fn HumanRTSPlayerGameInput.processDraggingMotionInput [self layerManager]
  (var jf_ret_29 false)
  (var jf_val_29 nil)
  (var motionGestureEvent (: (self:getMotionGestureInputList) "get" (- (: (self:getMotionGestureInputList) "size") 1)))
  (var motionGestureInput (motionGestureEvent:getMotionGesture))
  (var rtsFormInput (self:getSelectedRtsFormInput))
  (if (rawequal motionGestureInput self.PRESSED)
    (do
      (var point (motionGestureEvent:getCurrentPoint))
      (if (: (: (self:getRtsPlayerLayerInterface) "getCurrentScrollSelectionForm") "isInForm" point)
        (do
          (set self.isDragging (rtsFormInput:processSticky (self:getSelectedRtsLayer) (self:getRtsPlayerLayerInterface) layerManager point))))) (rawequal motionGestureInput self.RELEASED)
    (do
      (var point (motionGestureEvent:getCurrentPoint))
      (if (: (: (self:getRtsPlayerLayerInterface) "getCurrentScrollSelectionForm") "isInForm" point)
        (do
          (rtsFormInput:processAtPoint (self:getSelectedRtsLayer) (self:getRtsPlayerLayerInterface) layerManager point)) (rtsFormInput:isStickyItemSelected)
        (do
          (var previousRtsFormInput rtsFormInput)
          (self:select motionGestureEvent)
          (: (self:getSelectedBuildingPlayerGameInput) "selectAllPreselected")
          (previousRtsFormInput:processAtPoint (self:getSelectedRtsLayer) (self:getRtsPlayerLayerInterface) layerManager point)
          (: (self:getSelectedBuildingPlayerGameInput) "deselectAllPreselected"))
        (do
          (self:select motionGestureEvent)))
      (rtsFormInput:setStickyItemSelected false)
      (rtsFormInput:setSelectedStickyItem (ABCustomItem.getNullInstance))
      (rtsFormInput:setSelectedStickyItemIndex (- 1))
      (set jf_ret_29 true) (set jf_val_29 true)))
  (if jf_ret_29 jf_val_29
    (do
    false)))
(do
  (java_overload HumanRTSPlayerGameInput "processDraggingMotionInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn HumanRTSPlayerGameInput.makeSelection [self]
  (var rtsLayerList (. (: (self:getRtsPlayerLayerInterface) "getPlayerOwnedRTSLayers") "rtsLayerList"))
  (var rectX1 (self.startPoint:getX))
  (var rectY1 (self.startPoint:getY))
  (var rectX2 (self.endPoint:getX))
  (var rectY2 (self.endPoint:getY))
  (if (> rectX1 rectX2)
    (do
      (set rectX2 rectX1)
      (set rectX1 (self.endPoint:getX))))
  (if (> rectY1 rectY2)
    (do
      (set rectY2 rectY1)
      (set rectY1 (self.endPoint:getY))))
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append self.AT)
  (stringBuffer:appendint rectX1)
  (stringBuffer:append self.SPACE)
  (stringBuffer:appendint rectY1)
  (stringBuffer:append self.SPACE)
  (stringBuffer:appendint rectX2)
  (stringBuffer:append self.SPACE)
  (stringBuffer:appendint rectY2)
  (self.logUtil:putF (tostring stringBuffer) self self.METHOD)
  (var rtsLayer nil)
  (for [index (- (rtsLayerList:size) 1) 0 (- 1)]
    (set rtsLayer (rtsLayerList:get index))
    (stringBuffer:delete 0 (: stringBuffer "length"))
    (var viewPosition (rtsLayer:getViewPosition))
    (stringBuffer:append self.POSSIBLE)
    (stringBuffer:append (rtsLayer:getName))
    (stringBuffer:append self.SPACE)
    (stringBuffer:append self.AT)
    (stringBuffer:appendint (java_int (+ (viewPosition:getX) (rtsLayer:getHalfWidth))))
    (stringBuffer:append self.SPACE)
    (stringBuffer:appendint (java_int (+ (viewPosition:getY) (rtsLayer:getHalfHeight))))
    (self.logUtil:putF (tostring stringBuffer) self self.METHOD)
    (if (self.rectangleCollisionUtil:isInside rectX1 rectY1 rectX2 rectY2 (+ (viewPosition:getX) (rtsLayer:getHalfWidth)) (+ (viewPosition:getY) (rtsLayer:getHalfHeight)))
      (do
        (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" self.ADDING) "append" (rtsLayer:getName))) self self.METHOD)
        (rtsLayer:select)
        (: (self:getSelectedBuildingPlayerGameInput) "addSelectedRTSLayer" rtsLayer))))
  (var gameLayer (: (self:getSelectedBuildingPlayerGameInput) "getLastSelectedRtsLayer"))
  (if (not (rawequal gameLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
    (do
      (var lastRTSLayer gameLayer)
      (if (not (rawequal (lastRTSLayer:getScrollSelectionForm) (ScrollSelectionForm.getNullScrollSelectionForm)))
        (do
          (self:updateForm (lastRTSLayer:getScrollSelectionForm) (lastRTSLayer:getRTSFormInput))
          (self:setSelectedRtsLayer lastRTSLayer)))))
  (self:updatePaintable)
  (values))
(java_overload HumanRTSPlayerGameInput "makeSelection" 0)
(fn HumanRTSPlayerGameInput.processSelectionBoxMotionInput [self layerManager]
  (for [index (- (: (self:getMotionGestureInputList) "size") 1) 0 (- 1)]
    (var motionGestureEvent (: (self:getMotionGestureInputList) "get" index))
    (var motionGestureInput (motionGestureEvent:getMotionGesture))
    (var point (motionGestureEvent:getCurrentPoint))
    (if (rawequal motionGestureInput self.touchMotionGestureFactory.PRESSED)
      (do
        (set self.startPoint point)
        (set self.endPoint point)) (rawequal motionGestureInput self.touchMotionGestureFactory.RELEASED)
      (do
        (set self.endPoint point)
        (self:makeSelection)
        (set self.startPoint (. (PointFactory.getInstance) "ZERO_ZERO"))
        (set self.endPoint (. (PointFactory.getInstance) "ZERO_ZERO")))
      (do
        (set self.endPoint point)))))
(do
  (java_overload HumanRTSPlayerGameInput "processSelectionBoxMotionInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn HumanRTSPlayerGameInput.processMotionInput [self layerManager]
  (if (> (: (self:getMotionGestureInputList) "size") 0)
    (do
      (var endDrag (self:processDraggingMotionInput layerManager))
      (if (not self.isDragging)
        (do
          (self:processSelectionBoxMotionInput layerManager)))
      (if endDrag
        (do
          (set self.isDragging false)))))
  (: (self:getMotionGestureInputList) "clear")
  (values))
(do
  (java_overload HumanRTSPlayerGameInput "processMotionInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn HumanRTSPlayerGameInput.setSelectedRtsFormInput [self selectedRtsFormInput]
  (var logUtil (LogUtil.getInstance))
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START")) "append" (: (StringUtil.getInstance) "toString" selectedRtsFormInput))) self "setSelectedRtsFormInput")
  ((java_super RTSPlayerGameInput "setSelectedRtsFormInput" 1) self selectedRtsFormInput)
  (self:setSelectedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance))
  (values))
(do
  (java_overload HumanRTSPlayerGameInput "setSelectedRtsFormInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSFormInput"))))))
(fn HumanRTSPlayerGameInput.updateFormForLayer [self rtsLayer]
  (var scrollSelectionForm (rtsLayer:getScrollSelectionForm))
  (if (and (not (rawequal scrollSelectionForm (ScrollSelectionForm.getNullScrollSelectionForm))) (rawequal (. (: (self:getRtsPlayerLayerInterface) "getGroupInterface") 1) (. (rtsLayer:getGroupInterface) 1)))
    (do
      (self:updateForm scrollSelectionForm (rtsLayer:getRTSFormInput))
      (: (self:getSelectedBuildingPlayerGameInput) "setSelectedRTSLayer" (CollidableDestroyableDamageableLayer.getNullInstance))
      (self:setSelectedRtsLayer rtsLayer))
    (do
      (: (self:getRtsPlayerLayerInterface) "setCurrentScrollSelectionForm" (: (self:getRtsPlayerLayerInterface) "getBuildingScrollSelectionForm"))
      (self:setSelectedRtsFormInput (: (self:getRtsPlayerLayerInterface) "getRTSFormInput"))
      (: (self:getSelectedBuildingPlayerGameInput) "setSelectedRTSLayer" (CollidableDestroyableDamageableLayer.getNullInstance)))))
(do
  (java_overload HumanRTSPlayerGameInput "updateFormForLayer" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer"))))))
(fn HumanRTSPlayerGameInput.updateForm [self scrollSelectionForm rtfFormInput]
  (: (self:getRtsPlayerLayerInterface) "setCurrentScrollSelectionForm" scrollSelectionForm)
  (self:setSelectedRtsFormInput rtfFormInput)
  (values))
(do
  (java_overload HumanRTSPlayerGameInput "updateForm" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "ScrollSelectionForm"))) (or (= java_a2 nil) (java_is java_a2 "RTSFormInput"))))))
(fn HumanRTSPlayerGameInput.setSelectedRTSLayer [self rtSLayer geographicMapCellPosition]
  (if (and (not (rawequal rtSLayer (CollidableDestroyableDamageableLayer.getNullInstance))) (not (rawequal (. (: (self:getRtsPlayerLayerInterface) "getGroupInterface") 1) (. (rtSLayer:getGroupInterface) 1))))
    (do
      (: (self:getRtsPlayerLayerInterface) "add" (ErrorSound.getInstance))
      (: (GameNotificationEventHandler.getInstance) "fireEvent" self.notYoursGameNotificationEvent)
      (values))
    (do
      (var gameCanvas (self:getGameCanvas))
      (if (not (rawequal rtSLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
        (do
          (: (self:getRtsPlayerLayerInterface) "add" (SelectBuildingSound.getInstance))
          (var rtsLayer rtSLayer)
          (rtsLayer:select)
          (self:updateFormForLayer rtsLayer)
          (if (rawequal (gameCanvas:getGameState) self.gameStateFactory.PLAYING_GAME_STATE)
            (do
              (if (rtsLayer:isSelfUpgradeable)
                (do
                  (gameCanvas:updateCurrentTouchInputFactory (RTSTouchButtonsBuilder.new)))
                (do
                  (gameCanvas:updateCurrentTouchInputFactory (NoBuildingSelectedTouchButtonsBuilder.new)))))
            (do
              (var endLevelTouchButtonsBuilder (EndLevelTouchButtonsBuilder.new))
              (if (not (rawequal self.touchButtonsBuilderFactory nil))
                (do
                  (endLevelTouchButtonsBuilder:add (self.touchButtonsBuilderFactory:getInstance))))
              (gameCanvas:updateCurrentTouchInputFactory endLevelTouchButtonsBuilder))))
        (do
          (self.logUtil:putF "Set Player Default Form" self "setSelectedRTSLayer")
          (: (self:getRtsPlayerLayerInterface) "setCurrentScrollSelectionForm" (: (self:getRtsPlayerLayerInterface) "getBuildingScrollSelectionForm"))
          (self:setSelectedRtsFormInput (: (self:getRtsPlayerLayerInterface) "getRTSFormInput"))
          (: (self:getSelectedBuildingPlayerGameInput) "setSelectedRTSLayer" (CollidableDestroyableDamageableLayer.getNullInstance))
          (if (rawequal (gameCanvas:getGameState) self.gameStateFactory.PLAYING_GAME_STATE)
            (do
              (gameCanvas:updateCurrentTouchInputFactory (NoBuildingSelectedTouchButtonsBuilder.new)))
            (do
              (var endLevelNoBuildingSelectedTouchButtonsBuilder (EndLevelNoBuildingSelectedTouchButtonsBuilder.new))
              (if (not (rawequal self.touchButtonsBuilderFactory nil))
                (do
                  (endLevelNoBuildingSelectedTouchButtonsBuilder:add (self.touchButtonsBuilderFactory:getInstance))))
              (gameCanvas:updateCurrentTouchInputFactory endLevelNoBuildingSelectedTouchButtonsBuilder)))))
      (: (self:getSelectedRtsFormInput) "setSelectedGeographicCellPosition" geographicMapCellPosition)
      (: (self:getSelectedBuildingPlayerGameInput) "setSelectedRTSLayer" rtSLayer)
      (self:updatePaintable)
      (values))))
(do
  (java_overload HumanRTSPlayerGameInput "setSelectedRTSLayer" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))) (or (= java_a2 nil) (java_is java_a2 "GeographicMapCellPosition"))))))
(fn HumanRTSPlayerGameInput.updatePaintable [self]
  (var list_jf (: (self:getSelectedBuildingPlayerGameInput) "getSelectedBasicArrayList"))
  (if (> (list_jf:size) 1)
    (do
      (var geographicMapCompositeInterface (self:getGameCanvas))
      (var geographicMapInterface (. (geographicMapCompositeInterface:getGeographicMapInterface) 1))
      (self.multiSelectPaintable:setBasicColorP (geographicMapInterface:getForegroundBasicColor))
      (self.multiSelectPaintable:update list_jf)
      (: (self:getRTSLayerInfoPaintable) "updateRTSLayerInfoSelection" self.multiSelectPaintable)) (rawequal (list_jf:size) 1)
    (do
      (var rtsLayer (list_jf:get 0))
      (: (self:getRTSLayerInfoPaintable) "updateRTSLayerInfoSelection" (rtsLayer:createHudPaintable)))
    (do
      (: (self:getRTSLayerInfoPaintable) "updateRTSLayerInfoInit" (NullInitUpdatePaintable.getInstance)))))
(java_overload HumanRTSPlayerGameInput "updatePaintable" 0)
(fn HumanRTSPlayerGameInput.paint [self graphics]
  ((java_super RTSPlayerGameInput "paint" 1) self graphics)
  (if (and (not (rawequal self.startPoint (. (PointFactory.getInstance) "ZERO_ZERO"))) (not (rawequal self.endPoint (. (PointFactory.getInstance) "ZERO_ZERO"))))
    (do
      (graphics:setColor ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "RED") "intValue"))
      (var rectX1 (self.startPoint:getX))
      (var rectY1 (self.startPoint:getY))
      (var rectX2 (self.endPoint:getX))
      (var rectY2 (self.endPoint:getY))
      (if (> rectX1 rectX2)
        (do
          (set rectX2 rectX1)
          (set rectX1 (self.endPoint:getX))))
      (if (> rectY1 rectY2)
        (do
          (set rectY2 rectY1)
          (set rectY1 (self.endPoint:getY))))
      (graphics:drawRect rectX1 rectY1 (- rectX2 rectX1) (- rectY2 rectY1)))))
(do
  (java_overload HumanRTSPlayerGameInput "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn HumanRTSPlayerGameInput.onMotionGestureEvent [self motionGestureEvent]
  (: (self:getMotionGestureInputList) "add" motionGestureEvent)
  (values))
(do
  (java_overload HumanRTSPlayerGameInput "onMotionGestureEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MotionGestureEvent"))))))
(fn HumanRTSPlayerGameInput.onScrolledMotionGestureEvent [self motionGestureEvent] nil)
(do
  (java_overload HumanRTSPlayerGameInput "onScrolledMotionGestureEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MotionGestureEvent"))))))
(fn HumanRTSPlayerGameInput.getSelectedRtsLayer [self]
  self.selectedRtsLayer)
(java_overload HumanRTSPlayerGameInput "getSelectedRtsLayer" 0)
(fn HumanRTSPlayerGameInput.setSelectedRtsLayer [self selectedRtsLayer]
  (set self.selectedRtsLayer selectedRtsLayer))
(do
  (java_overload HumanRTSPlayerGameInput "setSelectedRtsLayer" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "CollidableDestroyableDamageableLayer"))))))
HumanRTSPlayerGameInput

