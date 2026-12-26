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
;; package org.allbinary.game.layer
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var UpgradableRTSLayerHudPaintable {})
(tset package.loaded "org.allbinary.game.layer.UpgradableRTSLayerHudPaintable" UpgradableRTSLayerHudPaintable)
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
(var Font (java_lazy "javax.microedition.lcdui.Font"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var CollidableDestroyableDamageableLayer (java_lazy "org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer"))
(var CharArrayFactory (java_lazy "org.allbinary.logic.java.character.CharArrayFactory"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var CommonButtons (java_lazy "org.allbinary.input.motion.button.CommonButtons"))
(var SelectionHudPaintable (require "org.allbinary.game.layer.SelectionHudPaintable"))
(var RTSLayer (java_lazy "org.allbinary.game.layer.RTSLayer"))
(var RTSLayerCompositePaintable (java_lazy "org.allbinary.game.layer.RTSLayerCompositePaintable"))
(var UpgradableWideRTSLayerPaintable (java_lazy "org.allbinary.game.layer.UpgradableWideRTSLayerPaintable"))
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
        (var jf_ret_15 false)
        (var jf_val_15 nil)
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
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set UpgradableRTSLayerHudPaintable.__index UpgradableRTSLayerHudPaintable)
(set UpgradableRTSLayerHudPaintable.className "UpgradableRTSLayerHudPaintable")
(set UpgradableRTSLayerHudPaintable.javaClassName "org.allbinary.game.layer.UpgradableRTSLayerHudPaintable")
(setmetatable UpgradableRTSLayerHudPaintable {"__index" SelectionHudPaintable})
(fn UpgradableRTSLayerHudPaintable._init_fields [self]
  (set self.PERCENT_pUpgradableRTSLayerHudPaintable "%")
  (set self.rtsLayer_pUpgradableRTSLayerHudPaintable (CollidableDestroyableDamageableLayer.getNullInstance))
  (if (= self.costY nil)
    (do
      (set self.costY 0)))
  (if (= self.costY1 nil)
    (do
      (set self.costY1 0)))
  (if (= self.percentCompleteX2_pUpgradableRTSLayerHudPaintable nil)
    (do
      (set self.percentCompleteX2_pUpgradableRTSLayerHudPaintable 0)))
  (if (= self.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable nil)
    (do
      (set self.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable nil)))
  (if (= self.charHeight_pUpgradableRTSLayerHudPaintable nil)
    (do
      (set self.charHeight_pUpgradableRTSLayerHudPaintable 0)))
  (if (= self.charWidth_pUpgradableRTSLayerHudPaintable nil)
    (do
      (set self.charWidth_pUpgradableRTSLayerHudPaintable 0)))
  (if (= self.percentComplete_pUpgradableRTSLayerHudPaintable nil)
    (do
      (set self.percentComplete_pUpgradableRTSLayerHudPaintable 0)))
  (if (= self.percentCompleteX_pUpgradableRTSLayerHudPaintable nil)
    (do
      (set self.percentCompleteX_pUpgradableRTSLayerHudPaintable 0)))
  (set self.percentCompleteArray_pUpgradableRTSLayerHudPaintable (: (CharArrayFactory.getInstance) "getZeroCharArray"))
  (if (= self.currentTotalDigits_pUpgradableRTSLayerHudPaintable nil)
    (do
      (set self.currentTotalDigits_pUpgradableRTSLayerHudPaintable 0))))
(fn UpgradableRTSLayerHudPaintable.getInstance []
  UpgradableRTSLayerHudPaintable.instance_f)
(fn UpgradableRTSLayerHudPaintable._jinit [self]
  (java_super_init SelectionHudPaintable self)
  (UpgradableRTSLayerHudPaintable._init_fields self)
  self)
(fn UpgradableRTSLayerHudPaintable.new [...]
  (var self (setmetatable {} UpgradableRTSLayerHudPaintable))
  (UpgradableRTSLayerHudPaintable._jinit self ...)
  self)
(fn UpgradableRTSLayerHudPaintable.updateMeasurement [self graphics]
  ((java_super SelectionHudPaintable "updateMeasurement" 1) self graphics)
  (var font (graphics:getFont))
  (set self.charHeight_pUpgradableRTSLayerHudPaintable (font:getHeight))
  (set self.charWidth_pUpgradableRTSLayerHudPaintable (MyFontProcessor.defaultCharWidth font)))
(do
  (java_overload UpgradableRTSLayerHudPaintable "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn UpgradableRTSLayerHudPaintable.update [self]
  ((java_super SelectionHudPaintable "update" 0) self)
  (var commonButtons (CommonButtons.getInstance))
  (set self.costY (- (band (+ (+ self.y commonButtons.STANDARD_BUTTON_SIZE) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.costY1 (- (band (+ (- (+ self.y commonButtons.STANDARD_BUTTON_SIZE) self.charHeight_pUpgradableRTSLayerHudPaintable) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (set self.percentCompleteX2_pUpgradableRTSLayerHudPaintable (- (band (+ (- (+ self.imageX commonButtons.STANDARD_BUTTON_SIZE) self.charWidth_pUpgradableRTSLayerHudPaintable) 0x80000000) 0xFFFFFFFF) 0x80000000))
  (var displayInfoSingleton (DisplayInfoSingleton.getInstance))
  (if (> (displayInfoSingleton:getLastWidth) 320)
    (do
      (set self.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable (UpgradableWideRTSLayerPaintable.new self)))
    (do
      (set self.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable (RTSLayerCompositePaintable.new self)))))
(java_overload UpgradableRTSLayerHudPaintable "update" 0 nil "")
(fn UpgradableRTSLayerHudPaintable.updateSelectionInfo [self]
  (var rtsLayer (self:getRtsLayer))
  (self.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable:update rtsLayer)
  (self:setAnimationInterface (rtsLayer:getVerticleBuildAnimationInterface))
  (self:setName (rtsLayer:getName))
  (values))
(java_overload UpgradableRTSLayerHudPaintable "updateSelectionInfo" 0 nil "")
(fn UpgradableRTSLayerHudPaintable.updateInfo [self]
  (var rtsLayer (self:getRtsLayer))
  (set self.percentComplete_pUpgradableRTSLayerHudPaintable (rtsLayer:getPercentComplete))
  (if (< self.percentComplete_pUpgradableRTSLayerHudPaintable 10)
    (do
      (set self.percentCompleteX_pUpgradableRTSLayerHudPaintable 32)) (< self.percentComplete_pUpgradableRTSLayerHudPaintable 100)
    (do
      (set self.percentCompleteX_pUpgradableRTSLayerHudPaintable 24))
    (do
      (set self.percentCompleteX_pUpgradableRTSLayerHudPaintable 16)))
  (set self.percentCompleteArray_pUpgradableRTSLayerHudPaintable (: (self:getPrimitiveLongUtil) "getCharArray" self.percentComplete_pUpgradableRTSLayerHudPaintable))
  (set self.currentTotalDigits_pUpgradableRTSLayerHudPaintable (: (self:getPrimitiveLongUtil) "getCurrentTotalDigits")))
(java_overload UpgradableRTSLayerHudPaintable "updateInfo" 0 nil "")
(fn UpgradableRTSLayerHudPaintable.paint [self graphics]
  ((java_super SelectionHudPaintable "paint" 1) self graphics)
  (self.rtsLayerCompositePaintableLateInit_pUpgradableRTSLayerHudPaintable:paint graphics)
  (graphics:drawChars self.percentCompleteArray_pUpgradableRTSLayerHudPaintable 0 self.currentTotalDigits_pUpgradableRTSLayerHudPaintable (- (band (+ (+ self.imageX self.percentCompleteX_pUpgradableRTSLayerHudPaintable) 0x80000000) 0xFFFFFFFF) 0x80000000) self.costY 0)
  (graphics:drawString self.PERCENT_pUpgradableRTSLayerHudPaintable self.percentCompleteX2_pUpgradableRTSLayerHudPaintable self.costY 0)
  (: (self:getAnimationInterface) "paintXY" graphics self.imageX self.y)
  (values))
(do
  (java_overload UpgradableRTSLayerHudPaintable "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn UpgradableRTSLayerHudPaintable.setRtsLayer [self rtsLayer]
  (set self.rtsLayer_pUpgradableRTSLayerHudPaintable rtsLayer))
(do
  (java_overload UpgradableRTSLayerHudPaintable "setRtsLayer" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "RTSLayer")))) "ClassOrInterfaceType:RTSLayer"))
(fn UpgradableRTSLayerHudPaintable.getRtsLayer [self]
  self.rtsLayer_pUpgradableRTSLayerHudPaintable)
(java_overload UpgradableRTSLayerHudPaintable "getRtsLayer" 0 nil "")
(set UpgradableRTSLayerHudPaintable.instance_f (UpgradableRTSLayerHudPaintable.new))
UpgradableRTSLayerHudPaintable

