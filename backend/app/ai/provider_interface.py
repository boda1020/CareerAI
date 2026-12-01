from abc import ABC, abstractmethod
from typing import Any, Dict, List, Optional

class AIProviderInterface(ABC):
    @abstractmethod
    async def generate_text(
        self,
        prompt: str,
        system_instructions: Optional[str] = None,
        model: Optional[str] = None,
        temperature: float = 0.7,
        max_tokens: int = 2000
    ) -> str:
        """Generates plain text from the AI provider."""
        pass

    @abstractmethod
    async def generate_structured_output(
        self,
        prompt: str,
        output_schema: Any,
        system_instructions: Optional[str] = None,
        model: Optional[str] = None
    ) -> Dict[str, Any]:
        """Generates a structured JSON output based on a Pydantic schema."""
        pass

    @abstractmethod
    async def get_embedding(self, text: str) -> List[float]:
        """Generates embeddings for vector search (useful for semantic matching)."""
        pass
