;; Generated Code Do Not Modify
;; package org.allbinary.business.advertisement
(var GameAdStateFactory {})
(tset package.loaded "org.allbinary.business.advertisement.GameAdStateFactory" GameAdStateFactory)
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
(var GameAdState (java_lazy "org.allbinary.game.GameAdState"))
(var SoftwareInformation (java_lazy "org.allbinary.logic.system.SoftwareInformation"))
(var GameAdStateFactoryInterface (require "org.allbinary.business.advertisement.GameAdStateFactoryInterface"))
(var AppNameLicensingAdConfiguration (java_lazy "org.allbinary.business.advertisement.AppNameLicensingAdConfiguration"))
(var GameAdStateBase (java_lazy "org.allbinary.business.advertisement.GameAdStateBase"))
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
(set GameAdStateFactory.__index GameAdStateFactory)
(set GameAdStateFactory.className "GameAdStateFactory")
(set GameAdStateFactory.javaClassName "org.allbinary.business.advertisement.GameAdStateFactory")
(set GameAdStateFactory.java_implements " GameAdStateFactoryInterface ")
(do
  (set GameAdStateFactory.java_interfaces (fn []
      [GameAdStateFactoryInterface])))
(fn GameAdStateFactory._init_fields [self]
  (set self.gameAdStateArray [(GameAdState.new (AppNameLicensingAdConfiguration.new))])
  (set self.gameAdState (. self.gameAdStateArray 1)))
(fn GameAdStateFactory._jinit [self]
  (GameAdStateFactory._init_fields self)
  self)
(fn GameAdStateFactory.new []
  (GameAdStateFactory._jinit (setmetatable {} GameAdStateFactory)))
(fn GameAdStateFactory.getInstance []
  GameAdStateFactory.instance_f)
(fn GameAdStateFactory.getCurrentInstance [self]
  self.gameAdState)
(fn GameAdStateFactory.getInstanceForApp [self softwareInformation]
  (set self.gameAdState (. self.gameAdStateArray 1))
  (. self.gameAdStateArray 1))
(fn GameAdStateFactory.isEnabled [self]
  false)
(set GameAdStateFactory.instance_f (GameAdStateFactory.new))
GameAdStateFactory

