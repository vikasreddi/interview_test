module DomainEvents
  class AuditLogSubscriber
    def call(event_name, payload)
      Rails.logger.info("[DomainEvent] #{event_name} #{payload.inspect}")
    end
  end
end
