;; Generated Code Do Not Modify
;; package org.allbinary.media.audio.music
(var MusicManager {})
(tset package.loaded "org.allbinary.media.audio.music.MusicManager" MusicManager)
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
  (if (= self.musicManager nil)
    (do
      (set self.musicManager nil))))
(fn MusicManagerPlayerListener._jinit [self musicManager]
  (MusicManagerPlayerListener._init_fields self)
  (set self.musicManager musicManager)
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
  (PreLogUtil.put event self self.musicManager.commonStrings.PROCESS)
  (if (or (or (rawequal event PlayerListener.END_OF_MEDIA) (rawequal event PlayerListener.STOPPED)) (rawequal event PlayerListener.CLOSED))
    (do
      (self.musicManager:reset))))
(fn MusicManager._init_fields [self]
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.commonSeps (CommonSeps.getInstance))
  (set self.basicArrayListUtil (BasicArrayListUtil.getInstance))
  (set self.gameTickTimeDelayHelper (GameTickTimeDelayHelperFactory.getInstance))
  (set self.playerStateUtil (PlayerStateUtil.getInstance))
  (set self.timeDelayHelper (TimeDelayHelper.new 0))
  (set self.playerListener (MusicManagerPlayerListener.newEnclosed self self))
  (set self.PLAY "Play ")
  (set self.SONG " for: ")
  (set self.NEXT_SONG (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "NEXT")) ((. (require "allbinary_java") "to_string") " Song: ")))
  (set self.STOPPING "Stopping Current Song: ")
  (set self.ENDING "Ending Current Song: ")
  (set self.WAITING_FOR_MEDIA_TO_END "Waiting for media to end")
  (set self.ALREADY_PLAYING "Already Playing: ")
  (set self.ALREADY_ENDED "Last Song already ended: ")
  (if (= self.songList nil)
    (do
      (set self.songList nil)))
  (set self.currentSongSound (NoSound.getInstance))
  (set self.nextSongSound (NoSound.getInstance))
  (if (= self.reset_f nil)
    (do
      (set self.reset_f false)))
  (if (= self.noDuration nil)
    (do
      (set self.noDuration false)))
  (set self.stopped true))
(fn MusicManager._jinit [self musicServiceClass songList]
  (MusicManager._init_fields self)
  (set self.songList songList)
  self)
(fn MusicManager.new [...]
  (var self (setmetatable {} MusicManager))
  (MusicManager._jinit self ...)
  self)
(fn MusicManager.startNewSong [self]
  (if (rawequal self.nextSongSound (NoSound.getInstance))
    (do
      (var randomSongSound (self.basicArrayListUtil:getRandom self.songList))
      (self:nextSong randomSongSound 0 0)))
  (self:process)
  (values))
(fn MusicManager.nextSong [self nextSongSound leftVolume rightVolume]
  (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" self.NEXT_SONG) "append" (nextSongSound:getResource))) self self.commonStrings.PROCESS)
  (set self.nextSongSound nextSongSound)
  (self:reset)
  (set self.stopped false))
(fn MusicManager.reset [self]
  (set self.reset_f true))
(fn MusicManager.process [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (if self.stopped
        (do
          (do
            "__jreturn"))
        (do
          (if (rawequal (self.songList:size) 0)
            (do
              (do
                "__jreturn"))
            (do
              (if (or (and (self.timeDelayHelper:isTime self.gameTickTimeDelayHelper.startTime) (not self.noDuration)) self.reset_f)
                (do
                  (set self.reset_f false)
                  (set self.noDuration false)
                  (var endingCurrentSongSound self.currentSongSound)
                  (var nextSongSound self.nextSongSound)
                  (set self.nextSongSound (NoSound.getInstance))
                  (if (rawequal nextSongSound (NoSound.getInstance))
                    (do
                      (set self.currentSongSound (: (BasicArrayListUtil.getInstance) "getRandom" self.songList)))
                    (do
                      (set self.currentSongSound nextSongSound)))
                  (var startingCurrentSongSound self.currentSongSound)
                  (var duration (java_int (self.currentSongSound:getDuration)))
                  (set self.timeDelayHelper.delay duration)
                  (if (<= duration 0)
                    (do
                      (var NO_DURATION_FOR "No Duration for: ")
                      (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" NO_DURATION_FOR) "append" (self.currentSongSound:getResource))) self self.commonStrings.PROCESS)
                      (: (self.currentSongSound:getPlayerP) "addPlayerListener" self.playerListener)
                      (set self.noDuration true)))
                  (if (not (rawequal endingCurrentSongSound (NoSound.getInstance)))
                    (do
                      (if (and (rawequal endingCurrentSongSound startingCurrentSongSound) (rawequal (: (endingCurrentSongSound:getPlayerP) "getState") Player.STARTED))
                        (do
                          (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" self.ALREADY_PLAYING) "append" (endingCurrentSongSound:getResource))) self self.commonStrings.PROCESS)
                          (PreLogUtil.put (tostring (: (: (: (: (StringMaker.new) "append" self.STOPPING) "append" (endingCurrentSongSound:getResource)) "append" self.SONG) "appendlong" duration)) self self.commonStrings.PROCESS)
                          (: (endingCurrentSongSound:getPlayerP) "stop")
                          (self:waitForStateChange endingCurrentSongSound startingCurrentSongSound))
                        (do
                          (if (rawequal (: (endingCurrentSongSound:getPlayerP) "getState") Player.STARTED)
                            (do
                              (PreLogUtil.put (tostring (: (: (: (: (StringMaker.new) "append" self.STOPPING) "append" (endingCurrentSongSound:getResource)) "append" self.SONG) "appendlong" duration)) self self.commonStrings.PROCESS)
                              (: (endingCurrentSongSound:getPlayerP) "stop")
                              (self:waitForStateChange endingCurrentSongSound startingCurrentSongSound))
                            (do
                              (PreLogUtil.put (tostring (: (: (: (StringMaker.new) "append" self.ALREADY_ENDED) "append" self.PLAY) "append" (startingCurrentSongSound:getResource))) self self.commonStrings.PROCESS)
                              (if (AvianUtil.isAvian)
                                (do
                                  (: (endingCurrentSongSound:getPlayerP) "stop")
                                  (: (startingCurrentSongSound:getPlayerP) "stop")))
                              (: (startingCurrentSongSound:getPlayerP) "start"))))))
                    (do
                      (PreLogUtil.put (tostring (: (: (: (: (StringMaker.new) "append" self.PLAY) "append" (self.currentSongSound:getResource)) "append" self.SONG) "appendlong" duration)) self self.commonStrings.PROCESS)
                      (: (self.currentSongSound:getPlayerP) "start"))))))))))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var resource (. (StringUtil.getInstance) "EMPTY_STRING"))
      (if (not (rawequal self.currentSongSound (NoSound.getInstance)))
        (do
          (set resource (self.currentSongSound:getResource))))
      (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") self.commonStrings.EXCEPTION_LABEL) ((. (require "allbinary_java") "to_string") resource)) self self.commonStrings.PROCESS e)))
  (if (and try_ok (= try_error "__jreturn"))
    (do
      try_value)
    (values)))
(fn MusicManager.waitForStateChange [self endingCurrentSongSound startingCurrentSongSound]
  (while (rawequal (: (endingCurrentSongSound:getPlayerP) "getState") Player.STARTED)
    (PreLogUtil.put self.WAITING_FOR_MEDIA_TO_END self self.commonStrings.PROCESS)
    ((. (require "java.lang.Thread") "sleep") 100))
  (PreLogUtil.put (tostring (: (: (: (: (StringMaker.new) "append" (self.playerStateUtil:convert (: (endingCurrentSongSound:getPlayerP) "getState"))) "append" self.commonSeps.SPACE) "append" self.PLAY) "append" (startingCurrentSongSound:getResource))) self self.commonStrings.PROCESS)
  (: (startingCurrentSongSound:getPlayerP) "start")
  (values))
(fn MusicManager.stop [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (var currentSongSound self.currentSongSound)
      (if (not (rawequal currentSongSound (NoSound.getInstance)))
        (do
          (set self.stopped true)
          (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" self.ENDING) "append" (currentSongSound:getResource))) self self.commonStrings.PROCESS)
          (: (currentSongSound:getPlayerP) "stop")))
      (self.timeDelayHelper:setStartTime 0)
      (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" self.commonStrings.END) "append" (: (StringUtil.getInstance) "toString" currentSongSound))) self self.commonStrings.END)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var resource (. (StringUtil.getInstance) "EMPTY_STRING"))
      (if (not (rawequal self.currentSongSound (NoSound.getInstance)))
        (do
          (set resource (self.currentSongSound:getResource))))
      (PreLogUtil.putOE (.. ((. (require "allbinary_java") "to_string") self.commonStrings.EXCEPTION_LABEL) ((. (require "allbinary_java") "to_string") resource)) self self.commonStrings.END e))))
MusicManager

