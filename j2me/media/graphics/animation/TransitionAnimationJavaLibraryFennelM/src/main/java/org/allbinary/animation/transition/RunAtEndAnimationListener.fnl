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
;; package org.allbinary.animation.transition
(var RunAtEndAnimationListener {})
(tset package.loaded "org.allbinary.animation.transition.RunAtEndAnimationListener" RunAtEndAnimationListener)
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
(var AnimationListenerInterface (require "org.allbinary.animation.transition.AnimationListenerInterface"))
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
(set RunAtEndAnimationListener.__index RunAtEndAnimationListener)
(set RunAtEndAnimationListener.className "RunAtEndAnimationListener")
(set RunAtEndAnimationListener.javaClassName "org.allbinary.animation.transition.RunAtEndAnimationListener")
(set RunAtEndAnimationListener.java_implements " AnimationListenerInterface ")
(do
  (set RunAtEndAnimationListener.java_interfaces (fn []
      [AnimationListenerInterface])))
(fn RunAtEndAnimationListener._init_fields [self]
  (if (= self.runnable nil)
    (do
      (set self.runnable nil))))
(fn RunAtEndAnimationListener._jinit [self runnable]
  (RunAtEndAnimationListener._init_fields self)
  (set self.runnable runnable)
  self)
(fn RunAtEndAnimationListener.new [...]
  (var self (setmetatable {} RunAtEndAnimationListener))
  (RunAtEndAnimationListener._jinit self ...)
  self)
(fn RunAtEndAnimationListener.onPlatformAnimationStart [self] nil)
(fn RunAtEndAnimationListener.onPlatformAnimationEnd [self] nil)
(fn RunAtEndAnimationListener.onPlatformAnimationRepeat [self] nil)
RunAtEndAnimationListener

