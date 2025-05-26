// app/javascript/controllers/stream_controller.js
import { Controller } from "@hotwired/stimulus"
import Hls from "hls.js"

export default class extends Controller {
  static targets = ["video"]

  connect() {
    fetch("/stream")
      .then(response => response.json())
      .then(data => this.playStream(data.playback_url))
      .catch(console.error)
  }

  playStream(url) {
    if (Hls.isSupported()) {
      const hls = new Hls()
      hls.loadSource(url)
      hls.attachMedia(this.videoTarget)
    } else if (this.videoTarget.canPlayType("application/vnd.apple.mpegurl")) {
      this.videoTarget.src = url
    }
  }
}
