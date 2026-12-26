;; Generated Code Do Not Modify
;; package org.allbinary.media.audio.music
(var MusicManager {})
(tset package.loaded "org.allbinary.media.audio.music.MusicManager" MusicManager)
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
(var Player (java_lazy "javax.microedition.media.Player"))
(var PlayerListener (java_lazy "javax.microedition.media.PlayerListener"))
(var AvianUtil (java_lazy "org.allbinary.AvianUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var NoSound (java_lazy "org.allbinary.media.audio.NoSound"))
(var PlayerStateUtil (java_lazy "org.allbinary.media.audio.PlayerStateUtil"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonSeps (java_lazy "org.allbinary.string.CommonSeps"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GameTickTimeDelayHelper (java_lazy "org.allbinary.time.GameTickTimeDelayHelper"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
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
(set MusicManager.__index MusicManager)
(set MusicManager.className "MusicManager")
(set MusicManager.javaClassName "org.allbinary.media.audio.music.MusicManager")
(var MusicManagerPlayerListener {})
(set MusicManagerPlayerListener.__index MusicManagerPlayerListener)
(set MusicManagerPlayerListener.className "MusicManagerPlayerListener")
(set MusicManagerPlayerListener.javaClassName "org.allbinary.media.audio.music.MusicManager$MusicManagerPlayerListener")
(set MusicManagerPlayerListener.java_implements " PlayerListener ")
(do
  (set MusicManagerPlayerListener.java_interfaces (fn []
      [PlayerListener])))
(set MusicManager.MusicManagerPlayerListener MusicManagerPlayerListener)
(fn MusicManagerPlayerListener._init_fields [self]
  (if (= self.musicManager_pMusicManagerPlayerListener nil)
    (do
      (set self.musicManager_pMusicManagerPlayerListener nil))))
(fn MusicManagerPlayerListener._jinit [self musicManager]
  (MusicManagerPlayerListener._init_fields self)
  (set self.musicManager_pMusicManagerPlayerListener musicManager)
  self)
(fn MusicManagerPlayerListener.new [...]
  (var self (setmetatable {} MusicManagerPlayerListener))
  (MusicManagerPlayerListener._jinit self ...)
  self)
(fn MusicManagerPlayerListener.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} MusicManagerPlayerListener))
  (MusicManagerPlayerListener._jinit self ...)
  self)
(fn MusicManagerPlayerListener.playerUpdate [self player event eventData]
  (PreLogUtil.put event self self.musicManager_pMusicManagerPlayerListener.commonStrings_pMusicManager.PROCESS)
  (if (or (or (rawequal event PlayerListener.END_OF_MEDIA) (rawequal event PlayerListener.STOPPED)) (rawequal event PlayerListener.CLOSED))
    (do
      (self.musicManager_pMusicManagerPlayerListener:reset))))
(fn MusicManager._init_fields [self]
  (set self.commonStrings_pMusicManager (CommonStrings.getInstance))
  (set self.commonSeps_pMusicManager (CommonSeps.getInstance))
  (set self.basicArrayListUtil_pMusicManager (BasicArrayListUtil.getInstance))
  (set self.gameTickTimeDelayHelper_pMusicManager (GameTickTimeDelayHelperFactory.getInstance))
  (set self.playerStateUtil_pMusicManager (PlayerStateUtil.getInstance))
  (set self.timeDelayHelper_pMusicManager (TimeDelayHelper.new 0))
  (set self.playerListener_pMusicManager (MusicManagerPlayerListener.newEnclosed self self))
  (set self.PLAY_pMusicManager "Play ")
  (set self.SONG_pMusicManager " for: ")
  (set self.NEXT_SONG_pMusicManager (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "NEXT")) " Song: "))
  (set self.STOPPING_pMusicManager "Stopping Current Song: ")
  (set self.ENDING_pMusicManager "Ending Current Song: ")
  (set self.WAITING_FOR_MEDIA_TO_END_pMusicManager "Waiting for media to end")
  (set self.ALREADY_PLAYING_pMusicManager "Already Playing: ")
  (set self.ALREADY_ENDED_pMusicManager "Last Song already ended: ")
  (if (= self.songList_pMusicManager nil)
    (do
      (set self.songList_pMusicManager nil)))
  (set self.currentSongSound_pMusicManager (NoSound.getInstance))
  (set self.nextSongSound_pMusicManager (NoSound.getInstance))
  (if (= self.reset_f_pMusicManager nil)
    (do
      (set self.reset_f_pMusicManager false)))
  (if (= self.noDuration_pMusicManager nil)
    (do
      (set self.noDuration_pMusicManager false)))
  (set self.stopped_pMusicManager true))
(fn MusicManager._jinit [self musicServiceClass songList]
  (MusicManager._init_fields self)
  (set self.songList_pMusicManager songList)
  self)
(fn MusicManager.new [...]
  (var self (setmetatable {} MusicManager))
  (MusicManager._jinit self ...)
  self)
(fn MusicManager.startNewSong [self]
  (if (rawequal self.nextSongSound_pMusicManager (NoSound.getInstance))
    (do
      (var randomSongSound (self.basicArrayListUtil_pMusicManager:getRandom self.songList_pMusicManager))
      (self:nextSong randomSongSound 0 0)))
  (self:process)
  (values))
(fn MusicManager.nextSong [self nextSongSound leftVolume rightVolume]
  (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.NEXT_SONG_pMusicManager) "append" (nextSongSound:getResource))) self self.commonStrings_pMusicManager.PROCESS)
  (set self.nextSongSound_pMusicManager nextSongSound)
  (self:reset)
  (set self.stopped_pMusicManager false))
(fn MusicManager.reset [self]
  (set self.reset_f_pMusicManager true))
(fn MusicManager.process [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if self.stopped_pMusicManager
        (do
          (do
            "__jreturn"))
        (do
          (if (rawequal (self.songList_pMusicManager:size) 0)
            (do
              (do
                "__jreturn"))
            (do
              (if (or (and (self.timeDelayHelper_pMusicManager:isTime self.gameTickTimeDelayHelper_pMusicManager.startTime) (not self.noDuration_pMusicManager)) self.reset_f_pMusicManager)
                (do
                  (set self.reset_f_pMusicManager false)
                  (set self.noDuration_pMusicManager false)
                  (var endingCurrentSongSound self.currentSongSound_pMusicManager)
                  (var nextSongSound self.nextSongSound_pMusicManager)
                  (set self.nextSongSound_pMusicManager (NoSound.getInstance))
                  (if (rawequal nextSongSound (NoSound.getInstance))
                    (do
                      (set self.currentSongSound_pMusicManager (: (BasicArrayListUtil.getInstance) "getRandom" self.songList_pMusicManager)))
                    (do
                      (set self.currentSongSound_pMusicManager nextSongSound)))
                  (var startingCurrentSongSound self.currentSongSound_pMusicManager)
                  (var duration (self.currentSongSound_pMusicManager:getDuration))
                  (set self.timeDelayHelper_pMusicManager.delay (- (band (+ duration 0x80000000) 0xFFFFFFFF) 0x80000000))
                  (self.timeDelayHelper_pMusicManager:setStartTime self.gameTickTimeDelayHelper_pMusicManager.startTime)
                  (if (<= duration 0)
                    (do
                      (var NO_DURATION_FOR "No Duration for: ")
                      (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" NO_DURATION_FOR) "append" (self.currentSongSound_pMusicManager:getResource))) self self.commonStrings_pMusicManager.PROCESS)
                      (: (self.currentSongSound_pMusicManager:getPlayerP) "addPlayerListener" self.playerListener_pMusicManager)
                      (set self.noDuration_pMusicManager true)))
                  (if (not (rawequal endingCurrentSongSound (NoSound.getInstance)))
                    (do
                      (if (and (rawequal endingCurrentSongSound startingCurrentSongSound) (rawequal (: (endingCurrentSongSound:getPlayerP) "getState") Player.STARTED))
                        (do
                          (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.ALREADY_PLAYING_pMusicManager) "append" (endingCurrentSongSound:getResource))) self self.commonStrings_pMusicManager.PROCESS)
                          (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" self.STOPPING_pMusicManager) "append" (endingCurrentSongSound:getResource)) "append" self.SONG_pMusicManager) "appendlong" duration)) self self.commonStrings_pMusicManager.PROCESS)
                          (: (endingCurrentSongSound:getPlayerP) "stop")
                          (self:waitForStateChange endingCurrentSongSound startingCurrentSongSound))
                        (do
                          (if (rawequal (: (endingCurrentSongSound:getPlayerP) "getState") Player.STARTED)
                            (do
                              (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" self.STOPPING_pMusicManager) "append" (endingCurrentSongSound:getResource)) "append" self.SONG_pMusicManager) "appendlong" duration)) self self.commonStrings_pMusicManager.PROCESS)
                              (: (endingCurrentSongSound:getPlayerP) "stop")
                              (self:waitForStateChange endingCurrentSongSound startingCurrentSongSound))
                            (do
                              (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" self.ALREADY_ENDED_pMusicManager) "append" self.PLAY_pMusicManager) "append" (startingCurrentSongSound:getResource))) self self.commonStrings_pMusicManager.PROCESS)
                              (if (AvianUtil.isAvian)
                                (do
                                  (: (endingCurrentSongSound:getPlayerP) "stop")
                                  (: (startingCurrentSongSound:getPlayerP) "stop")))
                              (: (startingCurrentSongSound:getPlayerP) "start"))))))
                    (do
                      (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" self.PLAY_pMusicManager) "append" (self.currentSongSound_pMusicManager:getResource)) "append" self.SONG_pMusicManager) "appendlong" duration)) self self.commonStrings_pMusicManager.PROCESS)
                      (: (self.currentSongSound_pMusicManager:getPlayerP) "start"))))))))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var resource (. (StringUtil.getInstance) "EMPTY_STRING"))
          (if (not (rawequal self.currentSongSound_pMusicManager (NoSound.getInstance)))
            (do
              (set resource (self.currentSongSound_pMusicManager:getResource))))
          (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") self.commonStrings_pMusicManager.EXCEPTION_LABEL) ((. (require "allbinary_java") "to_string") resource)) self self.commonStrings_pMusicManager.PROCESS e)))))
  (if (not try_ok)
    (do
      (error try_error 0)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn MusicManager.waitForStateChange [self endingCurrentSongSound startingCurrentSongSound]
  (while (rawequal (: (endingCurrentSongSound:getPlayerP) "getState") Player.STARTED)
    (PreLogUtil.put self.WAITING_FOR_MEDIA_TO_END_pMusicManager self self.commonStrings_pMusicManager.PROCESS)
    ((. (require "java.lang.Thread") "sleep") 100))
  (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" (self.playerStateUtil_pMusicManager:convert (: (endingCurrentSongSound:getPlayerP) "getState"))) "append" self.commonSeps_pMusicManager.SPACE) "append" self.PLAY_pMusicManager) "append" (startingCurrentSongSound:getResource))) self self.commonStrings_pMusicManager.PROCESS)
  (: (startingCurrentSongSound:getPlayerP) "start")
  (values))
(fn MusicManager.stop [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var currentSongSound self.currentSongSound_pMusicManager)
      (if (not (rawequal currentSongSound (NoSound.getInstance)))
        (do
          (set self.stopped_pMusicManager true)
          (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.ENDING_pMusicManager) "append" (currentSongSound:getResource))) self self.commonStrings_pMusicManager.PROCESS)
          (: (currentSongSound:getPlayerP) "stop")))
      (self.timeDelayHelper_pMusicManager:setStartTime 0)
      (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.commonStrings_pMusicManager.END) "append" (: (StringUtil.getInstance) "toString" currentSongSound))) self self.commonStrings_pMusicManager.END)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var resource (. (StringUtil.getInstance) "EMPTY_STRING"))
          (if (not (rawequal self.currentSongSound_pMusicManager (NoSound.getInstance)))
            (do
              (set resource (self.currentSongSound_pMusicManager:getResource))))
          (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") self.commonStrings_pMusicManager.EXCEPTION_LABEL) ((. (require "allbinary_java") "to_string") resource)) self self.commonStrings_pMusicManager.END e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
MusicManager

