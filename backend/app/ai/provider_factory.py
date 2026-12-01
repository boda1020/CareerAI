import logging
from app.ai.provider_interface import AIProviderInterface
from app.ai.providers.openai_provider import OpenAIProvider

logger = logging.getLogger(__name__)

class AIProviderFactory:
    _instance: AIProviderInterface = None

    @classmethod
    def get_provider(cls, provider_type: str = "openai") -> AIProviderInterface:
        """
        Returns a singleton instance of the requested AI provider.
        Currently supports 'openai'.
        """
        if cls._instance is None:
            if provider_type.lower() == "openai":
                logger.info("Initializing OpenAI provider")
                cls._instance = OpenAIProvider()
            else:
                raise ValueError(f"Unsupported AI provider type: {provider_type}")

        return cls._instance
