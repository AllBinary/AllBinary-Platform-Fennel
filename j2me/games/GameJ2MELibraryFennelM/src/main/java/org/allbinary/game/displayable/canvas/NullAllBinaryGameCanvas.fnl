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
;; package org.allbinary.game.displayable.canvas
(var NullAllBinaryGameCanvas {})
(tset package.loaded "org.allbinary.game.displayable.canvas.NullAllBinaryGameCanvas" NullAllBinaryGameCanvas)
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
(var Command (java_lazy "javax.microedition.lcdui.Command"))
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var AllBinaryGameLayerManager (java_lazy "org.allbinary.game.layer.AllBinaryGameLayerManager"))
(var AllBinaryGameCanvasInterface (require "org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set NullAllBinaryGameCanvas.__index NullAllBinaryGameCanvas)
(set NullAllBinaryGameCanvas.className "NullAllBinaryGameCanvas")
(set NullAllBinaryGameCanvas.javaClassName "org.allbinary.game.displayable.canvas.NullAllBinaryGameCanvas")
(set NullAllBinaryGameCanvas.java_implements " AllBinaryGameCanvasInterface ")
(do
  (set NullAllBinaryGameCanvas.java_interfaces (fn []
      [AllBinaryGameCanvasInterface])))
(fn NullAllBinaryGameCanvas._jinit [self]
  self)
(fn NullAllBinaryGameCanvas.new []
  (NullAllBinaryGameCanvas._jinit (setmetatable {} NullAllBinaryGameCanvas)))
(fn NullAllBinaryGameCanvas.getLayerManager [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullAllBinaryGameCanvas.addCommand [self cmd]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullAllBinaryGameCanvas.getHeight [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullAllBinaryGameCanvas.getWidth [self]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullAllBinaryGameCanvas.removeCommand [self cmd]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(fn NullAllBinaryGameCanvas.setCommandListener [self l]
  (error ((. (require "java.lang.RuntimeException") "new")) 0)
  (values))
(set NullAllBinaryGameCanvas.NULL_ALLBINARY_GAME_CANVAS (NullAllBinaryGameCanvas.new))
NullAllBinaryGameCanvas

