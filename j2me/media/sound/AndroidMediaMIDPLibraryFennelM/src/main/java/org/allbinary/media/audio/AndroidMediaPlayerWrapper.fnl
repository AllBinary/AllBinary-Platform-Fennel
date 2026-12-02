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
(var AndroidMediaPlayerWrapper {})
(tset package.loaded "org.allbinary.media.audio.AndroidMediaPlayerWrapper" AndroidMediaPlayerWrapper)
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
(var MediaException (java_lazy "javax.microedition.media.MediaException"))
(var Player (java_lazy "javax.microedition.media.Player"))
(var PlayerListener (java_lazy "javax.microedition.media.PlayerListener"))
(var MediaPlayer (java_lazy "android.media.MediaPlayer"))
(var NullAndroidCanvas (java_lazy "org.allbinary.android.NullAndroidCanvas"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BasicPlayer (require "org.allbinary.media.audio.BasicPlayer"))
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
(fn java_is_interface [interface name depth]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_11 true) (set jf_val_11 true))))))
          (if jf_ret_11 jf_val_11
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_13 false)
  (var jf_val_13 nil)
  (var class class)
  (while (and (not jf_ret_13) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_13 true) (set jf_val_13 true)))
    (when (not jf_ret_13)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_13 true) (set jf_val_13 true)))
      (when (not jf_ret_13)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_13]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_13 true) (set jf_val_13 true))))))
        (when (not jf_ret_13)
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
  (if jf_ret_13 jf_val_13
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
  (var jf_ret_22 false)
  (var jf_val_22 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_22) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_22 true) (set jf_val_22 method)))
    (when (not jf_ret_22)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_22 true) (set jf_val_22 method)))
      (when (not jf_ret_22)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_22 jf_val_22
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
(set AndroidMediaPlayerWrapper.__index AndroidMediaPlayerWrapper)
(set AndroidMediaPlayerWrapper.className "AndroidMediaPlayerWrapper")
(set AndroidMediaPlayerWrapper.javaClassName "org.allbinary.media.audio.AndroidMediaPlayerWrapper")
(setmetatable AndroidMediaPlayerWrapper {"__index" BasicPlayer})
(fn AndroidMediaPlayerWrapper._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.mediaPlayer NullAndroidCanvas.NULL_MEDIA_PLAYER))
(fn AndroidMediaPlayerWrapper.createPlayerWrapper []
  (var (try_ok try_error try_value) (pcall (fn []
      (do
        (values "__jreturn" (AndroidMediaPlayerWrapper.new (. (StringUtil.getInstance) "EMPTY_STRING")))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (error ((. (require "java.lang.RuntimeException") "new")) 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn AndroidMediaPlayerWrapper._jinit [self resource]
  (java_super_init BasicPlayer self)
  (AndroidMediaPlayerWrapper._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (if (rawequal resource (. (StringUtil.getInstance) "EMPTY_STRING"))
        nil
        (do
          (var resourceUtil (ResourceUtil.getInstance))
          (var mediaPlayer (MediaPlayer.create (resourceUtil:getContext) ((. (require "allbinary_java") "number_value") (resourceUtil:getResourceId resource) "intValue")))
          (if (rawequal mediaPlayer nil)
            (do
              (error ((. (require "java.lang.Exception") "new") (tostring (: (: (: (: (StringMaker.new) "append" "Failed to create media player for: ") "append" resource) "append" " with id: ") "append" (tostring (resourceUtil:getResourceId resource))))) 0)))
          (self:setMediaPlayer mediaPlayer)
          (self.mediaPlayer:setLooping false))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put (.. ((. (require "allbinary_java") "to_string") self.commonStrings.EXCEPTION_LABEL) ((. (require "allbinary_java") "to_string") resource)) self self.commonStrings.CONSTRUCTOR e)
      (error e 0)))
  self)
(fn AndroidMediaPlayerWrapper.new [...]
  (var self (setmetatable {} AndroidMediaPlayerWrapper))
  (AndroidMediaPlayerWrapper._jinit self ...)
  self)
(fn AndroidMediaPlayerWrapper.setLoopCount [self count]
  ((java_super BasicPlayer "setLoopCount" 1) self count)
  (if (and (not (rawequal self.mediaPlayer NullAndroidCanvas.NULL_MEDIA_PLAYER)) (not (rawequal self.mediaPlayer nil)))
    (do
      (if (rawequal count 0)
        (do
          (self.mediaPlayer:setLooping false))))))
(do
  (java_overload AndroidMediaPlayerWrapper "setLoopCount" 1 (fn [java_a1]
      (and true (= (type java_a1) "number")))))
(fn AndroidMediaPlayerWrapper.addPlayerListener [self playerListener]
  ((java_super BasicPlayer "addPlayerListener" 1) self playerListener)
  (values))
(do
  (java_overload AndroidMediaPlayerWrapper "addPlayerListener" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PlayerListener"))))))
(fn AndroidMediaPlayerWrapper.removePlayerListener [self playerListener]
  ((java_super BasicPlayer "removePlayerListener" 1) self playerListener)
  (values))
(do
  (java_overload AndroidMediaPlayerWrapper "removePlayerListener" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "PlayerListener"))))))
(fn AndroidMediaPlayerWrapper.getState [self]
  (if (self.mediaPlayer:isPlaying)
    (do
      Player.STARTED)
    (do
      Player.PREFETCHED)))
(java_overload AndroidMediaPlayerWrapper "getState" 0)
(fn AndroidMediaPlayerWrapper.close [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.mediaPlayer:release)
      (set self.mediaPlayer NullAndroidCanvas.NULL_MEDIA_PLAYER))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CLOSE e))))
(java_overload AndroidMediaPlayerWrapper "close" 0)
(fn AndroidMediaPlayerWrapper.start [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (self.mediaPlayer:isPlaying)
        (do
          (self.mediaPlayer:pause)
          (self.mediaPlayer:seekTo 0)))
      (self.mediaPlayer:start)
      ((java_super BasicPlayer "start" 0) self)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.START_METHOD_NAME e))))
(java_overload AndroidMediaPlayerWrapper "start" 0)
(fn AndroidMediaPlayerWrapper.stop [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.mediaPlayer:stop)
      (self.mediaPlayer:prepare)
      ((java_super BasicPlayer "stop" 0) self)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self "stop" e))))
(java_overload AndroidMediaPlayerWrapper "stop" 0)
(fn AndroidMediaPlayerWrapper.update [self event]
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "LineEvent: ") ((. (require "allbinary_java") "to_string") event)) self self.commonStrings.UPDATE)
  (var size (self.listenersList:size))
  (for [index 0 (- size 1)]
    (var listener (. self.listenersList.objectArray (+ index 1)))
    (listener:playerUpdate self event (. (NullUtil.getInstance) "NULL_OBJECT"))))
(do
  (java_overload AndroidMediaPlayerWrapper "update" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (= (type java_a1) "string"))))))
(fn AndroidMediaPlayerWrapper.setVolume [self leftVolume rightVolume]
  (self.mediaPlayer:setVolume (/ (+ leftVolume 0.0) 100.0) (/ (+ rightVolume 0.0) 100.0))
  (values))
(do
  (java_overload AndroidMediaPlayerWrapper "setVolume" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (= (type java_a2) "number")))))
(fn AndroidMediaPlayerWrapper.getDuration [self]
  (java_int (self.mediaPlayer:getDuration)))
(java_overload AndroidMediaPlayerWrapper "getDuration" 0)
(fn AndroidMediaPlayerWrapper.setMediaPlayer [self mediaPlayer]
  (set self.mediaPlayer mediaPlayer))
(do
  (java_overload AndroidMediaPlayerWrapper "setMediaPlayer" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MediaPlayer"))))))
(fn AndroidMediaPlayerWrapper.getMediaPlayer [self]
  self.mediaPlayer)
(java_overload AndroidMediaPlayerWrapper "getMediaPlayer" 0)
(set AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER (AndroidMediaPlayerWrapper.createPlayerWrapper))
AndroidMediaPlayerWrapper

