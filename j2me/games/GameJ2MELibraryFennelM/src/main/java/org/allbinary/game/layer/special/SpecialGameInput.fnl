;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
;; package org.allbinary.game.layer.special
(var SpecialGameInput {})
(tset package.loaded "org.allbinary.game.layer.special.SpecialGameInput" SpecialGameInput)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var GameKeyEvent (java_lazy "org.allbinary.game.input.event.GameKeyEvent"))
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var SpecialGameInputInterface (require "org.allbinary.game.layer.special.SpecialGameInputInterface"))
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
(set SpecialGameInput.__index SpecialGameInput)
(set SpecialGameInput.className "SpecialGameInput")
(set SpecialGameInput.javaClassName "org.allbinary.game.layer.special.SpecialGameInput")
(set SpecialGameInput.java_implements " SpecialGameInputInterface ")
(do
  (set SpecialGameInput.java_interfaces (fn []
      [SpecialGameInputInterface])))
(fn SpecialGameInput._jinit [self]
  self)
(fn SpecialGameInput.new []
  (SpecialGameInput._jinit (setmetatable {} SpecialGameInput)))
(fn SpecialGameInput.up [self] nil)
(fn SpecialGameInput.down [self] nil)
(fn SpecialGameInput.right [self] nil)
(fn SpecialGameInput.left [self] nil)
(fn SpecialGameInput.strafeLeft [self] nil)
(fn SpecialGameInput.strafeRight [self] nil)
(fn SpecialGameInput.fire [self layerManager gameKeyEvent] nil)
(fn SpecialGameInput.special1 [self layerManager gameKeyEvent] nil)
(fn SpecialGameInput.special2 [self layerManager gameKeyEvent] nil)
(fn SpecialGameInput.special3 [self layerManager gameKeyEvent] nil)
(fn SpecialGameInput.special4 [self layerManager gameKeyEvent] nil)
(fn SpecialGameInput.special5 [self layerManager gameKeyEvent] nil)
(fn SpecialGameInput.paint [self graphics] nil)
(fn SpecialGameInput.paintThreed [self graphics] nil)
SpecialGameInput

