(defsystem "agent-runtime-backend-podman"
  :version "0.1.1"
  :description "Podman backend for agent-runtime-protocol (long-lived fenced tasks, no CRIU)"
  :author "Nikolai Matiushev"
  :license "MIT"
  :depends-on ("agent-runtime-protocol" "compute-protocol" "compute-backend-podman"
               "secrets-protocol/store" "task-protocol"
               (:version "process-protocol" "0.4.2")
               (:version "process-backend-uiop" "0.3.5")
               (:version "cl-stack-pathlib" "0.10.3"))
  :serial t
  :pathname "src"
  :components ((:file "package")
               (:file "backend"))
  :in-order-to ((test-op (test-op "agent-runtime-backend-podman/tests"))))

(defsystem "agent-runtime-backend-podman/tests"
  :depends-on ("agent-runtime-backend-podman" (:version "process-protocol" "0.4.2") (:version "rove" "0.15.1") (:version "rove-fixtures" "0.1.2"))
  :pathname "tests"
  :serial t
  :components ((:file "package")
               (:file "backend-test")
               (:file "demo-test"))
  :perform (test-op (o c)
             (unless (symbol-call :rove :run c)
               (error "tests failed for ~A" (component-name c)))))
