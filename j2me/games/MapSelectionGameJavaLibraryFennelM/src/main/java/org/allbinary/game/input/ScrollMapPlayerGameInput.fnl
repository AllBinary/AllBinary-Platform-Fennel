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
;; package org.allbinary.game.input
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var ScrollMapPlayerGameInput {})
(tset package.loaded "org.allbinary.game.input.ScrollMapPlayerGameInput" ScrollMapPlayerGameInput)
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
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var AllBinaryTiledLayer (java_lazy "org.allbinary.game.layer.AllBinaryTiledLayer"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var ScrollMapEvent (java_lazy "org.allbinary.layer.event.ScrollMapEvent"))
(var ScrollMapEventHandler (java_lazy "org.allbinary.layer.event.ScrollMapEventHandler"))
(var BasicGeographicMap (java_lazy "org.allbinary.media.graphics.geography.map.BasicGeographicMap"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var PlayerGameInput (require "org.allbinary.game.input.PlayerGameInput"))
(var GameInputProcessor (java_lazy "org.allbinary.game.input.GameInputProcessor"))
(var GameInputProcessorUtil (java_lazy "org.allbinary.game.input.GameInputProcessorUtil"))
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var ScrollMapDownGameInputProcessor (java_lazy "org.allbinary.game.input.ScrollMapDownGameInputProcessor"))
(var ScrollMapLeftGameInputProcessor (java_lazy "org.allbinary.game.input.ScrollMapLeftGameInputProcessor"))
(var ScrollMapRightGameInputProcessor (java_lazy "org.allbinary.game.input.ScrollMapRightGameInputProcessor"))
(var ScrollMapUpGameInputProcessor (java_lazy "org.allbinary.game.input.ScrollMapUpGameInputProcessor"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
(set ScrollMapPlayerGameInput.__index ScrollMapPlayerGameInput)
(set ScrollMapPlayerGameInput.className "ScrollMapPlayerGameInput")
(set ScrollMapPlayerGameInput.javaClassName "org.allbinary.game.input.ScrollMapPlayerGameInput")
(setmetatable ScrollMapPlayerGameInput {"__index" PlayerGameInput})
(fn ScrollMapPlayerGameInput._init_fields [self]
  (set self.inputProcessorArray (java_new_array nil (. (InputFactory.getInstance) "MAX")))
  (set self.border 150)
  (if (= self.inputList nil)
    (do
      (set self.inputList nil)))
  (set self.isSingleKeyProcessing (or (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_REPEAT_PRESS")) (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_PRESS"))))
  (if (= self.geographicMapInterface nil)
    (do
      (set self.geographicMapInterface nil)))
  (if (= self.maxBottom nil)
    (do
      (set self.maxBottom 0)))
  (if (= self.maxRight nil)
    (do
      (set self.maxRight 0)))
  (set self.scrollMapEvent (ScrollMapEvent.new self)))
(fn ScrollMapPlayerGameInput._jinit [self geographicMapInterface list_jf playerInputId]
  (java_super_init PlayerGameInput self list_jf (BasicArrayListD.new) playerInputId)
  (ScrollMapPlayerGameInput._init_fields self)
  (self:initInputProcessors)
  (set self.geographicMapInterface geographicMapInterface)
  (set self.inputList list_jf)
  (self:init)
  self)
(fn ScrollMapPlayerGameInput.new [...]
  (var self (setmetatable {} ScrollMapPlayerGameInput))
  (ScrollMapPlayerGameInput._jinit self ...)
  self)
(fn ScrollMapPlayerGameInput.move [self dx dy]
  (var terrainTiledLayer (self.geographicMapInterface:getAllBinaryTiledLayer))
  (terrainTiledLayer:moveDXY (- dx) (- dy))
  (self.scrollMapEvent:setDxDy (- dx) (- dy))
  (: (ScrollMapEventHandler.getInstance) "fireEvent" self.scrollMapEvent)
  (values))
(do
  (java_overload ScrollMapPlayerGameInput "move" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn ScrollMapPlayerGameInput.init [self]
  (set self.maxBottom (self:getSpecialHeight))
  (set self.maxRight (self:getSpecialWidth)))
(java_overload ScrollMapPlayerGameInput "init" 0)
(fn ScrollMapPlayerGameInput.scrollMiddleX [self]
  (var terrainTiledLayer (self.geographicMapInterface:getAllBinaryTiledLayer))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (self:move (- (terrainTiledLayer:getXP)) 0)
  (if (< (terrainTiledLayer:getWidth) (displayInfo:getLastWidth))
    (do
      (var diffX (// (- (displayInfo:getLastWidth) (terrainTiledLayer:getWidth)) (lshift 1 1)))
      (self:move (- diffX) 0))
    (do
      (var diffX (// (- (terrainTiledLayer:getWidth) (displayInfo:getLastWidth)) (lshift 1 1)))
      (self:move diffX 0))))
(java_overload ScrollMapPlayerGameInput "scrollMiddleX" 0)
(fn ScrollMapPlayerGameInput.scrollY [self anchor]
  (var terrainTiledLayer (self.geographicMapInterface:getAllBinaryTiledLayer))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (if (rawequal anchor Graphics.TOP)
    (do
      (self.logUtil:putF "Top" self "scrollY")) (rawequal anchor Graphics.BOTTOM)
    (do
      (self.logUtil:putF "Bottom" self "scrollY")
      (var diffY (- (terrainTiledLayer:getHeight) (displayInfo:getLastHeight)))
      (self:move 0 diffY)) (rawequal anchor Graphics.VCENTER)
    (do
      (self.logUtil:putF "Center" self "scrollY")
      (var diffY (/ (- (terrainTiledLayer:getHeight) (displayInfo:getLastHeight)) 2))
      (self:move 0 diffY))
    (do
      (error ((. (require "java.lang.Exception") "new") "No Such Anchor Supported") 0))))
(do
  (java_overload ScrollMapPlayerGameInput "scrollY" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn ScrollMapPlayerGameInput.up [self]
  (var y (- (: (self.geographicMapInterface:getAllBinaryTiledLayer) "getYP") 10))
  (if (self:keepOnMapMinY y)
    (do
      (self:move 0 (- 10)))))
(java_overload ScrollMapPlayerGameInput "up" 0)
(fn ScrollMapPlayerGameInput.down [self]
  (var y (+ (- (: (self.geographicMapInterface:getAllBinaryTiledLayer) "getYP")) 10))
  (if (self:keepOnMapMaxY y)
    (do
      (self:move 0 10))))
(java_overload ScrollMapPlayerGameInput "down" 0)
(fn ScrollMapPlayerGameInput.right [self]
  (var x (+ (: (self.geographicMapInterface:getAllBinaryTiledLayer) "getYP") 10))
  (if (self:keepOnMapMinX x)
    (do
      (self:move 10 0))))
(java_overload ScrollMapPlayerGameInput "right" 0)
(fn ScrollMapPlayerGameInput.left [self]
  (var x (- (- (: (self.geographicMapInterface:getAllBinaryTiledLayer) "getYP")) 10))
  (if (self:keepOnMapMaxX x)
    (do
      (self:move (- 10) 0))))
(java_overload ScrollMapPlayerGameInput "left" 0)
(fn ScrollMapPlayerGameInput.initInputProcessors [self]
  (tset self.inputProcessorArray (+ Canvas.UP 1) (ScrollMapUpGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.DOWN 1) (ScrollMapDownGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.KEY_NUM9 1) (ScrollMapRightGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.KEY_NUM7 1) (ScrollMapLeftGameInputProcessor.new self))
  (GameInputProcessorUtil.init self.inputProcessorArray)
  (values))
(java_overload ScrollMapPlayerGameInput "initInputProcessors" 0)
(fn ScrollMapPlayerGameInput.processInputKey [self key]
  (: (. self.inputProcessorArray (+ key 1)) "processEvent" (AllBinaryGameLayerManager.getNullInstance) GameKeyEvent.NONE)
  (values))
(do
  (java_overload ScrollMapPlayerGameInput "processInputKey" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn ScrollMapPlayerGameInput.processInput [self layerManager]
  (var (try_ok try_error try_value) (pcall (fn []
      (var size (self.inputList:size))
      (var key 0)
      (for [index 0 (- size 1)]
        (var gameKeyEvent (self.inputList:get index))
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
  (java_overload ScrollMapPlayerGameInput "processInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager"))))))
(fn ScrollMapPlayerGameInput.getSpecialHeight [self]
  (var terrainTiledLayer (self.geographicMapInterface:getAllBinaryTiledLayer))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (if (> (terrainTiledLayer:getHeight) (displayInfo:getLastHeight))
    (do
      (- (terrainTiledLayer:getHeight) (displayInfo:getLastHeight)))
    (do
      (+ (- (displayInfo:getLastHeight) (terrainTiledLayer:getHeight)) (terrainTiledLayer:getCellHeight)))))
(java_overload ScrollMapPlayerGameInput "getSpecialHeight" 0)
(fn ScrollMapPlayerGameInput.getSpecialWidth [self]
  (var terrainTiledLayer (self.geographicMapInterface:getAllBinaryTiledLayer))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (if (> (terrainTiledLayer:getWidth) (displayInfo:getLastWidth))
    (do
      (- (terrainTiledLayer:getWidth) (displayInfo:getLastWidth)))
    (do
      (+ (- (displayInfo:getLastWidth) (terrainTiledLayer:getWidth)) (terrainTiledLayer:getCellWidth)))))
(java_overload ScrollMapPlayerGameInput "getSpecialWidth" 0)
(fn ScrollMapPlayerGameInput.keepOnMapMaxY [self newY]
  (var y (: (self.geographicMapInterface:getAllBinaryTiledLayer) "getYP"))
  (if (> y (+ self.maxBottom self.border))
    (do
      false)
    (do
      true)))
(do
  (java_overload ScrollMapPlayerGameInput "keepOnMapMaxY" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn ScrollMapPlayerGameInput.keepOnMapMinY [self newY]
  (var y (: (self.geographicMapInterface:getAllBinaryTiledLayer) "getYP"))
  (if (< y (- self.border))
    (do
      false)
    (do
      true)))
(do
  (java_overload ScrollMapPlayerGameInput "keepOnMapMinY" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn ScrollMapPlayerGameInput.keepOnMapMaxX [self newX]
  (var x (: (self.geographicMapInterface:getAllBinaryTiledLayer) "getXP"))
  (if (< x (- (- self.maxRight) self.border))
    (do
      false)
    (do
      true)))
(do
  (java_overload ScrollMapPlayerGameInput "keepOnMapMaxX" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn ScrollMapPlayerGameInput.keepOnMapMinX [self newX]
  (var x (: (self.geographicMapInterface:getAllBinaryTiledLayer) "getXP"))
  (if (> x self.border)
    (do
      false)
    (do
      true)))
(do
  (java_overload ScrollMapPlayerGameInput "keepOnMapMinX" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
ScrollMapPlayerGameInput

