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
;; package org.allbinary.game.score
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var HighScoresPaintable {})
(tset package.loaded "org.allbinary.game.score.HighScoresPaintable" HighScoresPaintable)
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
(var Anchor (java_lazy "org.allbinary.graphics.Anchor"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var ColorChangeEvent (java_lazy "org.allbinary.graphics.color.ColorChangeEvent"))
(var ColorChangeListener (java_lazy "org.allbinary.graphics.color.ColorChangeListener"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var Paintable (require "org.allbinary.graphics.paint.Paintable"))
(var AllBinaryEventObject (java_lazy "org.allbinary.logic.util.event.AllBinaryEventObject"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var HighScore (java_lazy "org.allbinary.game.score.HighScore"))
(var HighScores (java_lazy "org.allbinary.game.score.HighScores"))
(var NullHighScoresSingletonFactory (java_lazy "org.allbinary.game.score.NullHighScoresSingletonFactory"))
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
(set HighScoresPaintable.__index HighScoresPaintable)
(set HighScoresPaintable.className "HighScoresPaintable")
(set HighScoresPaintable.javaClassName "org.allbinary.game.score.HighScoresPaintable")
(setmetatable HighScoresPaintable {"__index" Paintable})
(set HighScoresPaintable.java_implements " ColorChangeListener UpdateMyFontInterface ")
(do
  (set HighScoresPaintable.java_interfaces (fn []
      [ColorChangeListener UpdateMyFontInterface])))
(fn HighScoresPaintable._init_fields [self]
  (set self.displayInfoSingleton_pHighScoresPaintable (DisplayInfoSingleton.getInstance))
  (set self.myFontProcessor_pHighScoresPaintable (UpdateMyFontProcessor.new self))
  (set self.basicColor_pHighScoresPaintable (. (BasicColorFactory.getInstance) "WHITE"))
  (set self.highScores_pHighScoresPaintable (NullHighScoresSingletonFactory.getInstance))
  (set self.anchor_pHighScoresPaintable Anchor.TOP_LEFT)
  (if (= self.charHeight_pHighScoresPaintable nil)
    (do
      (set self.charHeight_pHighScoresPaintable 0))))
(fn HighScoresPaintable._jinit [self]
  (java_super_init Paintable self)
  (HighScoresPaintable._init_fields self)
  self)
(fn HighScoresPaintable.new [...]
  (var self (setmetatable {} HighScoresPaintable))
  (HighScoresPaintable._jinit self ...)
  self)
(fn HighScoresPaintable.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.charHeight_pHighScoresPaintable (font:getHeight))
  (set self.myFontProcessor_pHighScoresPaintable (MyFontProcessor.getInstance)))
(do
  (java_overload HighScoresPaintable "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn HighScoresPaintable.onEvent [self eventObject]
  (var colorChangeEvent eventObject)
  (set self.basicColor_pHighScoresPaintable (colorChangeEvent:getBasicColorP)))
(do
  (java_overload HighScoresPaintable "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject")))) "ClassOrInterfaceType:AllBinaryEventObject"))
(fn HighScoresPaintable.paint [self graphics]
  (self.myFontProcessor_pHighScoresPaintable:process graphics)
  (var width (self.displayInfoSingleton_pHighScoresPaintable:getLastWidth))
  (var height (self.displayInfoSingleton_pHighScoresPaintable:getLastHeight))
  (graphics:setColor ((. (require "allbinary_java") "number_value") (self:getBasicColorP) "intValue"))
  (var heading (self.highScores_pHighScoresPaintable:getHeading))
  (var topScoresWidth (// (pick-values 1 (: (graphics:getFont) "stringWidth" heading)) (lshift 1 (band 1 31))))
  (var charHeight self.charHeight_pHighScoresPaintable)
  (graphics:drawString heading (- (// width (lshift 1 (band 1 31))) topScoresWidth) charHeight self.anchor_pHighScoresPaintable)
  (graphics:drawString (self.highScores_pHighScoresPaintable:getColumnOneHeading) 10 (- (band (+ (* charHeight 3) 0x80000000) 0xFFFFFFFF) 0x80000000) self.anchor_pHighScoresPaintable)
  (var columnTwoHeading (self.highScores_pHighScoresPaintable:getColumnTwoHeading))
  (var columnTwoHeadingWidth (: (graphics:getFont) "stringWidth" columnTwoHeading))
  (graphics:drawString columnTwoHeading (- (band (+ (- (- width 10) columnTwoHeadingWidth) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (* charHeight 3) 0x80000000) 0xFFFFFFFF) 0x80000000) self.anchor_pHighScoresPaintable)
  (var index 4)
  (var largestSecondColumnWidth columnTwoHeadingWidth)
  (var list_jf (self.highScores_pHighScoresPaintable:getList))
  (var size (list_jf:size))
  (var vectorIndex 0)
  (var highScore nil)
  (while (and (< vectorIndex size) (< (- (band (+ (* charHeight index) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- height (* charHeight 2)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
    (set highScore (. list_jf.objectArray (+ vectorIndex 1)))
    (var nextScoreWidth (: (graphics:getFont) "stringWidth" (highScore:getScoreString)))
    (if (> nextScoreWidth largestSecondColumnWidth)
      (do
        (set largestSecondColumnWidth nextScoreWidth)))
    (set vectorIndex (- (band (+ (+ vectorIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))
  (set vectorIndex 0)
  (while (and (< vectorIndex size) (< (- (band (+ (* charHeight index) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (- height (* charHeight 2)) 0x80000000) 0xFFFFFFFF) 0x80000000)))
    (set highScore (. list_jf.objectArray (+ vectorIndex 1)))
    (graphics:drawString (highScore:getName) 10 (- (band (+ (* charHeight index) 0x80000000) 0xFFFFFFFF) 0x80000000) self.anchor_pHighScoresPaintable)
    (graphics:drawString (highScore:getScoreString) (- (band (+ (- (- width 10) largestSecondColumnWidth) 0x80000000) 0xFFFFFFFF) 0x80000000) (- (band (+ (* charHeight index) 0x80000000) 0xFFFFFFFF) 0x80000000) self.anchor_pHighScoresPaintable)
    (set index (- (band (+ (+ index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (set vectorIndex (- (band (+ (+ vectorIndex 1) 0x80000000) 0xFFFFFFFF) 0x80000000))))
(do
  (java_overload HighScoresPaintable "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
(fn HighScoresPaintable.setBasicColorP [self basicColor]
  (set self.basicColor_pHighScoresPaintable basicColor))
(do
  (java_overload HighScoresPaintable "setBasicColorP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor")))) "ClassOrInterfaceType:BasicColor"))
(fn HighScoresPaintable.getBasicColorP [self]
  self.basicColor_pHighScoresPaintable)
(java_overload HighScoresPaintable "getBasicColorP" 0 nil "")
(fn HighScoresPaintable.setHighScores [self highScores]
  (set self.highScores_pHighScoresPaintable highScores))
(do
  (java_overload HighScoresPaintable "setHighScores" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HighScores")))) "ClassOrInterfaceType:HighScores"))
HighScoresPaintable

