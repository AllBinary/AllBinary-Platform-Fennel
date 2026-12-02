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
(var BaseGameBehavior {})
(tset package.loaded "org.allbinary.game.displayable.canvas.BaseGameBehavior" BaseGameBehavior)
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
(var GameAdStateFactory (java_lazy "org.allbinary.business.advertisement.GameAdStateFactory"))
(var GameAdState (java_lazy "org.allbinary.game.GameAdState"))
(var Features (java_lazy "org.allbinary.game.configuration.feature.Features"))
(var CurrentDisplayableFactory (java_lazy "org.allbinary.graphics.opengles.CurrentDisplayableFactory"))
(var OpenGLFeatureFactory (java_lazy "org.allbinary.graphics.opengles.OpenGLFeatureFactory"))
(var AbeClientInformationInterface (java_lazy "org.allbinary.logic.system.security.licensing.AbeClientInformationInterface"))
(var DemoGameBehavior (require "org.allbinary.game.displayable.canvas.DemoGameBehavior"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(fn java_is_interface [interface name depth]
  (var jf_ret_6 false)
  (var jf_val_6 nil)
  (var interface interface)
  (set interface (java_real interface))
  (if (or (not= (type interface) "table") (> depth 32))
    (do
      false)
    (do
      (if (= (rawget interface "className") name)
        (do
          true)
        (do
          (var interfaces (rawget interface "java_interfaces"))
          (if (not= interfaces nil)
            (do
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_6]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_6 true) (set jf_val_6 true))))))
          (if jf_ret_6 jf_val_6
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_8 false)
  (var jf_val_8 nil)
  (var class class)
  (while (and (not jf_ret_8) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_8 true) (set jf_val_8 true)))
    (when (not jf_ret_8)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_8 true) (set jf_val_8 true)))
      (when (not jf_ret_8)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_8]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_8 true) (set jf_val_8 true))))))
        (when (not jf_ret_8)
          (var parent (getmetatable class))
          (if (not= parent nil)
            (do
              (set class parent.__index))
            (do
              (var index (rawget class "__index"))
              (if (not= index class)
                (do
                  (set class index))
                (do
                  (set class nil)))))))))
  (if jf_ret_8 jf_val_8
    (do
    false)))
(var java_type_matches (setmetatable {} {"__mode" "k"}))
(fn java_is [object name]
  (if (not= (type object) "table")
    (do
      false)
    (do
      (var class (getmetatable object))
      (if (not= (type class) "table")
        (do
          false)
        (do
          (var matches (. java_type_matches class))
          (if (and matches (. matches name))
            (do
              true)
            (do
              (if (not (java_class_matches class name))
                (do
                  false)
                (do
                  (if (not matches)
                    (do
                      (set matches {})
                      (tset java_type_matches class matches)))
                  (tset matches name true)
                  true)))))))))
(fn java_super_init [base self ...]
  (var init (rawget base "_jinit"))
  (if (not= init nil)
    (do
      (init self ...))
    (do
      (if (not= base.new nil)
        (do
          (var object (base.new ...))
          (if (= (type object) "table")
            (do
              (each [key value (pairs object)]
                (if (= (rawget self key) nil)
                  (do
                    (tset self key value)))))))))))
(fn java_overload [class name count test]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var typed (fn [self ...]
      (if (or (= test nil) (test ...))
        (do
          (override self ...))
        (do
          (var inherited (. base mangled))
          (if (= inherited nil)
            (do
              (var plain (. base name))
              (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
                (do
                  (set inherited plain)))))
          (if (or (= inherited nil) (= inherited override))
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class mangled typed)
      (var dispatcher (fn [self ...]
      (if (= (select "#" ...) count)
        (do
          (typed self ...))
        (do
          (var inherited (. base name))
          (if (= inherited nil)
            (do
              (override self ...))
            (do
              (inherited self ...)))))))
      (tset class name dispatcher)
      (tset class (.. name "__jdispatcher") dispatcher))))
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
(set BaseGameBehavior.__index BaseGameBehavior)
(set BaseGameBehavior.className "BaseGameBehavior")
(set BaseGameBehavior.javaClassName "org.allbinary.game.displayable.canvas.BaseGameBehavior")
(setmetatable BaseGameBehavior {"__index" DemoGameBehavior})
(fn BaseGameBehavior._jinit [self]
  (java_super_init DemoGameBehavior self)
  self)
(fn BaseGameBehavior.new []
  (BaseGameBehavior._jinit (setmetatable {} BaseGameBehavior)))
(fn BaseGameBehavior.getInstance []
  BaseGameBehavior.instanceC)
(fn BaseGameBehavior.init [self]
  (var gameAdState (: (GameAdStateFactory.getInstance) "getCurrentInstance"))
  (gameAdState:playingAdState)
  (values))
(java_overload BaseGameBehavior "init" 0)
(fn BaseGameBehavior.pause [self allBinaryGameCanvas]
  (var features (Features.getInstance))
  (if (features:isDefault (. (OpenGLFeatureFactory.getInstance) "OPENGL_AS_GAME_THREAD"))
    (do
      (var currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
      (currentDisplayableFactory:setRunnable allBinaryGameCanvas.gamePauseRunnable))))
(do
  (java_overload BaseGameBehavior "pause" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameCanvas"))))))
(fn BaseGameBehavior.unPause [self allBinaryGameCanvas]
  (if (: (Features.getInstance) "isDefault" (. (OpenGLFeatureFactory.getInstance) "OPENGL_AS_GAME_THREAD"))
    (do
      (var currentDisplayableFactory (CurrentDisplayableFactory.getInstance))
      (currentDisplayableFactory:setRunnable allBinaryGameCanvas.gameRunnable)
      (currentDisplayableFactory:setDisplayable allBinaryGameCanvas))))
(do
  (java_overload BaseGameBehavior "unPause" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameCanvas"))))))
(fn BaseGameBehavior.updateTouch [self allBinaryGameCanvas]
  (allBinaryGameCanvas:updateTouch2)
  (values))
(do
  (java_overload BaseGameBehavior "updateTouch" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameCanvas"))))))
(fn BaseGameBehavior.updateScreenButtonPaintable [self allBinaryGameCanvas]
  (allBinaryGameCanvas:updateScreenButtonPaintable2)
  (values))
(do
  (java_overload BaseGameBehavior "updateScreenButtonPaintable" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameCanvas"))))))
(fn BaseGameBehavior.setGameState [self allBinaryGameCanvas]
  (allBinaryGameCanvas:updateGameState)
  (values))
(do
  (java_overload BaseGameBehavior "setGameState" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameCanvas"))))))
(fn BaseGameBehavior.removeAllGameKeyInputListeners [self allBinaryGameCanvas]
  (allBinaryGameCanvas:removeAllGameKeyInputListeners2)
  (values))
(do
  (java_overload BaseGameBehavior "removeAllGameKeyInputListeners" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameCanvas"))))))
(fn BaseGameBehavior.updateEndGameProcessor [self allBinaryGameCanvas]
  (allBinaryGameCanvas:updateEndGameProcessor2)
  (values))
(do
  (java_overload BaseGameBehavior "updateEndGameProcessor" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameCanvas"))))))
(fn BaseGameBehavior.buildGame [self allBinaryGameCanvas]
  (allBinaryGameCanvas:buildGame2)
  (values))
(do
  (java_overload BaseGameBehavior "buildGame" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameCanvas"))))))
(fn BaseGameBehavior.run [self allBinaryGameCanvas]
  (allBinaryGameCanvas:run2)
  (values))
(do
  (java_overload BaseGameBehavior "run" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "AllBinaryGameCanvas"))))))
(fn BaseGameBehavior.setHighScore [self abeClientInformation allBinaryGameCanvas name score autoSubmit isLast]
  (allBinaryGameCanvas:setHighScore2 abeClientInformation name score autoSubmit isLast)
  (values))
(do
  (java_overload BaseGameBehavior "setHighScore" 6 (fn [java_a1 java_a2 java_a3 java_a4 java_a5 java_a6]
      (and (and (and (and (and (and true (or (= java_a1 nil) (java_is java_a1 "AbeClientInformationInterface"))) (or (= java_a2 nil) (java_is java_a2 "AllBinaryGameCanvas"))) (or (= java_a3 nil) (= (type java_a3) "string"))) (= (type java_a4) "number")) (= (type java_a5) "boolean")) (= (type java_a6) "boolean")))))
(set BaseGameBehavior.instanceC (BaseGameBehavior.new))
BaseGameBehavior

