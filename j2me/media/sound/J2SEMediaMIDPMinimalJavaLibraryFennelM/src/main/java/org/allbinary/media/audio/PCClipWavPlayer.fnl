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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var PCClipWavPlayer {})
(tset package.loaded "org.allbinary.media.audio.PCClipWavPlayer" PCClipWavPlayer)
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
(var ARunnable (java_lazy "org.allbinary.thread.ARunnable"))
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var ByteArrayOutputStream (java_lazy "java.io.ByteArrayOutputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var AudioFormat (java_lazy "javax.sound.sampled.AudioFormat"))
(var RateControl (java_lazy "javax.microedition.media.control.RateControl"))
(var Control (java_lazy "javax.microedition.media.Control"))
(var MediaException (java_lazy "javax.microedition.media.MediaException"))
(var Player (java_lazy "javax.microedition.media.Player"))
(var PlayerListener (java_lazy "javax.microedition.media.PlayerListener"))
(var AudioInputStream (java_lazy "javax.sound.sampled.AudioInputStream"))
(var AudioSystem (java_lazy "javax.sound.sampled.AudioSystem"))
(var Clip (java_lazy "javax.sound.sampled.Clip"))
(var BooleanControl (java_lazy "javax.sound.sampled.BooleanControl"))
(var FloatControl (java_lazy "javax.sound.sampled.FloatControl"))
(var LineEvent (java_lazy "javax.sound.sampled.LineEvent"))
(var LineListener (java_lazy "javax.sound.sampled.LineListener"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var MusicThreadPool (java_lazy "org.allbinary.thread.MusicThreadPool"))
(var BasicPlayer (require "org.allbinary.media.audio.BasicPlayer"))
(var NullAudioFormat (java_lazy "org.allbinary.media.audio.NullAudioFormat"))
(var NullClip (java_lazy "org.allbinary.media.audio.NullClip"))
(var NullControl (java_lazy "org.allbinary.media.audio.NullControl"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_15 false)
  (var jf_val_15 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_15]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_15 true) (set jf_val_15 true))))))
          (if jf_ret_15 jf_val_15
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var class class)
  (while (and (not jf_ret_17) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_17 true) (set jf_val_17 true)))
    (when (not jf_ret_17)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_17 true) (set jf_val_17 true)))
      (when (not jf_ret_17)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_17]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_17 true) (set jf_val_17 true))))))
        (when (not jf_ret_17)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_17 jf_val_17
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_24 false)
        (var jf_val_24 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_25 false)
                (while (and (not (or jf_brk_25 jf_ret_24)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_24 true) (set jf_val_24 false)))
                      (when (not jf_ret_24)
                        (set jf_brk_25 true))))
                  (when (not (or jf_brk_25 jf_ret_24))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_24 jf_val_24
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_29 false)
      (while (and (not jf_brk_29) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_29 true)))
        (when (not jf_brk_29)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(fn java_round_i [value]
  (var value value)
  (set value (+ value 0.5))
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
              (bor (// value 1) 0))))))))
(fn java_round_l [value]
  (var value value)
  (set value (+ value 0.5))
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
              (bor (// value 1) 0))))))))
(fn java_fmax [a b]
  (if (not= a a)
    (do
      a)
    (do
      (if (not= b b)
        (do
          b)
        (do
          (if (and (= a 0) (= b 0))
            (do
              (if (< (/ 1 a) 0)
                (do
                  b)
                (do
                  a)))
            (do
              (if (>= a b)
                (do
                  a)
                (do
                  b)))))))))
(fn java_fmin [a b]
  (if (not= a a)
    (do
      a)
    (do
      (if (not= b b)
        (do
          b)
        (do
          (if (and (= a 0) (= b 0))
            (do
              (if (< (/ 1 b) 0)
                (do
                  b)
                (do
                  a)))
            (do
              (if (<= a b)
                (do
                  a)
                (do
                  b)))))))))
(set PCClipWavPlayer.__index PCClipWavPlayer)
(set PCClipWavPlayer.className "PCClipWavPlayer")
(set PCClipWavPlayer.javaClassName "org.allbinary.media.audio.PCClipWavPlayer")
(setmetatable PCClipWavPlayer {"__index" BasicPlayer})
(set PCClipWavPlayer.java_implements " LineListener RateControl ")
(do
  (set PCClipWavPlayer.java_interfaces (fn []
      [LineListener RateControl])))
(fn PCClipWavPlayer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.clip_pPCClipWavPlayer (NullClip.new))
  (set self.sourceFormat_pPCClipWavPlayer NullAudioFormat.NULL_AUDIO_FORMAT)
  (set self.samples_pPCClipWavPlayer (. (NullUtil.getInstance) "NULL_BYTE_ARRAY"))
  (set self.rate_pPCClipWavPlayer PCClipWavPlayer.NORMAL_RATE)
  (if (= self.nextStartMicros_pPCClipWavPlayer nil)
    (do
      (set self.nextStartMicros_pPCClipWavPlayer 0)))
  (if (= self.request_pPCClipWavPlayer nil)
    (do
      (set self.request_pPCClipWavPlayer 0))))
(fn PCClipWavPlayer.getMediaTime [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var position (self.clip_pPCClipWavPlayer:getMicrosecondPosition))
    (var duration (self.clip_pPCClipWavPlayer:getMicrosecondLength))
    (var offset ((fn []
      (if (and (< (self:getLoopCount) 0) (> duration 0))
        (do
          (java_irem position duration))
        (do
          position)))))
    (java_round_l (/ (* (+ offset 0.0) (+ self.rate_pPCClipWavPlayer 0.0)) (+ PCClipWavPlayer.NORMAL_RATE 0.0)))))
(java_overload PCClipWavPlayer "getMediaTime" 0 nil "")
(fn PCClipWavPlayer.setMediaTime [self micros]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var position (math.max 0 (math.min (java_round_l (/ (* (+ micros 0.0) (+ PCClipWavPlayer.NORMAL_RATE 0.0)) (+ self.rate_pPCClipWavPlayer 0.0))) (self.clip_pPCClipWavPlayer:getMicrosecondLength))))
    (self.clip_pPCClipWavPlayer:setMicrosecondPosition position)
    (if (not (pick-values 1 (self.clip_pPCClipWavPlayer:isRunning)))
      (do
        (set self.nextStartMicros_pPCClipWavPlayer position)))
    (self:getMediaTime)))
(do
  (java_overload PCClipWavPlayer "setMediaTime" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "LONG:"))
(fn PCClipWavPlayer._jinit [self inputStream]
  (java_super_init BasicPlayer self)
  (PCClipWavPlayer._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (var audio (AudioSystem.getAudioInputStream inputStream))
      (var (twr_ok_N67703 twr_error_N67703 twr_value_N67703) (pcall (fn []
      (set self.sourceFormat_pPCClipWavPlayer (audio:getFormat))
      (var bytes ((. (require "java.io.ByteArrayOutputStream") "new")))
      (var buffer (java_typed_array "B" (java_new_array 0 8192)))
      (var count 0)
      (while (not (rawequal (pick-values 1 ((fn []
      (var java_v (audio:read buffer))
      (set count java_v)
      java_v))) (- 1)))
        (bytes:write buffer 0 count))
      (set self.samples_pPCClipWavPlayer (bytes:toByteArray))
      (set self.clip_pPCClipWavPlayer (self:open PCClipWavPlayer.NORMAL_RATE)))))
      (if (not= audio nil)
        (do
          (if twr_ok_N67703
            (do
              (audio:close))
            (do
              (pcall (fn []
      (audio:close)
      (values)))))))
      (if (not twr_ok_N67703)
        (do
          (error twr_error_N67703 0)))
      (if (not= twr_error_N67703 nil)
        (do
          (values twr_error_N67703 twr_value_N67703))
        (values)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var failure try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR failure)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  self)
(fn PCClipWavPlayer.new [...]
  (var self (setmetatable {} PCClipWavPlayer))
  (PCClipWavPlayer._jinit self ...)
  self)
(fn PCClipWavPlayer.open [self newRate]
  (var frequency (+ (java_div (* (self.sourceFormat_pPCClipWavPlayer:getSampleRate) newRate) PCClipWavPlayer.NORMAL_RATE) 0.0))
  (var playback (AudioFormat.new (self.sourceFormat_pPCClipWavPlayer:getEncoding) frequency (self.sourceFormat_pPCClipWavPlayer:getSampleSizeInBits) (self.sourceFormat_pPCClipWavPlayer:getChannels) (self.sourceFormat_pPCClipWavPlayer:getFrameSize) frequency (self.sourceFormat_pPCClipWavPlayer:isBigEndian)))
  (var raw (AudioInputStream.new (ByteArrayInputStream.new self.samples_pPCClipWavPlayer) playback (java_div (or self.samples_pPCClipWavPlayer.n (length self.samples_pPCClipWavPlayer)) (playback:getFrameSize))))
  (var output ((fn []
      (if (and (rawequal (self.sourceFormat_pPCClipWavPlayer:getChannels) 1) (rawequal (self.sourceFormat_pPCClipWavPlayer:getSampleSizeInBits) 16))
        (do
          (AudioFormat.new (self.sourceFormat_pPCClipWavPlayer:getEncoding) (self.sourceFormat_pPCClipWavPlayer:getSampleRate) 16 2 4 (self.sourceFormat_pPCClipWavPlayer:getFrameRate) (self.sourceFormat_pPCClipWavPlayer:isBigEndian)))
        (do
          self.sourceFormat_pPCClipWavPlayer)))))
  (var opened (AudioSystem.getClip))
  (var (try_ok try_error try_value) (pcall (fn []
      (var stream ((fn []
      (if (and (rawequal newRate PCClipWavPlayer.NORMAL_RATE) (rawequal output self.sourceFormat_pPCClipWavPlayer))
        (do
          raw)
        (do
          (AudioSystem.getAudioInputStream output raw))))))
      (var (twr_ok_N68793 twr_error_N68793 twr_value_N68793) (pcall (fn []
      (opened:open stream)
      (if ((. (require "java.lang.Boolean") "getBoolean") "allbinary.test.mute")
        (do
          (if (not (pick-values 1 (opened:isControlSupported BooleanControl.Type.MUTE)))
            (do
              (error ((. (require "java.lang.IllegalStateException") "new") "The test requires a mute-capable mixer") 0)))
          (: (pick-values 1 (opened:getControl BooleanControl.Type.MUTE)) "setValue" true)))
      (opened:addLineListener self)
      (do
        (values "__jreturn" opened)))))
      (if (not= stream nil)
        (do
          (if twr_ok_N68793
            (do
              (stream:close))
            (do
              (pcall (fn []
      (stream:close)
      (values)))))))
      (if (not twr_ok_N68793)
        (do
          (error twr_error_N68793 0)))
      (if (not= twr_error_N68793 nil)
        (do
          (values twr_error_N68793 twr_value_N68793))
        (values)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var failure try_error)
          (opened:close)
          (error failure 0)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(do
  (java_overload PCClipWavPlayer "open" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn PCClipWavPlayer.getRate [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    self.rate_pPCClipWavPlayer))
(java_overload PCClipWavPlayer "getRate" 0 nil "")
(fn PCClipWavPlayer.getMinRate [self]
  (java_idiv PCClipWavPlayer.NORMAL_RATE 2))
(java_overload PCClipWavPlayer "getMinRate" 0 nil "")
(fn PCClipWavPlayer.getMaxRate [self]
  (- (band (+ (* PCClipWavPlayer.NORMAL_RATE 4) 0x80000000) 0xFFFFFFFF) 0x80000000))
(java_overload PCClipWavPlayer "getMaxRate" 0 nil "")
(fn PCClipWavPlayer.setRate [self requested]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (var next (math.min (self:getMaxRate) (math.max (self:getMinRate) requested)))
    (if (or (rawequal next self.rate_pPCClipWavPlayer) (not (pick-values 1 (self.clip_pPCClipWavPlayer:isOpen))))
      (do
        self.rate_pPCClipWavPlayer)
      (do
        (var (try_ok try_error try_value) (pcall (fn []
      (var replacement (self:open next))
      (var previous self.clip_pPCClipWavPlayer)
      (var volume (self:getVolume))
      (var active (previous:isRunning))
      (var position (self:getMediaTime))
      (previous:removeLineListener self)
      (previous:stop)
      (set self.clip_pPCClipWavPlayer replacement)
      (set self.rate_pPCClipWavPlayer next)
      (previous:close)
      (self:setVolumeF (java_fmin 1.0 volume))
      (self:setMediaTime position)
      (if active
        (do
          (set self.nextStartMicros_pPCClipWavPlayer 0)
          (replacement:loop (self:clipRepeatCount))
          (replacement:start))))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var failure try_error)
                (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.PROCESS failure)))))
        (if (not try_ok)
          (do
            (error try_error 0)))
        self.rate_pPCClipWavPlayer))))
(do
  (java_overload PCClipWavPlayer "setRate" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn PCClipWavPlayer.close [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.request_pPCClipWavPlayer (+ self.request_pPCClipWavPlayer 1))
    (self.clip_pPCClipWavPlayer:removeLineListener self)
    (self.clip_pPCClipWavPlayer:stop)
    (self.clip_pPCClipWavPlayer:close)
    (set self.samples_pPCClipWavPlayer (. (NullUtil.getInstance) "NULL_BYTE_ARRAY"))
    (self:setState Player.CLOSED)))
(java_overload PCClipWavPlayer "close" 0 nil "")
(fn PCClipWavPlayer.getContentType [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(java_overload PCClipWavPlayer "getContentType" 0 nil "")
(fn PCClipWavPlayer.start [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (self:setState Player.STARTED)
    (var token ((fn []
      (var java_v (+ self.request_pPCClipWavPlayer 1))
      (set self.request_pPCClipWavPlayer java_v)
      java_v)))
    (: (MusicThreadPool.getInstance) "runTask" ((fn []
      (var java_outer_self self)
      (var o (or (and ARunnable.new (ARunnable.new)) (setmetatable {} {"__index" ARunnable})))
      (fn o.run [self]
        (var (try_ok try_error try_value) (pcall (fn []
      (java_outer_self:start2 token)
      (values))))
        (if (not try_ok)
          (do
            (set try_error ((. (require "allbinary_java") "throwable") try_error))
            (if ((. (require "allbinary_java") "catches") try_error "Exception")
              (do
                (set try_ok true)
                (var e try_error)
                (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e)))))
        (if (not try_ok)
          (do
            (error try_error 0))))
      (java_overload o "run" 0 nil "")
      o)))))
(java_overload PCClipWavPlayer "start" 0 nil "")
(fn PCClipWavPlayer.clipRepeatCount [self]
  (var count (self:getLoopCount))
  ((fn []
      (if (< count 0)
        (do
          Clip.LOOP_CONTINUOUSLY)
        (do
          (math.max 0 (- (band (+ (- count 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))))
(java_overload PCClipWavPlayer "clipRepeatCount" 0 nil "")
(fn PCClipWavPlayer.start2 [self token]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (or (not (rawequal token self.request_pPCClipWavPlayer)) (rawequal (self:getState) Player.CLOSED))
      (do
        (values))
      (do
        (self.clip_pPCClipWavPlayer:setMicrosecondPosition self.nextStartMicros_pPCClipWavPlayer)
        (set self.nextStartMicros_pPCClipWavPlayer 0)
        (self.clip_pPCClipWavPlayer:loop (self:clipRepeatCount))
        (self.clip_pPCClipWavPlayer:start)
        ((java_super BasicPlayer "start" 0) self)
        (values)))))
(do
  (java_overload PCClipWavPlayer "start2" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "LONG:"))
(fn PCClipWavPlayer.stop [self]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (set self.request_pPCClipWavPlayer (+ self.request_pPCClipWavPlayer 1))
    (self.clip_pPCClipWavPlayer:stop)
    ((java_super BasicPlayer "stop" 0) self)))
(java_overload PCClipWavPlayer "stop" 0 nil "")
(fn PCClipWavPlayer.getControl [self controlType]
  (if (or (= "RateControl" controlType) (= "javax.microedition.media.control.RateControl" controlType))
    (do
      self)
    (do
      (NullControl.new))))
(do
  (java_overload PCClipWavPlayer "getControl" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string")))) "ClassOrInterfaceType:String"))
(fn PCClipWavPlayer.getControls [self]
  [self])
(java_overload PCClipWavPlayer "getControls" 0 nil "")
(fn PCClipWavPlayer.setVolume [self leftVolume rightVolume]
  (var louder (math.max leftVolume rightVolume))
  (self:setVolumeF (/ (+ louder 0.0) 100.0))
  (if (self.clip_pPCClipWavPlayer:isControlSupported FloatControl.Type.BALANCE)
    (do
      (var balance (self.clip_pPCClipWavPlayer:getControl FloatControl.Type.BALANCE))
      (balance:setValue ((fn []
      (if (rawequal louder 0)
        (do
          0)
        (do
          (/ (+ (- (band (+ (- rightVolume leftVolume) 0x80000000) 0xFFFFFFFF) 0x80000000) 0.0) (+ louder 0.0))))))))))
(do
  (java_overload PCClipWavPlayer "setVolume" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number"))) "INT:,INT:"))
(fn PCClipWavPlayer.getVolume [self]
  (var masterGainFloatControl (self.clip_pPCClipWavPlayer:getControl FloatControl.Type.MASTER_GAIN))
  (^ 10.0 (/ (masterGainFloatControl:getValue) 20.0)))
(java_overload PCClipWavPlayer "getVolume" 0 nil "")
(fn PCClipWavPlayer.setVolumeF [self volume]
  (var volume volume)
  (set volume (+ volume 0.0))
  (if (or (< volume 0.0) (> volume 1.0))
    (do
      (error ((. (require "java.lang.IllegalArgumentException") "new") (.. "Volume: " ((. (require "allbinary_java") "float_to_string") volume))) 0)))
  (var masterGainFloatControl (self.clip_pPCClipWavPlayer:getControl FloatControl.Type.MASTER_GAIN))
  (var gain (+ ((fn []
      (if (rawequal volume 0.0)
        (do
          (masterGainFloatControl:getMinimum))
        (do
          (* 20.0 ((. (require "java.lang.Math") "log10") volume)))))) 0.0))
  (masterGainFloatControl:setValue (math.max (masterGainFloatControl:getMinimum) (java_fmin gain (masterGainFloatControl:getMaximum))))
  (values))
(do
  (java_overload PCClipWavPlayer "setVolumeF" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "FLOAT:"))
(fn PCClipWavPlayer.getDuration [self]
  (java_div (self.clip_pPCClipWavPlayer:getMicrosecondLength) 1000))
(java_overload PCClipWavPlayer "getDuration" 0 nil "")
(fn PCClipWavPlayer.update [self event]
  (do
    (if (= self.lockObject nil)
      (do
        (error ((. (require "java.lang.NullPointerException") "new")) 0)))
    (if (or (not (rawequal (event:getLine) self.clip_pPCClipWavPlayer)) (rawequal (self:getState) Player.CLOSED))
      (do
        (values))
      (do
        (if ((. (require "allbinary_java") "equals") (event:getType) LineEvent.Type.STOP)
          (do
            (if (or (self.clip_pPCClipWavPlayer:isRunning) (< (self.clip_pPCClipWavPlayer:getFramePosition) (self.clip_pPCClipWavPlayer:getFrameLength)))
              (do
                (values))
              (do
                (self:setState Player.PREFETCHED)
                (var size (self.listenersList:size))
                (for [index 0 (- size 1)]
                  (var listener (self.listenersList:get index))
                  (listener:playerUpdate self PlayerListener.END_OF_MEDIA nil)))))
          (values))))))
(do
  (java_overload PCClipWavPlayer "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "LineEvent")))) "ClassOrInterfaceType:LineEvent"))
(set PCClipWavPlayer.NORMAL_RATE 100000)
PCClipWavPlayer

