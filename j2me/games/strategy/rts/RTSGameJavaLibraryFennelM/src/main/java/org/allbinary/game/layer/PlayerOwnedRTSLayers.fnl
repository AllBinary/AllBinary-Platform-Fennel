;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2003 AllBinary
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
;; package org.allbinary.game.layer
(var PlayerOwnedRTSLayers {})
(tset package.loaded "org.allbinary.game.layer.PlayerOwnedRTSLayers" PlayerOwnedRTSLayers)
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
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set PlayerOwnedRTSLayers.__index PlayerOwnedRTSLayers)
(set PlayerOwnedRTSLayers.className "PlayerOwnedRTSLayers")
(set PlayerOwnedRTSLayers.javaClassName "org.allbinary.game.layer.PlayerOwnedRTSLayers")
(fn PlayerOwnedRTSLayers._init_fields [self]
  (set self.rtsLayerList (BasicArrayListD.new)))
(fn PlayerOwnedRTSLayers._jinit [self]
  (PlayerOwnedRTSLayers._init_fields self)
  self)
(fn PlayerOwnedRTSLayers.new []
  (PlayerOwnedRTSLayers._jinit (setmetatable {} PlayerOwnedRTSLayers)))
(fn PlayerOwnedRTSLayers.toString [self]
  (var stringBuffer (StringMaker.new))
  (stringBuffer:append "All: ")
  (stringBuffer:appendint (self.rtsLayerList:size))
  (tostring stringBuffer))
(do
  (set PlayerOwnedRTSLayers.__tostring (fn [self]
      (self:toString))))
PlayerOwnedRTSLayers

