Output demos/demo.gif

Require just
Require ssh

Set Shell "bash"
Set Width 1600
Set Height 1200
Set FontSize 22
Set Framerate 10
Set PlaybackSpeed 2.0
Set CursorBlink false
Set TypingSpeed 35 ms

# Let the terminal settle
Sleep 1 s
Ctrl+L
Sleep 1 s

# ──────────────────────────────────────────
# Bootstrap
# ──────────────────────────────────────────

Type "just bootstrap -- --tags bootstrap"
Sleep 400 ms
Enter

# Bootstrap is short; skip its execution
Hide
Sleep 20 s
Show

# Show the final Ansible recap
Sleep 5 s

# ──────────────────────────────────────────
# Platform
# ──────────────────────────────────────────

Type "just bootstrap -- --tags platform"
Sleep 400 ms
Enter

# Platform takes ~4m15s; skip the execution
Hide
Sleep 300 s
Show

# Show the final Ansible recap
Sleep 5 s

# ──────────────────────────────────────────
# Connect to the control plane
# ──────────────────────────────────────────

Type "ssh k8s-control-01"
Sleep 400 ms
Enter
Sleep 5 s

# ──────────────────────────────────────────
# Verify Kubernetes nodes
# ──────────────────────────────────────────

Type "k get nodes"
Sleep 400 ms
Enter
Sleep 5 s

# ──────────────────────────────────────────
# Verify Cilium
# ──────────────────────────────────────────

Type "cilium status"
Sleep 400 ms
Enter
Sleep 5 s
