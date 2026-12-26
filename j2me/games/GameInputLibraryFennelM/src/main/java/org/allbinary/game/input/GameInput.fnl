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
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var InputFeatureFactory (java_lazy "org.allbinary.game.configuration.feature.InputFeatureFactory"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var SynchObject (java_lazy "org.allbinary.thread.SynchObject"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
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
(set GameInput.__index GameInput)
(set GameInput.className "GameInput")
(set GameInput.javaClassName "org.allbinary.game.input.GameInput")
(fn GameInput._init_fields [self]
  (set self.lockObject (SynchObject.new))
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.gameKeyEventList_pGameInput nil)
    (do
      (set self.gameKeyEventList_pGameInput nil)))
  (if (= self.removalGameKeyEventList_pGameInput nil)
    (do
      (set self.removalGameKeyEventList_pGameInput nil)))
  (if (= self.isRemoveDuplicateKeyPresses nil)
    (do
      (set self.isRemoveDuplicateKeyPresses false))))
(fn GameInput._jinit [self gameKeyEventList removalGameKeyEventList]
  (GameInput._init_fields self)
  (set self.gameKeyEventList_pGameInput gameKeyEventList)
  (set self.removalGameKeyEventList_pGameInput removalGameKeyEventList)
  (set self.isRemoveDuplicateKeyPresses (: (Features.getInstance) "isFeature" (. (InputFeatureFactory.getInstance) "REMOVE_DUPLICATE_KEY_PRESSES")))
  self)
(fn GameInput.new [...]
  (var self (setmetatable {} GameInput))
  (GameInput._jinit self ...)
  self)
(fn GameInput.add [self gameKeyEvent]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (and self.isRemoveDuplicateKeyPresses (self.gameKeyEventList_pGameInput:contains gameKeyEvent))
      (do
        (values))
      (do
        (if (not (rawequal gameKeyEvent nil))
          (do
            (self.gameKeyEventList_pGameInput:add gameKeyEvent))
          (do
            (self.logUtil:putF "Danger Passed Null GameKeyEvent" self self.commonStrings.ADD)))))))
(fn GameInput.addForRemoval [self gameKeyEvent]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.removalGameKeyEventList_pGameInput:add gameKeyEvent)))
(fn GameInput.isForRemoval [self gameKeyEvent]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.removalGameKeyEventList_pGameInput:contains gameKeyEvent)))
(fn GameInput.clear [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self.gameKeyEventList_pGameInput:clear)))
(fn GameInput.removeNonAIInputGameKeyEvents [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var list_jf self.gameKeyEventList_pGameInput)
    (var gameKeyEvent nil)
    (do
      (var index (list_jf:size))
      (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
        (set gameKeyEvent (. list_jf.objectArray (+ index 1)))
        (if (not (rawequal (gameKeyEvent:getSourceId) 1))
          (do
            (list_jf:removeAt index)))))))
(fn GameInput.update [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var removeList self.removalGameKeyEventList_pGameInput)
    (var list_jf self.gameKeyEventList_pGameInput)
    (var size (removeList:size))
    (for [index 0 (- size 1)]
      (var anyType (. removeList.objectArray (+ index 1)))
      (do
        (var index2 (list_jf:size))
        (while (>= ((fn []
      (var java_v (- (band (+ (- index2 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index2 java_v)
      java_v)) 0)
          (if (rawequal (. list_jf.objectArray (+ index2 1)) anyType)
            (do
              (list_jf:removeAt index2))))))
    (removeList:clear)))
(fn GameInput.getRemovalGameKeyEventList [self]
  self.removalGameKeyEventList_pGameInput)
(fn GameInput.getGameKeyEventList [self]
  self.gameKeyEventList_pGameInput)
GameInput

