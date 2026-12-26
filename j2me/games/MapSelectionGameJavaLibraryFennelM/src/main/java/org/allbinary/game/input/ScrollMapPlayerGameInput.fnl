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
  (var jf_ret_15 false)
  (var jf_val_15 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (while (and (not jf_ret_17) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))
      (when (not jf_ret_17)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_17 true) (set jf_val_17 true))))))
        (when (not jf_ret_17)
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
  (if jf_ret_17 jf_val_17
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
        (var jf_ret_24 false)
        (var jf_val_24 nil)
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
                (var jf_brk_25 false)
                (while (and (not (or jf_brk_25 jf_ret_24)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_24 true) (set jf_val_24 false)))
                      (when (not jf_ret_24)
                        (set jf_brk_25 true))))
                  (when (not (or jf_brk_25 jf_ret_24))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_24 jf_val_24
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
(set ScrollMapPlayerGameInput.__index ScrollMapPlayerGameInput)
(set ScrollMapPlayerGameInput.className "ScrollMapPlayerGameInput")
(set ScrollMapPlayerGameInput.javaClassName "org.allbinary.game.input.ScrollMapPlayerGameInput")
(setmetatable ScrollMapPlayerGameInput {"__index" PlayerGameInput})
(fn ScrollMapPlayerGameInput._init_fields [self]
  (set self.inputProcessorArray (java_new_array nil (. (InputFactory.getInstance) "MAX")))
  (set self.border_pScrollMapPlayerGameInput 150)
  (if (= self.inputList_pScrollMapPlayerGameInput nil)
    (do
      (set self.inputList_pScrollMapPlayerGameInput nil)))
  (set self.isSingleKeyProcessing (or (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_REPEAT_PRESS")) (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "SINGLE_KEY_PRESS"))))
  (if (= self.geographicMapInterface_pScrollMapPlayerGameInput nil)
    (do
      (set self.geographicMapInterface_pScrollMapPlayerGameInput nil)))
  (if (= self.maxBottom_pScrollMapPlayerGameInput nil)
    (do
      (set self.maxBottom_pScrollMapPlayerGameInput 0)))
  (if (= self.maxRight_pScrollMapPlayerGameInput nil)
    (do
      (set self.maxRight_pScrollMapPlayerGameInput 0)))
  (set self.scrollMapEvent_pScrollMapPlayerGameInput (ScrollMapEvent.new self)))
(fn ScrollMapPlayerGameInput._jinit [self geographicMapInterface list_jf playerInputId]
  (java_super_init PlayerGameInput self list_jf (BasicArrayListD.new) playerInputId)
  (ScrollMapPlayerGameInput._init_fields self)
  (self:initInputProcessors)
  (set self.geographicMapInterface_pScrollMapPlayerGameInput geographicMapInterface)
  (set self.inputList_pScrollMapPlayerGameInput list_jf)
  (self:init)
  self)
(fn ScrollMapPlayerGameInput.new [...]
  (var self (setmetatable {} ScrollMapPlayerGameInput))
  (ScrollMapPlayerGameInput._jinit self ...)
  self)
(fn ScrollMapPlayerGameInput.move [self dx dy]
  (var terrainTiledLayer (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer))
  (terrainTiledLayer:moveDXY (- (band (+ (- dx) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- dy) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (self.scrollMapEvent_pScrollMapPlayerGameInput:setDxDy (- (band (+ (- dx) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- dy) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (: (ScrollMapEventHandler.getInstance) "fireEvent" self.scrollMapEvent_pScrollMapPlayerGameInput)
  (values))
(do
  (java_overload ScrollMapPlayerGameInput "move" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn ScrollMapPlayerGameInput.init [self]
  (set self.maxBottom_pScrollMapPlayerGameInput (self:getSpecialHeight))
  (set self.maxRight_pScrollMapPlayerGameInput (self:getSpecialWidth)))
(java_overload ScrollMapPlayerGameInput "init" 0 nil "")
(fn ScrollMapPlayerGameInput.scrollMiddleX [self]
  (var terrainTiledLayer (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (self:move (- (band (+ (- (pick-values 1 (terrainTiledLayer:getXP))) 0x80000000) 0xFFFFFFFF) 0x80000000) 0)
  (if (< (terrainTiledLayer:getWidth) (displayInfo:getLastWidth))
    (do
      (var diffX (// (- (band (+ (- (displayInfo:getLastWidth) (terrainTiledLayer:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band 1 31))))
      (self:move (- (band (+ (- diffX) 0x80000000) 0xFFFFFFFF) 0x80000000) 0))
    (do
      (var diffX (// (- (band (+ (- (terrainTiledLayer:getWidth) (displayInfo:getLastWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000) (lshift 1 (band 1 31))))
      (self:move diffX 0))))
(java_overload ScrollMapPlayerGameInput "scrollMiddleX" 0 nil "")
(fn ScrollMapPlayerGameInput.scrollY [self anchor]
  (var terrainTiledLayer (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (if (rawequal anchor Graphics.TOP)
    (do
      (self.logUtil:putF "Top" self "scrollY")) (rawequal anchor Graphics.BOTTOM)
    (do
      (self.logUtil:putF "Bottom" self "scrollY")
      (var diffY (- (band (+ (- (terrainTiledLayer:getHeight) (displayInfo:getLastHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (self:move 0 diffY)) (rawequal anchor Graphics.VCENTER)
    (do
      (self.logUtil:putF "Center" self "scrollY")
      (var diffY (java_idiv (- (band (+ (- (terrainTiledLayer:getHeight) (displayInfo:getLastHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))
      (self:move 0 diffY))
    (do
      (error ((. (require "java.lang.Exception") "new") "No Such Anchor Supported") 0))))
(do
  (java_overload ScrollMapPlayerGameInput "scrollY" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn ScrollMapPlayerGameInput.up [self]
  (var y (- (band (+ (- (: (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer) "getYP") 10) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (self:keepOnMapMinY y)
    (do
      (self:move 0 (- 10)))))
(java_overload ScrollMapPlayerGameInput "up" 0 nil "")
(fn ScrollMapPlayerGameInput.down [self]
  (var y (- (band (+ (+ (- (pick-values 1 (: (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer) "getYP"))) 10) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (self:keepOnMapMaxY y)
    (do
      (self:move 0 10))))
(java_overload ScrollMapPlayerGameInput "down" 0 nil "")
(fn ScrollMapPlayerGameInput.right [self]
  (var x (- (band (+ (+ (: (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer) "getYP") 10) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (self:keepOnMapMinX x)
    (do
      (self:move 10 0))))
(java_overload ScrollMapPlayerGameInput "right" 0 nil "")
(fn ScrollMapPlayerGameInput.left [self]
  (var x (- (band (+ (- (- (pick-values 1 (: (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer) "getYP"))) 10) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (if (self:keepOnMapMaxX x)
    (do
      (self:move (- 10) 0))))
(java_overload ScrollMapPlayerGameInput "left" 0 nil "")
(fn ScrollMapPlayerGameInput.initInputProcessors [self]
  (tset self.inputProcessorArray (+ Canvas.UP 1) (ScrollMapUpGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.DOWN 1) (ScrollMapDownGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.KEY_NUM9 1) (ScrollMapRightGameInputProcessor.new self))
  (tset self.inputProcessorArray (+ Canvas.KEY_NUM7 1) (ScrollMapLeftGameInputProcessor.new self))
  (GameInputProcessorUtil.init self.inputProcessorArray)
  (values))
(java_overload ScrollMapPlayerGameInput "initInputProcessors" 0 nil "")
(fn ScrollMapPlayerGameInput.processInputKey [self key]
  (: (. self.inputProcessorArray (+ key 1)) "processEvent" (AllBinaryGameLayerManager.getNullInstance) GameKeyEvent.NONE)
  (values))
(do
  (java_overload ScrollMapPlayerGameInput "processInputKey" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn ScrollMapPlayerGameInput.processInput [self layerManager]
  (var (try_ok try_error try_value) (pcall (fn []
      (var size (self.inputList_pScrollMapPlayerGameInput:size))
      (var key 0)
      (for [index 0 (- size 1)]
        (var gameKeyEvent (self.inputList_pScrollMapPlayerGameInput:get index))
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
  (java_overload ScrollMapPlayerGameInput "processInput" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryLayerManager")))) "ClassOrInterfaceType:AllBinaryLayerManager"))
(fn ScrollMapPlayerGameInput.getSpecialHeight [self]
  (var terrainTiledLayer (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (if (> (terrainTiledLayer:getHeight) (displayInfo:getLastHeight))
    (do
      (- (band (+ (- (terrainTiledLayer:getHeight) (displayInfo:getLastHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (- (band (+ (+ (- (displayInfo:getLastHeight) (terrainTiledLayer:getHeight)) (terrainTiledLayer:getCellHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))))
(java_overload ScrollMapPlayerGameInput "getSpecialHeight" 0 nil "")
(fn ScrollMapPlayerGameInput.getSpecialWidth [self]
  (var terrainTiledLayer (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer))
  (var displayInfo (DisplayInfoSingleton.getInstance))
  (if (> (terrainTiledLayer:getWidth) (displayInfo:getLastWidth))
    (do
      (- (band (+ (- (terrainTiledLayer:getWidth) (displayInfo:getLastWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (- (band (+ (+ (- (displayInfo:getLastWidth) (terrainTiledLayer:getWidth)) (terrainTiledLayer:getCellWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000))))
(java_overload ScrollMapPlayerGameInput "getSpecialWidth" 0 nil "")
(fn ScrollMapPlayerGameInput.keepOnMapMaxY [self newY]
  (var y (: (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer) "getYP"))
  (if (> y (- (band (+ (+ self.maxBottom_pScrollMapPlayerGameInput self.border_pScrollMapPlayerGameInput) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      false)
    (do
      true)))
(do
  (java_overload ScrollMapPlayerGameInput "keepOnMapMaxY" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn ScrollMapPlayerGameInput.keepOnMapMinY [self newY]
  (var y (: (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer) "getYP"))
  (if (< y (- (band (+ (- self.border_pScrollMapPlayerGameInput) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      false)
    (do
      true)))
(do
  (java_overload ScrollMapPlayerGameInput "keepOnMapMinY" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn ScrollMapPlayerGameInput.keepOnMapMaxX [self newX]
  (var x (: (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer) "getXP"))
  (if (< x (- (band (+ (- (- self.maxRight_pScrollMapPlayerGameInput) self.border_pScrollMapPlayerGameInput) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      false)
    (do
      true)))
(do
  (java_overload ScrollMapPlayerGameInput "keepOnMapMaxX" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn ScrollMapPlayerGameInput.keepOnMapMinX [self newX]
  (var x (: (self.geographicMapInterface_pScrollMapPlayerGameInput:getAllBinaryTiledLayer) "getXP"))
  (if (> x self.border_pScrollMapPlayerGameInput)
    (do
      false)
    (do
      true)))
(do
  (java_overload ScrollMapPlayerGameInput "keepOnMapMinX" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
ScrollMapPlayerGameInput

