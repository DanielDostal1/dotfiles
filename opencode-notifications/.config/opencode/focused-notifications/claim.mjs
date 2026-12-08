import { writeFileSync } from "node:fs"

export function claimCompletion(eventID) {
  const runtime = process.env.XDG_RUNTIME_DIR || `/run/user/${process.getuid()}`
  const marker = `${runtime}/opencode-completion-${encodeURIComponent(eventID)}`
  try {
    // All clients receive the same event; only the first can create its marker.
    writeFileSync(marker, "", { flag: "wx", mode: 0o600 })
    return true
  } catch (error) {
    if (error.code === "EEXIST") return false
    throw error
  }
}
