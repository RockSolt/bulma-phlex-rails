# frozen_string_literal: true

# Include this module in tests for components that include TurboFrameTagHelper. It provides a mock implementation of
# turbo_frame_tag for testing purposes.
module TurboFrameTagMock
  module ControllerExtension
    def turbo_frame_tag(*ids, src: nil, _target: nil, **_attributes, &content)
      <<~HTML.html_safe
        <turbo-frame id="#{ids.join(" ")}" src="#{src}">
              #{content.call}
        </turbo-frame>
      HTML
    end
  end

  # each call to `view_context` returns a new instance, so extend it here
  def view_context
    super.extend(ControllerExtension)
  end
end
