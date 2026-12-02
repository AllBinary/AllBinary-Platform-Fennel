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
;; package org.allbinary.media.audio
(var BasicPlayer {})
(tset package.loaded "org.allbinary.media.audio.BasicPlayer" BasicPlayer)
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
(var Control (java_lazy "javax.microedition.media.Control"))
(var MediaException (java_lazy "javax.microedition.media.MediaException"))
(var Player (java_lazy "javax.microedition.media.Player"))
(var PlayerListener (java_lazy "javax.microedition.media.PlayerListener"))
(var TimeBase (java_lazy "javax.microedition.media.TimeBase"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var TimeBaseInterface (require "org.allbinary.media.audio.TimeBaseInterface"))
(var Controllable2 (require "org.allbinary.media.audio.Controllable2"))
(var NullControl (java_lazy "org.allbinary.media.audio.NullControl"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set BasicPlayer.__index BasicPlayer)
(set BasicPlayer.className "BasicPlayer")
(set BasicPlayer.javaClassName "org.allbinary.media.audio.BasicPlayer")
(set BasicPlayer.java_implements " Player TimeBaseInterface Controllable2 ")
(do
  (set BasicPlayer.java_interfaces (fn []
      [Player TimeBaseInterface Controllable2])))
(fn BasicPlayer._init_fields [self]
  (set self.listenersList (BasicArrayListD.new))
  (if (= self.timeBase nil)
    (do
      (set self.timeBase nil)))
  (if (= self.stateP nil)
    (do
      (set self.stateP 0)))
  (if (= self.loopCountP nil)
    (do
      (set self.loopCountP 0))))
(fn BasicPlayer._jinit [self]
  (BasicPlayer._init_fields self)
  (self:setLoopCount 0)
  (self:setState Player.UNREALIZED)
  self)
(fn BasicPlayer.new [...]
  (var self (setmetatable {} BasicPlayer))
  (BasicPlayer._jinit self ...)
  self)
(fn BasicPlayer.getContentType [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn BasicPlayer.getControl [self controlType]
  (NullControl.new))
(fn BasicPlayer.getControls [self]
  (java_new_array nil 0))
(fn BasicPlayer.close [self] nil)
(fn BasicPlayer.addPlayerListener [self playerListener]
  (if (not (pick-values 1 (self.listenersList:contains playerListener)))
    (do
      (self.listenersList:add playerListener))))
(fn BasicPlayer.removePlayerListener [self playerListener]
  (self.listenersList:remove playerListener)
  (values))
(fn BasicPlayer.getState [self]
  self.stateP)
(fn BasicPlayer.setState [self state]
  (set self.stateP state))
(fn BasicPlayer.getDuration [self]
  0)
(fn BasicPlayer.getMediaTime [self]
  0)
(fn BasicPlayer.getTimeBase [self]
  self.timeBase)
(fn BasicPlayer.setTimeBase [self timeBase]
  (set self.timeBase timeBase))
(fn BasicPlayer.deallocate [self] nil)
(fn BasicPlayer.prefetch [self] nil)
(fn BasicPlayer.realize [self] nil)
(fn BasicPlayer.setLoopCount [self count]
  (set self.loopCountP count))
(fn BasicPlayer.getLoopCount [self]
  self.loopCountP)
(fn BasicPlayer.setMediaTime [self now]
  0)
(fn BasicPlayer.start [self]
  (self:setState Player.STARTED)
  (values))
(fn BasicPlayer.stop [self]
  (self:setState Player.PREFETCHED)
  (values))
(fn BasicPlayer.setVolume [self leftVolume rightVolume] nil)
(set BasicPlayer.CONTROL_TYPE "ToneControl")
BasicPlayer

