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
  (var module nil)
  (setmetatable {} {"__jmodule" name "__index" (fn [_ key]
      (set module (or module (require name)))
      (. module key)) "__newindex" (fn [_ key value]
      (set module (or module (require name)))
      (tset module key value))}))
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
(var java_fmod math.fmod)
(fn java_div_zero []
  (error ((. (require "java.lang.ArithmeticException") "new") "/ by zero") 0)
  (values))
(fn java_idiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (if (= q 0x80000000)
    (do
      (- 0x80000000))
    (do
      (bor q 0))))
(fn java_ldiv [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (var q (// a b))
  (if (and (< q 0) (not= (* q b) a))
    (do
      (set q (+ q 1))))
  (bor q 0))
(fn java_irem [a b]
  (if (= b 0)
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_div [a b]
  (if (and (= (math.type a) "integer") (= (math.type b) "integer"))
    (do
      (if (= b 0)
        (do
          (java_div_zero)))
      (var q (// a b))
      (if (and (< q 0) (not= (* q b) a))
        (do
          (set q (+ q 1))))
      q)
    (do
      (/ a b))))
(fn java_rem [a b]
  (if (and (and (= b 0) (= (math.type a) "integer")) (= (math.type b) "integer"))
    (do
      (java_div_zero)))
  (java_fmod a b))
(fn java_lsar [a n]
  (var n n)
  (set n (band n 63))
  (if (= n 63)
    (do
      (if (< a 0)
        (do
          (- 1))
        (do
          0)))
    (do
      (// a (lshift 1 n)))))
(fn java_int [value]
  (if (= (math.type value) "integer")
    (do
      (- (band (+ value 0x80000000) 0xFFFFFFFF) 0x80000000))
    (do
      (if (= (type value) "string")
        (do
          (var (ok code) (pcall utf8.codepoint value))
          (if (and ok (not= code nil))
            (do
              code)
            (do
              (or (string.byte value) 0))))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value 2147483647)
                (do
                  2147483647)
                (do
                  (if (<= value (- 2147483648))
                    (do
                      (- 2147483648))
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
(fn java_long [value]
  (if (= (math.type value) "integer")
    (do
      value)
    (do
      (if (= (type value) "string")
        (do
          (java_int value))
        (do
          (if (not= value value)
            (do
              0)
            (do
              (if (>= value (lua nil "9.2233720368547758e18"))
                (do
                  math.maxinteger)
                (do
                  (if (<= value (- (lua nil "9.2233720368547758e18")))
                    (do
                      math.mininteger)
                    (do
                      (if (< value 0)
                        (do
                          (bor (- (// (- value) 1)) 0))
                        (do
                          (bor (// value 1) 0))))))))))))))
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
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") (. (GameTypeFactory.getInstance) "BOT")) self commonStrings.RUN)
  (values))
(fn DemoGameBehavior.setHighScore [self abeClientInformation allBinaryGameCanvas name score autoSubmit isLast] nil)
(set DemoGameBehavior.instance_f (DemoGameBehavior.new))
DemoGameBehavior

