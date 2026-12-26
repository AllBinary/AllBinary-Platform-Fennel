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
;; package org.allbinary.game.input
(var LocalPlayerInputIdFactory {})
(tset package.loaded "org.allbinary.game.input.LocalPlayerInputIdFactory" LocalPlayerInputIdFactory)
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
(var AnalogLocationInputFactory (java_lazy "org.allbinary.game.input.analog.AnalogLocationInputFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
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
(set LocalPlayerInputIdFactory.__index LocalPlayerInputIdFactory)
(set LocalPlayerInputIdFactory.className "LocalPlayerInputIdFactory")
(set LocalPlayerInputIdFactory.javaClassName "org.allbinary.game.input.LocalPlayerInputIdFactory")
(fn LocalPlayerInputIdFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.MAX_NUMBER_OF_PLAYERS 6)
  (set self.MAX_FAST_DEVICEID_pLocalPlayerInputIdFactory 65)
  (set self.deviceIdToplayerId_pLocalPlayerInputIdFactory (java_typed_array "I" (java_new_array 0 self.MAX_FAST_DEVICEID_pLocalPlayerInputIdFactory)))
  (set self.playerIdToDeviceId_pLocalPlayerInputIdFactory (java_typed_array "I" (java_new_array 0 self.MAX_NUMBER_OF_PLAYERS)))
  (set self.playersInPlay_pLocalPlayerInputIdFactory (java_new_array false self.MAX_NUMBER_OF_PLAYERS))
  (set self.totalDevicesMapped_pLocalPlayerInputIdFactory 0))
(fn LocalPlayerInputIdFactory._jinit [self]
  (LocalPlayerInputIdFactory._init_fields self)
  (for [index (- (or self.deviceIdToplayerId_pLocalPlayerInputIdFactory.n (length self.deviceIdToplayerId_pLocalPlayerInputIdFactory)) 1) 0 (- 1)]
    (tset self.deviceIdToplayerId_pLocalPlayerInputIdFactory (+ index 1) (- 1)))
  self)
(fn LocalPlayerInputIdFactory.new [...]
  (var self (setmetatable {} LocalPlayerInputIdFactory))
  (LocalPlayerInputIdFactory._jinit self ...)
  self)
(fn LocalPlayerInputIdFactory.getInstance []
  LocalPlayerInputIdFactory.instance_f)
(fn LocalPlayerInputIdFactory.getDeviceId [self playerInputId]
  (. self.playerIdToDeviceId_pLocalPlayerInputIdFactory (+ playerInputId 1)))
(fn LocalPlayerInputIdFactory.getPlayerForDevice [self deviceId]
  (var jf_ret_25 false)
  (var jf_val_25 nil)
  (var index 0)
  (if (< deviceId self.MAX_FAST_DEVICEID_pLocalPlayerInputIdFactory)
    (do
      (var playerInputId (. self.deviceIdToplayerId_pLocalPlayerInputIdFactory (+ deviceId 1)))
      (if (not (rawequal playerInputId (- 1)))
        (do
          (set jf_ret_25 true) (set jf_val_25 playerInputId))))
    (do
      (for [index (- (band (+ (- self.totalDevicesMapped_pLocalPlayerInputIdFactory 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 0 (- 1) &until jf_ret_25]
        (var index index)
        (if (rawequal (. self.playerIdToDeviceId_pLocalPlayerInputIdFactory (+ index 1)) deviceId)
          (do
            (set jf_ret_25 true) (set jf_val_25 index))))))
  (if jf_ret_25 jf_val_25
    (do
    (set index self.totalDevicesMapped_pLocalPlayerInputIdFactory)
    (if (< deviceId self.MAX_FAST_DEVICEID_pLocalPlayerInputIdFactory)
      (do
        (tset self.deviceIdToplayerId_pLocalPlayerInputIdFactory (+ deviceId 1) index))
      (do
        (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (StringMaker.new) "append" "Added DeviceId: ") "appendint" deviceId) "append" " beyond fast Id list")) self "getPlayerForDevice")))
    (tset self.playerIdToDeviceId_pLocalPlayerInputIdFactory (+ index 1) deviceId)
    (: (AnalogLocationInputFactory.getInstance) "addPlayer" self.totalDevicesMapped_pLocalPlayerInputIdFactory)
    (set self.totalDevicesMapped_pLocalPlayerInputIdFactory (- (band (+ (+ self.totalDevicesMapped_pLocalPlayerInputIdFactory 1) 0x80000000) 0xFFFFFFFF) 0x80000000))
    (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (: (: (: (: (StringMaker.new) "append" "Added DeviceId: ") "appendint" deviceId) "append" " at: ") "appendint" index) "append" " Total: ") "appendint" self.totalDevicesMapped_pLocalPlayerInputIdFactory)) self "getPlayerForDevice")
    index)))
(fn LocalPlayerInputIdFactory.getTotalDevicesInPlay [self]
  (var total 0)
  (for [index (- (band (+ (- self.totalDevicesMapped_pLocalPlayerInputIdFactory 1) 0x80000000) 0xFFFFFFFF) 0x80000000) 0 (- 1)]
    (if (rawequal (. self.playersInPlay_pLocalPlayerInputIdFactory (+ index 1)) true)
      (do
        (set total (- (band (+ (+ total 1) 0x80000000) 0xFFFFFFFF) 0x80000000)))))
  total)
(fn LocalPlayerInputIdFactory.isPlayerInPlay [self playerInputId]
  (. self.playersInPlay_pLocalPlayerInputIdFactory (+ playerInputId 1)))
(fn LocalPlayerInputIdFactory.setPlayerInPlay [self playerInputId]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Setting PlayerInPlay with playerInputId: ") "appendint" playerInputId)) self "setPlayerInPlay")
  (tset self.playersInPlay_pLocalPlayerInputIdFactory (+ playerInputId 1) true))
(fn LocalPlayerInputIdFactory.setPlayerOutOfPlay [self playerInputId]
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Setting PlayerOutOfPlay with playerInputId: ") "appendint" playerInputId)) self "setPlayerOutOfPlay")
  (tset self.playersInPlay_pLocalPlayerInputIdFactory (+ playerInputId 1) false))
(fn LocalPlayerInputIdFactory.getPlayersInPlay [self]
  self.playersInPlay_pLocalPlayerInputIdFactory)
(set LocalPlayerInputIdFactory.instance_f (LocalPlayerInputIdFactory.new))
LocalPlayerInputIdFactory

