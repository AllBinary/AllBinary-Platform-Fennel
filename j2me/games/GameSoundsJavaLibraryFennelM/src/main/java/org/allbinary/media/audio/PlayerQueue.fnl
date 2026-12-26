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
(var PlayerQueue {})
(tset package.loaded "org.allbinary.media.audio.PlayerQueue" PlayerQueue)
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
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
(var NoSound (java_lazy "org.allbinary.media.audio.NoSound"))
(var Sound (java_lazy "org.allbinary.media.audio.Sound"))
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
(set PlayerQueue.__index PlayerQueue)
(set PlayerQueue.className "PlayerQueue")
(set PlayerQueue.javaClassName "org.allbinary.media.audio.PlayerQueue")
(fn PlayerQueue._init_fields [self]
  (set self.commonStrings_pPlayerQueue (CommonStrings.getInstance))
  (set self.list_pPlayerQueue (BasicArrayListD.new))
  (if (= self.max_pPlayerQueue nil)
    (do
      (set self.max_pPlayerQueue 0))))
(fn PlayerQueue._jinit [self max]
  (PlayerQueue._init_fields self)
  (set self.max_pPlayerQueue max)
  self)
(fn PlayerQueue.new [...]
  (var self (setmetatable {} PlayerQueue))
  (PlayerQueue._jinit self ...)
  self)
(fn PlayerQueue.add [self sound]
  (var (try_ok try_error try_value) (pcall (fn []
      (if (not (pick-values 1 (self.list_pPlayerQueue:contains sound)))
        (do
          (self.list_pPlayerQueue:add sound))))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (PreLogUtil.put self.commonStrings_pPlayerQueue.EXCEPTION self self.commonStrings_pPlayerQueue.ADD)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn PlayerQueue.process [self]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var sound (NoSound.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var played false)
      (if (> (self.list_pPlayerQueue:size) 0)
        (do
          (set sound (self.list_pPlayerQueue:removeAt 0))
          (if (not (rawequal sound nil))
            (do
              (: (sound:getPlayerP) "start")))
          (while (> (self.list_pPlayerQueue:size) self.max_pPlayerQueue)
            (self.list_pPlayerQueue:removeAt 0))
          (set played true)))
      (do
        (values "__jreturn" played)))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var resource (. (StringUtil.getInstance) "EMPTY_STRING"))
          (if (not (rawequal sound nil))
            (do
              (set resource (sound:getResource))))
          (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" self.commonStrings_pPlayerQueue.EXCEPTION_LABEL) "append" resource)) self self.commonStrings_pPlayerQueue.PROCESS)
          (set jf_ret_20 true) (set jf_val_20 false)))))
  (if jf_ret_20 jf_val_20
    (do
    (if (not try_ok)
      (do
        (error try_error 0)))
    (if (and try_ok (= try_error "__jreturn"))
      (do
        try_value)
      (values)))))
(fn PlayerQueue.clear [self]
  (self.list_pPlayerQueue:clear)
  (values))
(fn PlayerQueue.toString [self]
  ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" PlayerQueue.TOTAL) "appendint" (self.list_pPlayerQueue:size))))
(do
  (set PlayerQueue.__tostring (fn [self]
      (self:toString))))
(set PlayerQueue.TOTAL "Sounds In Queue: ")
PlayerQueue

