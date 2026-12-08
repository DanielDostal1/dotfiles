import { Plugin } from "@opencode/plugin/tui"
import { execFile } from "node:child_process"
import { claimCompletion } from "./claim.mjs"

export default Plugin.define({
  id: "local.desktop-notifications",
  setup(context) {
    const completed = new Set<string>()

    const notify = (sessionID: string, message: string, sound: "done" | "error" | "question" | "permission", title?: string) => {
      const session = context.data.session.get(sessionID)
      if (session?.parentID) return

      // Send directly to the desktop, including when Kitty/tmux is focused.
      execFile("notify-send", [
        "--app-name=OpenCode",
        "--icon=utilities-terminal",
        "--",
        title || session?.title || "OpenCode",
        message,
      ], { timeout: 5000 }, (error) => {
        if (error) context.ui.toast.show({
          title: "Desktop notification failed",
          message: error.message,
          variant: "error",
        })
      })

      // Keep OpenCode's configured sound policy without a second terminal popup.
      void context.attention.notify({
        message,
        notification: false,
        sound: { name: sound, when: "always" },
      })
    }

    const finish = (event: { id: string, data: { sessionID: string } }, message = "Session done", sound: "done" | "error" = "done") => {
      const { sessionID } = event.data
      if (completed.has(sessionID)) return
      completed.add(sessionID)
      const session = context.data.session.get(sessionID)
      if (!session || session.parentID || !claimCompletion(event.id)) return
      notify(sessionID, message, sound)
    }

    const stop = [
      context.data.on("session.execution.started", (event) => completed.delete(event.data.sessionID)),
      context.data.on("session.execution.succeeded", (event) => finish(event)),
      context.data.on("session.execution.interrupted", (event) => finish(event, "Session interrupted")),
      context.data.on("session.execution.failed", (event) => {
        finish(event, event.data.error.message, "error")
        context.ui.toast.show({
          sessionID: event.data.sessionID,
          title: "Session failed",
          message: event.data.error.message,
          variant: "error",
        })
      }),
      context.data.on("form.created", (event) => {
        notify(event.data.form.sessionID, "Input needs response", "question", event.data.form.title)
      }),
      context.data.on("permission.asked", (event) => {
        notify(event.data.sessionID, "Permission needs input", "permission")
      }),
    ]
    return () => stop.reverse().forEach((unsubscribe) => unsubscribe())
  },
})
