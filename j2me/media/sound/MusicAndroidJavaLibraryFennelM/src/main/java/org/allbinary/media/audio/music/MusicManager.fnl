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
(var Activity (java_lazy "android.app.Activity"))
(var Context (java_lazy "android.content.Context"))
(var Intent (java_lazy "android.content.Intent"))
(var AndroidServicesUtil (java_lazy "org.allbinary.android.AndroidServicesUtil"))
(var ResourceUtil (java_lazy "org.allbinary.data.resource.ResourceUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var NoSound (java_lazy "org.allbinary.media.audio.NoSound"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
(var CommonStateStrings (java_lazy "org.allbinary.string.CommonStateStrings"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var GameTickTimeDelayHelper (java_lazy "org.allbinary.time.GameTickTimeDelayHelper"))
(var GameTickTimeDelayHelperFactory (java_lazy "org.allbinary.time.GameTickTimeDelayHelperFactory"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListUtil (java_lazy "org.allbinary.util.BasicArrayListUtil"))
(var MusicStrings (java_lazy "org.allbinary.media.audio.music.MusicStrings"))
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
(set MusicManager.__index MusicManager)
(set MusicManager.className "MusicManager")
(set MusicManager.javaClassName "org.allbinary.media.audio.music.MusicManager")
(fn MusicManager._init_fields [self]
  (set self.PLAY_pMusicManager "Play ")
  (set self.FOR_pMusicManager " for: ")
  (set self.commonStrings_pMusicManager (CommonStrings.getInstance))
  (set self.musicStrings_pMusicManager (MusicStrings.getInstance))
  (set self.commonStateStrings_pMusicManager (CommonStateStrings.getInstance))
  (set self.basicArrayListUtil_pMusicManager (BasicArrayListUtil.getInstance))
  (set self.resourceUtil_pMusicManager (ResourceUtil.getInstance))
  (set self.androidServicesUtil_pMusicManager (AndroidServicesUtil.getInstance))
  (set self.gameTickTimeDelayHelper_pMusicManager (GameTickTimeDelayHelperFactory.getInstance))
  (set self.timeDelayHelper_pMusicManager (TimeDelayHelper.new 0))
  (set self.timeDelayHelper2_pMusicManager (TimeDelayHelper.new 1200))
  (if (= self.songList_pMusicManager nil)
    (do
      (set self.songList_pMusicManager nil)))
  (set self.currentSongSound_pMusicManager (NoSound.getInstance))
  (set self.nextSongSound_pMusicManager (NoSound.getInstance))
  (set self.leftVolume_pMusicManager 100)
  (set self.rightVolume_pMusicManager 100)
  (if (= self.musicServiceClass_pMusicManager nil)
    (do
      (set self.musicServiceClass_pMusicManager nil)))
  (if (= self.currentIntent_pMusicManager nil)
    (do
      (set self.currentIntent_pMusicManager nil))))
(fn MusicManager._jinit [self musicServiceClass songList]
  (MusicManager._init_fields self)
  (PreLogUtil.put (.. ((. (require "allbinary_java") "to_string") self.commonStateStrings_pMusicManager.CONTEXT) ((. (require "allbinary_java") "to_string") (self.resourceUtil_pMusicManager:getContext))) self self.commonStrings_pMusicManager.CONSTRUCTOR)
  (set self.musicServiceClass_pMusicManager musicServiceClass)
  (set self.currentIntent_pMusicManager (Intent.new (self.resourceUtil_pMusicManager:getContext) musicServiceClass))
  (set self.songList_pMusicManager songList)
  self)
(fn MusicManager.new [...]
  (var self (setmetatable {} MusicManager))
  (MusicManager._jinit self ...)
  self)
(fn MusicManager.nextSong [self nextSongSound leftVolume rightVolume]
  (var nextSongSound nextSongSound)
  (if (rawequal nextSongSound nil)
    (do
      (set nextSongSound (NoSound.getInstance))))
  (set self.nextSongSound_pMusicManager nextSongSound)
  (set self.leftVolume_pMusicManager leftVolume)
  (set self.rightVolume_pMusicManager rightVolume)
  (self:reset)
  (values))
(fn MusicManager.reset [self]
  (set self.timeDelayHelper_pMusicManager.delay 0))
(fn MusicManager.process [self]
  (if (rawequal (self.songList_pMusicManager:size) 0)
    (do
      (values))
    (do
      (if (self.timeDelayHelper_pMusicManager:isTime self.gameTickTimeDelayHelper_pMusicManager.startTime)
        (do
          (self:startNewSong)
          (values))
        (do
          (if (self.timeDelayHelper2_pMusicManager:isTime self.gameTickTimeDelayHelper_pMusicManager.startTime)
            (do
              (if (self.androidServicesUtil_pMusicManager:isServiceRunning (or self.musicServiceClass_pMusicManager.javaClassName self.musicServiceClass_pMusicManager.className))
                nil
                (do
                  (self:startNewSong))))))))))
(fn MusicManager.show [self]
  (do
    (var index (self.songList_pMusicManager:size))
    (while (>= ((fn []
      (var java_v (- (band (+ (- index 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
      (set index java_v)
      java_v)) 0)
      (var sound (self.songList_pMusicManager:get index))
      (var duration (sound:getDuration))
      (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" self.PLAY_pMusicManager) "append" (sound:getResource)) "append" self.FOR_pMusicManager) "appendlong" duration)) self self.commonStrings_pMusicManager.PROCESS))))
(fn MusicManager.startNewSong [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (: (self.resourceUtil_pMusicManager:getContext) "stopService" self.currentIntent_pMusicManager)
      (if (rawequal self.nextSongSound_pMusicManager (NoSound.getInstance))
        (do
          (set self.currentSongSound_pMusicManager (self.basicArrayListUtil_pMusicManager:getRandom self.songList_pMusicManager)))
        (do
          (set self.currentSongSound_pMusicManager self.nextSongSound_pMusicManager)
          (set self.nextSongSound_pMusicManager (NoSound.getInstance))))
      (var duration (self.currentSongSound_pMusicManager:getDuration))
      (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (: (: (StringMaker.new) "append" self.PLAY_pMusicManager) "append" (self.currentSongSound_pMusicManager:getResource)) "append" self.FOR_pMusicManager) "appendlong" duration)) self self.commonStrings_pMusicManager.PROCESS)
      (set self.timeDelayHelper_pMusicManager.delay (- (band (+ duration 0x80000000) 0xFFFFFFFF) 0x80000000))
      (self.currentIntent_pMusicManager:putExtra self.musicStrings_pMusicManager.SONG_EXTRA ((. (require "allbinary_java") "number_value") (self.resourceUtil_pMusicManager:getResourceId (self.currentSongSound_pMusicManager:getResource)) "intValue"))
      (self.currentIntent_pMusicManager:putExtra self.musicStrings_pMusicManager.LEFT_VOLUME self.leftVolume_pMusicManager)
      (self.currentIntent_pMusicManager:putExtra self.musicStrings_pMusicManager.RIGHT_VOLUME self.rightVolume_pMusicManager)
      (: (self.resourceUtil_pMusicManager:getContext) "startService" self.currentIntent_pMusicManager)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var resource (. (StringUtil.getInstance) "EMPTY_STRING"))
          (if (not (rawequal self.currentSongSound_pMusicManager nil))
            (do
              (set resource (self.currentSongSound_pMusicManager:getResource))))
          (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") self.commonStrings_pMusicManager.EXCEPTION_LABEL) ((. (require "allbinary_java") "to_string") resource)) self self.commonStrings_pMusicManager.PROCESS e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn MusicManager.stop [self]
  (: (self.resourceUtil_pMusicManager:getContext) "stopService" self.currentIntent_pMusicManager)
  (values))
(fn MusicManager.pause [activity musicServiceClass]
  (var commonStateStrings (CommonStateStrings.getInstance))
  (var musicPauseIntent (Intent.new activity musicServiceClass))
  (musicPauseIntent:putExtra commonStateStrings.ON_START_COMMAND 1)
  (activity:startService musicPauseIntent)
  (values))
(fn MusicManager.resume [activity musicServiceClass]
  (if (: (AndroidServicesUtil.getInstance) "isServiceRunning" (or musicServiceClass.javaClassName musicServiceClass.className))
    (do
      (var commonStateStrings (CommonStateStrings.getInstance))
      (var musicResumeIntent (Intent.new activity musicServiceClass))
      (musicResumeIntent:putExtra commonStateStrings.ON_START_COMMAND 2)
      (activity:startService musicResumeIntent))))
MusicManager

