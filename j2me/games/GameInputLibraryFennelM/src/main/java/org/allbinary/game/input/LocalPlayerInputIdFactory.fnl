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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var LocalPlayerInputIdFactory {})
(tset package.loaded "org.allbinary.game.input.LocalPlayerInputIdFactory" LocalPlayerInputIdFactory)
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
(var AnalogLocationInputFactory (java_lazy "org.allbinary.game.input.analog.AnalogLocationInputFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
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
(set LocalPlayerInputIdFactory.__index LocalPlayerInputIdFactory)
(set LocalPlayerInputIdFactory.className "LocalPlayerInputIdFactory")
(set LocalPlayerInputIdFactory.javaClassName "org.allbinary.game.input.LocalPlayerInputIdFactory")
(fn LocalPlayerInputIdFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.MAX_NUMBER_OF_PLAYERS 6)
  (set self.MAX_FAST_DEVICEID 65)
  (set self.deviceIdToplayerId (java_typed_array "I" (java_new_array 0 self.MAX_FAST_DEVICEID)))
  (set self.playerIdToDeviceId (java_typed_array "I" (java_new_array 0 self.MAX_NUMBER_OF_PLAYERS)))
  (set self.playersInPlay (java_new_array false self.MAX_NUMBER_OF_PLAYERS))
  (set self.totalDevicesMapped 0))
(fn LocalPlayerInputIdFactory._jinit [self]
  (LocalPlayerInputIdFactory._init_fields self)
  (for [index (- (or self.deviceIdToplayerId.n (length self.deviceIdToplayerId)) 1) 0 (- 1)]
    (tset self.deviceIdToplayerId (+ index 1) (- 1)))
  self)
(fn LocalPlayerInputIdFactory.new [...]
  (var self (setmetatable {} LocalPlayerInputIdFactory))
  (LocalPlayerInputIdFactory._jinit self ...)
  self)
(fn LocalPlayerInputIdFactory.getInstance []
  LocalPlayerInputIdFactory.instance_f)
(fn LocalPlayerInputIdFactory.getDeviceId [self playerInputId]
  (. self.playerIdToDeviceId (+ playerInputId 1)))
(fn LocalPlayerInputIdFactory.getPlayerForDevice [self deviceId]
  (var jf_ret_17 false)
  (var jf_val_17 nil)
  (var index 0)
  (if (< deviceId self.MAX_FAST_DEVICEID)
    (do
      (var playerInputId (. self.deviceIdToplayerId (+ deviceId 1)))
      (if (not (rawequal playerInputId (- 1)))
        (do
          (set jf_ret_17 true) (set jf_val_17 playerInputId))))
    (do
      (for [index (- self.totalDevicesMapped 1) 0 (- 1) &until jf_ret_17]
        (var index index)
        (if (rawequal (. self.playerIdToDeviceId (+ index 1)) deviceId)
          (do
            (set jf_ret_17 true) (set jf_val_17 index))))))
  (if jf_ret_17 jf_val_17
    (do
    (set index self.totalDevicesMapped)
    (if (< deviceId self.MAX_FAST_DEVICEID)
      (do
        (tset self.deviceIdToplayerId (+ deviceId 1) index))
      (do
        (self.logUtil:putF (tostring (: (: (: (StringMaker.new) "append" "Added DeviceId: ") "appendint" deviceId) "append" " beyond fast Id list")) self "getPlayerForDevice")))
    (tset self.playerIdToDeviceId (+ index 1) deviceId)
    (: (AnalogLocationInputFactory.getInstance) "addPlayer" self.totalDevicesMapped)
    (set self.totalDevicesMapped (+ self.totalDevicesMapped 1))
    (self.logUtil:putF (tostring (: (: (: (: (: (: (StringMaker.new) "append" "Added DeviceId: ") "appendint" deviceId) "append" " at: ") "appendint" index) "append" " Total: ") "appendint" self.totalDevicesMapped)) self "getPlayerForDevice")
    index)))
(fn LocalPlayerInputIdFactory.getTotalDevicesInPlay [self]
  (var total 0)
  (for [index (- self.totalDevicesMapped 1) 0 (- 1)]
    (if (rawequal (. self.playersInPlay (+ index 1)) true)
      (do
        (set total (+ total 1)))))
  total)
(fn LocalPlayerInputIdFactory.isPlayerInPlay [self playerInputId]
  (. self.playersInPlay (+ playerInputId 1)))
(fn LocalPlayerInputIdFactory.setPlayerInPlay [self playerInputId]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Setting PlayerInPlay with playerInputId: ") "appendint" playerInputId)) self "setPlayerInPlay")
  (tset self.playersInPlay (+ playerInputId 1) true))
(fn LocalPlayerInputIdFactory.setPlayerOutOfPlay [self playerInputId]
  (self.logUtil:putF (tostring (: (: (StringMaker.new) "append" "Setting PlayerOutOfPlay with playerInputId: ") "appendint" playerInputId)) self "setPlayerOutOfPlay")
  (tset self.playersInPlay (+ playerInputId 1) false))
(fn LocalPlayerInputIdFactory.getPlayersInPlay [self]
  self.playersInPlay)
(set LocalPlayerInputIdFactory.instance_f (LocalPlayerInputIdFactory.new))
LocalPlayerInputIdFactory

