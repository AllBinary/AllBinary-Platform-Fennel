;; Generated Code Do Not Modify
;; package org.allbinary.game
(var BasicGameInfoFactory {})
(tset package.loaded "org.allbinary.game.BasicGameInfoFactory" BasicGameInfoFactory)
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
(set BasicGameInfoFactory.__index BasicGameInfoFactory)
(set BasicGameInfoFactory.className "BasicGameInfoFactory")
(set BasicGameInfoFactory.javaClassName "org.allbinary.game.BasicGameInfoFactory")
(fn BasicGameInfoFactory._init_fields [self]
  (if (= self.currentReleaseIndex nil)
    (do
      (set self.currentReleaseIndex 0)))
  (if (= self.currentDestroyIndex nil)
    (do
      (set self.currentDestroyIndex 0)))
  (if (= self.total nil)
    (do
      (set self.total 0))))
(fn BasicGameInfoFactory.getInstance []
  BasicGameInfoFactory.SINGLETON)
(fn BasicGameInfoFactory._jinit [self]
  (BasicGameInfoFactory._init_fields self)
  self)
(fn BasicGameInfoFactory.new [...]
  (var self (setmetatable {} BasicGameInfoFactory))
  (BasicGameInfoFactory._jinit self ...)
  self)
(fn BasicGameInfoFactory.init [self total]
  (set self.currentReleaseIndex 0)
  (set self.currentDestroyIndex 0)
  (set self.total total))
(fn BasicGameInfoFactory.isPeaked [self]
  (if (>= self.currentDestroyIndex self.total)
    (do
      true)
    (do
      false)))
(fn BasicGameInfoFactory.howManyLeft [self]
  (- self.total self.currentDestroyIndex))
(set BasicGameInfoFactory.SINGLETON (BasicGameInfoFactory.new))
BasicGameInfoFactory

