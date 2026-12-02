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
(var NullGameCanvasRunnable {})
(tset package.loaded "org.allbinary.game.displayable.canvas.NullGameCanvasRunnable" NullGameCanvasRunnable)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Item (java_lazy "javax.microedition.lcdui.Item"))
(var GameState (java_lazy "org.allbinary.game.state.GameState"))
(var GameStateFactory (java_lazy "org.allbinary.game.state.GameStateFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var GameCanvasRunnableInterface (require "org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface"))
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
(set NullGameCanvasRunnable.__index NullGameCanvasRunnable)
(set NullGameCanvasRunnable.className "NullGameCanvasRunnable")
(set NullGameCanvasRunnable.javaClassName "org.allbinary.game.displayable.canvas.NullGameCanvasRunnable")
(set NullGameCanvasRunnable.java_implements " GameCanvasRunnableInterface ")
(do
  (set NullGameCanvasRunnable.java_interfaces (fn []
      [GameCanvasRunnableInterface])))
(fn NullGameCanvasRunnable._init_fields [self]
  (set self.gameStateFactory (GameStateFactory.getInstance)))
(fn NullGameCanvasRunnable._jinit [self]
  (NullGameCanvasRunnable._init_fields self)
  self)
(fn NullGameCanvasRunnable.new []
  (NullGameCanvasRunnable._jinit (setmetatable {} NullGameCanvasRunnable)))
(fn NullGameCanvasRunnable.getTitle [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn NullGameCanvasRunnable.isInitialized [self]
  false)
(fn NullGameCanvasRunnable.isPaused [self]
  false)
(fn NullGameCanvasRunnable.unPause [self] nil)
(fn NullGameCanvasRunnable.pause [self] nil)
(fn NullGameCanvasRunnable.isHighScoreSubmitted [self]
  false)
(fn NullGameCanvasRunnable.setHighScoreSubmitted [self highScoreSubmitted] nil)
(fn NullGameCanvasRunnable.processGameOver [self] nil)
(fn NullGameCanvasRunnable.isGameOver [self]
  false)
(fn NullGameCanvasRunnable.initCommands [self cmdListener] nil)
(fn NullGameCanvasRunnable.getCurrentStateHashtable [self]
  (. (StdUtil.getInstance) "NULL_TABLE"))
(fn NullGameCanvasRunnable.getLoadStateHashtable [self]
  (. (StdUtil.getInstance) "NULL_TABLE"))
(fn NullGameCanvasRunnable.setLoadStateHashtable [self hashtable] nil)
(fn NullGameCanvasRunnable.getType [self]
  (- 1))
(fn NullGameCanvasRunnable.setGameState [self gameState] nil)
(fn NullGameCanvasRunnable.getGameState [self]
  self.gameStateFactory.NO_GAME_STATE)
(fn NullGameCanvasRunnable.itemStateChanged [self item] nil)
(fn NullGameCanvasRunnable.paint [self graphics] nil)
(fn NullGameCanvasRunnable.paintThreed [self graphics] nil)
(fn NullGameCanvasRunnable.isRunning [self]
  false)
(fn NullGameCanvasRunnable.setRunning [self isRunning] nil)
(fn NullGameCanvasRunnable.setThread [self thread] nil)
(fn NullGameCanvasRunnable.run [self] nil)
(set NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE (NullGameCanvasRunnable.new))
NullGameCanvasRunnable

