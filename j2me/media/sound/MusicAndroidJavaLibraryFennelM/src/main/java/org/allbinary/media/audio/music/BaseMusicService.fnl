;; Generated Code Do Not Modify
;; package org.allbinary.media.audio.music
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var BaseMusicService {})
(tset package.loaded "org.allbinary.media.audio.music.BaseMusicService" BaseMusicService)
(var MusicRunnable {})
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
        (var jf_ret_20 false)
        (var jf_val_20 nil)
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
                (var jf_brk_21 false)
                (while (and (not (or jf_brk_21 jf_ret_20)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_20 true) (set jf_val_20 false)))
                      (when (not jf_ret_20)
                        (set jf_brk_21 true))))
                  (when (not (or jf_brk_21 jf_ret_20))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_20 jf_val_20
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
(fn java_sleep [milliseconds]
  (var finish (+ (os.clock) (/ milliseconds 1000)))
  (while (< (os.clock) finish) nil))
(set BaseMusicService.__index BaseMusicService)
(set BaseMusicService.className "BaseMusicService")
(set BaseMusicService.javaClassName "org.allbinary.media.audio.music.BaseMusicService")
(setmetatable BaseMusicService {"__index" Service})
(set MusicRunnable.__index MusicRunnable)
(set MusicRunnable.className "MusicRunnable")
(set MusicRunnable.javaClassName "org.allbinary.media.audio.music.BaseMusicService$MusicRunnable")
(setmetatable MusicRunnable {"__index" ARunnable})
(set BaseMusicService.MusicRunnable MusicRunnable)
(fn MusicRunnable._init_fields [self]
  (if (= self.baseMusicService_pMusicRunnable nil)
    (do
      (set self.baseMusicService_pMusicRunnable nil)))
  (if (= self.player_pMusicRunnable nil)
    (do
      (set self.player_pMusicRunnable nil)))
  (if (= self.intent_pMusicRunnable nil)
    (do
      (set self.intent_pMusicRunnable nil))))
(fn MusicRunnable._jinit [self baseMusicService player intent]
  (java_super_init ARunnable self)
  (MusicRunnable._init_fields self)
  (set self.baseMusicService_pMusicRunnable baseMusicService)
  (set self.player_pMusicRunnable player)
  (set self.intent_pMusicRunnable intent)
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
      (while (self.player_pMusicRunnable:isPlaying)
        (logUtil:putF self.baseMusicService_pMusicRunnable.WAITING_FOR_MUSIC_TO_END_pBaseMusicService self commonStateStrings.ON_START_COMMAND)
        ((. (require "java.lang.Thread") "sleep") 1200))
      (self.baseMusicService_pMusicRunnable:onStartCommandIntent self.intent_pMusicRunnable)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (logUtil:put commonStrings.EXCEPTION self commonStateStrings.ON_START_COMMAND e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload MusicRunnable "run" 0 nil "")
(fn BaseMusicService._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings_pBaseMusicService (CommonStrings.getInstance))
  (set self.commonStateStrings_pBaseMusicService (CommonStateStrings.getInstance))
  (set self.ALREADY_PLAYING_pBaseMusicService "This is one song per music service")
  (set self.WAITING_FOR_MUSIC_TO_END_pBaseMusicService "Waiting for music to end")
  (set self.player_pBaseMusicService NullAndroidCanvas.NULL_MEDIA_PLAYER)
  (set self.songId_pBaseMusicService (- 1))
  (set self.leftVolume_pBaseMusicService (- 1))
  (set self.rightVolume_pBaseMusicService (- 1)))
(fn BaseMusicService._jinit [self]
  (java_super_init Service self)
  (BaseMusicService._init_fields self)
  self)
(fn BaseMusicService.new []
  (BaseMusicService._jinit (setmetatable {} BaseMusicService)))
(fn BaseMusicService.onBind [self intent]
  (self.logUtil:putF self.commonStrings_pBaseMusicService.START self self.commonStateStrings_pBaseMusicService.BIND)
  nil)
(do
  (java_overload BaseMusicService "onBind" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Intent")))) "ClassOrInterfaceType:Intent"))
(fn BaseMusicService.onCreate [self]
  (self.logUtil:putF self.commonStrings_pBaseMusicService.START self self.commonStateStrings_pBaseMusicService.CREATE)
  (values))
(java_overload BaseMusicService "onCreate" 0 nil "")
(fn BaseMusicService.onDestroy [self]
  (self.logUtil:putF self.commonStrings_pBaseMusicService.START self self.commonStateStrings_pBaseMusicService.DESTROY)
  (if (not (rawequal self.player_pBaseMusicService NullAndroidCanvas.NULL_MEDIA_PLAYER))
    (do
      (self.logUtil:putF self.commonStrings_pBaseMusicService.START self self.commonStateStrings_pBaseMusicService.PAUSE)
      (self.player_pBaseMusicService:stop)
      (self.player_pBaseMusicService:reset)
      (self.player_pBaseMusicService:release))))
(java_overload BaseMusicService "onDestroy" 0 nil "")
(fn BaseMusicService.pause [self]
  (if (not (rawequal self.player_pBaseMusicService NullAndroidCanvas.NULL_MEDIA_PLAYER))
    (do
      (self.logUtil:putF self.commonStrings_pBaseMusicService.START self self.commonStateStrings_pBaseMusicService.PAUSE)
      (self.player_pBaseMusicService:pause))))
(java_overload BaseMusicService "pause" 0 nil "")
(fn BaseMusicService.resume [self]
  (if (and (not (rawequal self.player_pBaseMusicService NullAndroidCanvas.NULL_MEDIA_PLAYER)) (not (pick-values 1 (self.player_pBaseMusicService:isPlaying))))
    (do
      (self.logUtil:putF self.commonStrings_pBaseMusicService.START self self.commonStateStrings_pBaseMusicService.RESUME)
      (self.player_pBaseMusicService:start))))
(java_overload BaseMusicService "resume" 0 nil "")
(fn BaseMusicService.start [self]
  (set self.player_pBaseMusicService (MediaPlayer.create self self.songId_pBaseMusicService))
  (self.player_pBaseMusicService:setVolume (/ (+ self.leftVolume_pBaseMusicService 0.0) 100.0) (/ (+ self.rightVolume_pBaseMusicService 0.0) 100.0))
  (self.player_pBaseMusicService:setLooping false)
  (self.player_pBaseMusicService:start)
  (values))
(java_overload BaseMusicService "start" 0 nil "")
(fn BaseMusicService.onStart [self intent startid]
  (self:onStartCommandIntent intent)
  (self.logUtil:putF self.commonStrings_pBaseMusicService.START self self.commonStateStrings_pBaseMusicService.START)
  (values))
(do
  (java_overload BaseMusicService "onStart" 2 (fn [java_a1 java_a2]
      (and (and true (or (= java_a1 nil) (java_is java_a1 "Intent"))) (= (type java_a2) "number"))) "ClassOrInterfaceType:Intent,INT:"))
(fn BaseMusicService.onStartCommand [self intent flags startId]
  (self:onStartCommandIntent intent)
  Service.START_STICKY)
(do
  (java_overload BaseMusicService "onStartCommand" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (or (= java_a1 nil) (java_is java_a1 "Intent"))) (= (type java_a2) "number")) (= (type java_a3) "number"))) "ClassOrInterfaceType:Intent,INT:,INT:"))
(fn BaseMusicService.onStartCommandIntent [self intent]
  (var jf_ret_58 false)
  (var jf_val_58 nil)
  (self.logUtil:putF self.commonStrings_pBaseMusicService.START self self.commonStateStrings_pBaseMusicService.ON_START_COMMAND)
  (var musicStrings (MusicStrings.getInstance))
  (if (not (rawequal intent nil))
    (do
      (var command (intent:getIntExtra self.commonStateStrings_pBaseMusicService.ON_START_COMMAND (- 1)))
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "COMMAND_LABEL")) ((. (require "allbinary_java") "to_string") command)) self self.commonStateStrings_pBaseMusicService.ON_START_COMMAND)
      (if (rawequal command 1)
        (do
          (self:pause)
          (set jf_ret_58 true)) (rawequal command 2)
        (do
          (self:resume)
          (set jf_ret_58 true))
        (do
          (set self.songId_pBaseMusicService (intent:getIntExtra musicStrings.SONG_EXTRA (- 1)))
          (set self.leftVolume_pBaseMusicService (intent:getIntExtra musicStrings.LEFT_VOLUME (- 1)))
          (set self.rightVolume_pBaseMusicService (intent:getIntExtra musicStrings.RIGHT_VOLUME (- 1))))))
    (do
      (error ((. (require "java.lang.RuntimeException") "new") "Started service without intent") 0)))
  (if jf_ret_58 jf_val_58
    (do
    (if (not (rawequal self.songId_pBaseMusicService (- 1)))
      (do
        (collectgarbage)
        (if (and (not (rawequal self.player_pBaseMusicService NullAndroidCanvas.NULL_MEDIA_PLAYER)) (self.player_pBaseMusicService:isPlaying))
          (do
            (var player self.player_pBaseMusicService)
            (self.logUtil:putF self.ALREADY_PLAYING_pBaseMusicService self self.commonStateStrings_pBaseMusicService.ON_START_COMMAND)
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
      (and true (or (= java_a1 nil) (java_is java_a1 "Intent")))) "ClassOrInterfaceType:Intent"))
BaseMusicService

