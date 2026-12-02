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
;; package org.allbinary.game.displayable.canvas
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var GamePerformanceInitUpdatePaintable {})
(tset package.loaded "org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable" GamePerformanceInitUpdatePaintable)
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
(var GameStatisticsFactory (java_lazy "org.allbinary.canvas.GameStatisticsFactory"))
(var BasicColorFactory (java_lazy "org.allbinary.graphics.color.BasicColorFactory"))
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
(var MyFontProcessor (java_lazy "org.allbinary.graphics.font.MyFontProcessor"))
(var UpdateMyFontInterface (java_lazy "org.allbinary.graphics.font.UpdateMyFontInterface"))
(var UpdateMyFontProcessor (java_lazy "org.allbinary.graphics.font.UpdateMyFontProcessor"))
(var InitUpdatePaintable (require "org.allbinary.graphics.paint.InitUpdatePaintable"))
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
(set GamePerformanceInitUpdatePaintable.__index GamePerformanceInitUpdatePaintable)
(set GamePerformanceInitUpdatePaintable.className "GamePerformanceInitUpdatePaintable")
(set GamePerformanceInitUpdatePaintable.javaClassName "org.allbinary.game.displayable.canvas.GamePerformanceInitUpdatePaintable")
(setmetatable GamePerformanceInitUpdatePaintable {"__index" InitUpdatePaintable})
(set GamePerformanceInitUpdatePaintable.java_implements " UpdateMyFontInterface ")
(do
  (set GamePerformanceInitUpdatePaintable.java_interfaces (fn []
      [UpdateMyFontInterface])))
(fn GamePerformanceInitUpdatePaintable._init_fields [self]
  (set self.halfHeight (: (DisplayInfoSingleton.getInstance) "getLastHalfHeight"))
  (set self.yArray {"jt" "I" 1 (+ self.halfHeight 30) 2 (+ self.halfHeight 30) 3 (+ (+ self.halfHeight 30) 15) 4 (+ (+ self.halfHeight 30) 15) 5 (+ (+ self.halfHeight 30) 30) 6 (+ (+ self.halfHeight 30) 30) 7 (+ (+ self.halfHeight 30) 45) 8 (+ (+ self.halfHeight 30) 45)})
  (set self.myFontProcessor (UpdateMyFontProcessor.new self))
  (set self.baseRefreshHelperCharArray (java_new_array "\0" 0 0))
  (if (= self.defaultStringWidth nil)
    (do
      (set self.defaultStringWidth 0)))
  (set self.RED ((. (require "allbinary_java") "number_value") (. (BasicColorFactory.getInstance) "RED") "intValue")))
(fn GamePerformanceInitUpdatePaintable._jinit [self]
  (java_super_init InitUpdatePaintable self)
  (GamePerformanceInitUpdatePaintable._init_fields self)
  self)
(fn GamePerformanceInitUpdatePaintable.new []
  (GamePerformanceInitUpdatePaintable._jinit (setmetatable {} GamePerformanceInitUpdatePaintable)))
(fn GamePerformanceInitUpdatePaintable.updateMeasurement [self graphics]
  (var font (graphics:getFont))
  (set self.defaultStringWidth (MyFontProcessor.defaultStringWidth font 2))
  (set self.myFontProcessor (MyFontProcessor.getInstance)))
(do
  (java_overload GamePerformanceInitUpdatePaintable "updateMeasurement" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
(fn GamePerformanceInitUpdatePaintable.init [self] nil)
(java_overload GamePerformanceInitUpdatePaintable "init" 0)
(fn GamePerformanceInitUpdatePaintable.update [self]
  (set self.baseRefreshHelperCharArray (: (GameStatisticsFactory.getInstance) "to2DCharArray")))
(java_overload GamePerformanceInitUpdatePaintable "update" 0)
(fn GamePerformanceInitUpdatePaintable.paint [self graphics]
  (self.myFontProcessor:process graphics)
  (graphics:setColor self.RED)
  (var charArray nil)
  (var charArray2 nil)
  (var size2 0)
  (var size3 0)
  (var size (- (or self.baseRefreshHelperCharArray.n (length self.baseRefreshHelperCharArray)) 2))
  (for [index size 0 (- 2)]
    (set charArray (. self.baseRefreshHelperCharArray (+ index 1)))
    (set charArray2 (. self.baseRefreshHelperCharArray (+ (+ index 1) 1)))
    (set size2 (or charArray.n (length charArray)))
    (set size3 (or charArray2.n (length charArray2)))
    (graphics:drawChars charArray 0 size2 0 (. self.yArray (+ index 1)) 0)
    (graphics:drawChars charArray2 0 size3 (* size2 self.defaultStringWidth) (. self.yArray (+ (+ index 1) 1)) 0)))
(do
  (java_overload GamePerformanceInitUpdatePaintable "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics"))))))
GamePerformanceInitUpdatePaintable

