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
(var GameRunnable {})
(tset package.loaded "org.allbinary.game.displayable.canvas.GameRunnable" GameRunnable)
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
(var DisplayInfoSingleton (java_lazy "org.allbinary.graphics.displayable.DisplayInfoSingleton"))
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set GameRunnable.__index GameRunnable)
(set GameRunnable.className "GameRunnable")
(set GameRunnable.javaClassName "org.allbinary.game.displayable.canvas.GameRunnable")
(set GameRunnable.java_implements " Runnable ")
(do
  (set GameRunnable.java_interfaces (fn []
      [Runnable])))
(fn GameRunnable._init_fields [self]
  (set self.WAIT 240)
  (set self.FAST 60)
  (set self.waitInMillis self.WAIT))
(fn GameRunnable._jinit [self]
  (GameRunnable._init_fields self)
  self)
(fn GameRunnable.new [...]
  (var self (setmetatable {} GameRunnable))
  (GameRunnable._jinit self ...)
  self)
(fn GameRunnable.run [self]
  (: (DisplayInfoSingleton.getInstance) "process")
  (values))
(fn GameRunnable.processLoopSleep [self]
  ((. (require "java.lang.Thread") "sleep") self.waitInMillis)
  (values))
GameRunnable

