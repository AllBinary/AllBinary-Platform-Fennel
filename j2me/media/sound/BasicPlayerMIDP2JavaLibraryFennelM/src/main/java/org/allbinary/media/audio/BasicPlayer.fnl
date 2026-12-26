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
  (if (> (select "#" ...) 0)
    (do
      (for [index 1 size]
        (tset array index (java_new_array default ...))))
    (do
      (for [index 1 size]
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set BasicPlayer.__index BasicPlayer)
(set BasicPlayer.className "BasicPlayer")
(set BasicPlayer.javaClassName "org.allbinary.media.audio.BasicPlayer")
(set BasicPlayer.java_implements " Player TimeBaseInterface Controllable2 ")
(do
  (set BasicPlayer.java_interfaces (fn []
      [Player TimeBaseInterface Controllable2])))
(fn BasicPlayer._init_fields [self]
  (set self.lockObject {})
  (set self.listenersList (BasicArrayListD.new))
  (if (= self.timeBase_pBasicPlayer nil)
    (do
      (set self.timeBase_pBasicPlayer nil)))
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
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (not (pick-values 1 (self.listenersList:contains playerListener)))
      (do
        (self.listenersList:add playerListener)))))
(fn BasicPlayer.removePlayerListener [self playerListener]
  (self.listenersList:remove playerListener)
  (values))
(fn BasicPlayer.getState [self]
  self.stateP)
(fn BasicPlayer.setState [self state]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.stateP state)))
(fn BasicPlayer.getDuration [self]
  0)
(fn BasicPlayer.getMediaTime [self]
  0)
(fn BasicPlayer.getTimeBase [self]
  self.timeBase_pBasicPlayer)
(fn BasicPlayer.setTimeBase [self timeBase]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.timeBase_pBasicPlayer timeBase)))
(fn BasicPlayer.deallocate [self] nil)
(fn BasicPlayer.prefetch [self] nil)
(fn BasicPlayer.realize [self] nil)
(fn BasicPlayer.setLoopCount [self count]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.loopCountP count)))
(fn BasicPlayer.getLoopCount [self]
  self.loopCountP)
(fn BasicPlayer.setMediaTime [self now]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    0))
(fn BasicPlayer.start [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self:setState Player.STARTED)))
(fn BasicPlayer.stop [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self:setState Player.PREFETCHED)))
(fn BasicPlayer.setVolume [self leftVolume rightVolume] nil)
(set BasicPlayer.CONTROL_TYPE "ToneControl")
BasicPlayer

