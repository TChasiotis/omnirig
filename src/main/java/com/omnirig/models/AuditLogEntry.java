package com.omnirig.models;

import jakarta.persistence.*;
import org.hibernate.annotations.Immutable;

import java.time.LocalDateTime;

/**
 * Entity εγγραφής ιστορικού (πίνακας AUDIT_LOG).
 * Είναι @Immutable: οι εγγραφές δημιουργούνται μόνο από τα triggers της βάσης,
 * η εφαρμογή απλώς τις διαβάζει.
 */
@Entity
@Immutable
@Table(name = "audit_log")
public class AuditLogEntry {

    @Id
    @Column(name = "log_id")
    private Long id;

    @Column(name = "log_time")
    private LocalDateTime logTime;

    @Column(name = "action_type")
    private String actionType;

    @Column(name = "entity_name")
    private String entityName;

    @Column(name = "details")
    private String details;

    protected AuditLogEntry() {
    }

    public LocalDateTime getLogTime() { return logTime; }
    public String getActionType() { return actionType; }
    public String getEntityName() { return entityName; }
    public String getDetails() { return details; }
}
