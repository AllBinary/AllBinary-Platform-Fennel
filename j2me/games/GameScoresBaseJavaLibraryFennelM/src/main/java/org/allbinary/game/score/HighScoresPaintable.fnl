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
(var HighScoresPaintable {})
(tset package.loaded "org.allbinary.game.score.HighScoresPaintable" HighScoresPaintable)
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
(set HighScoresPaintable.__index HighScoresPaintable)
(set HighScoresPaintable.className "HighScoresPaintable")
(set HighScoresPaintable.javaClassName "org.allbinary.game.score.HighScoresPaintable")
(setmetatable HighScoresPaintable {"__index" Paintable})
(set HighScoresPaintable.java_implements " ColorChangeListener UpdateMyFontInterface ")
(do
  (set HighScoresPaintable.java_interfaces (fn []
      [ColorChangeListener UpdateMyFontInterface])))
(fn HighScoresPaintable._init_fields [self]
  (set self.displayInfoSingleton (DisplayInfoSingleton.getInstance))
  (set self.myFontProcessor (UpdateMyFontProcessor.new self))
  (set self.basicColor (. (BasicColorFactory.getInstance) "WHITE"))
  (set self.highScores (NullHighScoresSingletonFactory.getInstance))
  (set self.anchor Anchor.TOP_LEFT)
  (if (= self.charHeight nil)
    (do
      (set self.charHeight 0))))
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
  (set self.charHeight (font:getHeight))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(do
  (java_overload HighScoresPaintable "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn HighScoresPaintable.onEvent [self eventObject]
  (var colorChangeEvent eventObject)
  (set self.basicColor (colorChangeEvent:getBasicColorP)))
(do
  (java_overload HighScoresPaintable "onEvent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryEventObject"))))))
(fn HighScoresPaintable.paint [self graphics]
  (self.myFontProcessor:process graphics)
  (var width (self.displayInfoSingleton:getLastWidth))
  (var height (self.displayInfoSingleton:getLastHeight))
  (graphics:setColor ((. (require "allbinary_java") "number_value") (self:getBasicColorP) "intValue"))
  (var heading (self.highScores:getHeading))
  (var topScoresWidth (// (pick-values 1 (: (graphics:getFont) "stringWidth" heading)) (lshift 1 1)))
  (var charHeight self.charHeight)
  (graphics:drawString heading (- (// width (lshift 1 1)) topScoresWidth) charHeight self.anchor)
  (graphics:drawString (self.highScores:getColumnOneHeading) 10 (* charHeight 3) self.anchor)
  (var columnTwoHeading (self.highScores:getColumnTwoHeading))
  (var columnTwoHeadingWidth (: (graphics:getFont) "stringWidth" columnTwoHeading))
  (graphics:drawString columnTwoHeading (- (- width 10) columnTwoHeadingWidth) (* charHeight 3) self.anchor)
  (var index 4)
  (var largestSecondColumnWidth columnTwoHeadingWidth)
  (var list_jf (self.highScores:getList))
  (var size (list_jf:size))
  (var vectorIndex 0)
  (var highScore nil)
  (while (and (< vectorIndex size) (< (* charHeight index) (- height (* charHeight 2))))
    (set highScore (. list_jf.objectArray (+ vectorIndex 1)))
    (var nextScoreWidth (: (graphics:getFont) "stringWidth" (highScore:getScoreString)))
    (if (> nextScoreWidth largestSecondColumnWidth)
      (do
        (set largestSecondColumnWidth nextScoreWidth)))
    (set vectorIndex (+ vectorIndex 1)))
  (set vectorIndex 0)
  (while (and (< vectorIndex size) (< (* charHeight index) (- height (* charHeight 2))))
    (set highScore (. list_jf.objectArray (+ vectorIndex 1)))
    (graphics:drawString (highScore:getName) 10 (* charHeight index) self.anchor)
    (graphics:drawString (highScore:getScoreString) (- (- width 10) largestSecondColumnWidth) (* charHeight index) self.anchor)
    (set index (+ index 1))
    (set vectorIndex (+ vectorIndex 1))))
(do
  (java_overload HighScoresPaintable "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn HighScoresPaintable.setBasicColorP [self basicColor]
  (set self.basicColor basicColor))
(do
  (java_overload HighScoresPaintable "setBasicColorP" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "BasicColor"))))))
(fn HighScoresPaintable.getBasicColorP [self]
  self.basicColor)
(java_overload HighScoresPaintable "getBasicColorP" 0)
(fn HighScoresPaintable.setHighScores [self highScores]
  (set self.highScores highScores))
(do
  (java_overload HighScoresPaintable "setHighScores" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "HighScores"))))))
HighScoresPaintable

