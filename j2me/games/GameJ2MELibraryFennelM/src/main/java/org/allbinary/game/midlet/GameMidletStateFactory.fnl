;; Generated Code Do Not Modify
;; package org.allbinary.game.midlet
(var GameMidletStateFactory {})
(tset package.loaded "org.allbinary.game.midlet.GameMidletStateFactory" GameMidletStateFactory)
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
(var GameState (java_lazy "org.allbinary.game.state.GameState"))
(var GameStateFactory (java_lazy "org.allbinary.game.state.GameStateFactory"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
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
(set GameMidletStateFactory.__index GameMidletStateFactory)
(set GameMidletStateFactory.className "GameMidletStateFactory")
(set GameMidletStateFactory.javaClassName "org.allbinary.game.midlet.GameMidletStateFactory")
(fn GameMidletStateFactory._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.currentGameState (. (GameStateFactory.getInstance) "NO_GAME_STATE")))
(fn GameMidletStateFactory._jinit [self]
  (GameMidletStateFactory._init_fields self)
  self)
(fn GameMidletStateFactory.new [...]
  (var self (setmetatable {} GameMidletStateFactory))
  (GameMidletStateFactory._jinit self ...)
  self)
(fn GameMidletStateFactory.getInstance []
  GameMidletStateFactory.INSTANCE)
(fn GameMidletStateFactory.getCurrentGameState [self]
  self.currentGameState)
(fn GameMidletStateFactory.setCurrentGameState [self currentGameState]
  (self.logUtil:putF (tostring (: (: (: (StringMaker.new) "append" (. (CommonLabels.getInstance) "CURRENT")) "append" " GameState: ") "append" (: (StringUtil.getInstance) "toString" currentGameState))) self "setCurrentGameState")
  (set self.currentGameState currentGameState))
(set GameMidletStateFactory.INSTANCE (GameMidletStateFactory.new))
GameMidletStateFactory

