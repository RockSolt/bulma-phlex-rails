# frozen_string_literal: true

require "test_helper"

module BulmaPhlex
  class ModalFrameTest < ComponentTestCase
    include TurboFrameTagMock

    def test_modal_frame
      html = render BulmaPhlex::ModalFrame.new

      assert_html_equal <<~HTML, html
        <div class="modal" data-controller="modal-frame">
          <div class="modal-background" data-action="click->modal-frame#close"></div>
          <div class="container modal-content is-flex-grow-0">
            <div class="box">
              <turbo-frame id="modal" src=""></turbo-frame>
            </div>
          </div>
          <button class="modal-close is-large" aria-label="close" data-action="click->modal-frame#close"></button>
        </div>
      HTML
    end

    def test_modal_frame_with_custom_frame_id
      html = render BulmaPhlex::ModalFrame.new("custom_frame")

      assert_html_includes html, 'id="custom_frame"'
    end

    def test_preserves_container_sizing
      html = render ModalFrame.new(max_width: :desktop)

      assert_html_includes html, "container is-max-desktop"
    end
  end
end
