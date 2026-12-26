;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2025 AllBinary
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
(var NullClip {})
(tset package.loaded "org.allbinary.media.audio.NullClip" NullClip)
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
(var IOException (java_lazy "java.io.IOException"))
(var AudioFormat (java_lazy "javax.sound.sampled.AudioFormat"))
(var AudioInputStream (java_lazy "javax.sound.sampled.AudioInputStream"))
(var BooleanControl (java_lazy "javax.sound.sampled.BooleanControl"))
(var Clip (java_lazy "javax.sound.sampled.Clip"))
(var Control (java_lazy "javax.sound.sampled.Control"))
(var Type (java_lazy "javax.sound.sampled.Control.Type"))
(var Info (java_lazy "javax.sound.sampled.DataLine.Info"))
(var LineListener (java_lazy "javax.sound.sampled.LineListener"))
(var LineUnavailableException (java_lazy "javax.sound.sampled.LineUnavailableException"))
(var NullAudioFormat (java_lazy "org.allbinary.media.audio.NullAudioFormat"))
(var NullJ2SEControl (java_lazy "org.allbinary.media.audio.NullJ2SEControl"))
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
  (var jf_ret_10 false)
  (var jf_val_10 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_10]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_10 true) (set jf_val_10 true))))))
          (if jf_ret_10 jf_val_10
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_12 false)
  (var jf_val_12 nil)
  (var class class)
  (while (and (not jf_ret_12) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_12 true) (set jf_val_12 true)))
    (when (not jf_ret_12)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_12 true) (set jf_val_12 true)))
      (when (not jf_ret_12)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_12]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_12 true) (set jf_val_12 true))))))
        (when (not jf_ret_12)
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
  (if jf_ret_12 jf_val_12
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
(set NullClip.__index NullClip)
(set NullClip.className "NullClip")
(set NullClip.javaClassName "org.allbinary.media.audio.NullClip")
(set NullClip.java_implements " Clip ")
(do
  (set NullClip.java_interfaces (fn []
      [Clip])))
(fn NullClip._jinit [self]
  self)
(fn NullClip.new []
  (NullClip._jinit (setmetatable {} NullClip)))
(fn NullClip.open_j4 [self format data offset bufferSize] nil)
(fn NullClip.open_j1 [self stream] nil)
(fn NullClip.getFrameLength [self]
  0)
(fn NullClip.getMicrosecondLength [self]
  0)
(fn NullClip.setFramePosition [self frames] nil)
(fn NullClip.setMicrosecondPosition [self microseconds] nil)
(fn NullClip.setLoopPoints [self start end_] nil)
(fn NullClip.loop [self count] nil)
(fn NullClip.drain [self] nil)
(fn NullClip.flush [self] nil)
(fn NullClip.start [self] nil)
(fn NullClip.stop [self] nil)
(fn NullClip.isRunning [self]
  false)
(fn NullClip.isActive [self]
  false)
(fn NullClip.getFormat [self]
  NullAudioFormat.NULL_AUDIO_FORMAT)
(fn NullClip.getBufferSize [self]
  0)
(fn NullClip.available [self]
  0)
(fn NullClip.getFramePosition [self]
  0)
(fn NullClip.getLongFramePosition [self]
  0)
(fn NullClip.getMicrosecondPosition [self]
  0)
(fn NullClip.getLevel [self]
  0.0)
(fn NullClip.getLineInfo [self]
  (Info.new (getmetatable self) NullAudioFormat.NULL_AUDIO_FORMAT))
(fn NullClip.open_j0 [self] nil)
(fn NullClip.open [self ...]
  (var count (select "#" ...))
  (if (= count 4)
    (do
      (self:open_j4 ...))
    (do
      (if (= count 1)
        (do
          (self:open_j1 ...))
        (do
          (if (= count 0)
            (do
              (self:open_j0 ...))
            (do
              (error (.. "No method open takes " (.. count " arguments")))
              (values))))))))
(set NullClip.open__jdispatcher NullClip.open)
(fn NullClip.close [self] nil)
(fn NullClip.isOpen [self]
  false)
(fn NullClip.getControls [self]
  (java_new_array nil 0))
(fn NullClip.isControlSupported [self control]
  false)
(fn NullClip.getControl [self control]
  NullClip.NULL_CONTROL)
(fn NullClip.addLineListener [self listener] nil)
(fn NullClip.removeLineListener [self listener] nil)
(set NullClip.NULL_CONTROL (NullJ2SEControl.new BooleanControl.Type.MUTE))
NullClip

