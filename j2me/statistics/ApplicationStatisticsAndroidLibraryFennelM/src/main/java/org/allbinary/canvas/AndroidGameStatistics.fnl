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
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AndroidGameStatistics {})
(tset package.loaded "org.allbinary.canvas.AndroidGameStatistics" AndroidGameStatistics)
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
(var View (java_lazy "android.view.View"))
(var BaseViewWrapper (java_lazy "org.allbinary.android.view.BaseViewWrapper"))
(var ViewWrapper (java_lazy "org.allbinary.android.view.ViewWrapper"))
(var StringMaker (java_lazy "org.allbinary.logic.string.StringMaker"))
(var StringUtil (java_lazy "org.allbinary.logic.string.StringUtil"))
(var BaseGameStatistics (require "org.allbinary.canvas.BaseGameStatistics"))
(fn java_new_array [default size ...]
  (var array {"n" size})
  (for [index 1 size]
    (if (> (select "#" ...) 0)
      (do
        (tset array index (java_new_array default ...)))
      (do
        (tset array index default))))
  array)
(fn java_typed_array [code array]
  (set array.jt code)
  array)
(fn java_is_interface [interface name depth]
  (var jf_ret_9 false)
  (var jf_val_9 nil)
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
              (each [_ each_jf (pairs (interfaces)) &until jf_ret_9]
                (if (java_is_interface each_jf name (+ depth 1))
                  (do
                    (set jf_ret_9 true) (set jf_val_9 true))))))
          (if jf_ret_9 jf_val_9
            (do
            (var parent (getmetatable interface))
            (and (and (not= parent nil) (not= parent.__index interface)) (java_is_interface parent.__index name (+ depth 1))))))))))
(fn java_class_matches [class name]
  (var jf_ret_11 false)
  (var jf_val_11 nil)
  (var class class)
  (while (and (not jf_ret_11) (= (type class) "table"))
    (set class (java_real class))
    (if (= (rawget class "className") name)
      (do
        (set jf_ret_11 true) (set jf_val_11 true)))
    (when (not jf_ret_11)
      (var implements (rawget class "java_implements"))
      (if (and (not= implements nil) (string.find implements (.. " " (.. name " ")) 1 true))
        (do
          (set jf_ret_11 true) (set jf_val_11 true)))
      (when (not jf_ret_11)
        (var interfaces (rawget class "java_interfaces"))
        (if (not= interfaces nil)
          (do
            (each [_ each_jf (pairs (interfaces)) &until jf_ret_11]
              (if (java_is_interface each_jf name 0)
                (do
                  (set jf_ret_11 true) (set jf_val_11 true))))))
        (when (not jf_ret_11)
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
  (if jf_ret_11 jf_val_11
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
(fn java_super [class name count]
  (var jf_ret_20 false)
  (var jf_val_20 nil)
  (var mangled (.. name (.. "_j" count)))
  (var current class)
  (while (and (not jf_ret_20) (= (type current) "table"))
    (var method (rawget current mangled))
    (if (not= method nil)
      (do
        (set jf_ret_20 true) (set jf_val_20 method)))
    (when (not jf_ret_20)
      (set method (rawget current name))
      (if (and (not= method nil) (not= method (rawget current (.. name "__jdispatcher"))))
        (do
          (set jf_ret_20 true) (set jf_val_20 method)))
      (when (not jf_ret_20)
        (var parent (getmetatable current))
        (var index (and parent parent.__index))
        (if (= index current)
          (do
            (set index nil)))
        (set current index))))
  (if jf_ret_20 jf_val_20
    (do
    (. class name))))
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
(set AndroidGameStatistics.__index AndroidGameStatistics)
(set AndroidGameStatistics.className "AndroidGameStatistics")
(set AndroidGameStatistics.javaClassName "org.allbinary.canvas.AndroidGameStatistics")
(setmetatable AndroidGameStatistics {"__index" BaseGameStatistics})
(fn AndroidGameStatistics._init_fields [self]
  (set self.view BaseViewWrapper.NULL_VIEW_WRAPPER)
  (if (= self.totalOnDraws nil)
    (do
      (set self.totalOnDraws 0)))
  (set self.ANDROID_STRING_ARRAY (java_new_array nil 14))
  (set self.TOTAL_ONDRAWS " Total onDraws: ")
  (set self.ONDRAWS_RATE " onDraws(/10) Sec: "))
(fn AndroidGameStatistics._jinit [self]
  (java_super_init BaseGameStatistics self)
  (AndroidGameStatistics._init_fields self)
  (var stringUtil (StringUtil.getInstance))
  (for [index 0 (- (or self.ANDROID_STRING_ARRAY.n (length self.ANDROID_STRING_ARRAY)) 1)]
    (tset self.ANDROID_STRING_ARRAY (+ index 1) stringUtil.EMPTY_STRING))
  self)
(fn AndroidGameStatistics.new [...]
  (var self (setmetatable {} AndroidGameStatistics))
  (AndroidGameStatistics._jinit self ...)
  self)
(fn AndroidGameStatistics.initView [self view]
  ((java_super BaseGameStatistics "init" 0) self)
  (set self.view (ViewWrapper.new view))
  (set self.totalOnDraws 0))
(do
  (java_overload AndroidGameStatistics "initView" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "View"))))))
(fn AndroidGameStatistics.process [self]
  (self.view:postInvalidate)
  (values))
(java_overload AndroidGameStatistics "process" 0)
(fn AndroidGameStatistics.nextOnDraw [self]
  (set self.totalOnDraws (+ self.totalOnDraws 1)))
(java_overload AndroidGameStatistics "nextOnDraw" 0)
(fn AndroidGameStatistics.toStringArray [self]
  (var stringArray ((java_super BaseGameStatistics "toStringArray" 0) self))
  (for [index 0 (- (or stringArray.n (length stringArray)) 1)]
    (tset self.ANDROID_STRING_ARRAY (+ index 1) (. stringArray (+ index 1))))
  (var totalTime (: (self:getTimeDelayHelper) "getElapsed" self.gameTickTimeDelayHelper.startTime))
  (set totalTime (pick-values 1 (java_idiv totalTime 10000)))
  (tset self.ANDROID_STRING_ARRAY 11 self.TOTAL_ONDRAWS)
  (tset self.ANDROID_STRING_ARRAY 12 (tostring self.totalOnDraws))
  (tset self.ANDROID_STRING_ARRAY 13 self.ONDRAWS_RATE)
  (tset self.ANDROID_STRING_ARRAY 14 (tostring (java_idiv self.totalOnDraws totalTime)))
  self.ANDROID_STRING_ARRAY)
(java_overload AndroidGameStatistics "toStringArray" 0)
(fn AndroidGameStatistics.toString [self]
  (var totalTime (: (self:getTimeDelayHelper) "getElapsed" self.gameTickTimeDelayHelper.startTime))
  (set totalTime (pick-values 1 (java_idiv totalTime 1000)))
  (if (> totalTime 0)
    (do
      (var stringBuffer (StringMaker.new))
      (stringBuffer:append ((java_super BaseGameStatistics "toStringAt" 1) self totalTime))
      (if (> self.totalOnDraws 0)
        (do
          (stringBuffer:append self.TOTAL_ONDRAWS)
          (stringBuffer:append (tostring self.totalOnDraws))
          (stringBuffer:append self.ONDRAWS_RATE)
          (var drawsOverTime (tostring (java_idiv self.totalOnDraws totalTime)))
          (stringBuffer:append drawsOverTime)))
      (tostring stringBuffer))
    (do
      self.NOT)))
(java_overload AndroidGameStatistics "toString" 0)
(do
  (set AndroidGameStatistics.__tostring (fn [self]
      (self:toString))))
AndroidGameStatistics

