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
;; package org.allbinary.input.motion.button
(var BasicTouchInputFactory {})
(tset package.loaded "org.allbinary.input.motion.button.BasicTouchInputFactory" BasicTouchInputFactory)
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
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var InputToGameKeyMapping (java_lazy "org.allbinary.game.input.mapping.InputToGameKeyMapping"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TouchButtonInput (java_lazy "org.allbinary.input.motion.button.TouchButtonInput"))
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
(set BasicTouchInputFactory.__index BasicTouchInputFactory)
(set BasicTouchInputFactory.className "BasicTouchInputFactory")
(set BasicTouchInputFactory.javaClassName "org.allbinary.input.motion.button.BasicTouchInputFactory")
(fn BasicTouchInputFactory._init_fields [self]
  (set self.lockObject_pBasicTouchInputFactory (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY nil)
    (do
      (set self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY nil)))
  (if (= self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY nil)
    (do
      (set self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY nil)))
  (if (= self.SPECIAL_BUTTON_SIX nil)
    (do
      (set self.SPECIAL_BUTTON_SIX nil)))
  (if (= self.SPECIAL_BUTTON_FIVE nil)
    (do
      (set self.SPECIAL_BUTTON_FIVE nil)))
  (if (= self.SPECIAL_BUTTON_FOUR nil)
    (do
      (set self.SPECIAL_BUTTON_FOUR nil)))
  (if (= self.SPECIAL_BUTTON_THREE nil)
    (do
      (set self.SPECIAL_BUTTON_THREE nil)))
  (if (= self.SPECIAL_BUTTON_TWO nil)
    (do
      (set self.SPECIAL_BUTTON_TWO nil)))
  (if (= self.SPECIAL_BUTTON_ONE nil)
    (do
      (set self.SPECIAL_BUTTON_ONE nil)))
  (if (= self.UP nil)
    (do
      (set self.UP nil)))
  (if (= self.LEFT nil)
    (do
      (set self.LEFT nil)))
  (if (= self.RIGHT nil)
    (do
      (set self.RIGHT nil)))
  (if (= self.DOWN nil)
    (do
      (set self.DOWN nil)))
  (if (= self.NONE nil)
    (do
      (set self.NONE nil)))
  (set self.initialized_pBasicTouchInputFactory false)
  (set self.list_pBasicTouchInputFactory (BasicArrayListD.new)))
(fn BasicTouchInputFactory.getInstance []
  (if (rawequal BasicTouchInputFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set BasicTouchInputFactory.instance_f (BasicTouchInputFactory.new))))
  BasicTouchInputFactory.instance_f)
(fn BasicTouchInputFactory._jinit [self]
  (BasicTouchInputFactory._init_fields self)
  (var MAX (. (InputFactory.getInstance) "MAX"))
  (set self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY (TouchButtonInput.new (- (band (+ (- MAX 41) 0x80000000) 0xFFFFFFFF) 0x80000000) "Button 7 - Testing Only May Cross Over Key Values"))
  (set self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY (TouchButtonInput.new (- (band (+ (- MAX 42) 0x80000000) 0xFFFFFFFF) 0x80000000) "Button 8 - Testing Only May Cross Over Key Values"))
  (set self.SPECIAL_BUTTON_SIX (TouchButtonInput.new (- (band (+ (- MAX 30) 0x80000000) 0xFFFFFFFF) 0x80000000) "Button 6"))
  (set self.SPECIAL_BUTTON_FIVE (TouchButtonInput.new (- (band (+ (- MAX 31) 0x80000000) 0xFFFFFFFF) 0x80000000) "Button 5"))
  (set self.SPECIAL_BUTTON_FOUR (TouchButtonInput.new (- (band (+ (- MAX 32) 0x80000000) 0xFFFFFFFF) 0x80000000) "Button 4"))
  (set self.SPECIAL_BUTTON_THREE (TouchButtonInput.new (- (band (+ (- MAX 33) 0x80000000) 0xFFFFFFFF) 0x80000000) "Button 3"))
  (set self.SPECIAL_BUTTON_TWO (TouchButtonInput.new (- (band (+ (- MAX 34) 0x80000000) 0xFFFFFFFF) 0x80000000) "Button 2"))
  (set self.SPECIAL_BUTTON_ONE (TouchButtonInput.new (- (band (+ (- MAX 35) 0x80000000) 0xFFFFFFFF) 0x80000000) "Button 1"))
  (set self.UP (TouchButtonInput.new (- (band (+ (- MAX 36) 0x80000000) 0xFFFFFFFF) 0x80000000) "Up Button"))
  (set self.LEFT (TouchButtonInput.new (- (band (+ (- MAX 37) 0x80000000) 0xFFFFFFFF) 0x80000000) "Left Button"))
  (set self.RIGHT (TouchButtonInput.new (- (band (+ (- MAX 38) 0x80000000) 0xFFFFFFFF) 0x80000000) "Right Button"))
  (set self.DOWN (TouchButtonInput.new (- (band (+ (- MAX 39) 0x80000000) 0xFFFFFFFF) 0x80000000) "Down Button"))
  (set self.NONE (TouchButtonInput.new (- (band (+ (- MAX 40) 0x80000000) 0xFFFFFFFF) 0x80000000) "No Button"))
  self)
(fn BasicTouchInputFactory.new [...]
  (var self (setmetatable {} BasicTouchInputFactory))
  (BasicTouchInputFactory._jinit self ...)
  self)
(fn BasicTouchInputFactory.init [self inputToGameKeyMapping]
  (do
    (if (= self.lockObject_pBasicTouchInputFactory nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not self.initialized_pBasicTouchInputFactory)
      (do
        (set self.initialized_pBasicTouchInputFactory true)
        (self.list_pBasicTouchInputFactory:add self.UP)
        (self.list_pBasicTouchInputFactory:add self.LEFT)
        (self.list_pBasicTouchInputFactory:add self.RIGHT)
        (self.list_pBasicTouchInputFactory:add self.DOWN)
        (self.list_pBasicTouchInputFactory:add self.SPECIAL_BUTTON_TWO)
        (self.list_pBasicTouchInputFactory:add self.SPECIAL_BUTTON_FOUR)
        (self.list_pBasicTouchInputFactory:add self.SPECIAL_BUTTON_THREE)
        (self.list_pBasicTouchInputFactory:add self.SPECIAL_BUTTON_ONE)
        (self.list_pBasicTouchInputFactory:add self.SPECIAL_BUTTON_FIVE)
        (self.list_pBasicTouchInputFactory:add self.SPECIAL_BUTTON_SIX)
        (self.list_pBasicTouchInputFactory:add self.SPECIAL_BUTTON_SIX)
        (self.list_pBasicTouchInputFactory:add self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY)
        (self.list_pBasicTouchInputFactory:add self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY)
        (self:updateAllFromList self.list_pBasicTouchInputFactory inputToGameKeyMapping)))))
(fn BasicTouchInputFactory.updateAll [self inputToGameKeyMapping]
  (self:updateAllFromList self.list_pBasicTouchInputFactory inputToGameKeyMapping)
  (values))
(fn BasicTouchInputFactory.updateAllFromList [self list_jf inputToGameKeyMapping]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START_LABEL")) "appendint" (list_jf:size))) self "updateAll")
  (var touchButtonInput nil)
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (set touchButtonInput (. list_jf.objectArray (+ index 1)))
    (touchButtonInput:update inputToGameKeyMapping)))
(fn BasicTouchInputFactory.getList [self]
  self.list_pBasicTouchInputFactory)
(set BasicTouchInputFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
BasicTouchInputFactory

