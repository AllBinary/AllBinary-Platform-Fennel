;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2022 AllBinary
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
;; package org.allbinary.game.displayable.canvas
(var DemoGameBehavior {})
(tset package.loaded "org.allbinary.game.displayable.canvas.DemoGameBehavior" DemoGameBehavior)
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
(var GameTypeFactory (java_lazy "org.allbinary.game.GameTypeFactory"))
(var NullPaintable (java_lazy "org.allbinary.graphics.paint.NullPaintable"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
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
(set DemoGameBehavior.__index DemoGameBehavior)
(set DemoGameBehavior.className "DemoGameBehavior")
(set DemoGameBehavior.javaClassName "org.allbinary.game.displayable.canvas.DemoGameBehavior")
(fn DemoGameBehavior._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn DemoGameBehavior._jinit [self]
  (DemoGameBehavior._init_fields self)
  self)
(fn DemoGameBehavior.new []
  (DemoGameBehavior._jinit (setmetatable {} DemoGameBehavior)))
(fn DemoGameBehavior.getInstance []
  DemoGameBehavior.instance_f)
(fn DemoGameBehavior.init [self] nil)
(fn DemoGameBehavior.pause [self allBinaryGameCanvas] nil)
(fn DemoGameBehavior.unPause [self allBinaryGameCanvas] nil)
(fn DemoGameBehavior.updateTouch [self allBinaryGameCanvas] nil)
(fn DemoGameBehavior.updateScreenButtonPaintable [self allBinaryGameCanvas]
  (allBinaryGameCanvas:setTouchPaintableP (NullPaintable.getInstance))
  (values))
(fn DemoGameBehavior.setGameState [self allBinaryGameCanvas] nil)
(fn DemoGameBehavior.removeAllGameKeyInputListeners [self allBinaryGameCanvas] nil)
(fn DemoGameBehavior.updateEndGameProcessor [self allBinaryGameCanvas] nil)
(fn DemoGameBehavior.buildGame [self allBinaryGameCanvas] nil)
(fn DemoGameBehavior.run [self allBinaryGameCanvas]
  (var commonStrings (CommonStrings.getInstance))
  (self.logUtil:putF (tostring (. (GameTypeFactory.getInstance) "BOT")) self commonStrings.RUN)
  (values))
(fn DemoGameBehavior.setHighScore [self abeClientInformation allBinaryGameCanvas name score autoSubmit isLast] nil)
(set DemoGameBehavior.instance_f (DemoGameBehavior.new))
DemoGameBehavior

