from models.kb_models import ExtractionResult
from pydantic_ai import Agent
from dotenv import load_dotenv
import asyncio

load_dotenv()

async def main():
    agent = Agent(model="mistral:mistral-small-latest", instructions="You make puns about anime")
    result = await agent.run(user_prompt="I like one piece")
    print(result.response)


if __name__ == "__main__":
    asyncio.run(main())