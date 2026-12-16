variable "sentinel_threat_intelligence_indicators" {
  description = <<EOT
Map of sentinel_threat_intelligence_indicators, attributes below
Required:
    - display_name
    - pattern
    - pattern_type
    - source
    - validate_from_utc
    - workspace_id
Optional:
    - confidence
    - created_by
    - description
    - extension
    - language
    - object_marking_refs
    - pattern_version
    - revoked
    - tags
    - threat_types
    - validate_until_utc
    - external_reference (block):
        - description (optional)
        - hashes (optional)
        - source_name (optional)
        - url (optional)
    - granular_marking (block):
        - language (optional)
        - marking_ref (optional)
        - selectors (optional)
    - kill_chain_phase (block):
        - name (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    display_name        = string
    pattern             = string
    pattern_type        = string
    source              = string
    validate_from_utc   = string
    workspace_id        = string
    confidence          = optional(number)
    created_by          = optional(string)
    description         = optional(string)
    extension           = optional(string)
    language            = optional(string)
    object_marking_refs = optional(list(string))
    pattern_version     = optional(string)
    revoked             = optional(bool)
    tags                = optional(list(string))
    threat_types        = optional(list(string))
    validate_until_utc  = optional(string)
    external_reference = optional(list(object({
      description = optional(string)
      hashes      = optional(map(string))
      source_name = optional(string)
      url         = optional(string)
    })))
    granular_marking = optional(list(object({
      language    = optional(string)
      marking_ref = optional(string)
      selectors   = optional(list(string))
    })))
    kill_chain_phase = optional(list(object({
      name = optional(string)
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        length(v.workspace_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        v.confidence == null || (v.confidence >= 0 && v.confidence <= 100)
      )
    ])
    error_message = "must be between 0 and 100"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        v.created_by == null || (length(v.created_by) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        length(v.display_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        v.extension == null || (can(jsondecode(v.extension)))
      )
    ])
    error_message = "must be valid JSON"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        v.external_reference == null || alltrue([for item in v.external_reference : (item.description == null || (length(item.description) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        v.external_reference == null || alltrue([for item in v.external_reference : (item.source_name == null || (length(item.source_name) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        v.external_reference == null || alltrue([for item in v.external_reference : (item.url == null || (length(item.url) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        v.granular_marking == null || alltrue([for item in v.granular_marking : (item.language == null || (length(item.language) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        v.granular_marking == null || alltrue([for item in v.granular_marking : (item.marking_ref == null || (length(item.marking_ref) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        v.kill_chain_phase == null || alltrue([for item in v.kill_chain_phase : (item.name == null || (length(item.name) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        v.language == null || (length(v.language) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        length(v.pattern) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        contains(["domain-name", "file", "ipv4-addr", "ipv6-addr", "url"], v.pattern_type)
      )
    ])
    error_message = "must be one of: \"domain-name\", \"file\", \"ipv4-addr\", \"ipv6-addr\", \"url\""
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        v.pattern_version == null || (length(v.pattern_version) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.sentinel_threat_intelligence_indicators : (
        length(v.source) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

