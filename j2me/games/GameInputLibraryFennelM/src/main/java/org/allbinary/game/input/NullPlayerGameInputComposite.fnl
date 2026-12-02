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
;; package org.allbinary.game.input
(var NullPlayerGameInputComposite {})
(tset package.loaded "org.allbinary.game.input.NullPlayerGameInputComposite" NullPlayerGameInputComposite)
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
(var AllBinaryLayerManager (java_lazy "org.allbinary.layer.AllBinaryLayerManager"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var PlayerGameInputCompositeInterface (require "org.allbinary.game.input.PlayerGameInputCompositeInterface"))
(var NoPlayerGameInput (java_lazy "org.allbinary.game.input.NoPlayerGameInput"))
(var PlayerGameInput (java_lazy "org.allbinary.game.input.PlayerGameInput"))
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
(set NullPlayerGameInputComposite.__index NullPlayerGameInputComposite)
(set NullPlayerGameInputComposite.className "NullPlayerGameInputComposite")
(set NullPlayerGameInputComposite.javaClassName "org.allbinary.game.input.NullPlayerGameInputComposite")
(set NullPlayerGameInputComposite.java_implements " PlayerGameInputCompositeInterface ")
(do
  (set NullPlayerGameInputComposite.java_interfaces (fn []
      [PlayerGameInputCompositeInterface])))
(fn NullPlayerGameInputComposite._jinit [self]
  self)
(fn NullPlayerGameInputComposite.new []
  (NullPlayerGameInputComposite._jinit (setmetatable {} NullPlayerGameInputComposite)))
(fn NullPlayerGameInputComposite.getName [self]
  (. (StringUtil.getInstance) "EMPTY_STRING"))
(fn NullPlayerGameInputComposite.processInput [self layerManager] nil)
(fn NullPlayerGameInputComposite.initInputProcessors [self] nil)
(fn NullPlayerGameInputComposite.getPlayerGameInput [self]
  (NoPlayerGameInput.getInstance))
(set NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE (NullPlayerGameInputComposite.new))
NullPlayerGameInputComposite

