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
;; package org.allbinary.canvas
(var CustomGameMenuUtil {})
(tset package.loaded "org.allbinary.canvas.CustomGameMenuUtil" CustomGameMenuUtil)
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
(var AppletUtil (java_lazy "org.allbinary.AppletUtil"))
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var GameCommandsFactory (java_lazy "org.allbinary.game.commands.GameCommandsFactory"))
(var MyCanvas (java_lazy "org.allbinary.graphics.displayable.MyCanvas"))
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
(set CustomGameMenuUtil.__index CustomGameMenuUtil)
(set CustomGameMenuUtil.className "CustomGameMenuUtil")
(set CustomGameMenuUtil.javaClassName "org.allbinary.canvas.CustomGameMenuUtil")
(fn CustomGameMenuUtil._jinit [self]
  self)
(fn CustomGameMenuUtil.new []
  (CustomGameMenuUtil._jinit (setmetatable {} CustomGameMenuUtil)))
(fn CustomGameMenuUtil.add [canvas]
  (var gameCommandsFactory (GameCommandsFactory.getInstance))
  (if (AppletUtil.isAppletLoader canvas)
    nil (J2MEUtil.isHTML)
    nil
    (do
      (canvas:addCommand gameCommandsFactory.EXIT_COMMAND))))
CustomGameMenuUtil

