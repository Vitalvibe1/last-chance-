"""
CrewAI multi-agent example.
Uses local Ollama models + NVIDIA cloud models.

Run:
  pip install crewai crewai-tools
  python agents/crew_example.py
"""

import os
from crewai import Agent, Task, Crew, Process

# ── Model config ──────────────────────────────────────────────────────────────
# Use local Ollama model (free, no API key needed)
LOCAL_MODEL = "ollama/llama3.2:3b"

# Use NVIDIA cloud model (requires NVIDIA_API_KEY in .env)
# CLOUD_MODEL = "nvidia_nim/meta/llama-3.1-70b-instruct"

# ── Agents ────────────────────────────────────────────────────────────────────
researcher = Agent(
    role="Research Analyst",
    goal="Research topics thoroughly and gather key facts",
    backstory="You are an expert researcher who finds accurate, relevant information.",
    llm=LOCAL_MODEL,
    verbose=True,
)

writer = Agent(
    role="Content Writer",
    goal="Write clear, engaging content based on research",
    backstory="You are a skilled writer who turns research into readable reports.",
    llm=LOCAL_MODEL,
    verbose=True,
)

# ── Tasks ─────────────────────────────────────────────────────────────────────
research_task = Task(
    description="Research the latest advancements in local AI models for 2025.",
    expected_output="A bullet-point summary of the top 5 local AI models and their capabilities.",
    agent=researcher,
)

write_task = Task(
    description="Using the research, write a short blog post about local AI models.",
    expected_output="A 200-word blog post suitable for a tech audience.",
    agent=writer,
    context=[research_task],
)

# ── Crew ──────────────────────────────────────────────────────────────────────
crew = Crew(
    agents=[researcher, writer],
    tasks=[research_task, write_task],
    process=Process.sequential,
    verbose=True,
)

if __name__ == "__main__":
    result = crew.kickoff()
    print("\n" + "=" * 60)
    print("FINAL OUTPUT:")
    print("=" * 60)
    print(result)
