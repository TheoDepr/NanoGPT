"""Tests for main module."""

import pytest

from repo_init.main import main


def test_main():
    """Test main function runs without error."""
    # This is a basic test to ensure main() doesn't crash
    try:
        main()
    except Exception as e:
        pytest.fail(f"main() raised {e} unexpectedly!")


def test_main_import():
    """Test that main can be imported."""
    assert main is not None
    assert callable(main)
