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
(var CommandListener (java_lazy "javax.microedition.lcdui.CommandListener"))
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var Item (java_lazy "javax.microedition.lcdui.Item"))
(var GameState (java_lazy "org.allbinary.game.state.GameState"))
(var GameStateFactory (java_lazy "org.allbinary.game.state.GameStateFactory"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var ABHashtable (java_lazy "org.allbinary.util.ABHashtable"))
(var GameCanvasRunnableInterface (require "org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface"))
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

