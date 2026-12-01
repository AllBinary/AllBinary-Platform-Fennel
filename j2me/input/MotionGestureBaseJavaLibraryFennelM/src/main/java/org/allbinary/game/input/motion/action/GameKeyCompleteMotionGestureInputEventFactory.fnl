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
;; package org.allbinary.game.input.motion.action
(var GameKeyCompleteMotionGestureInputEventFactory {})
(tset package.loaded "org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEventFactory" GameKeyCompleteMotionGestureInputEventFactory)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var GameKeyCompleteMotionGestureInputEvent (java_lazy "org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEvent"))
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
(set GameKeyCompleteMotionGestureInputEventFactory.__index GameKeyCompleteMotionGestureInputEventFactory)
(set GameKeyCompleteMotionGestureInputEventFactory.className "GameKeyCompleteMotionGestureInputEventFactory")
(set GameKeyCompleteMotionGestureInputEventFactory.javaClassName "org.allbinary.game.input.motion.action.GameKeyCompleteMotionGestureInputEventFactory")
(fn GameKeyCompleteMotionGestureInputEventFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.eventList (BasicArrayListD.new)))
(fn GameKeyCompleteMotionGestureInputEventFactory._jinit [self]
  (GameKeyCompleteMotionGestureInputEventFactory._init_fields self)
  self)
(fn GameKeyCompleteMotionGestureInputEventFactory.new []
  (GameKeyCompleteMotionGestureInputEventFactory._jinit (setmetatable {} GameKeyCompleteMotionGestureInputEventFactory)))
(fn GameKeyCompleteMotionGestureInputEventFactory.getInstance []
  GameKeyCompleteMotionGestureInputEventFactory.SINGLETON)
(fn GameKeyCompleteMotionGestureInputEventFactory.add [self gameKeyCompleteMotionGestureInputEvent]
  (self.eventList:add gameKeyCompleteMotionGestureInputEvent)
  (values))
(fn GameKeyCompleteMotionGestureInputEventFactory.updateAll [self]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START_LABEL")) "appendint" (self.eventList:size))) self "updateAll")
  (for [index (- (self.eventList:size) 1) 0 (- 1)]
    (var gameKeyCompleteMotionGestureInputEvent (. self.eventList.objectArray (+ index 1)))
    (gameKeyCompleteMotionGestureInputEvent:update)))
(set GameKeyCompleteMotionGestureInputEventFactory.SINGLETON (GameKeyCompleteMotionGestureInputEventFactory.new))
GameKeyCompleteMotionGestureInputEventFactory

