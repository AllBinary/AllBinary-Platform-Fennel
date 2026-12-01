;; 
;; AllBinary Open License Version 1
;; Copyright (c) 2026 AllBinary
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
;; package org.allbinary.logic.io.file.directory
(var TrackedStrings {})
(tset package.loaded "org.allbinary.logic.io.file.directory.TrackedStrings" TrackedStrings)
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
(set TrackedStrings.__index TrackedStrings)
(set TrackedStrings.className "TrackedStrings")
(set TrackedStrings.javaClassName "org.allbinary.logic.io.file.directory.TrackedStrings")
(fn TrackedStrings._init_fields [self]
  (set self.TARGET_PATH_WINDOWS "\\target\\")
  (set self.TARGET_PATH_UNIX "/target/")
  (set self.HTML_TEMP "HTMLTemp")
  (set self.APPLICATION "Application")
  (set self.APP "\\app")
  (set self.GIT_COMMAND "git")
  (set self.CHANGE_DIRECTORY_OPTION "-C")
  (set self.LIST_FILES_COMMAND "ls-files")
  (set self.ERROR_UNMATCH_OPTION "--error-unmatch")
  (set self.PATHSPEC_SEPARATOR "--")
  (set self.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE "-z"))
(fn TrackedStrings._jinit [self]
  (TrackedStrings._init_fields self)
  self)
(fn TrackedStrings.new []
  (TrackedStrings._jinit (setmetatable {} TrackedStrings)))
(fn TrackedStrings.getInstance []
  TrackedStrings.instance_f)
(set TrackedStrings.instance_f (TrackedStrings.new))
TrackedStrings

