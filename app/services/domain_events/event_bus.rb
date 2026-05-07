require "singleton"

module DomainEvents
  class EventBus
    include Singleton

    def initialize
      @subscribers = []
    end

    def subscribe(subscriber)
      @subscribers << subscriber
    end

    def publish(event_name, payload = {})
      @subscribers.each { |subscriber| subscriber.call(event_name, payload) }
    end
  end
end
