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
(var SaveHighScoreRunnable {})
(tset package.loaded "org.allbinary.game.displayable.canvas.SaveHighScoreRunnable" SaveHighScoreRunnable)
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
(var HighScoreTextBox (java_lazy "org.allbinary.game.score.displayable.HighScoreTextBox"))
(var ProgressCanvas (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
(var ProgressCanvasFactory (java_lazy "org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var Runnable (require "java.lang.Runnable"))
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
(set SaveHighScoreRunnable.__index SaveHighScoreRunnable)
(set SaveHighScoreRunnable.className "SaveHighScoreRunnable")
(set SaveHighScoreRunnable.javaClassName "org.allbinary.game.displayable.canvas.SaveHighScoreRunnable")
(set SaveHighScoreRunnable.java_implements " Runnable ")
(do
  (set SaveHighScoreRunnable.java_interfaces (fn []
      [Runnable])))
(fn SaveHighScoreRunnable._init_fields [self]
  (set self.progressCanvas (ProgressCanvasFactory.getInstance))
  (if (= self.isLast nil)
    (do
      (set self.isLast false)))
  (if (= self.textBox nil)
    (do
      (set self.textBox nil))))
(fn SaveHighScoreRunnable._jinit [self isLast textBox]
  (SaveHighScoreRunnable._init_fields self)
  (set self.isLast isLast)
  (set self.textBox textBox)
  self)
(fn SaveHighScoreRunnable.new [...]
  (var self (setmetatable {} SaveHighScoreRunnable))
  (SaveHighScoreRunnable._jinit self ...)
  self)
(fn SaveHighScoreRunnable.run [self]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (if self.isLast
        (do
          (self.textBox:submit))
        (do
          (self.textBox:saveHighScore))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (logUtil:put commonStrings.EXCEPTION self "run" e)
      (self.progressCanvas:end_))))
SaveHighScoreRunnable

