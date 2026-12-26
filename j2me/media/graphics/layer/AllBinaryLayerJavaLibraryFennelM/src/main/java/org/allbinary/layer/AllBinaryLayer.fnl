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
;; package org.allbinary.layer
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AllBinaryLayer {})
(tset package.loaded "org.allbinary.layer.AllBinaryLayer" AllBinaryLayer)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var BasicGroupFactory (java_lazy "org.allbinary.game.identification.BasicGroupFactory"))
(var Group (java_lazy "org.allbinary.game.identification.Group"))
(var GPoint (java_lazy "org.allbinary.graphics.GPoint"))
(var Rectangle (java_lazy "org.allbinary.graphics.Rectangle"))
(var RectangleFactory (java_lazy "org.allbinary.graphics.RectangleFactory"))
(var OpenGLFeatureUtil (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureUtil"))
(var TsUtil (java_lazy "org.allbinary.TsUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var PositionStrings (java_lazy "org.allbinary.math.PositionStrings"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var ViewPositionBase (java_lazy "org.allbinary.view.ViewPositionBase"))
(var ViewPositionEvent (java_lazy "org.allbinary.view.event.ViewPositionEvent"))
(var Layer (require "org.allbinary.layer.Layer"))
(var LayerInterface (require "org.allbinary.layer.LayerInterface"))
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
(set AllBinaryLayer.__index AllBinaryLayer)
(set AllBinaryLayer.className "AllBinaryLayer")
(set AllBinaryLayer.javaClassName "org.allbinary.layer.AllBinaryLayer")
(setmetatable AllBinaryLayer {"__index" Layer})
(set AllBinaryLayer.java_implements " LayerInterface ")
(do
  (set AllBinaryLayer.java_interfaces (fn []
      [LayerInterface])))
(fn AllBinaryLayer._init_fields [self]
  (set self.viewPositionEvent (ViewPositionEvent.new self))
  (if (= self.halfWidth_pAllBinaryLayer nil)
    (do
      (set self.halfWidth_pAllBinaryLayer 0)))
  (if (= self.halfHeight_pAllBinaryLayer nil)
    (do
      (set self.halfHeight_pAllBinaryLayer 0)))
  (if (= self.name_f_pAllBinaryLayer nil)
    (do
      (set self.name_f_pAllBinaryLayer nil)))
  (set self.viewPosition_pAllBinaryLayer ViewPositionBase.NULL_VIEW_POSITION))
(fn AllBinaryLayer._jinit [self name rectangle viewPosition]
  (java_super_init Layer self (rectangle:getWidth) (rectangle:getHeight))
  (AllBinaryLayer._init_fields self)
  (var localName nil)
  (set localName ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" name) "append" (. (CommonSeps.getInstance) "COLON")) "append" (string.format "%x" (band (pick-values 1 (: (TsUtil.getInstance) "hashCode" self)) 0xFFFFFFFF)))))
  (set self.name_f_pAllBinaryLayer localName)
  (var point (rectangle:getPoint))
  (self:setPosition (point:getX) (point:getY) (point:getZ))
  (self:setHalfWidth (// (pick-values 1 (self:getWidth)) (lshift 1 (band 1 31))))
  (self:setHalfHeight (// (pick-values 1 (self:getHeight)) (lshift 1 (band 1 31))))
  (set self.viewPosition_pAllBinaryLayer viewPosition)
  (self.viewPosition_pAllBinaryLayer:setAllbinaryLayer self)
  self)
(fn AllBinaryLayer.new [...]
  (var self (setmetatable {} AllBinaryLayer))
  (AllBinaryLayer._jinit self ...)
  self)
(fn AllBinaryLayer.setPosition [self x y z]
  ((java_super Layer "setPosition" 3) self x y z)
  (values))
(do
  (java_overload AllBinaryLayer "setPosition" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number"))) "INT:,INT:,INT:"))
(fn AllBinaryLayer.moveDXYZ [self dx dy dz]
  ((java_super Layer "moveDXYZ" 3) self dx dy dz)
  (values))
(do
  (java_overload AllBinaryLayer "moveDXYZ" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")) (= (type java_a3) "number"))) "INT:,INT:,INT:"))
(fn AllBinaryLayer.getXP [self]
  ((java_super Layer "getXP" 0) self))
(java_overload AllBinaryLayer "getXP" 0 nil "")
(fn AllBinaryLayer.getYP [self]
  ((java_super Layer "getYP" 0) self))
(java_overload AllBinaryLayer "getYP" 0 nil "")
(fn AllBinaryLayer.getZP [self]
  ((java_super Layer "getZP" 0) self))
(java_overload AllBinaryLayer "getZP" 0 nil "")
(fn AllBinaryLayer.getWidth [self]
  ((java_super Layer "getWidth" 0) self))
(java_overload AllBinaryLayer "getWidth" 0 nil "")
(fn AllBinaryLayer.getHeight [self]
  ((java_super Layer "getHeight" 0) self))
(java_overload AllBinaryLayer "getHeight" 0 nil "")
(fn AllBinaryLayer.setVisible [self visible]
  ((java_super Layer "setVisible" 1) self visible)
  (values))
(do
  (java_overload AllBinaryLayer "setVisible" 1 (fn [java_a1]
      (and true (= (type java_a1) "boolean"))) "BOOLEAN:"))
(fn AllBinaryLayer.isVisible [self]
  ((java_super Layer "isVisible" 0) self))
(java_overload AllBinaryLayer "isVisible" 0 nil "")
(fn AllBinaryLayer.paint [self graphics]
  ((java_super Layer "paint" 1) self graphics)
  (values))
(do
  (java_overload AllBinaryLayer "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn AllBinaryLayer.onChangeEvent [self layerManagerEvent] nil)
(do
  (java_overload AllBinaryLayer "onChangeEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ViewPositionEvent")))) "ClassOrInterfaceType:ViewPositionEvent"))
(fn AllBinaryLayer.paintThreed [self graphics] nil)
(do
  (java_overload AllBinaryLayer "paintThreed" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn AllBinaryLayer.release [self] nil)
(java_overload AllBinaryLayer "release" 0 nil "")
(fn AllBinaryLayer.getX2 [self]
  (- (band (+ (+ (self:getXP) (self:getWidth)) 0x80000000) 0xFFFFFFFF) 0x80000000))
(java_overload AllBinaryLayer "getX2" 0 nil "")
(fn AllBinaryLayer.getY2 [self]
  (- (band (+ (+ (self:getYP) (self:getHeight)) 0x80000000) 0xFFFFFFFF) 0x80000000))
(java_overload AllBinaryLayer "getY2" 0 nil "")
(fn AllBinaryLayer.getZ2 [self]
  (- (band (+ (+ (self:getZP) (self:getDepth)) 0x80000000) 0xFFFFFFFF) 0x80000000))
(java_overload AllBinaryLayer "getZ2" 0 nil "")
(fn AllBinaryLayer.getName [self]
  self.name_f_pAllBinaryLayer)
(java_overload AllBinaryLayer "getName" 0 nil "")
(fn AllBinaryLayer.setHalfWidth [self halfWidth]
  (set self.halfWidth_pAllBinaryLayer halfWidth))
(do
  (java_overload AllBinaryLayer "setHalfWidth" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn AllBinaryLayer.getHalfWidth [self]
  self.halfWidth_pAllBinaryLayer)
(java_overload AllBinaryLayer "getHalfWidth" 0 nil "")
(fn AllBinaryLayer.setHalfHeight [self halfHeight]
  (set self.halfHeight_pAllBinaryLayer halfHeight))
(do
  (java_overload AllBinaryLayer "setHalfHeight" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn AllBinaryLayer.getHalfHeight [self]
  self.halfHeight_pAllBinaryLayer)
(java_overload AllBinaryLayer "getHalfHeight" 0 nil "")
(fn AllBinaryLayer.getHalfDepth [self]
  (java_idiv (- (band (+ (pick-values 1 (self:getDepth)) 0x80000000) 0xFFFFFFFF) 0x80000000) 2))
(java_overload AllBinaryLayer "getHalfDepth" 0 nil "")
(fn AllBinaryLayer.getViewPosition [self]
  self.viewPosition_pAllBinaryLayer)
(java_overload AllBinaryLayer "getViewPosition" 0 nil "")
(fn AllBinaryLayer.setViewPosition [self viewPosition]
  (set self.viewPosition_pAllBinaryLayer viewPosition))
(do
  (java_overload AllBinaryLayer "setViewPosition" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ViewPositionBase")))) "ClassOrInterfaceType:ViewPositionBase"))
(fn AllBinaryLayer.getGroupInterface [self]
  (. (BasicGroupFactory.getInstance) "NONE_ARRAY"))
(java_overload AllBinaryLayer "getGroupInterface" 0 nil "")
(fn AllBinaryLayer.implmentsTickableInterface [self]
  false)
(java_overload AllBinaryLayer "implmentsTickableInterface" 0 nil "")
(fn AllBinaryLayer.implmentsGameInputInterface [self]
  false)
(java_overload AllBinaryLayer "implmentsGameInputInterface" 0 nil "")
(fn AllBinaryLayer.implmentsArtificialIntelligenceCompositeInterface [self]
  false)
(java_overload AllBinaryLayer "implmentsArtificialIntelligenceCompositeInterface" 0 nil "")
(fn AllBinaryLayer.implmentsCollidableInterface [self]
  false)
(java_overload AllBinaryLayer "implmentsCollidableInterface" 0 nil "")
(fn AllBinaryLayer.implementsThreedInterface [self]
  (: (OpenGLFeatureUtil.getInstance) "isAnyThreed"))
(java_overload AllBinaryLayer "implementsThreedInterface" 0 nil "")
(fn AllBinaryLayer.getType [self]
  (- 1))
(java_overload AllBinaryLayer "getType" 0 nil "")
(fn AllBinaryLayer.getMultiPlayerType [self]
  (- 1))
(java_overload AllBinaryLayer "getMultiPlayerType" 0 nil "")
(fn AllBinaryLayer.toStringAppend [self stringBuffer]
  (var commonSeps (CommonSeps.getInstance))
  (var positionStrings (PositionStrings.getInstance))
  (var commonLabels (CommonLabels.getInstance))
  (stringBuffer:append (self:getName))
  (stringBuffer:append commonSeps.COLON)
  (stringBuffer:append AllBinaryLayer.TYPE)
  (stringBuffer:appendint (self:getType))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append positionStrings.X_LABEL)
  (stringBuffer:appendint (self:getXP))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append positionStrings.Y_LABEL)
  (stringBuffer:appendint (self:getYP))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append positionStrings.Z_LABEL)
  (stringBuffer:appendint (self:getZP))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append commonLabels.WIDTH_LABEL)
  (stringBuffer:appendint (self:getWidth))
  (stringBuffer:append commonSeps.SPACE)
  (stringBuffer:append commonLabels.HEIGHT_LABEL)
  (stringBuffer:appendint (self:getHeight))
  (values))
(do
  (java_overload AllBinaryLayer "toStringAppend" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "StringMaker")))) "ClassOrInterfaceType:StringMaker"))
(fn AllBinaryLayer.toString [self]
  (var stringBuffer (StringMaker.new))
  (self:toStringAppend stringBuffer)
  ((. (require "allbinary_java") "to_string") stringBuffer))
(java_overload AllBinaryLayer "toString" 0 nil "")
(do
  (set AllBinaryLayer.__tostring (fn [self]
      (self:toString))))
(set AllBinaryLayer.NULL_ALLBINARY_LAYER (AllBinaryLayer.new (. (StringUtil.getInstance) "EMPTY_STRING") RectangleFactory.SINGLETON ViewPositionBase.NULL_VIEW_POSITION))
(set AllBinaryLayer.TYPE "Type: ")
AllBinaryLayer

