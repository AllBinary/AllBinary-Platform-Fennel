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
;; package org.allbinary.logic.communication.http.file.upload
(var FileUploadData {})
(tset package.loaded "org.allbinary.logic.communication.http.file.upload.FileUploadData" FileUploadData)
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
(set FileUploadData.__index FileUploadData)
(set FileUploadData.className "FileUploadData")
(set FileUploadData.javaClassName "org.allbinary.logic.communication.http.file.upload.FileUploadData")
(fn FileUploadData._init_fields [self]
  (set self.FILE "download_file_permissions.xml")
  (set self.UPLOAD_TO_FILE_PATH "FILE_UPLOAD_UPLOAD_TO_FILE_PATH")
  (set self.FILE_DATA "FILE_UPLOAD_FILE_DATA"))
(fn FileUploadData._jinit [self]
  (FileUploadData._init_fields self)
  self)
(fn FileUploadData.new []
  (FileUploadData._jinit (setmetatable {} FileUploadData)))
(fn FileUploadData.getInstance []
  FileUploadData.instance_f)
(set FileUploadData.instance_f (FileUploadData.new))
FileUploadData

