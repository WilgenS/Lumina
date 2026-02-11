import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    connect() {
        this.observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.classList.add("reveal")
                    this.observer.unobserve(entry.target)
                }
            })
        }, { threshold: 0.1 })

        this.element.querySelectorAll(".reveal-on-scroll").forEach(el => {
            this.observer.observe(el)
            el.style.opacity = "0"
            el.style.transform = "translateY(30px)"
            el.style.transition = "opacity 0.8s ease, transform 0.8s ease"
        })
    }

    disconnect() {
        this.observer.disconnect()
    }
}
