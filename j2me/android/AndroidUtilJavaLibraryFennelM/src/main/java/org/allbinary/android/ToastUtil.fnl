;; Generated Code Do Not Modify
;; package org.allbinary.android
(var ToastUtil {})
(tset package.loaded "org.allbinary.android.ToastUtil" ToastUtil)
(var MakeToast {})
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
(var Context (java_lazy "android.content.Context"))
(var View (java_lazy "android.view.View"))
(var Toast (java_lazy "android.widget.Toast"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set ToastUtil.__index ToastUtil)
(set ToastUtil.className "ToastUtil")
(set ToastUtil.javaClassName "org.allbinary.android.ToastUtil")
(set MakeToast.__index MakeToast)
(set MakeToast.className "MakeToast")
(set MakeToast.javaClassName "org.allbinary.android.ToastUtil$MakeToast")
(set MakeToast.java_implements " Runnable ")
(do
  (set MakeToast.java_interfaces (fn []
      [(require "java.lang.Runnable")])))
(set ToastUtil.MakeToast MakeToast)
(fn MakeToast._init_fields [self]
  (if (= self.context_pMakeToast nil)
    (do
      (set self.context_pMakeToast nil)))
  (if (= self.string__pMakeToast nil)
    (do
      (set self.string__pMakeToast nil)))
  (if (= self.time_pMakeToast nil)
    (do
      (set self.time_pMakeToast 0))))
(fn MakeToast._jinit [self context string_ time]
  (MakeToast._init_fields self)
  (set self.context_pMakeToast context)
  (set self.string__pMakeToast string_)
  (set self.time_pMakeToast time)
  self)
(fn MakeToast.new [...]
  (var self (setmetatable {} MakeToast))
  (MakeToast._jinit self ...)
  self)
(fn MakeToast.run [self]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (: (Toast.makeText self.context_pMakeToast self.string__pMakeToast self.time_pMakeToast) "show")
      (values))))
  (if (not try_ok)
    (do
      (set try_error ((. (require "allbinary_java") "throwable") try_error))
      (if ((. (require "allbinary_java") "catches") try_error "Exception")
        (do
          (set try_ok true)
          (var e try_error)
          (var commonStrings (CommonStrings.getInstance))
          (logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e)))))
  (if (not try_ok)
    (do
      (error try_error 0))))
(fn ToastUtil._init_fields [self]
  (set self.logUtil (LogUtil.getInstance)))
(fn ToastUtil._jinit [self]
  (ToastUtil._init_fields self)
  self)
(fn ToastUtil.new []
  (ToastUtil._jinit (setmetatable {} ToastUtil)))
(fn ToastUtil.getInstance []
  ToastUtil.instance_f)
(fn ToastUtil.makeToast [self view context message time]
  (view:post (MakeToast.new context message time))
  (values))
(set ToastUtil.instance_f (ToastUtil.new))
ToastUtil

