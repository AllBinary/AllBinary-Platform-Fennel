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
(var ARunnable (java_lazy "org.allbinary.thread.ARunnable"))
(var ByteArrayInputStream (java_lazy "java.io.ByteArrayInputStream"))
(var InputStream (java_lazy "java.io.InputStream"))
(var Control (java_lazy "javax.microedition.media.Control"))
(var MediaException (java_lazy "javax.microedition.media.MediaException"))
(var PlayerListener (java_lazy "javax.microedition.media.PlayerListener"))
(var AudioInputStream (java_lazy "javax.sound.sampled.AudioInputStream"))
(var AudioSystem (java_lazy "javax.sound.sampled.AudioSystem"))
(var Clip (java_lazy "javax.sound.sampled.Clip"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_14 false)
  (var jf_val_14 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_14]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_14 true) (set jf_val_14 true))))))
          (if jf_ret_14 jf_val_14
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_16 false)
  (var jf_val_16 nil)
  (var class class)
  (while (and (not jf_ret_16) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_16 true) (set jf_val_16 true)))
    (when (not jf_ret_16)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_16 true) (set jf_val_16 true)))
      (when (not jf_ret_16)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_16]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_16 true) (set jf_val_16 true))))))
        (when (not jf_ret_16)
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
  (if jf_ret_16 jf_val_16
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
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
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
(fn java_super [class name count]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_25) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_25 true) (set jf_val_25 method)))
    (when (not jf_ret_25)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_25 true) (set jf_val_25 method)))
      (when (not jf_ret_25)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_25 jf_val_25
    (do
    (. class name))))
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
(set PCClipWavPlayer.__index PCClipWavPlayer)
(set PCClipWavPlayer.className "PCClipWavPlayer")
(set PCClipWavPlayer.javaClassName "org.allbinary.media.audio.PCClipWavPlayer")
(setmetatable PCClipWavPlayer {"__index" BasicPlayer})
(set PCClipWavPlayer.java_implements " LineListener ")
(do
  (set PCClipWavPlayer.java_interfaces (fn []
      [LineListener])))
(fn PCClipWavPlayer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (if (= self.audioInputStream nil)
    (do
      (set self.audioInputStream nil)))
  (if (= self.clip nil)
    (do
      (set self.clip nil))))
(fn PCClipWavPlayer._jinit [self inputStream]
  (java_super_init BasicPlayer self)
  (PCClipWavPlayer._init_fields self)
  (var audioInputStream (AudioInputStream.new (ByteArrayInputStream.new (. (NullUtil.getInstance) "NULL_BYTE_ARRAY")) NullAudioFormat.NULL_AUDIO_FORMAT 0))
  (var clip (NullClip.new))
  (var (try_ok try_error try_value) (pcall (fn []
      (set audioInputStream (AudioSystem.getAudioInputStream inputStream))
      (set clip (self:create audioInputStream))
      (if (rawequal clip nil)
        (do
          (self.logUtil:put "Clip was null" self self.commonStrings.CONSTRUCTOR ((. (require "java.lang.Exception") "new")))
          (error ((. (require "java.lang.RuntimeException") "new")) 0))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
  (set self.audioInputStream audioInputStream)
  (set self.clip clip)
  self)
(fn PCClipWavPlayer.new [...]
  (var self (setmetatable {} PCClipWavPlayer))
  (PCClipWavPlayer._jinit self ...)
  self)
(fn PCClipWavPlayer.close [self]
  (: (MusicThreadPool.getInstance) "runTask" ((fn []
      (var java_outer_self self)
      (var o (or (and ARunnable.new (ARunnable.new)) (setmetatable {} {"__index" ARunnable})))
      (fn o.run [self]
        (var (try_ok try_error try_value) (pcall (fn []
      (: (or (and self.close2 self) java_outer_self) "close2")
      (values))))
        (if (not try_ok)
          (do
            (var e try_error)
            (if (not= (type e) "table")
              (do
                (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
            (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e))))
      (java_overload o "run" 0)
      o)))
  (values))
(java_overload PCClipWavPlayer "close" 0)
(fn PCClipWavPlayer.close2 [self]
  (self.clip:drain)
  (self.clip:flush)
  (self.clip:close)
  (values))
(java_overload PCClipWavPlayer "close2" 0)
(fn PCClipWavPlayer.getContentType [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(java_overload PCClipWavPlayer "getContentType" 0)
(fn PCClipWavPlayer.start [self]
  (: (MusicThreadPool.getInstance) "runTask" ((fn []
      (var java_outer_self self)
      (var o (or (and ARunnable.new (ARunnable.new)) (setmetatable {} {"__index" ARunnable})))
      (fn o.run [self]
        (var (try_ok try_error try_value) (pcall (fn []
      (: (or (and self.start2 self) java_outer_self) "start2")
      (values))))
        (if (not try_ok)
          (do
            (var e try_error)
            (if (not= (type e) "table")
              (do
                (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
            (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e))))
      (java_overload o "run" 0)
      o)))
  (values))
(java_overload PCClipWavPlayer "start" 0)
(fn PCClipWavPlayer.start2 [self]
  (self.clip:setFramePosition 0)
  (self.clip:loop (self:getLoopCount))
  (self.clip:start)
  ((java_super BasicPlayer "start" 0) self)
  (values))
(java_overload PCClipWavPlayer "start2" 0)
(fn PCClipWavPlayer.create [self audioInputStream]
  (var clip (AudioSystem.getClip))
  (clip:addLineListener self)
  (clip:open audioInputStream)
  clip)
(do
  (java_overload PCClipWavPlayer "create" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AudioInputStream"))))))
(fn PCClipWavPlayer.stop [self]
  (: (MusicThreadPool.getInstance) "runTask" ((fn []
      (var java_outer_self self)
      (var o (or (and ARunnable.new (ARunnable.new)) (setmetatable {} {"__index" ARunnable})))
      (fn o.run [self]
        (var (try_ok try_error try_value) (pcall (fn []
      (: (or (and self.stop2 self) java_outer_self) "stop2")
      (values))))
        (if (not try_ok)
          (do
            (var e try_error)
            (if (not= (type e) "table")
              (do
                (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
            (PreLogUtil.putOE self.commonStrings.EXCEPTION self self.commonStrings.PROCESS e))))
      (java_overload o "run" 0)
      o)))
  (values))
(java_overload PCClipWavPlayer "stop" 0)
(fn PCClipWavPlayer.stop2 [self]
  (self.clip:stop)
  ((java_super BasicPlayer "stop" 0) self)
  (values))
(java_overload PCClipWavPlayer "stop2" 0)
(fn PCClipWavPlayer.getControl [self controlType]
  (NullControl.new))
(do
  (java_overload PCClipWavPlayer "getControl" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn PCClipWavPlayer.getControls [self]
  (java_new_array nil 0))
(java_overload PCClipWavPlayer "getControls" 0)
(fn PCClipWavPlayer.setVolume [self leftVolume rightVolume]
  (self:setVolumeF (/ (+ leftVolume 0.0) 100.0))
  (values))
(do
  (java_overload PCClipWavPlayer "setVolume" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn PCClipWavPlayer.getVolume [self]
  (var masterGainFloatControl (self.clip:getControl FloatControl.Type.MASTER_GAIN))
  (+ (^ 10.0 (/ (masterGainFloatControl:getValue) 20.0)) 0.0))
(java_overload PCClipWavPlayer "getVolume" 0)
(fn PCClipWavPlayer.setVolumeF [self volume]
  (if (or (< volume 0.0) (> volume 1.0))
    (do
      (error ((. (require "java.lang.IllegalArgumentException") "new") (.. ((. (require "allbinary_java") "to_string") "Volume: ") ((. (require "allbinary_java") "to_string") volume))) 0)))
  (var masterGainFloatControl (self.clip:getControl FloatControl.Type.MASTER_GAIN))
  (masterGainFloatControl:setValue (* 20.0 (+ ((. (require "java.lang.Math") "log10") volume) 0.0)))
  (values))
(do
  (java_overload PCClipWavPlayer "setVolumeF" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn PCClipWavPlayer.getDuration [self]
  (/ (self.clip:getMicrosecondLength) 1000))
(java_overload PCClipWavPlayer "getDuration" 0)
(fn PCClipWavPlayer.update [self event]
  (if ((. (require "allbinary_java") "equals") (event:getType) LineEvent.Type.STOP)
    (do
      (var size (self.listenersList:size))
      (for [index 0 (- size 1)]
        (var listener (self.listenersList:get size))
        (listener:playerUpdate self PlayerListener.END_OF_MEDIA nil)))))
(do
  (java_overload PCClipWavPlayer "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "LineEvent"))))))
PCClipWavPlayer

