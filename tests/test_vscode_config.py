#!/usr/bin/env python3
"""
Test VS Code Configuration Files

This module tests the validity and completeness of VS Code configuration files.
"""

import json
import os
import unittest
from pathlib import Path


class TestVSCodeConfig(unittest.TestCase):
    """Test cases for VS Code configuration."""
    
    @classmethod
    def setUpClass(cls):
        """Set up test fixtures."""
        cls.config_dir = Path(__file__).parent.parent
        cls.vscode_dir = cls.config_dir / "vscode"
    
    def test_settings_json_exists(self):
        """Test that settings.json exists."""
        settings_path = self.vscode_dir / "settings.json"
        self.assertTrue(settings_path.exists(), "settings.json should exist")
    
    def test_settings_json_valid(self):
        """Test that settings.json is valid JSON."""
        settings_path = self.vscode_dir / "settings.json"
        with open(settings_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        self.assertIsInstance(data, dict)
    
    def test_settings_has_required_fields(self):
        """Test that settings.json has required fields."""
        settings_path = self.vscode_dir / "settings.json"
        with open(settings_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        
        required_fields = [
            "editor.formatOnSave",
            "editor.tabSize",
            "files.encoding"
        ]
        
        for field in required_fields:
            self.assertIn(field, data, f"Missing required field: {field}")
    
    def test_keybindings_json_valid(self):
        """Test that keybindings.json is valid JSON."""
        keybindings_path = self.vscode_dir / "keybindings.json"
        with open(keybindings_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        self.assertIsInstance(data, list)
    
    def test_extensions_json_valid(self):
        """Test that extensions.json is valid JSON."""
        extensions_path = self.vscode_dir / "extensions.json"
        with open(extensions_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        
        self.assertIn("recommendations", data)
        self.assertIsInstance(data["recommendations"], list)
    
    def test_snippets_directory_exists(self):
        """Test that snippets directory exists."""
        snippets_dir = self.vscode_dir / "snippets"
        self.assertTrue(snippets_dir.exists(), "snippets directory should exist")
    
    def test_python_snippets_valid(self):
        """Test that python.json snippets are valid."""
        snippets_path = self.vscode_dir / "snippets" / "python.json"
        with open(snippets_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        self.assertIsInstance(data, dict)
    
    def test_javascript_snippets_valid(self):
        """Test that javascript.json snippets are valid."""
        snippets_path = self.vscode_dir / "snippets" / "javascript.json"
        with open(snippets_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        self.assertIsInstance(data, dict)


if __name__ == "__main__":
    unittest.main()
