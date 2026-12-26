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
;; package org.allbinary.graphics.canvas.transition.progress
(var jf_ret_1 false)
(var jf_val_1 nil)
(var jf_pack_1 nil)
(var AndroidTitleProgressBar {})
(tset package.loaded "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar" AndroidTitleProgressBar)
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
(var Graphics (java_lazy "javax.microedition.lcdui.Graphics"))
(var NullProgressActivity (java_lazy "org.allbinary.android.activity.NullProgressActivity"))
(var ProgressActivityInterface (java_lazy "org.allbinary.android.activity.ProgressActivityInterface"))
(var BasicColor (java_lazy "org.allbinary.graphics.color.BasicColor"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var ProgressCanvas (require "org.allbinary.graphics.canvas.transition.progress.ProgressCanvas"))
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
  (var base base)
  (var proxy (getmetatable base))
  (if (and (= (type proxy) "table") (rawget proxy "__jmodule"))
    (do
      (set base (require proxy.__jmodule))))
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
(fn java_overload [class name count test signature]
  (var parent (getmetatable class))
  (var base (and parent parent.__index))
  (if (or (not= (type base) "table") (= base class))
    (do
      (values))
    (do
      (var override (rawget class name))
      (var mangled (.. name (.. "_j" count)))
      (var signatureKey (.. mangled "__jsignature"))
      (var resolved nil)
      (fn resolve []
        (var jf_ret_15 false)
        (var jf_val_15 nil)
        (var inherited (. base mangled))
        (if (= inherited nil)
          (do
            (var plain (. base name))
            (if (and (not= plain nil) (not= plain (. base (.. name "__jdispatcher"))))
              (do
                (set inherited plain)))))
        (if (or (= inherited nil) (= inherited override))
          (do
            false)
          (do
            (if (not= signature nil)
              (do
                (var current base)
                (var jf_brk_16 false)
                (while (and (not (or jf_brk_16 jf_ret_15)) (= (type current) "table"))
                  (if (not= (rawget current mangled) nil)
                    (do
                      (if (= (rawget current signatureKey) signature)
                        (do
                          (set jf_ret_15 true) (set jf_val_15 false)))
                      (when (not jf_ret_15)
                        (set jf_brk_16 true))))
                  (when (not (or jf_brk_16 jf_ret_15))
                    (var up (getmetatable current))
                    (set up (and up up.__index))
                    (if (= up current)
                      (do
                        (set up nil)))
                    (set current up)))))
            (if jf_ret_15 jf_val_15
              (do
              inherited)))))
      (var typed (fn [self ...]
      (if (= resolved nil)
        (do
          (set resolved (resolve))))
      (if (or (or (= resolved false) (= test nil)) (test ...))
        (do
          (override self ...))
        (do
          (resolved self ...)))))
      (tset class mangled typed)
      (if (not= signature nil)
        (do
          (tset class signatureKey signature)))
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
(var java_super_found (setmetatable {} {"__mode" "k"}))
(fn java_super [class name count]
  (var byName (. java_super_found class))
  (var byCount (and byName (. byName name)))
  (var found (and byCount (. byCount count)))
  (if (not= found nil)
    (do
      found)
    (do
      (var mangled (.. name (.. "_j" count)))
      (var current class)
      (var jf_brk_20 false)
      (while (and (not jf_brk_20) (= (type current) "table"))
        (var method (rawget current mangled))
        (if (= method nil)
          (do
            (set method (rawget current name))
            (if (and (not= method nil) (= method (rawget current (.. name "__jdispatcher"))))
              (do
                (set method nil)))))
        (if (not= method nil)
          (do
            (set found method)
            (set jf_brk_20 true)))
        (when (not jf_brk_20)
          (var parent (getmetatable current))
          (var index (and parent parent.__index))
          (if (= index current)
            (do
              (set index nil)))
          (set current index)))
      (if (= found nil)
        (do
          (. class name))
        (do
          (if (= byName nil)
            (do
              (set byName {})
              (tset java_super_found class byName)))
          (if (= byCount nil)
            (do
              (set byCount {})
              (tset byName name byCount)))
          (tset byCount count found)
          found)))))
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
(set AndroidTitleProgressBar.__index AndroidTitleProgressBar)
(set AndroidTitleProgressBar.className "AndroidTitleProgressBar")
(set AndroidTitleProgressBar.javaClassName "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar")
(setmetatable AndroidTitleProgressBar {"__index" ProgressCanvas})
(var TitleProgressBarSetProgressRunnable {})
(set TitleProgressBarSetProgressRunnable.__index TitleProgressBarSetProgressRunnable)
(set TitleProgressBarSetProgressRunnable.className "TitleProgressBarSetProgressRunnable")
(set TitleProgressBarSetProgressRunnable.javaClassName "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$TitleProgressBarSetProgressRunnable")
(set TitleProgressBarSetProgressRunnable.java_implements " Runnable ")
(do
  (set TitleProgressBarSetProgressRunnable.java_interfaces (fn []
      [(require "java.lang.Runnable")])))
(set AndroidTitleProgressBar.TitleProgressBarSetProgressRunnable TitleProgressBarSetProgressRunnable)
(fn TitleProgressBarSetProgressRunnable._init_fields [self]
  (if (= self.androidTitleProgressBar_pTitleProgressBarSetProgressRunnable nil)
    (do
      (set self.androidTitleProgressBar_pTitleProgressBarSetProgressRunnable nil))))
(fn TitleProgressBarSetProgressRunnable._jinit [self androidTitleProgressBar]
  (TitleProgressBarSetProgressRunnable._init_fields self)
  (set self.androidTitleProgressBar_pTitleProgressBarSetProgressRunnable androidTitleProgressBar)
  self)
(fn TitleProgressBarSetProgressRunnable.new [...]
  (var self (setmetatable {} TitleProgressBarSetProgressRunnable))
  (TitleProgressBarSetProgressRunnable._jinit self ...)
  self)
(fn TitleProgressBarSetProgressRunnable.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} TitleProgressBarSetProgressRunnable))
  (TitleProgressBarSetProgressRunnable._jinit self ...)
  self)
(fn TitleProgressBarSetProgressRunnable.run [self]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var value (java_int (self.androidTitleProgressBar_pTitleProgressBarSetProgressRunnable:getValue)))
      (self.androidTitleProgressBar_pTitleProgressBarSetProgressRunnable.progressActivity_pAndroidTitleProgressBar:onTitleProgressBarSetProgress value)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(var TitleProgressBarPortionSetProgressRunnable {})
(set TitleProgressBarPortionSetProgressRunnable.__index TitleProgressBarPortionSetProgressRunnable)
(set TitleProgressBarPortionSetProgressRunnable.className "TitleProgressBarPortionSetProgressRunnable")
(set TitleProgressBarPortionSetProgressRunnable.javaClassName "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$TitleProgressBarPortionSetProgressRunnable")
(set TitleProgressBarPortionSetProgressRunnable.java_implements " Runnable ")
(do
  (set TitleProgressBarPortionSetProgressRunnable.java_interfaces (fn []
      [(require "java.lang.Runnable")])))
(set AndroidTitleProgressBar.TitleProgressBarPortionSetProgressRunnable TitleProgressBarPortionSetProgressRunnable)
(fn TitleProgressBarPortionSetProgressRunnable._init_fields [self]
  (if (= self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable nil)
    (do
      (set self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable nil))))
(fn TitleProgressBarPortionSetProgressRunnable._jinit [self androidTitleProgressBar]
  (TitleProgressBarPortionSetProgressRunnable._init_fields self)
  (set self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable androidTitleProgressBar)
  self)
(fn TitleProgressBarPortionSetProgressRunnable.new [...]
  (var self (setmetatable {} TitleProgressBarPortionSetProgressRunnable))
  (TitleProgressBarPortionSetProgressRunnable._jinit self ...)
  self)
(fn TitleProgressBarPortionSetProgressRunnable.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} TitleProgressBarPortionSetProgressRunnable))
  (TitleProgressBarPortionSetProgressRunnable._jinit self ...)
  self)
(fn TitleProgressBarPortionSetProgressRunnable.run [self]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var value (java_int (+ (self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable:getValue) (/ (self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable:getMaxValue) (+ self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable.portion_pAndroidTitleProgressBar 0.0)))))
      (self.androidTitleProgressBar_pTitleProgressBarPortionSetProgressRunnable.progressActivity_pAndroidTitleProgressBar:onTitleProgressBarSetProgress value)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(var ShowTitleProgressBarRunnable {})
(set ShowTitleProgressBarRunnable.__index ShowTitleProgressBarRunnable)
(set ShowTitleProgressBarRunnable.className "ShowTitleProgressBarRunnable")
(set ShowTitleProgressBarRunnable.javaClassName "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$ShowTitleProgressBarRunnable")
(set ShowTitleProgressBarRunnable.java_implements " Runnable ")
(do
  (set ShowTitleProgressBarRunnable.java_interfaces (fn []
      [(require "java.lang.Runnable")])))
(set AndroidTitleProgressBar.ShowTitleProgressBarRunnable ShowTitleProgressBarRunnable)
(fn ShowTitleProgressBarRunnable._init_fields [self]
  (if (= self.androidTitleProgressBar_pShowTitleProgressBarRunnable nil)
    (do
      (set self.androidTitleProgressBar_pShowTitleProgressBarRunnable nil))))
(fn ShowTitleProgressBarRunnable._jinit [self androidTitleProgressBar]
  (ShowTitleProgressBarRunnable._init_fields self)
  (set self.androidTitleProgressBar_pShowTitleProgressBarRunnable androidTitleProgressBar)
  self)
(fn ShowTitleProgressBarRunnable.new [...]
  (var self (setmetatable {} ShowTitleProgressBarRunnable))
  (ShowTitleProgressBarRunnable._jinit self ...)
  self)
(fn ShowTitleProgressBarRunnable.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} ShowTitleProgressBarRunnable))
  (ShowTitleProgressBarRunnable._jinit self ...)
  self)
(fn ShowTitleProgressBarRunnable.run [self]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (var maxValue (java_int (self.androidTitleProgressBar_pShowTitleProgressBarRunnable:getMaxValue)))
      (self.androidTitleProgressBar_pShowTitleProgressBarRunnable.progressActivity_pAndroidTitleProgressBar:onShowTitleProgressBar maxValue false)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(var DismissTitleProgressBarRunnable {})
(set DismissTitleProgressBarRunnable.__index DismissTitleProgressBarRunnable)
(set DismissTitleProgressBarRunnable.className "DismissTitleProgressBarRunnable")
(set DismissTitleProgressBarRunnable.javaClassName "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar$DismissTitleProgressBarRunnable")
(set DismissTitleProgressBarRunnable.java_implements " Runnable ")
(do
  (set DismissTitleProgressBarRunnable.java_interfaces (fn []
      [(require "java.lang.Runnable")])))
(set AndroidTitleProgressBar.DismissTitleProgressBarRunnable DismissTitleProgressBarRunnable)
(fn DismissTitleProgressBarRunnable._init_fields [self]
  (if (= self.androidTitleProgressBar_pDismissTitleProgressBarRunnable nil)
    (do
      (set self.androidTitleProgressBar_pDismissTitleProgressBarRunnable nil))))
(fn DismissTitleProgressBarRunnable._jinit [self androidTitleProgressBar]
  (DismissTitleProgressBarRunnable._init_fields self)
  (set self.androidTitleProgressBar_pDismissTitleProgressBarRunnable androidTitleProgressBar)
  self)
(fn DismissTitleProgressBarRunnable.new [...]
  (var self (setmetatable {} DismissTitleProgressBarRunnable))
  (DismissTitleProgressBarRunnable._jinit self ...)
  self)
(fn DismissTitleProgressBarRunnable.newEnclosed [outer ...]
  (var self (setmetatable {"__javaOuter" outer} DismissTitleProgressBarRunnable))
  (DismissTitleProgressBarRunnable._jinit self ...)
  self)
(fn DismissTitleProgressBarRunnable.run [self]
  (var logUtil (LogUtil.getInstance))
  (var commonStrings (CommonStrings.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (self.androidTitleProgressBar_pDismissTitleProgressBarRunnable.progressActivity_pAndroidTitleProgressBar:onDismissTitleProgressBar)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn AndroidTitleProgressBar._init_fields [self]
  (set self.showTitleProgressBarRunnable_pAndroidTitleProgressBar (ShowTitleProgressBarRunnable.newEnclosed self self))
  (set self.dismissTitleProgressBarRunnable_pAndroidTitleProgressBar (DismissTitleProgressBarRunnable.newEnclosed self self))
  (set self.progressDialogPortionSetProgressRunnable_pAndroidTitleProgressBar (TitleProgressBarPortionSetProgressRunnable.newEnclosed self self))
  (set self.progressDialogSetProgressRunnable_pAndroidTitleProgressBar (TitleProgressBarSetProgressRunnable.newEnclosed self self))
  (set self.progressActivity_pAndroidTitleProgressBar NullProgressActivity.NULL_PROGRESS_ACTIVITY)
  (set self.portion_pAndroidTitleProgressBar 0))
(fn AndroidTitleProgressBar._jinit [self title backgroundBasicColor foregroundBasicColor]
  (java_super_init ProgressCanvas self title backgroundBasicColor foregroundBasicColor)
  (AndroidTitleProgressBar._init_fields self)
  self)
(fn AndroidTitleProgressBar.new [...]
  (var self (setmetatable {} AndroidTitleProgressBar))
  (AndroidTitleProgressBar._jinit self ...)
  self)
(fn AndroidTitleProgressBar.init [self activity]
  (set self.progressActivity_pAndroidTitleProgressBar activity))
(do
  (java_overload AndroidTitleProgressBar "init" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "ProgressActivityInterface")))) "ClassOrInterfaceType:ProgressActivityInterface"))
(fn AndroidTitleProgressBar.isInitialized [self]
  (if (not (rawequal self.progressActivity_pAndroidTitleProgressBar NullProgressActivity.NULL_PROGRESS_ACTIVITY))
    (do
      true)
    (do
      false)))
(java_overload AndroidTitleProgressBar "isInitialized" 0 nil "")
(fn AndroidTitleProgressBar.start [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.START_METHOD_NAME)
      ((java_super ProgressCanvas "start" 0) self)
      (self.progressActivity_pAndroidTitleProgressBar:runOnUiThread self.showTitleProgressBarRunnable_pAndroidTitleProgressBar)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.START_METHOD_NAME e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload AndroidTitleProgressBar "start" 0 nil "")
(fn AndroidTitleProgressBar.end_ [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.END_METHOD_NAME)
      (self.progressActivity_pAndroidTitleProgressBar:runOnUiThread self.dismissTitleProgressBarRunnable_pAndroidTitleProgressBar)
      ((java_super ProgressCanvas "end_" 0) self)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.END_METHOD_NAME e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(java_overload AndroidTitleProgressBar "end_" 0 nil "")
(fn AndroidTitleProgressBar.addPortion [self value text index]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super ProgressCanvas "addPortion" 3) self value text index)
      (set self.portion_pAndroidTitleProgressBar value)
      (self.progressActivity_pAndroidTitleProgressBar:runOnUiThread self.progressDialogPortionSetProgressRunnable_pAndroidTitleProgressBar)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.ADD_PORTION e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload AndroidTitleProgressBar "addPortion" 3 (fn [java_a1 java_a2 java_a3]
      (and (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (= (type java_a2) "string"))) (= (type java_a3) "number"))) "INT:,ClassOrInterfaceType:String,INT:"))
(fn AndroidTitleProgressBar.addNormalPortion [self value text]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super ProgressCanvas "addNormalPortion" 2) self value text)
      (set self.portion_pAndroidTitleProgressBar value)
      (self.progressActivity_pAndroidTitleProgressBar:runOnUiThread self.progressDialogPortionSetProgressRunnable_pAndroidTitleProgressBar)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self self.ADD_PORTION e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload AndroidTitleProgressBar "addNormalPortion" 2 (fn [java_a1 java_a2]
      (and (and true (= (type java_a1) "number")) (or (= java_a2 nil) (= (type java_a2) "string")))) "INT:,ClassOrInterfaceType:String"))
(fn AndroidTitleProgressBar.setValue [self value]
  (var (try_ok try_error try_value) (pcall (fn []
      ((java_super ProgressCanvas "setValue" 1) self value)
      (self.progressActivity_pAndroidTitleProgressBar:runOnUiThread self.progressDialogSetProgressRunnable_pAndroidTitleProgressBar)
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (self.logUtil:put self.commonStrings.EXCEPTION self "setValue" e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(do
  (java_overload AndroidTitleProgressBar "setValue" 1 (fn [java_a1]
      (and true (= (type java_a1) "number"))) "INT:"))
(fn AndroidTitleProgressBar.waitUntilDisplayed [self] nil)
(java_overload AndroidTitleProgressBar "waitUntilDisplayed" 0 nil "")
(fn AndroidTitleProgressBar.paint [self graphics] nil)
(do
  (java_overload AndroidTitleProgressBar "paint" 1 (fn [java_a1]
      (and true (or (= java_a1 nil) (java_is java_a1 "Graphics")))) "ClassOrInterfaceType:Graphics"))
AndroidTitleProgressBar

