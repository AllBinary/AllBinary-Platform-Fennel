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
(var InputFactory (java_lazy "org.allbinary.game.input.InputFactory"))
(var InputToGameKeyMapping (java_lazy "org.allbinary.game.input.mapping.InputToGameKeyMapping"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TouchButtonInput (java_lazy "org.allbinary.input.motion.button.TouchButtonInput"))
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
(set BasicTouchInputFactory.__index BasicTouchInputFactory)
(set BasicTouchInputFactory.className "BasicTouchInputFactory")
(set BasicTouchInputFactory.javaClassName "org.allbinary.input.motion.button.BasicTouchInputFactory")
(fn BasicTouchInputFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.SPECIAL_BUTTON_SIX (TouchButtonInput.new (- (. (InputFactory.getInstance) "MAX") 30) "Button 6"))
  (set self.SPECIAL_BUTTON_FIVE (TouchButtonInput.new (- (. (InputFactory.getInstance) "MAX") 31) "Button 5"))
  (set self.SPECIAL_BUTTON_FOUR (TouchButtonInput.new (- (. (InputFactory.getInstance) "MAX") 32) "Button 4"))
  (set self.SPECIAL_BUTTON_THREE (TouchButtonInput.new (- (. (InputFactory.getInstance) "MAX") 33) "Button 3"))
  (set self.SPECIAL_BUTTON_TWO (TouchButtonInput.new (- (. (InputFactory.getInstance) "MAX") 34) "Button 2"))
  (set self.SPECIAL_BUTTON_ONE (TouchButtonInput.new (- (. (InputFactory.getInstance) "MAX") 35) "Button 1"))
  (set self.UP (TouchButtonInput.new (- (. (InputFactory.getInstance) "MAX") 36) "Up Button"))
  (set self.LEFT (TouchButtonInput.new (- (. (InputFactory.getInstance) "MAX") 37) "Left Button"))
  (set self.RIGHT (TouchButtonInput.new (- (. (InputFactory.getInstance) "MAX") 38) "Right Button"))
  (set self.DOWN (TouchButtonInput.new (- (. (InputFactory.getInstance) "MAX") 39) "Down Button"))
  (set self.NONE (TouchButtonInput.new (- (. (InputFactory.getInstance) "MAX") 40) "No Button"))
  (set self.initialized false)
  (tset self "list" (BasicArrayListD.new)))
(fn BasicTouchInputFactory._jinit [self]
  (BasicTouchInputFactory._init_fields self)
  self)
(fn BasicTouchInputFactory.new []
  (BasicTouchInputFactory._jinit (setmetatable {} BasicTouchInputFactory)))
(fn BasicTouchInputFactory.getInstance []
  (if (rawequal BasicTouchInputFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set BasicTouchInputFactory.instance_f (BasicTouchInputFactory.new))))
  BasicTouchInputFactory.instance_f)
(fn BasicTouchInputFactory.init [self inputToGameKeyMapping]
  (if (not self.initialized)
    (do
      (set self.initialized true)
      (: (. self "list") "add" self.UP)
      (: (. self "list") "add" self.LEFT)
      (: (. self "list") "add" self.RIGHT)
      (: (. self "list") "add" self.DOWN)
      (: (. self "list") "add" self.SPECIAL_BUTTON_TWO)
      (: (. self "list") "add" self.SPECIAL_BUTTON_FOUR)
      (: (. self "list") "add" self.SPECIAL_BUTTON_THREE)
      (: (. self "list") "add" self.SPECIAL_BUTTON_ONE)
      (: (. self "list") "add" self.SPECIAL_BUTTON_FIVE)
      (: (. self "list") "add" self.SPECIAL_BUTTON_SIX)
      (self:updateAllList (. self "list") inputToGameKeyMapping))))
(fn BasicTouchInputFactory.updateAll [self inputToGameKeyMapping]
  (self:updateAllList (self:getList) inputToGameKeyMapping)
  (values))
(fn BasicTouchInputFactory.updateAllList [self list_jf inputToGameKeyMapping]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START")) "appendint" (list_jf:size))) self "updateAll")
  (for [index (- (list_jf:size) 1) 0 (- 1)]
    (var touchButtonInput (list_jf:get index))
    (touchButtonInput:update inputToGameKeyMapping)))
(fn BasicTouchInputFactory.getList [self]
  (. self "list"))
(set BasicTouchInputFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
BasicTouchInputFactory

