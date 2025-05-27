import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["sentinel", "videos"];
  static values = {
    path: String,
    nextToken: String,
    loading: Boolean,
  };

  connect() {
    this.observer = new IntersectionObserver((entries) => {
      if (
        entries[0].isIntersecting &&
        !this.loadingValue &&
        this.nextTokenValue
      ) {
        this.loadMore();
      }
    });
    this.observer.observe(this.sentinelTarget);
  }

  timeAgo(dateString) {
    const now = new Date();
    const date = new Date(dateString);
    const diff = Math.round((now - date) / 1000);

    const intervals = [
      { label: "year", seconds: 31536000 },
      { label: "month", seconds: 2592000 },
      { label: "day", seconds: 86400 },
      { label: "hour", seconds: 3600 },
      { label: "minute", seconds: 60 },
      { label: "second", seconds: 1 },
    ];

    for (const interval of intervals) {
      const count = Math.floor(diff / interval.seconds);
      if (count >= 1) {
        return `Uploaded about ${count} ${interval.label}${
          count > 1 ? "s" : ""
        } ago`;
      }
    }

    return "Uploaded just now";
  }

  async loadMore() {
    if (
      !this.nextTokenValue ||
      this.nextTokenValue === "null" ||
      this.nextTokenValue === "undefined"
    ) {
      return;
    }
    this.loadingValue = true;

    try {
      const url = new URL(this.pathValue, window.location.origin);
      url.searchParams.append("continuation_token", this.nextTokenValue);

      const response = await fetch(url);

      if (!response.ok) {
        throw new Error(`HTTP error! status: ${response.status}`);
      }

      const data = await response.json();
      console.log("Loaded videos:", data);

      data.videos.forEach((video) => {
        const div = document.createElement("div");
        div.classList.add(
          "bg-gray-800",
          "rounded-xl",
          "overflow-hidden",
          "shadow",
          "hover:shadow-xl",
          "transition"
        );

        div.innerHTML = `
        <a href="/videos/show?key=${encodeURIComponent(
          video.key
        )}" class="block group">
          <div style="position: relative; padding-top: 56.25%; width: 100%; overflow: hidden;">
            <video
              src="${video.url}"
              poster="${video.thumbnail_url || ""}"
              controls
              playsinline
              preload="metadata"
              style="position: absolute; top: 0; left: 0; width: 100%; height: 100%; object-fit: cover; border-top-left-radius: 0.75rem; border-top-right-radius: 0.75rem;">
            </video>
          </div>
          <div class="p-4">
            <h2 class="text-lg font-semibold truncate">${video.filename}</h2>
            <p class="text-sm text-gray-400">${( video.size / 1024 / 1024).toFixed(2)} MB</p>
            <p class="text-xs text-gray-500">${this.timeAgo(video.created_at)}</p>
          </div>
        </a>
      `;
        this.videosTarget.appendChild(div);
      });

      this.nextTokenValue = data.next_token || null;
      this.videosTarget.dataset.infiniteScrollNextTokenValue =
        this.nextTokenValue;
    } catch (error) {
      console.error("Failed to load more videos:", error);
    } finally {
      this.loadingValue = false;
    }
  }
}
