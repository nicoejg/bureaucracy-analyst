from llama_cloud import AsyncLlamaCloud
import asyncio
from loguru import logger
from dotenv import load_dotenv

load_dotenv()


async def main():
    client = AsyncLlamaCloud()

    file = await client.files.create(file="./gesetzes-texte/GewO.pdf", purpose="parse")
    logger.info("Uploaded File")
    result = await client.parsing.parse(
        file_id=file.id,
        tier="agentic",
        version="latest",
        expand=["markdown_full"],
        processing_options={"ocr_parameters": {"languages": ["de"]}},
    )
    logger.info("Parsed Legal Text")
    with open("./gesetzes-texte/parsed/GewO.md", mode="w", encoding="utf-8") as f:
        f.write(result.markdown_full)
    logger.info("Wrote Legal Text to Markdown File")


asyncio.run(main())
