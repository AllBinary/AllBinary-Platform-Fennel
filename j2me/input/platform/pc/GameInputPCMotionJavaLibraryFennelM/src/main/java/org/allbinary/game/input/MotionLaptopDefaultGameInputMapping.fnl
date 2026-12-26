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
(var MotionLaptopDefaultGameInputMapping {})
(tset package.loaded "org.allbinary.game.input.MotionLaptopDefaultGameInputMapping" MotionLaptopDefaultGameInputMapping)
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
(var GamePersistanceStrings (java_lazy "org.allbinary.game.configuration.persistance.GamePersistanceStrings"))
(var InputToGameKeyMapping (java_lazy "org.allbinary.game.input.mapping.InputToGameKeyMapping"))
(var PersistentInputMapping (require "org.allbinary.game.input.mapping.PersistentInputMapping"))
(var BasicTouchInputFactory (java_lazy "org.allbinary.input.motion.button.BasicTouchInputFactory"))
(var TouchMotionGestureFactory (java_lazy "org.allbinary.input.motion.gesture.TouchMotionGestureFactory"))
(var GameKeyFactory (java_lazy "org.allbinary.game.input.GameKeyFactory"))
(var PCKeyFactory (java_lazy "org.allbinary.game.input.PCKeyFactory"))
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
(set MotionLaptopDefaultGameInputMapping.__index MotionLaptopDefaultGameInputMapping)
(set MotionLaptopDefaultGameInputMapping.className "MotionLaptopDefaultGameInputMapping")
(set MotionLaptopDefaultGameInputMapping.javaClassName "org.allbinary.game.input.MotionLaptopDefaultGameInputMapping")
(setmetatable MotionLaptopDefaultGameInputMapping {"__index" PersistentInputMapping})
(fn MotionLaptopDefaultGameInputMapping._jinit [self]
  (java_super_init PersistentInputMapping self (. (GamePersistanceStrings.getInstance) "DEFAULT_INPUT_MAPPING_RECORD_ID"))
  (var pcKeyFactory (PCKeyFactory.getInstance))
  (var inputToGameKeyMapping (self:getInputMapping))
  (var gameKeyFactory (GameKeyFactory.getInstance))
  (var touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
  (var basicTouchInputFactory (BasicTouchInputFactory.getInstance))
  (inputToGameKeyMapping:add gameKeyFactory.FIRE pcKeyFactory.ENTER)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM1 pcKeyFactory.FOUR)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM1 pcKeyFactory._P)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM1 pcKeyFactory.p)
  (inputToGameKeyMapping:add gameKeyFactory.UP pcKeyFactory.DPAD_UP)
  (inputToGameKeyMapping:add gameKeyFactory.DOWN pcKeyFactory.DPAD_DOWN)
  (inputToGameKeyMapping:add gameKeyFactory.LEFT pcKeyFactory.DPAD_LEFT)
  (inputToGameKeyMapping:add gameKeyFactory.RIGHT pcKeyFactory.DPAD_RIGHT)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM7 pcKeyFactory._Y)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM9 pcKeyFactory._I)
  (inputToGameKeyMapping:add gameKeyFactory.UP pcKeyFactory._U)
  (inputToGameKeyMapping:add gameKeyFactory.LEFT pcKeyFactory._H)
  (inputToGameKeyMapping:add gameKeyFactory.RIGHT pcKeyFactory._J)
  (inputToGameKeyMapping:add gameKeyFactory.DOWN pcKeyFactory._N)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM5 pcKeyFactory._M)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM7 pcKeyFactory.y)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM9 pcKeyFactory.i)
  (inputToGameKeyMapping:add gameKeyFactory.UP pcKeyFactory.u)
  (inputToGameKeyMapping:add gameKeyFactory.LEFT pcKeyFactory.h)
  (inputToGameKeyMapping:add gameKeyFactory.RIGHT pcKeyFactory.j)
  (inputToGameKeyMapping:add gameKeyFactory.DOWN pcKeyFactory.n)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM5 pcKeyFactory.m)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM7 pcKeyFactory._Q)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM9 pcKeyFactory._E)
  (inputToGameKeyMapping:add gameKeyFactory.UP pcKeyFactory._W)
  (inputToGameKeyMapping:add gameKeyFactory.LEFT pcKeyFactory._A)
  (inputToGameKeyMapping:add gameKeyFactory.RIGHT pcKeyFactory._D)
  (inputToGameKeyMapping:add gameKeyFactory.DOWN pcKeyFactory._S)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM5 pcKeyFactory._X)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM7 pcKeyFactory.q)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM9 pcKeyFactory.e)
  (inputToGameKeyMapping:add gameKeyFactory.UP pcKeyFactory.w)
  (inputToGameKeyMapping:add gameKeyFactory.LEFT pcKeyFactory.a)
  (inputToGameKeyMapping:add gameKeyFactory.RIGHT pcKeyFactory.d)
  (inputToGameKeyMapping:add gameKeyFactory.DOWN pcKeyFactory.s)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM5 pcKeyFactory.x)
  (inputToGameKeyMapping:add gameKeyFactory.UP touchMotionGestureFactory.UP)
  (inputToGameKeyMapping:add gameKeyFactory.DOWN touchMotionGestureFactory.DOWN)
  (inputToGameKeyMapping:add gameKeyFactory.LEFT touchMotionGestureFactory.LEFT)
  (inputToGameKeyMapping:add gameKeyFactory.RIGHT touchMotionGestureFactory.RIGHT)
  (inputToGameKeyMapping:add gameKeyFactory.UP basicTouchInputFactory.UP)
  (inputToGameKeyMapping:add gameKeyFactory.LEFT basicTouchInputFactory.LEFT)
  (inputToGameKeyMapping:add gameKeyFactory.RIGHT basicTouchInputFactory.RIGHT)
  (inputToGameKeyMapping:add gameKeyFactory.DOWN basicTouchInputFactory.DOWN)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM0 basicTouchInputFactory.SPECIAL_BUTTON_FIVE)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM7 basicTouchInputFactory.SPECIAL_BUTTON_FOUR)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM9 basicTouchInputFactory.SPECIAL_BUTTON_THREE)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM1 basicTouchInputFactory.SPECIAL_BUTTON_TWO)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM3 basicTouchInputFactory.SPECIAL_BUTTON_ONE)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM2 basicTouchInputFactory.SPECIAL_BUTTON_SIX)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM3 pcKeyFactory.THREE)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM0 pcKeyFactory.ZERO)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM0 pcKeyFactory.ONE)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_NUM0 pcKeyFactory.SPACE)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_POUND pcKeyFactory.DEL)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_POUND pcKeyFactory.TWO)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_STAR pcKeyFactory.ESCAPE)
  (inputToGameKeyMapping:add gameKeyFactory.KEY_STAR pcKeyFactory.STAR)
  (inputToGameKeyMapping:add gameKeyFactory.LEVEL_DOWN pcKeyFactory.COMMA)
  (inputToGameKeyMapping:add gameKeyFactory.LEVEL_UP pcKeyFactory.PERIOD)
  self)
(fn MotionLaptopDefaultGameInputMapping.new [...]
  (var self (setmetatable {} MotionLaptopDefaultGameInputMapping))
  (MotionLaptopDefaultGameInputMapping._jinit self ...)
  self)
MotionLaptopDefaultGameInputMapping

