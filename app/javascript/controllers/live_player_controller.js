// app/javascript/controllers/live_player_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    url: String
  }

  connect() {
    if (!window.IVSPlayer) {
      this.loadIVSScript()
    } else {
      this.initializePlayer()
    }
  }

  loadIVSScript() {
    const script = document.createElement("script")
    script.src = "https://player.live-video.net/1.14.0/amazon-ivs-player.min.js"
    script.onload = () => this.initializePlayer()
    document.head.appendChild(script)
  }

  initializePlayer() {
    const videoElement = this.element.querySelector("video")

    if (IVSPlayer.isPlayerSupported()) {
      const player = IVSPlayer.create()
      player.attachHTMLVideoElement(videoElement)
      player.load(this.urlValue)
      player.play()
    } else {
      console.warn("IVS Player is not supported on this browser.")
    }
  }
}
