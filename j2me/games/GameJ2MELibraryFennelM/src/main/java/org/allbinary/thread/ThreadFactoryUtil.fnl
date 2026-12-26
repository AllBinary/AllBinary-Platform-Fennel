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
;; package org.allbinary.thread
(var ThreadFactoryUtil {})
(tset package.loaded "org.allbinary.thread.ThreadFactoryUtil" ThreadFactoryUtil)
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
(var J2MEUtil (java_lazy "org.allbinary.J2MEUtil"))
(var RunnableCanvas (java_lazy "org.allbinary.canvas.RunnableCanvas"))
(var AllBinaryGameCanvas (java_lazy "org.allbinary.game.displayable.canvas.AllBinaryGameCanvas"))
(var DemoCanvas (java_lazy "org.allbinary.game.displayable.canvas.DemoCanvas"))
(var GameCanvasRunnableInterface (java_lazy "org.allbinary.game.displayable.canvas.GameCanvasRunnableInterface"))
(var RunnableCanvasSingleThreadStartRunnable (java_lazy "org.allbinary.game.displayable.canvas.RunnableCanvasSingleThreadStartRunnable"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ABRunnable (java_lazy "org.allbinary.thread.ABRunnable"))
(var PrimaryThreadPool (java_lazy "org.allbinary.thread.PrimaryThreadPool"))
(var ThreadPool (java_lazy "org.allbinary.thread.ThreadPool"))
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
(set ThreadFactoryUtil.__index ThreadFactoryUtil)
(set ThreadFactoryUtil.className "ThreadFactoryUtil")
(set ThreadFactoryUtil.javaClassName "org.allbinary.thread.ThreadFactoryUtil")
(fn ThreadFactoryUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn ThreadFactoryUtil._jinit [self]
  (ThreadFactoryUtil._init_fields self)
  self)
(fn ThreadFactoryUtil.new []
  (ThreadFactoryUtil._jinit (setmetatable {} ThreadFactoryUtil)))
(fn ThreadFactoryUtil.getInstance []
  ThreadFactoryUtil.instance_f)
(fn ThreadFactoryUtil.getInstanceGameCanvasRunnable [self runnable]
  (self:getInstanceType runnable (runnable:getType)))
(fn ThreadFactoryUtil.getInstanceForRunnable [self runnable]
  (self:getInstanceType runnable (runnable:getType)))
(fn ThreadFactoryUtil.getInstanceType [self runnable type]
  (var commonStrings (CommonStrings.getInstance))
  (if (J2MEUtil.isHTML)
    (do
      (if (or (rawequal type DemoCanvas.TYPE) (rawequal type AllBinaryGameCanvas.TYPE))
        (do
          (var demoGameSingleThreadStartRunnable (RunnableCanvasSingleThreadStartRunnable.new runnable))
          (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Using Pseudo Thread for DemoCanvas/AllBinaryGameCanvas under PlayN/HTML5: ") "append" (: (StringUtil.getInstance) "toString" runnable))) self commonStrings.CONSTRUCTOR)
          (var primaryThreadPool (PrimaryThreadPool.getInstance))
          (primaryThreadPool:runTask demoGameSingleThreadStartRunnable))
        (do
          (PreLogUtil.put ((. (require "allbinary_java") "to_string") (: (: (StringMaker.new) "append" "Using Pseudo Thread for Runnable under PlayN/HTML5: ") "append" (: (StringUtil.getInstance) "toString" runnable))) self commonStrings.CONSTRUCTOR)
          (var primaryThreadPool (PrimaryThreadPool.getInstance))
          (primaryThreadPool:runTask runnable)))))
  (var thread ((. (require "java.lang.Thread") "new") runnable ((. (require "allbinary_java") "to_string") runnable)))
  (self.logUtil:putF ((. (require "allbinary_java") "to_string") thread) self commonStrings.CONSTRUCTOR)
  thread)
(fn ThreadFactoryUtil.start [self thread]
  (thread:start)
  (values))
(set ThreadFactoryUtil.instance_f (ThreadFactoryUtil.new))
ThreadFactoryUtil

