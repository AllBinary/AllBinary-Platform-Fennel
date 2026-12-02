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
;; package org.allbinary.input.automation.module.osgi
(var InputAutomationNewBundleRunnable {})
(tset package.loaded "org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable" InputAutomationNewBundleRunnable)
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
(var File (java_lazy "java.io.File"))
(var FileFilter (java_lazy "java.io.FileFilter"))
(var FileInputStream (java_lazy "java.io.FileInputStream"))
(var URL (java_lazy "java.net.URL"))
(var HashMap (java_lazy "java.util.HashMap"))
(var Set (java_lazy "java.util.Set"))
(var JarInputStream (java_lazy "java.util.jar.JarInputStream"))
(var Manifest (java_lazy "java.util.jar.Manifest"))
(var Bundle (java_lazy "org.osgi.framework.Bundle"))
(var BundleContext (java_lazy "org.osgi.framework.BundleContext"))
(var Constants (java_lazy "org.osgi.framework.Constants"))
(var InputAutomationBundleActivator (java_lazy "bundle.input.automation.InputAutomationBundleActivator"))
(var StdUtil (java_lazy "org.allbinary.logic.StdUtil"))
(var LogUtil (java_lazy "org.allbinary.logic.communication.log.LogUtil"))
(var FileWrapperUtil (java_lazy "org.allbinary.logic.io.file.FileWrapperUtil"))
(var SubDirectory (java_lazy "org.allbinary.logic.io.file.directory.SubDirectory"))
(var BasicFileFilterUtil (java_lazy "org.allbinary.logic.io.file.filter.BasicFileFilterUtil"))
(var CommonLabels (java_lazy "org.allbinary.string.CommonLabels"))
(var CommonStrings (java_lazy "org.allbinary.string.CommonStrings"))
(var RunnableInterface (java_lazy "org.allbinary.thread.RunnableInterface"))
(var TimeDelayHelper (java_lazy "org.allbinary.time.TimeDelayHelper"))
(var BasicArrayList (java_lazy "org.allbinary.util.BasicArrayList"))
(var BasicArrayListD (java_lazy "org.allbinary.util.BasicArrayListD"))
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
(set InputAutomationNewBundleRunnable.__index InputAutomationNewBundleRunnable)
(set InputAutomationNewBundleRunnable.className "InputAutomationNewBundleRunnable")
(set InputAutomationNewBundleRunnable.javaClassName "org.allbinary.input.automation.module.osgi.InputAutomationNewBundleRunnable")
(set InputAutomationNewBundleRunnable.java_implements " RunnableInterface ")
(do
  (set InputAutomationNewBundleRunnable.java_interfaces (fn []
      [RunnableInterface])))
(fn InputAutomationNewBundleRunnable._init_fields [self]
  (set self.logUtil (LogUtil.getInstance))
  (set self.commonStrings (CommonStrings.getInstance))
  (if (= self.inputAutomationBundleActivator nil)
    (do
      (set self.inputAutomationBundleActivator nil)))
  (if (= self.running nil)
    (do
      (set self.running false)))
  (if (= self.fileBasicArrayList nil)
    (do
      (set self.fileBasicArrayList nil))))
(fn InputAutomationNewBundleRunnable._jinit [self inputAutomationBundleActivator]
  (InputAutomationNewBundleRunnable._init_fields self)
  (set self.inputAutomationBundleActivator inputAutomationBundleActivator)
  (set self.fileBasicArrayList (BasicArrayListD.new))
  self)
(fn InputAutomationNewBundleRunnable.new [...]
  (var self (setmetatable {} InputAutomationNewBundleRunnable))
  (InputAutomationNewBundleRunnable._jinit self ...)
  self)
(fn InputAutomationNewBundleRunnable.setThread [self thread] nil)
(fn InputAutomationNewBundleRunnable.isRunning [self]
  self.running)
(fn InputAutomationNewBundleRunnable.setRunning [self running]
  (set self.running running))
(fn InputAutomationNewBundleRunnable.updateModules [self]
  (self.logUtil:putF self.commonStrings.START self "updateModules")
  (var list_jf (self:findNewModules))
  (var size (list_jf:size))
  (var bundle nil)
  (for [index 0 (- size 1)]
    (set bundle (self:install (list_jf:get index)))
    (if (not (rawequal bundle nil))
      (do
        (bundle:start InputAutomationNewBundleRunnable.MODULES_START_LEVEL)))))
(fn InputAutomationNewBundleRunnable.getAllJarSymbolicNameHashMap [self]
  (self.logUtil:putF self.commonStrings.START self "getAllJarSymbolicNameHashMap")
  (var hashMap (: (StdUtil.getInstance) "createHashMap"))
  (var jarFileBasicArrayList (self:getJarModuleFileBasicArrayList))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Jar Module Files: ") ((. (require "allbinary_java") "to_string") jarFileBasicArrayList)) self "getAllJarSymbolicNameHashMap")
  (var size (jarFileBasicArrayList:size))
  (var file nil)
  (for [index 0 (- size 1)]
    (set file (jarFileBasicArrayList:get index))
    (if (not (pick-values 1 (file:isDirectory)))
      (do
        (var fileInputStream (FileInputStream.new file))
        (var jarInputStream (JarInputStream.new fileInputStream))
        (var manifest (jarInputStream:getManifest))
        (if (rawequal manifest nil)
          nil
          (do
            (var symbolicName (: (manifest:getMainAttributes) "getValue" Constants.BUNDLE_SYMBOLICNAME))
            (if (not (rawequal symbolicName nil))
              (do
                (hashMap:put symbolicName (URL.new (+ InputAutomationNewBundleRunnable.FILE (file:getAbsolutePath)))))))))))
  hashMap)
(fn InputAutomationNewBundleRunnable.getJarModuleFileBasicArrayList [self]
  (self.logUtil:putF self.commonStrings.START self "getJarModuleFileBasicArrayList")
  (var baseJarPath ((. (require "java.lang.System") "getProperty") InputAutomationNewBundleRunnable.JAR_DIR_PROP))
  (if (= (string.sub baseJarPath 1 (length InputAutomationNewBundleRunnable.FILE)) InputAutomationNewBundleRunnable.FILE)
    (do
      (set baseJarPath (string.sub baseJarPath (+ (pick-values 1 (: InputAutomationNewBundleRunnable.FILE "length")) 1)))))
  (var jarFileFilter (BasicFileFilterUtil.getInstance ".jar"))
  (var path (.. ((. (require "allbinary_java") "to_string") baseJarPath) ((. (require "allbinary_java") "to_string") InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH)))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "Path: ") ((. (require "allbinary_java") "to_string") path)) self "getJarModuleFileBasicArrayList")
  (var file (File.new path))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") (.. ((. (require "allbinary_java") "to_string") "File: ") ((. (require "allbinary_java") "to_string") (file:getAbsolutePath)))) ((. (require "allbinary_java") "to_string") " isDirectory: "))) ((. (require "allbinary_java") "to_string") (file:isDirectory))) self "getJarModuleFileBasicArrayList")
  (: (SubDirectory.getInstance) "search" jarFileFilter (FileWrapperUtil.wrapFile file)))
(fn InputAutomationNewBundleRunnable.getInstalledJarSymbolicNameBasicArrayList [self]
  (self.logUtil:putF self.commonStrings.START self "getInstalledJarSymbolicNameBasicArrayList")
  (var vector (BasicArrayListD.new))
  (var bundleContext (InputAutomationBundleActivator.getBundleContext))
  (var bundleArray (bundleContext:getBundles))
  (if (not (rawequal bundleArray nil))
    (do
      (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "bundleArray: ") ((. (require "allbinary_java") "to_string") (or bundleArray.n (length bundleArray)))) self "getInputAutomationModuleServices")
      (for [index 0 (- (or bundleArray.n (length bundleArray)) 1)]
        (var bundle (. bundleArray (+ index 1)))
        (vector:add (bundle:getSymbolicName)))))
  vector)
(fn InputAutomationNewBundleRunnable.isInstalled [self symbolicName]
  (var jf_ret_23 false)
  (var jf_val_23 nil)
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") (. (CommonLabels.getInstance) "START")) ((. (require "allbinary_java") "to_string") symbolicName)) self "isInstalled")
  (var list_jf (self:getInstalledJarSymbolicNameBasicArrayList))
  (var size (list_jf:size))
  (var nextSymbolicName nil)
  (for [index 0 (- size 1) &until jf_ret_23]
    (set nextSymbolicName (list_jf:get index))
    (if (rawequal (or (or (and (< nextSymbolicName symbolicName) (- 1)) (and (> nextSymbolicName symbolicName) 1)) 0) 0)
      (do
        (set jf_ret_23 true) (set jf_val_23 true))))
  (if jf_ret_23 jf_val_23
    (do
    false)))
(fn InputAutomationNewBundleRunnable.findNewModules [self]
  (self.logUtil:putF self.commonStrings.START self "findNewModules")
  (var vector (BasicArrayListD.new))
  (var hashMap (self:getAllJarSymbolicNameHashMap))
  (self.logUtil:putF (.. ((. (require "allbinary_java") "to_string") "All: ") ((. (require "allbinary_java") "to_string") hashMap)) self "findNewModules")
  (var set_jf (hashMap:keySet))
  (var symbolicNameArray (set_jf:toArray))
  (var size (or symbolicNameArray.n (length symbolicNameArray)))
  (for [index 0 (- size 1)]
    (var symbolicName (. symbolicNameArray (+ index 1)))
    (if (not (pick-values 1 (self:isInstalled symbolicName)))
      (do
        (vector:add (hashMap:get symbolicName)))))
  vector)
(fn InputAutomationNewBundleRunnable.install [self url]
  (self.logUtil:putF (+ (. (CommonLabels.getInstance) "START") url) self "install")
  (var bundleContext (InputAutomationBundleActivator.getBundleContext))
  (bundleContext:installBundle (tostring url)))
(fn InputAutomationNewBundleRunnable.run [self]
  (var (try_ok try_error try_value) (pcall (fn []
      (self.logUtil:putF self.commonStrings.START self self.commonStrings.RUN)
      (self:setRunning true)
      (var timeHelper (TimeDelayHelper.new 1000))
      (var jf_brk_30 false)
      (while (and (not jf_brk_30) (self:isRunning))
        (timeHelper:setStartTimeTNT)
        (self.logUtil:putF (+ (. (CommonLabels.getInstance) "ELAPSED") (timeHelper:getElapsedTNT)) self self.commonStrings.RUN)
        (self:updateModules)
        (set jf_brk_30 true))
      (self.logUtil:putF self.commonStrings.END self self.commonStrings.RUN)
      (values))))
  (if (not try_ok)
    (do
      (var e try_error)
      (if (not= (type e) "table")
        (do
          (set e ((. (require "java.lang.RuntimeException") "new") (tostring e)))))
      (self.logUtil:put self.commonStrings.EXCEPTION self self.commonStrings.RUN e))))
(set InputAutomationNewBundleRunnable.FILE "file:")
(set InputAutomationNewBundleRunnable.JAR_DIR_PROP "org.knopflerfish.gosg.jars")
(set InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH "ia/auto")
(set InputAutomationNewBundleRunnable.MODULES_START_LEVEL 8)
InputAutomationNewBundleRunnable

