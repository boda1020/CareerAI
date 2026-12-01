import json
import logging
from typing import Any, Dict, List, Optional
from openai import AsyncOpenAI
from app.ai.provider_interface import AIProviderInterface
from app.core.config import settings

logger = logging.getLogger(__name__)

class OpenAIProvider(AIProviderInterface):
    def __init__(self):
        if not settings.OPENAI_API_KEY:
            logger.warning("OPENAI_API_KEY is not set in settings.")
        self.client = AsyncOpenAI(api_key=settings.OPENAI_API_KEY)
        self.default_model = "gpt-4-turbo-preview"

    async def generate_text(
        self,
        prompt: str,
        system_instructions: Optional[str] = None,
        model: Optional[str] = None,
        temperature: float = 0.7,
        max_tokens: int = 2000
    ) -> str:
        try:
            messages = []
            if system_instructions:
                messages.append({"role": "system", "content": system_instructions})
            messages.append({"role": "user", "content": prompt})

            response = await self.client.chat.completions.create(
                model=model or self.default_model,
                messages=messages,
                temperature=temperature,
                max_tokens=max_tokens
            )
            return response.choices[0].message.content or ""
        except Exception as e:
            logger.error(f"OpenAI generate_text error: {e}")
            raise Exception(f"AI Generation failed: {str(e)}")

    async def generate_structured_output(
        self,
        prompt: str,
        output_schema: Any,
        system_instructions: Optional[str] = None,
        model: Optional[str] = None
    ) -> Dict[str, Any]:
        """
        Uses OpenAI's JSON mode to ensure structured output.
        """
        try:
            messages = []
            if system_instructions:
                messages.append({"role": "system", "content": system_instructions})

            # Append schema instructions to prompt
            full_prompt = f"{prompt}\n\nReturn the result ONLY as a JSON object that matches this structure: {output_schema.model_json_schema()}"
            messages.append({"role": "user", "content": full_prompt})

            response = await self.client.chat.completions.create(
                model=model or self.default_model,
                messages=messages,
                response_format={"type": "json_object"},
                temperature=0.2 # Lower temperature for better structure adherence
            )

            content = response.choices[0].message.content
            return json.loads(content) if content else {}
        except Exception as e:
            logger.error(f"OpenAI structured output error: {e}")
            raise Exception(f"AI Structured Generation failed: {str(e)}")

    async def get_embedding(self, text: str) -> List[float]:
        try:
            response = await self.client.embeddings.create(
                input=text,
                model="text-embedding-3-small"
            )
            return response.data[0].embedding
        except Exception as e:
            logger.error(f"OpenAI embedding error: {e}")
            return []
