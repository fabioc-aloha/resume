# Universal Neural Dream State Automation System

A configurable PowerShell-based cognitive architecture maintenance system for AI agents with embedded synaptic networks. Supports multiple cognitive architectures through JSON configuration.

## 🧠 Overview

This system provides automated neural maintenance capabilities for cognitive architectures that use:
- **File-based memory systems** (procedural, episodic, domain knowledge)
- **Embedded synapse network notation** for inter-file connections
- **Multi-architecture configuration management** via JSON
- **Automated orphan detection** and network optimization
- **Health assessment** and maintenance reporting
- **Emergency repair protocols** for critical issues

## 🚀 Quick Start Guide

### 1. Basic Health Check (Any Architecture)
```powershell
# Load the neural dream script
.\scripts\neural-dream.ps1

# Quick health assessment
dream --health-check

# Show detailed status
dream --status
```

### 2. Using Alex Configuration (Default)
```powershell
# Full neural maintenance with Alex configuration
dream --neural-maintenance

# Emergency repair if needed
dream --emergency-repair
```

### 3. Custom Cognitive Architecture
```powershell
# Create your configuration from template
Copy-Item scripts/cognitive-config-template.json scripts/my-system-config.json

# Edit paths and patterns for your system
# Use custom configuration
dream --health-check -ConfigFile "scripts/my-system-config.json"
```

## ⚡ Quick Reference

| Command | Purpose | Options |
|---------|---------|---------|
| `dream --help` | Show complete usage guide | |
| `dream --status` | Current architecture status | `-ConfigFile`, `-DetailedOutput` |
| `dream --health-check` | Quick connectivity assessment | `-ReportOnly` |
| `dream --neural-maintenance` | Complete maintenance cycle | `-ReportOnly`, `-DetailedOutput` |
| `dream --emergency-repair` | Multi-stage repair sequence | `-ConfigFile` |
| `dream --lucid-dream` | AI optimization analysis | `-ReportOnly` |
| `dream --prune-orphans` | Find disconnected files | `-ReportOnly` |
| `dream --consolidate-memory` | Memory consolidation analysis | `-ReportOnly`, `-DetailedOutput` |

## 📁 Configuration Structure

### Required Files
- **Configuration file** (`scripts/cognitive-config.json`): Defines paths, patterns, and system identity
- **Memory files**: Your cognitive architecture's memory stores
- **Report directory**: Where dream state reports are saved

### Configuration Schema
```json
{
  "architecture_name": "Your System Name",
  "version": "1.0.0",
  "global_memory_files": ["path/to/main-config.md"],
  "core_memory_files": ["path/to/core-instructions.md"],
  "procedural_path": "memory/procedural/*.instructions.md",
  "episodic_path": "memory/episodic/*.prompt.md",
  "archive_path": "archive/*.md",
  "domain_knowledge_path": "knowledge/*.md",
  "report_path": "archive",
  "synapse_patterns": [
    "\\\\[.*\\\\.md\\\\].*\\\\(.*\\\\).*-.*\\\".*\\\"",
    "\\\\[.*\\\\.md\\\\].*\\\\("
  ],
  "debug_patterns": ["*critical*", "*core*"]
}
```

## 🔧 Core Commands

### Health & Diagnostics
```powershell
dream --health-check           # Quick network connectivity assessment
dream --status                # Detailed system status
dream --full-scan             # Comprehensive architecture analysis
```

### Maintenance Operations
```powershell
dream --neural-maintenance     # Complete neural network maintenance
dream --synaptic-repair       # Optimize synaptic connections
dream --prune-orphans         # Detect and analyze orphaned files
dream --network-optimization  # Network topology optimization
```

### Advanced Protocols
```powershell
dream --lucid-dream           # AI-enhanced optimization analysis
dream --emergency-repair      # Multi-stage repair sequence
```

### Options
```powershell
-ReportOnly                   # Generate reports without making changes
-DetailedOutput              # Show detailed processing information
-ConfigFile "path"           # Use custom configuration file
```

## 🧬 Embedded Synapse Network Format

The system detects connections using these patterns:

### Standard Format
```markdown
[target-file.md] (strength, relationship-type, direction) - "activation-condition"
```

### Examples
```markdown
[azure-sql.md] (0.95, database-optimization, bidirectional) - "Database performance queries"
[business-requirements.md] (0.8, documentation, forward) - "BRD creation workflows"
```

### Alternative Patterns
```markdown
[file.md] (connection-info)
→ linked-file.md
[Reference](path/to/file.md)
```

## 📊 Network Health Metrics

### Connection Types
- **Strongly Connected**: Direct filename references in core memory files
- **Weakly Connected**: Partial name matches in memory files
- **Embedded Synapses**: Files with internal synapse notation
- **Orphaned**: No detectable connections to the network

### Health Scores
- **EXCELLENT**: No orphans, 200+ synaptic connections
- **GOOD**: ≤2 orphans, 150+ synaptic connections
- **FAIR**: ≤5 orphans, 100+ synaptic connections
- **NEEDS_ATTENTION**: >5 orphans or <100 connections

## 🔄 Automated Maintenance Activities

### Dream State Operations
- **Synaptic Connection Optimization**: Strengthen pathways between memory files
- **Memory Consolidation**: Enhance cross-domain knowledge transfer
- **Network Topology Enhancement**: Optimize connection patterns
- **Orphan Detection**: Identify disconnected memory components
- **Connection Strength Calibration**: Balance synapse weights

### Report Generation
All operations generate detailed reports in the configured report directory:
- **Dream State Reports**: Network connectivity analysis and system status (`dream-state-*.md`)
- **Maintenance Records**: Automated maintenance activity logs (`automated-maintenance-*.md`)
- **Synaptic Connection Metrics**: Network health and optimization data
- **Unified Archive Structure**: All reports stored in single archive location for consistency

### Archive Management
The system uses a unified archive structure:
- **Location**: Single `archive/` directory (configurable via `report_path`)
- **Report Types**: Dream state reports and maintenance records co-located
- **Lifecycle**: Archive files can be safely deleted as they are diagnostic snapshots
- **Retention**: Keep recent files for troubleshooting, older files can be removed without affecting cognitive architecture

## 🛠️ Customization for Your System

### 1. Directory Structure
Adapt the configuration paths to match your cognitive architecture:
```json
{
  "procedural_path": "your-path/instructions/*.md",
  "episodic_path": "your-path/workflows/*.md",
  "domain_knowledge_path": "your-path/knowledge/*.md"
}
```

### 2. Synapse Patterns
Define how your system represents connections:
```json
{
  "synapse_patterns": [
    "your-connection-pattern-regex",
    "alternative-pattern-regex"
  ]
}
```

### 3. Debug Patterns
Specify which files are critical for debugging:
```json
{
  "debug_patterns": ["*core*", "*critical*", "*primary*"]
}
```

### 4. Architecture Identity
Customize system identification:
```json
{
  "architecture_name": "Your Cognitive System",
  "version": "1.0.0",
  "architecture_specific": {
    "system_type": "Your specific AI type",
    "capabilities": ["list", "of", "capabilities"]
  }
}
```

## 📋 Integration Examples

### Basic Integration
```powershell
# Load the neural dream script
.\scripts\neural-dream.ps1

# Configure for your system
$config = "scripts/my-cognitive-config.json"

# Run maintenance
dream --neural-maintenance -ConfigFile $config
```

### Automated Monitoring
```powershell
# Health check script for CI/CD
$result = dream --health-check -ReportOnly -ConfigFile "scripts/production-config.json"
if ($result.OrphanCount -gt 0) {
    Write-Error "Cognitive architecture has orphaned files"
    exit 1
}
```

### Custom Workflow Integration
```powershell
# Integration with existing workflows
function Invoke-CognitiveMaintenanance {
    param([string]$Environment = "development")

    $configFile = "scripts/configs/$Environment-config.json"
    dream --neural-maintenance -ConfigFile $configFile

    # Process results...
}
```

## 🔍 Troubleshooting Guide

### Common Issues and Solutions

#### 1. **No memory files found**
```
Problem: "Procedural Memory Files: 0, Episodic Memory Files: 0"
```
**Solutions:**
- Check that paths in configuration file match your directory structure
- Verify file extensions match the configured patterns (*.instructions.md, *.prompt.md)
- Ensure the PowerShell script is run from the correct working directory
- Verify file permissions allow reading the directories

#### 2. **High orphan count**
```
Problem: "❌ Orphan detected: filename.md" (multiple files)
```
**Solutions:**
- Review synapse patterns in your configuration file
- Check if core memory files reference the orphaned files
- Add missing references to global_memory_files or core_memory_files
- Verify embedded synapse notation is correctly formatted in files

#### 3. **Low synaptic connections (< 100)**
```
Problem: "Network Health Status: NEEDS_ATTENTION"
```
**Solutions:**
- Increase embedded synapse usage within memory files
- Add more cross-references between related files
- Review and strengthen synapse notation patterns
- Consider consolidating very small, related files

#### 4. **Configuration file errors**
```
Problem: "⚠️ Warning: Could not load config file. Using defaults."
```
**Solutions:**
- Validate JSON syntax in configuration file
- Check file path is correct relative to script location
- Ensure all required fields are present (see schema below)
- Test with cognitive-config-template.json first

#### 5. **Permission denied errors**
```
Problem: "⚠️ Warning: Could not access some memory directories"
```
**Solutions:**
- Run PowerShell as Administrator if needed
- Check file and directory permissions
- Verify network drive access if using remote paths
- Ensure antivirus isn't blocking file access

### Debug Mode Usage
```powershell
# Enable detailed debugging for specific files
dream --full-scan -DetailedOutput -ConfigFile "debug-config.json"
```

Add debug patterns to your configuration:
```json
{
  "debug_patterns": ["*critical*", "*core*", "*your-important-files*"]
}
```

### Health Score Interpretation

| Score | Orphans | Connections | Action Required |
|-------|---------|-------------|-----------------|
| **EXCELLENT** | 0 | 200+ | ✅ Routine maintenance only |
| **GOOD** | ≤2 | 150+ | ✅ Monitor and maintain |
| **FAIR** | ≤5 | 100+ | ⚠️ Address orphans soon |
| **NEEDS_ATTENTION** | >5 or <100 | Variable | 🚨 Immediate action required |

### Emergency Recovery
If your cognitive architecture is severely damaged:
```powershell
# Step 1: Assess the damage
dream --full-scan -ReportOnly -DetailedOutput

# Step 2: Emergency repair sequence
dream --emergency-repair

# Step 3: Validate recovery
dream --health-check
```

## 🌟 Advanced Features

### Lucid Dream Protocol
AI-enhanced optimization that detects improvement opportunities and provides recommendations for cognitive architecture enhancement.

### Emergency Repair
Multi-stage repair sequence for critical network failures:
1. Full architecture scan
2. Synaptic repair
3. Network optimization
4. Validation check

### Custom Maintenance Activities
Extend the system by adding custom maintenance functions to the automated maintenance engine.

## 📝 License

This cognitive architecture maintenance system is designed to be generic and adaptable to various AI cognitive architectures. Modify and extend as needed for your specific implementation.

---

*Neural Dream State Automation - Enabling automated cognitive architecture maintenance for AI systems*
