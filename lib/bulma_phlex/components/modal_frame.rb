# frozen_string_literal: true

module BulmaPhlex
  # ModalFrame provides a reusable way to display any page in a modal window
  # without requiring the target page to know it's being rendered in a modal.
  #
  # Usage:
  #
  # 1. Add the ModalFrame component to your page:
  #
  #        render BulmaPhlex::ModalFrame.new
  #
  # 2. Create a link or button that targets the modal frame:
  #
  #        a(
  #         href: some_path,
  #         data: { turbo_frame: "modal" }
  #        ) { "Open in Modal" }
  #
  # 3. In the target page, just render a turbo_frame with id "modal":
  #
  #        turbo_frame_tag("modal") do
  #          h1(class: "title") { "My Page Title" }
  #          # Your content here
  #          a(href: some_path, class: "button") { "Cancel" }
  #        end
  #
  # The modal will automatically close when:
  # - A form inside the modal is successfully submitted (via turbo:submit-end event)
  # - Any link within the modal is clicked (e.g., Cancel button) - no modal knowledge needed!
  # - User clicks the modal background or X close button
  # - User presses the Escape key
  #
  # How it works:
  # - ModalFrame renders an inactive modal structure wrapping an empty turbo-frame
  # - When a link with data-turbo-frame="modal" is clicked, Turbo loads
  #   the target page content into the frame
  # - The modal-frame-controller detects the load and activates the modal
  # - The target page only needs a turbo_frame_tag wrapper
  class ModalFrame < BulmaPhlex::Base
    include Phlex::Rails::Helpers::TurboFrameTag

    # ** Parameters **
    #
    # frame_id (positional): ID of the Turbo Frame targeted by modal links (default: "modal").
    # constrain_from: Constrain the container width from :desktop, :widescreen, or
    #   :fullhd, leaving it unconstrained below that breakpoint (default: nil).
    # max_width: Cap the responsive container width at :tablet, :desktop, or
    #   :widescreen (default: nil).
    # fluid: Remove the maximum width and add horizontal padding (default: false).
    # Sizing options are forwarded to BulmaPhlex::Container. Breakpoints accept
    # symbols or strings; constrain_from, max_width, and fluid: true are mutually
    # exclusive. With no sizing options, Bulma's default responsive widths apply.
    def initialize(frame_id = "modal", constrain_from: nil, max_width: nil, fluid: false)
      @frame_id = frame_id
      @container_args = { constrain_from:, max_width:, fluid: }
    end

    def view_template
      div(class: "modal", data: { controller: "modal-frame" }) do
        div(class: "modal-background", data: { action: "click->modal-frame#close" })
        render BulmaPhlex::Container.new(class: "modal-content is-flex-grow-0", **@container_args) do
          div(class: "box") do
            turbo_frame_tag(@frame_id) do
              # Empty initially - content loaded via turbo
            end
          end
        end
        close_button
      end
    end

    private

    def close_button
      button(
        class: "modal-close is-large",
        aria_label: "close",
        data: { action: "click->modal-frame#close" }
      )
    end
  end
end
