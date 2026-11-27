require 'spec_helper'

describe 'Cinder::Disk_geometry' do
  describe 'valid types' do
    context 'with valid types' do
      [
        '512',
        '512e',
        '4k',
        '<SERVICE DEFAULT>',
      ].each do |value|
        describe value.inspect do
          it { is_expected.to allow_value(value) }
        end
      end
    end
  end

  describe 'invalid types' do
    context 'with garbage inputs' do
      [
        512,
      ].each do |value|
        describe value.inspect do
          it { is_expected.not_to allow_value(value) }
        end
      end
    end
  end
end
