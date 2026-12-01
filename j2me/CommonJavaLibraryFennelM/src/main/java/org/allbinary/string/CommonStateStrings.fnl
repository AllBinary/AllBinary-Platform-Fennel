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
;; package org.allbinary.string
(var CommonStateStrings {})
(tset package.loaded "org.allbinary.string.CommonStateStrings" CommonStateStrings)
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
(set CommonStateStrings.__index CommonStateStrings)
(set CommonStateStrings.className "CommonStateStrings")
(set CommonStateStrings.javaClassName "org.allbinary.string.CommonStateStrings")
(fn CommonStateStrings._init_fields [self]
  (set self.CONTEXT "Context: ")
  (set self.FINISH "finish")
  (set self.CREATE "onCreate")
  (set self.START "onStart")
  (set self.RESTART "onRestart")
  (set self.RESUME "onResume")
  (set self.PAUSE "onPause")
  (set self.STOP "onStop")
  (set self.DESTROY "onDestroy")
  (set self.BIND "onBind")
  (set self.ON_SAVE_INSTANCE_STATE "onSaveInstanceState")
  (set self.ON_START_COMMAND "onStartCommand"))
(fn CommonStateStrings._jinit [self]
  (CommonStateStrings._init_fields self)
  self)
(fn CommonStateStrings.new []
  (CommonStateStrings._jinit (setmetatable {} CommonStateStrings)))
(fn CommonStateStrings.getInstance []
  CommonStateStrings.instance_f)
(set CommonStateStrings.instance_f (CommonStateStrings.new))
CommonStateStrings

