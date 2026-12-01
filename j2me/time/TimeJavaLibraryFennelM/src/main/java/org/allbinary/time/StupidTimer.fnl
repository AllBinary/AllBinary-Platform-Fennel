;; Generated Code Do Not Modify
;; package org.allbinary.time
(var StupidTimer {})
(tset package.loaded "org.allbinary.time.StupidTimer" StupidTimer)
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
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var PreLogUtil (java_lazy "org.allbinary.logic.communication.log.PreLogUtil"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var Visitor (java_lazy "org.allbinary.logic.util.visitor.Visitor"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ThreadObjectUtil (java_lazy "org.allbinary.thread.ThreadObjectUtil"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(fn java_exception [className message cause]
  (var message message)
  (var cause cause)
  (if (and (= cause nil) (= (type message) "table"))
    (do
      (set cause message)
      (set message (tostring message))))
  (var exception {"className" className "message" message "cause" cause})
  (fn exception.getMessage [self]
    self.message)
  (fn exception.getCause [self]
    self.cause)
  (fn exception.printStackTrace [self]
    (print (debug.traceback (tostring self)))
    (values))
  (setmetatable exception {"__tostring" (fn [self]
      (if (not= self.message nil)
        (do
          (tostring self.message))
        (do
          self.className)))}))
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
(set StupidTimer.__index StupidTimer)
(set StupidTimer.className "StupidTimer")
(set StupidTimer.javaClassName "org.allbinary.time.StupidTimer")
(fn StupidTimer._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (set self.nullUtil (NullUtil.getInstance))
  (set self.threadObjectUtil (ThreadObjectUtil.getInstance)))
(fn StupidTimer._jinit [self]
  (StupidTimer._init_fields self)
  self)
(fn StupidTimer.new []
  (StupidTimer._jinit (setmetatable {} StupidTimer)))
(fn StupidTimer.visitBool [self visitorInterface]
  (var result (visitorInterface:visit self.nullUtil.NULL_OBJECT))
  (var result2 result)
  result2)
(fn StupidTimer.visit [self visitorInterface timeDelayHelper]
  (var tookTooLong false)
  (var WAITING_FOR "Waiting for: ")
  (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" WAITING_FOR) "append" (: (StringUtil.getInstance) "toString" visitorInterface))) self self.commonStrings.VISIT)
  (var index 0)
  (var jf_brk_18 false)
  (while (and (not jf_brk_18) (self:visitBool visitorInterface))
    (if (rawequal (math.fmod index 10) 0)
      (do
        (PreLogUtil.put (tostring (: (: (StringMaker.new) "append" WAITING_FOR) "appendint" index)) self self.commonStrings.VISIT)))
    (set index (+ index 1))
    (do
      (self.threadObjectUtil:waitObjectFor self 1800))
    (if (timeDelayHelper:isTimeTNT)
      (do
        (set tookTooLong true)
        (set jf_brk_18 true))))
  (if tookTooLong
    (do
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.VISIT ((. (require "java.lang.Exception") "new") (tostring (: (: (StringMaker.new) "append" "Took Too Long: ") "append" (: (StringUtil.getInstance) "toString" visitorInterface))))))
    (do
      (PreLogUtil.put (tostring timeDelayHelper) self self.commonStrings.VISIT))))
(fn StupidTimer.stopWaiting [self]
  (do
    (self.threadObjectUtil:notifyObject self)))
StupidTimer

