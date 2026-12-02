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
(var GameCanvasRunnableInterface {})
(tset package.loaded "org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface" GameCanvasRunnableInterface)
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
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var ItemStateListener (require "javax.microedition.lcdui.ItemStateListener"))
(var GameStateCompositeInterface (require "org.allbinary.game.state.GameStateCompositeInterface"))
(var PaintableInterface (require "org.allbinary.graphics.paint.PaintableInterface"))
(var RunnableInterface (require "org.allbinary.thread.RunnableInterface"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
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
(set GameCanvasRunnableInterface.__index GameCanvasRunnableInterface)
(set GameCanvasRunnableInterface.className "GameCanvasRunnableInterface")
(set GameCanvasRunnableInterface.javaClassName "org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface")
(setmetatable GameCanvasRunnableInterface {"__index" RunnableInterface})
(do
  (set GameCanvasRunnableInterface.java_interfaces (fn []
      [RunnableInterface PaintableInterface ItemStateListener GameStateCompositeInterface])))
(fn GameCanvasRunnableInterface.getTitle [self]
  (error "abstract method getTitle")
  (values))
(fn GameCanvasRunnableInterface.isInitialized [self]
  (error "abstract method isInitialized")
  (values))
(fn GameCanvasRunnableInterface.isPaused [self]
  (error "abstract method isPaused")
  (values))
(fn GameCanvasRunnableInterface.unPause [self]
  (error "abstract method unPause")
  (values))
(fn GameCanvasRunnableInterface.pause [self]
  (error "abstract method pause")
  (values))
(fn GameCanvasRunnableInterface.isHighScoreSubmitted [self]
  (error "abstract method isHighScoreSubmitted")
  (values))
(fn GameCanvasRunnableInterface.setHighScoreSubmitted [self highScoreSubmitted]
  (error "abstract method setHighScoreSubmitted")
  (values))
(fn GameCanvasRunnableInterface.processGameOver [self]
  (error "abstract method processGameOver")
  (values))
(fn GameCanvasRunnableInterface.isGameOver [self]
  (error "abstract method isGameOver")
  (values))
(fn GameCanvasRunnableInterface.initCommands [self cmdListener]
  (error "abstract method initCommands")
  (values))
(fn GameCanvasRunnableInterface.getCurrentStateHashtable [self]
  (error "abstract method getCurrentStateHashtable")
  (values))
(fn GameCanvasRunnableInterface.getLoadStateHashtable [self]
  (error "abstract method getLoadStateHashtable")
  (values))
(fn GameCanvasRunnableInterface.setLoadStateHashtable [self hashtable]
  (error "abstract method setLoadStateHashtable")
  (values))
(fn GameCanvasRunnableInterface.getType [self]
  (error "abstract method getType")
  (values))
GameCanvasRunnableInterface

