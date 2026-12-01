;; Generated Code Do Not Modify
;; package org.allbinary.game.input
(var PlatformKeyFactory {})
(tset package.loaded "org.allbinary.game.input.PlatformKeyFactory" PlatformKeyFactory)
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
(var NullUtil (java_lazy "org.allbinary.logic.NullUtil"))
(var ActivityFractureControllerUtilFactory (java_lazy "org.allbinary.game.input.ActivityFractureControllerUtilFactory"))
(var AndroidGameKey (java_lazy "org.allbinary.game.input.AndroidGameKey"))
(var AndroidKeyFactory (java_lazy "org.allbinary.game.input.AndroidKeyFactory"))
(var Input (java_lazy "org.allbinary.game.input.Input"))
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
(set PlatformKeyFactory.__index PlatformKeyFactory)
(set PlatformKeyFactory.className "PlatformKeyFactory")
(set PlatformKeyFactory.javaClassName "org.allbinary.game.input.PlatformKeyFactory")
(fn PlatformKeyFactory._init_fields [self]
  (set self.androidKeyFactory (ActivityFractureControllerUtilFactory.getInstance)))
(fn PlatformKeyFactory._jinit [self]
  (PlatformKeyFactory._init_fields self)
  self)
(fn PlatformKeyFactory.new []
  (PlatformKeyFactory._jinit (setmetatable {} PlatformKeyFactory)))
(fn PlatformKeyFactory.getInstance []
  (if (rawequal PlatformKeyFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
    (do
      (set PlatformKeyFactory.instance_f (PlatformKeyFactory.new))))
  PlatformKeyFactory.instance_f)
(fn PlatformKeyFactory.getString [self keyCode]
  (AndroidGameKey.getString keyCode))
(fn PlatformKeyFactory.isSubmission [self input]
  (self.androidKeyFactory:isSubmission input))
(fn PlatformKeyFactory.isDelete [self input]
  (self.androidKeyFactory:isDelete input))
(fn PlatformKeyFactory.isBackSpace [self input]
  (self.androidKeyFactory:isBackSpace input))
(fn PlatformKeyFactory.isLeft [self input]
  (self.androidKeyFactory:isLeft input))
(fn PlatformKeyFactory.isRight [self input]
  (self.androidKeyFactory:isRight input))
(fn PlatformKeyFactory.isUp [self input]
  (self.androidKeyFactory:isUp input))
(fn PlatformKeyFactory.isDown [self input]
  (self.androidKeyFactory:isDown input))
(fn PlatformKeyFactory.isEnter [self input]
  (self.androidKeyFactory:isEnter input))
(set PlatformKeyFactory.instance_f (. (NullUtil.getInstance) "NULL_OBJECT"))
PlatformKeyFactory

