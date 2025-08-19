# frozen_string_literal: true

require 'spec_helper'

module FakeRedis
  describe "Scripting commands" do
    let(:redis) { Redis.new }

    describe 'script' do
      let(:script_source) { 'print hello world;' }
      let(:source_script_digest) { Digest::SHA1.hexdigest(script_source) }

      context 'when load' do
        it 'returns faked sha of a script' do
          expect(redis.script("load", script_source)).to eq(source_script_digest)
        end
      end

      context 'when kill' do
        it 'returns ok' do
          expect(redis.script("kill")).to eq('OK')
        end
      end

      context 'when unknown command' do
        it 'raises error' do
          expect { redis.script('boom') }.to \
            raise_error(Redis::CommandError, "ERR unknown command 'script boom'")
        end
      end
    end
  end
end
