require Rails.root.join("app/services/domain_events/event_bus")
require Rails.root.join("app/services/domain_events/audit_log_subscriber")

DomainEvents::EventBus.instance.subscribe(DomainEvents::AuditLogSubscriber.new)
