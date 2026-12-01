;; 
;; To change this license header, choose License Headers in Project Properties.
;; To change this template file, choose Tools | Templates
;; and open the template in the editor.
;; Generated Code Do Not Modify
;; package org.allbinary.game.multiplayer.layer
(var RemoteInfo {})
(tset package.loaded "org.allbinary.game.multiplayer.layer.RemoteInfo" RemoteInfo)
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
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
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
(set RemoteInfo.__index RemoteInfo)
(set RemoteInfo.className "RemoteInfo")
(set RemoteInfo.javaClassName "org.allbinary.game.multiplayer.layer.RemoteInfo")
(fn RemoteInfo._jinit [self username actorSessionId playerInputId id]
  self)
(fn RemoteInfo.new [...]
  (var self (setmetatable {} RemoteInfo))
  (RemoteInfo._jinit self ...)
  self)
(set RemoteInfo.NEW_PLAYER_ID 0)
(set RemoteInfo.REMOTE_INFO (RemoteInfo.new (. (StringUtil.getInstance) "EMPTY_STRING") (- 1) (- 1) RemoteInfo.NEW_PLAYER_ID))
RemoteInfo

