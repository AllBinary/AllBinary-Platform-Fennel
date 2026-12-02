;; Generated Code Do Not Modify
;; package org.allbinary.media.audio
(var AndroidMediaPlayerWrapperListener {})
(tset package.loaded "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener" AndroidMediaPlayerWrapperListener)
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
(var PlayerListener (java_lazy "javax.microedition.media.PlayerListener"))
(var MediaPlayer (java_lazy "android.media.MediaPlayer"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AndroidMediaPlayerWrapper (java_lazy "org.allbinary.media.audio.AndroidMediaPlayerWrapper"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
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
  (if jf_ret_8 jf_val_8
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
(set AndroidMediaPlayerWrapperListener.__index AndroidMediaPlayerWrapperListener)
(set AndroidMediaPlayerWrapperListener.className "AndroidMediaPlayerWrapperListener")
(set AndroidMediaPlayerWrapperListener.javaClassName "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener")
(var MediaPlayerOnBufferingUpdateListener {})
(set MediaPlayerOnBufferingUpdateListener.__index MediaPlayerOnBufferingUpdateListener)
(set MediaPlayerOnBufferingUpdateListener.className "MediaPlayerOnBufferingUpdateListener")
(set MediaPlayerOnBufferingUpdateListener.javaClassName "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnBufferingUpdateListener")
(set MediaPlayerOnBufferingUpdateListener.java_implements " OnBufferingUpdateListener ")
(do
  (set MediaPlayerOnBufferingUpdateListener.java_interfaces (fn []
      [OnBufferingUpdateListener])))
(set AndroidMediaPlayerWrapperListener.MediaPlayerOnBufferingUpdateListener MediaPlayerOnBufferingUpdateListener)
(fn MediaPlayerOnBufferingUpdateListener._jinit [self]
  self)
(fn MediaPlayerOnBufferingUpdateListener.new []
  (MediaPlayerOnBufferingUpdateListener._jinit (setmetatable {} MediaPlayerOnBufferingUpdateListener)))
(fn MediaPlayerOnBufferingUpdateListener.newEnclosed [outer]
  (MediaPlayerOnBufferingUpdateListener._jinit (setmetatable {"__javaOuter" outer} MediaPlayerOnBufferingUpdateListener)))
(fn MediaPlayerOnBufferingUpdateListener.onBufferingUpdate [self mediaPlayer i] nil)
(var MediaPlayerOnPreparedListener {})
(set MediaPlayerOnPreparedListener.__index MediaPlayerOnPreparedListener)
(set MediaPlayerOnPreparedListener.className "MediaPlayerOnPreparedListener")
(set MediaPlayerOnPreparedListener.javaClassName "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnPreparedListener")
(set MediaPlayerOnPreparedListener.java_implements " OnPreparedListener ")
(do
  (set MediaPlayerOnPreparedListener.java_interfaces (fn []
      [OnPreparedListener])))
(set AndroidMediaPlayerWrapperListener.MediaPlayerOnPreparedListener MediaPlayerOnPreparedListener)
(fn MediaPlayerOnPreparedListener._jinit [self]
  self)
(fn MediaPlayerOnPreparedListener.new []
  (MediaPlayerOnPreparedListener._jinit (setmetatable {} MediaPlayerOnPreparedListener)))
(fn MediaPlayerOnPreparedListener.newEnclosed [outer]
  (MediaPlayerOnPreparedListener._jinit (setmetatable {"__javaOuter" outer} MediaPlayerOnPreparedListener)))
(fn MediaPlayerOnPreparedListener.onPrepared [self mp] nil)
(var MediaPlayerOnErrorListener {})
(set MediaPlayerOnErrorListener.__index MediaPlayerOnErrorListener)
(set MediaPlayerOnErrorListener.className "MediaPlayerOnErrorListener")
(set MediaPlayerOnErrorListener.javaClassName "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnErrorListener")
(set MediaPlayerOnErrorListener.java_implements " OnErrorListener ")
(do
  (set MediaPlayerOnErrorListener.java_interfaces (fn []
      [OnErrorListener])))
(set AndroidMediaPlayerWrapperListener.MediaPlayerOnErrorListener MediaPlayerOnErrorListener)
(fn MediaPlayerOnErrorListener._jinit [self]
  self)
(fn MediaPlayerOnErrorListener.new []
  (MediaPlayerOnErrorListener._jinit (setmetatable {} MediaPlayerOnErrorListener)))
(fn MediaPlayerOnErrorListener.newEnclosed [outer]
  (MediaPlayerOnErrorListener._jinit (setmetatable {"__javaOuter" outer} MediaPlayerOnErrorListener)))
(fn MediaPlayerOnErrorListener.onError [self mp what extra]
  false)
(var MediaPlayerOnCompletionListener {})
(set MediaPlayerOnCompletionListener.__index MediaPlayerOnCompletionListener)
(set MediaPlayerOnCompletionListener.className "MediaPlayerOnCompletionListener")
(set MediaPlayerOnCompletionListener.javaClassName "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$MediaPlayerOnCompletionListener")
(set MediaPlayerOnCompletionListener.java_implements " OnCompletionListener ")
(do
  (set MediaPlayerOnCompletionListener.java_interfaces (fn []
      [OnCompletionListener])))
(set AndroidMediaPlayerWrapperListener.MediaPlayerOnCompletionListener MediaPlayerOnCompletionListener)
(fn MediaPlayerOnCompletionListener._jinit [self]
  self)
(fn MediaPlayerOnCompletionListener.new []
  (MediaPlayerOnCompletionListener._jinit (setmetatable {} MediaPlayerOnCompletionListener)))
(fn MediaPlayerOnCompletionListener.newEnclosed [outer]
  (MediaPlayerOnCompletionListener._jinit (setmetatable {"__javaOuter" outer} MediaPlayerOnCompletionListener)))
(fn MediaPlayerOnCompletionListener.onCompletion [self mp] nil)
(var AndroidMediaPlayerOnBufferingUpdateListener {})
(set AndroidMediaPlayerOnBufferingUpdateListener.__index AndroidMediaPlayerOnBufferingUpdateListener)
(set AndroidMediaPlayerOnBufferingUpdateListener.className "AndroidMediaPlayerOnBufferingUpdateListener")
(set AndroidMediaPlayerOnBufferingUpdateListener.javaClassName "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnBufferingUpdateListener")
(setmetatable AndroidMediaPlayerOnBufferingUpdateListener {"__index" MediaPlayerOnBufferingUpdateListener})
(set AndroidMediaPlayerWrapperListener.AndroidMediaPlayerOnBufferingUpdateListener AndroidMediaPlayerOnBufferingUpdateListener)
(fn AndroidMediaPlayerOnBufferingUpdateListener._init_fields [self]
  (set self.ON_BUFFERING_UPDATE "onBufferingUpdate()")
  (if (= self.androidMediaPlayerWrapperListener nil)
    (do
      (set self.androidMediaPlayerWrapperListener nil))))
(fn AndroidMediaPlayerOnBufferingUpdateListener._jinit [self androidMediaPlayerWrapperListener]
  (java_super_init MediaPlayerOnBufferingUpdateListener self)
  (AndroidMediaPlayerOnBufferingUpdateListener._init_fields self)
  (set self.androidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
  self)
(fn AndroidMediaPlayerOnBufferingUpdateListener.new [...]
  (var self (setmetatable {} AndroidMediaPlayerOnBufferingUpdateListener))
  (AndroidMediaPlayerOnBufferingUpdateListener._jinit self ...)
  self)
(fn AndroidMediaPlayerOnBufferingUpdateListener.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} AndroidMediaPlayerOnBufferingUpdateListener))
  (AndroidMediaPlayerOnBufferingUpdateListener._jinit self ...)
  self)
(fn AndroidMediaPlayerOnBufferingUpdateListener.onBufferingUpdate [self mediaPlayer i]
  (var logUtil (LogUtil.getInstance))
  (logUtil:putF (tostring (: (: (: (StringMaker.new) "append" "Update buffer: ") "appendint" i) "append" "%")) self self.ON_BUFFERING_UPDATE)
  (self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper:update PlayerListener.DEVICE_UNAVAILABLE)
  (values))
(do
  (java_overload AndroidMediaPlayerOnBufferingUpdateListener "onBufferingUpdate" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "MediaPlayer"))) (= (type java_a2) "number")))))
(var AndroidMediaPlayerOnPreparedListener {})
(set AndroidMediaPlayerOnPreparedListener.__index AndroidMediaPlayerOnPreparedListener)
(set AndroidMediaPlayerOnPreparedListener.className "AndroidMediaPlayerOnPreparedListener")
(set AndroidMediaPlayerOnPreparedListener.javaClassName "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnPreparedListener")
(setmetatable AndroidMediaPlayerOnPreparedListener {"__index" MediaPlayerOnPreparedListener})
(set AndroidMediaPlayerWrapperListener.AndroidMediaPlayerOnPreparedListener AndroidMediaPlayerOnPreparedListener)
(fn AndroidMediaPlayerOnPreparedListener._init_fields [self]
  (set self.ON_PREPARE "onPrepare()")
  (if (= self.androidMediaPlayerWrapperListener nil)
    (do
      (set self.androidMediaPlayerWrapperListener nil))))
(fn AndroidMediaPlayerOnPreparedListener._jinit [self androidMediaPlayerWrapperListener]
  (java_super_init MediaPlayerOnPreparedListener self)
  (AndroidMediaPlayerOnPreparedListener._init_fields self)
  (set self.androidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
  self)
(fn AndroidMediaPlayerOnPreparedListener.new [...]
  (var self (setmetatable {} AndroidMediaPlayerOnPreparedListener))
  (AndroidMediaPlayerOnPreparedListener._jinit self ...)
  self)
(fn AndroidMediaPlayerOnPreparedListener.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} AndroidMediaPlayerOnPreparedListener))
  (AndroidMediaPlayerOnPreparedListener._jinit self ...)
  self)
(fn AndroidMediaPlayerOnPreparedListener.onPrepared [self mp]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (logUtil:putF commonStrings.START self self.ON_PREPARE)
  (self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper:update PlayerListener.DEVICE_AVAILABLE)
  (values))
(do
  (java_overload AndroidMediaPlayerOnPreparedListener "onPrepared" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MediaPlayer"))))))
(var AndroidMediaPlayerOnErrorListener {})
(set AndroidMediaPlayerOnErrorListener.__index AndroidMediaPlayerOnErrorListener)
(set AndroidMediaPlayerOnErrorListener.className "AndroidMediaPlayerOnErrorListener")
(set AndroidMediaPlayerOnErrorListener.javaClassName "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnErrorListener")
(setmetatable AndroidMediaPlayerOnErrorListener {"__index" MediaPlayerOnErrorListener})
(set AndroidMediaPlayerWrapperListener.AndroidMediaPlayerOnErrorListener AndroidMediaPlayerOnErrorListener)
(fn AndroidMediaPlayerOnErrorListener._init_fields [self]
  (set self.ON_ERROR "onError()")
  (if (= self.androidMediaPlayerWrapperListener nil)
    (do
      (set self.androidMediaPlayerWrapperListener nil))))
(fn AndroidMediaPlayerOnErrorListener._jinit [self androidMediaPlayerWrapperListener]
  (java_super_init MediaPlayerOnErrorListener self)
  (AndroidMediaPlayerOnErrorListener._init_fields self)
  (set self.androidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
  self)
(fn AndroidMediaPlayerOnErrorListener.new [...]
  (var self (setmetatable {} AndroidMediaPlayerOnErrorListener))
  (AndroidMediaPlayerOnErrorListener._jinit self ...)
  self)
(fn AndroidMediaPlayerOnErrorListener.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} AndroidMediaPlayerOnErrorListener))
  (AndroidMediaPlayerOnErrorListener._jinit self ...)
  self)
(fn AndroidMediaPlayerOnErrorListener.onError [self mp what extra]
  (var logUtil (LogUtil.getInstance))
  (logUtil:putF (tostring (: (: (: (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "START_LABEL")) "append" "What: ") "appendint" what) "append" " Extra: ") "appendint" extra)) self self.ON_ERROR)
  (self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper:update PlayerListener.ERROR)
  true)
(do
  (java_overload AndroidMediaPlayerOnErrorListener "onError" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "MediaPlayer"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(var AndroidMediaPlayerOnCompletionListener {})
(set AndroidMediaPlayerOnCompletionListener.__index AndroidMediaPlayerOnCompletionListener)
(set AndroidMediaPlayerOnCompletionListener.className "AndroidMediaPlayerOnCompletionListener")
(set AndroidMediaPlayerOnCompletionListener.javaClassName "org.allbinary.media.audio.AndroidMediaPlayerWrapperListener$AndroidMediaPlayerOnCompletionListener")
(setmetatable AndroidMediaPlayerOnCompletionListener {"__index" MediaPlayerOnCompletionListener})
(set AndroidMediaPlayerWrapperListener.AndroidMediaPlayerOnCompletionListener AndroidMediaPlayerOnCompletionListener)
(fn AndroidMediaPlayerOnCompletionListener._init_fields [self]
  (set self.ON_COMPLETE "onComplete()")
  (if (= self.androidMediaPlayerWrapperListener nil)
    (do
      (set self.androidMediaPlayerWrapperListener nil))))
(fn AndroidMediaPlayerOnCompletionListener._jinit [self androidMediaPlayerWrapperListener]
  (java_super_init MediaPlayerOnCompletionListener self)
  (AndroidMediaPlayerOnCompletionListener._init_fields self)
  (set self.androidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
  self)
(fn AndroidMediaPlayerOnCompletionListener.new [...]
  (var self (setmetatable {} AndroidMediaPlayerOnCompletionListener))
  (AndroidMediaPlayerOnCompletionListener._jinit self ...)
  self)
(fn AndroidMediaPlayerOnCompletionListener.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} AndroidMediaPlayerOnCompletionListener))
  (AndroidMediaPlayerOnCompletionListener._jinit self ...)
  self)
(fn AndroidMediaPlayerOnCompletionListener.onCompletion [self mp]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (logUtil:putF commonStrings.START self self.ON_COMPLETE)
  (self.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper:update PlayerListener.END_OF_MEDIA)
  (values))
(do
  (java_overload AndroidMediaPlayerOnCompletionListener "onCompletion" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "MediaPlayer"))))))
(fn AndroidMediaPlayerWrapperListener._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.androidMediaPlayerWrapper AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER)
  (set self.mOnBufferingUpdateListener (AndroidMediaPlayerOnBufferingUpdateListener.newEnclosed self self))
  (set self.mOnPreparedListener (AndroidMediaPlayerOnPreparedListener.newEnclosed self self))
  (set self.mOnErrorListener (AndroidMediaPlayerOnErrorListener.newEnclosed self self))
  (set self.mOnCompletionListener (AndroidMediaPlayerOnCompletionListener.newEnclosed self self)))
(fn AndroidMediaPlayerWrapperListener._jinit [self androidMediaPlayerWrapper]
  (AndroidMediaPlayerWrapperListener._init_fields self)
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.CONSTRUCTOR)
      (set self.androidMediaPlayerWrapper androidMediaPlayerWrapper)
      (var mediaPlayer (androidMediaPlayerWrapper:getMediaPlayer))
      (mediaPlayer:setOnCompletionListener self.mOnCompletionListener)
      (mediaPlayer:setOnBufferingUpdateListener self.mOnBufferingUpdateListener)
      (mediaPlayer:setOnPreparedListener self.mOnPreparedListener)
      (mediaPlayer:setOnErrorListener self.mOnErrorListener)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
  self)
(fn AndroidMediaPlayerWrapperListener.new [...]
  (var self (setmetatable {} AndroidMediaPlayerWrapperListener))
  (AndroidMediaPlayerWrapperListener._jinit self ...)
  self)
AndroidMediaPlayerWrapperListener

