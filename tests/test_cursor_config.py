#!/usr/bin/env python3
"""
Test Cursor Configuration Files

This module tests the validity and completeness of Cursor configuration files.
"""

import json
import os
import unittest
from pathlib import Path


class TestCursorConfig(unittest.TestCase):
    """Test cases for Cursor configuration."""
    
    @classmethod
    def setUpClass(cls):
        """Set up test fixtures."""
        cls.config_dir = Path(__file__).parent.parent
        cls.cursor_dir = cls.config_dir / "cursor"
    
    def test_settings_json_exists(self):
        """Test that settings.json exists."""
        settings_path = self.cursor_dir / "settings.json"
        self.assertTrue(settings_path.exists(), "settings.json should exist")
    
    def test_settings_json_valid(self):
        """Test that settings.json is valid JSON."""
        settings_path = self.cursor_dir / "settings.json"
        with open(settings_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        self.assertIsInstance(data, dict)
    
    def test_settings_has_ai_config(self):
        """Test that settings.json has AI configuration."""
        settings_path = self.cursor_dir / "settings.json"
        with open(settings_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        
        ai_fields = [
            "cursor.ai.model",
            "cursor.ai.autoComplete",
            "cursor.ai.inlineChat"
        ]
        
        for field in ai_fields:
            self.assertIn(field, data, f"Missing AI config field: {field}")
    
    def test_keybindings_json_valid(self):
        """Test that keybindings.json is valid JSON."""
        keybindings_path = self.cursor_dir / "keybindings.json"
        with open(keybindings_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        self.assertIsInstance(data, list)
    
    def test_keybindings_has_ai_shortcuts(self):
        """Test that keybindings.json has AI-related shortcuts."""
        keybindings_path = self.cursor_dir / "keybindings.json"
        with open(keybindings_path, 'r', encoding='utf-8') as f:
            data = json.load(f)
        
        ai_commands = [
            "cursor.ai.chat",
            "cursor.ai.inlineChat"
        ]
        
        commands = [kb.get("command") for kb in data]
        
        for cmd in ai_commands:
            self.assertIn(cmd, commands, f"Missing AI command: {cmd}")


if __name__ == "__main__":
    unittest.main()
