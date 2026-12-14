# frozen_string_literal: true

require 'spec_helper'
require 'tmpdir'

RSpec.describe LabelRenderer, '.save_to_file' do
  include_context 'with shipment label attributes'

  it 'writes and reads back the rendered label via File and IO' do
    Dir.mktmpdir do |dir|
      path = File.join(dir, 'label.txt')
      content = described_class.save_to_file(path: path, shipment: label_data)
      expect(content).to include('Ana Perez (06600)')
    end
  end
end
