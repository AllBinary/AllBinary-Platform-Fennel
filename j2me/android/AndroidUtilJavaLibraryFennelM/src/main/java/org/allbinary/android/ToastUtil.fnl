;; Generated Code Do Not Modify
;; package org.allbinary.android
(var ToastUtil {})
(tset package.loaded "org.allbinary.android.ToastUtil" ToastUtil)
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
(var Context (java_lazy "android.content.Context"))
(var View (java_lazy "android.view.View"))
(var Toast (java_lazy "android.widget.Toast"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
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
(set ToastUtil.__index ToastUtil)
(set ToastUtil.className "ToastUtil")
(set ToastUtil.javaClassName "org.allbinary.android.ToastUtil")
(var MakeToast {})
(set MakeToast.__index MakeToast)
(set MakeToast.className "MakeToast")
(set MakeToast.javaClassName "org.allbinary.android.ToastUtil$MakeToast")
(set MakeToast.java_implements " Runnable ")
(do
  (set MakeToast.java_interfaces (fn []
      [Runnable])))
(set ToastUtil.MakeToast MakeToast)
(fn MakeToast._init_fields [self]
  (if (= self.context nil)
    (do
      (set self.context nil)))
  (if (= self.string_ nil)
    (do
      (set self.string_ nil)))
  (if (= self.time nil)
    (do
      (set self.time 0))))
(fn MakeToast._jinit [self context string_ time]
  (MakeToast._init_fields self)
  (set self.context context)
  (set self.string_ string_)
  (set self.time time)
  self)
(fn MakeToast.new [...]
  (var self (setmetatable {} MakeToast))
  (MakeToast._jinit self ...)
  self)
(fn MakeToast.run [self]
  (var logUtil (LogUtil.getInstance))
  (var (try_ok try_error try_value) (pcall (fn []
      (: (Toast.makeText self.context self.string_ self.time) "show")
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (var commonStrings (CommonStrings.getInstance))
      (logUtil:put commonStrings.EXCEPTION self commonStrings.RUN e))))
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

