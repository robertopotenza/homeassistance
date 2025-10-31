#!/usr/bin/env python3
"""
Test Voice Pipeline
Simulates conversation.process service calls for testing
"""

import requests
import json
import sys
from typing import Dict, Any

# Configuration
HA_URL = "http://homeassistant.local:8123"
HA_TOKEN = "YOUR_LONG_LIVED_ACCESS_TOKEN"  # Replace with your token

def test_conversation(text: str, agent_id: str = "conversation.home_assistant") -> Dict[str, Any]:
    """
    Test the conversation.process service
    
    Args:
        text: The text to process
        agent_id: The conversation agent to use
        
    Returns:
        Response from the conversation agent
    """
    url = f"{HA_URL}/api/services/conversation/process"
    headers = {
        "Authorization": f"Bearer {HA_TOKEN}",
        "Content-Type": "application/json"
    }
    
    data = {
        "text": text,
        "agent_id": agent_id
    }
    
    print(f"\n🤖 Testing voice pipeline...")
    print(f"📝 Text: {text}")
    print(f"🎯 Agent: {agent_id}")
    print("-" * 50)
    
    try:
        response = requests.post(url, headers=headers, json=data)
        response.raise_for_status()
        result = response.json()
        
        print(f"✅ Success!")
        print(f"📤 Response: {json.dumps(result, indent=2)}")
        
        return result
        
    except requests.exceptions.RequestException as e:
        print(f"❌ Error: {e}")
        sys.exit(1)

def main():
    """Main test function"""
    
    # Test cases
    test_cases = [
        {
            "text": "What's the weather?",
            "agent_id": "conversation.home_assistant"
        },
        {
            "text": "Turn on the living room lights",
            "agent_id": "conversation.home_assistant"
        },
        {
            "text": "What time is it?",
            "agent_id": "conversation.home_assistant"
        }
    ]
    
    print("\n" + "="*50)
    print("   Voice Pipeline Test Suite")
    print("="*50)
    
    for i, test in enumerate(test_cases, 1):
        print(f"\n[Test {i}/{len(test_cases)}]")
        test_conversation(test["text"], test["agent_id"])
        input("\nPress Enter to continue...")
    
    print("\n✨ All tests completed!")

if __name__ == "__main__":
    # Check for custom text input
    if len(sys.argv) > 1:
        text = " ".join(sys.argv[1:])
        test_conversation(text)
    else:
        main()
