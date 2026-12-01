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
(var GameInput {})
(tset package.loaded "org.allbinary.game.input.GameInput" GameInput)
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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set GameInput.__index GameInput)
(set GameInput.className "GameInput")
(set GameInput.javaClassName "org.allbinary.game.input.GameInput")
(fn GameInput._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.gameKeyEventList nil)
    (do
      (set self.gameKeyEventList nil)))
  (if (= self.removalGameKeyEventList nil)
    (do
      (set self.removalGameKeyEventList nil)))
  (if (= self.isRemoveDuplicateKeyPresses nil)
    (do
      (set self.isRemoveDuplicateKeyPresses false))))
(fn GameInput._jinit [self gameKeyEventList removalGameKeyEventList]
  (GameInput._init_fields self)
  (set self.gameKeyEventList gameKeyEventList)
  (set self.removalGameKeyEventList removalGameKeyEventList)
  (set self.isRemoveDuplicateKeyPresses (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "REMOVE_DUPLICATE_KEY_PRESSES")))
  self)
(fn GameInput.new [...]
  (var self (setmetatable {} GameInput))
  (GameInput._jinit self ...)
  self)
(fn GameInput.add [self gameKeyEvent]
  (if (and self.isRemoveDuplicateKeyPresses (self.gameKeyEventList:contains gameKeyEvent))
    (do
      (values))
    (do
      (if (not (rawequal gameKeyEvent nil))
        (do
          (self.gameKeyEventList:add gameKeyEvent))
        (do
          (self.logUtil:putF "Danger Passed Null GameKeyEvent" self self.commonStrings.ADD))))))
(fn GameInput.addForRemoval [self gameKeyEvent]
  (self.removalGameKeyEventList:add gameKeyEvent)
  (values))
(fn GameInput.isForRemoval [self gameKeyEvent]
  (self.removalGameKeyEventList:contains gameKeyEvent))
(fn GameInput.clear [self]
  (self.gameKeyEventList:clear)
  (values))
(fn GameInput.removeNonAIInputGameKeyEvents [self]
  (var list_jf self.gameKeyEventList)
  (var gameKeyEvent nil)
  (do
    (var index (list_jf:size))
    (while (>= ((fn []
      (set index (- index 1))
      index)) 0)
      (set gameKeyEvent (. list_jf.objectArray (+ index 1)))
      (if (not (rawequal (gameKeyEvent:getSourceId) 1))
        (do
          (list_jf:removeAt index))))))
(fn GameInput.update [self]
  (var removeList self.removalGameKeyEventList)
  (var list_jf self.gameKeyEventList)
  (var size (removeList:size))
  (for [index 0 (- size 1)]
    (var anyType (. removeList.objectArray (+ index 1)))
    (do
      (var index2 (list_jf:size))
      (while (>= ((fn []
      (set index2 (- index2 1))
      index2)) 0)
        (if (rawequal (. list_jf.objectArray (+ index2 1)) anyType)
          (do
            (list_jf:removeAt index2))))))
  (removeList:clear)
  (values))
(fn GameInput.getRemovalGameKeyEventList [self]
  self.removalGameKeyEventList)
(fn GameInput.getGameKeyEventList [self]
  self.gameKeyEventList)
GameInput

