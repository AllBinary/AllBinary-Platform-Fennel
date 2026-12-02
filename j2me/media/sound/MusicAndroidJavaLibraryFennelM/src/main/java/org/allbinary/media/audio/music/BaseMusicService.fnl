;; Generated Code Do Not Modify
;; package org.allbinary.media.audio.music
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BaseMusicService {})
(tset package.loaded "org.allbinary.media.audio.music.BaseMusicService" BaseMusicService)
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
(var Service (require "android.app.Service"))
(var Intent (java_lazy "android.content.Intent"))
(var MediaPlayer (java_lazy "android.media.MediaPlayer"))
(var IBinder (java_lazy "android.os.IBinder"))
(var NullAndroidCanvas (java_lazy "org.allbinary.android.NullAndroidCanvas"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStateStrings (java_lazy "org.allbinary.string.CommonStateStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ARunnable (require "org.allbinary.thread.ARunnable"))
(var MusicStrings (java_lazy "org.allbinary.media.audio.music.MusicStrings"))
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
(set BaseMusicService.__index BaseMusicService)
(set BaseMusicService.className "BaseMusicService")
(set BaseMusicService.javaClassName "org.allbinary.media.audio.music.BaseMusicService")
(setmetatable BaseMusicService {"__index" Service})
(var MusicRunnable {})
(set MusicRunnable.__index MusicRunnable)
(set MusicRunnable.className "MusicRunnable")
(set MusicRunnable.javaClassName "org.allbinary.media.audio.music.BaseMusicService$MusicRunnable")
(setmetatable MusicRunnable {"__index" ARunnable})
(set BaseMusicService.MusicRunnable MusicRunnable)
(fn MusicRunnable._init_fields [self]
  (if (= self.baseMusicService nil)
    (do
      (set self.baseMusicService nil)))
  (if (= self.player nil)
    (do
      (set self.player nil)))
  (if (= self.intent nil)
    (do
      (set self.intent nil))))
(fn MusicRunnable._jinit [self baseMusicService player intent]
  (java_super_init ARunnable self)
  (MusicRunnable._init_fields self)
  (set self.baseMusicService baseMusicService)
  (set self.player player)
  (set self.intent intent)
  self)
(fn MusicRunnable.new [...]
  (var self (setmetatable {} MusicRunnable))
  (MusicRunnable._jinit self ...)
  self)
(fn MusicRunnable.run [self]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (var commonStateStrings (CommonStateStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (while (self.player:isPlaying)
        (logUtil:putF self.baseMusicService.WAITING_FOR_MUSIC_TO_END self commonStateStrings.ON_START_COMMAND)
        ((. (require "java.lang.Thread") "sleep") 1200))
      (self.baseMusicService:onStartCommandIntent self.intent)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (logUtil:put commonStrings.EXCEPTION self commonStateStrings.ON_START_COMMAND e))))
(java_overload MusicRunnable "run" 0)
(fn BaseMusicService._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.commonStateStrings (CommonStateStrings.getInstance))
  (set self.ALREADY_PLAYING "This is one song per music service")
  (set self.WAITING_FOR_MUSIC_TO_END "Waiting for music to end")
  (set self.player NullAndroidCanvas.NULL_MEDIA_PLAYER)
  (set self.songId (- 1))
  (set self.leftVolume (- 1))
  (set self.rightVolume (- 1)))
(fn BaseMusicService._jinit [self]
  (java_super_init Service self)
  (BaseMusicService._init_fields self)
  self)
(fn BaseMusicService.new []
  (BaseMusicService._jinit (setmetatable {} BaseMusicService)))
(fn BaseMusicService.onBind [self intent]
  (self.logUtil:putF self.commonStrings.START self self.commonStateStrings.BIND)
  nil)
(do
  (java_overload BaseMusicService "onBind" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Intent"))))))
(fn BaseMusicService.onCreate [self]
  (self.logUtil:putF self.commonStrings.START self self.commonStateStrings.CREATE)
  (values))
(java_overload BaseMusicService "onCreate" 0)
(fn BaseMusicService.onDestroy [self]
  (self.logUtil:putF self.commonStrings.START self self.commonStateStrings.DESTROY)
  (if (not (rawequal self.player NullAndroidCanvas.NULL_MEDIA_PLAYER))
    (do
      (self.logUtil:putF self.commonStrings.START self self.commonStateStrings.PAUSE)
      (self.player:stop)
      (self.player:reset)
      (self.player:release))))
(java_overload BaseMusicService "onDestroy" 0)
(fn BaseMusicService.pause [self]
  (if (not (rawequal self.player NullAndroidCanvas.NULL_MEDIA_PLAYER))
    (do
      (self.logUtil:putF self.commonStrings.START self self.commonStateStrings.PAUSE)
      (self.player:pause))))
(java_overload BaseMusicService "pause" 0)
(fn BaseMusicService.resume [self]
  (if (and (not (rawequal self.player NullAndroidCanvas.NULL_MEDIA_PLAYER)) (not (pick-values 1 (self.player:isPlaying))))
    (do
      (self.logUtil:putF self.commonStrings.START self self.commonStateStrings.RESUME)
      (self.player:start))))
(java_overload BaseMusicService "resume" 0)
(fn BaseMusicService.start [self]
  (set self.player (MediaPlayer.create self self.songId))
  (self.player:setVolume (/ (+ self.leftVolume 0.0) 100.0) (/ (+ self.rightVolume 0.0) 100.0))
  (self.player:setLooping false)
  (self.player:start)
  (values))
(java_overload BaseMusicService "start" 0)
(fn BaseMusicService.onStart [self intent startid]
  (self:onStartCommandIntent intent)
  (self.logUtil:putF self.commonStrings.START self self.commonStateStrings.START)
  (values))
(do
  (java_overload BaseMusicService "onStart" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Intent"))) (= (type java_a2) "number")))))
(fn BaseMusicService.onStartCommand [self intent flags startId]
  (self:onStartCommandIntent intent)
  Service.START_STICKY)
(do
  (java_overload BaseMusicService "onStartCommand" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Intent"))) (= (type java_a2) "number")) (= (type java_a3) "number")))))
(fn BaseMusicService.onStartCommandIntent [self intent]
  (var jf_ret_49 false)
  (var jf_val_49 nil)
  (self.logUtil:putF self.commonStrings.START self self.commonStateStrings.ON_START_COMMAND)
  (var musicStrings (MusicStrings.getInstance))
  (if (not (rawequal intent nil))
    (do
      (var command (intent:getIntExtra self.commonStateStrings.ON_START_COMMAND (- 1)))
      (self.logUtil:putF (+ (. (CommonLabels.getInstance) "COMMAND_LABEL") command) self self.commonStateStrings.ON_START_COMMAND)
      (if (rawequal command 1)
        (do
          (self:pause)
          (set jf_ret_49 true)) (rawequal command 2)
        (do
          (self:resume)
          (set jf_ret_49 true))
        (do
          (set self.songId (intent:getIntExtra musicStrings.SONG_EXTRA (- 1)))
          (set self.leftVolume (intent:getIntExtra musicStrings.LEFT_VOLUME (- 1)))
          (set self.rightVolume (intent:getIntExtra musicStrings.RIGHT_VOLUME (- 1))))))
    (do
      (error ((. (require "java.lang.RuntimeException") "new") "Started service without intent") 0)))
  (if jf_ret_49 jf_val_49
    (do
    (if (not (rawequal self.songId (- 1)))
      (do
        (collectgarbage)
        (if (and (not (rawequal self.player NullAndroidCanvas.NULL_MEDIA_PLAYER)) (self.player:isPlaying))
          (do
            (var player self.player)
            (self.logUtil:putF self.ALREADY_PLAYING self self.commonStateStrings.ON_START_COMMAND)
            (var runnable (MusicRunnable.new self player intent))
            (var thread ((. (require "java.lang.Thread") "new") runnable))
            (thread:start)
            (values))
          (do
            (self:start)
            (values))))
      (values)))))
(do
  (java_overload BaseMusicService "onStartCommandIntent" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Intent"))))))
BaseMusicService

