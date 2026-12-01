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
(var GameInputProcessor {})
(tset package.loaded "org.allbinary.game.input.GameInputProcessor" GameInputProcessor)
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
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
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
(set GameInputProcessor.__index GameInputProcessor)
(set GameInputProcessor.className "GameInputProcessor")
(set GameInputProcessor.javaClassName "org.allbinary.game.input.GameInputProcessor")
(fn GameInputProcessor.getInstance []
  GameInputProcessor.instance_f)
(fn GameInputProcessor._jinit [self]
  self)
(fn GameInputProcessor.new [...]
  (var self (setmetatable {} GameInputProcessor))
  (GameInputProcessor._jinit self ...)
  self)
(fn GameInputProcessor.processEvent [self allbinaryLayerManager gameKeyEvent] nil)
(fn GameInputProcessor.processReleasedEvent [self allbinaryLayerManager gameKeyEvent] nil)
(fn GameInputProcessor.processAnalog [self allbinaryLayerManager gameKeyEvent analogValue] nil)
(fn GameInputProcessor.process [self allbinaryLayerManager keyAsInteger] nil)
(fn GameInputProcessor.processReleased [self allbinaryLayerManager keyAsInteger] nil)
(set GameInputProcessor.instance_f (GameInputProcessor.new))
GameInputProcessor

