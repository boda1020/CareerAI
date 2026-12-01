import logging
from typing import Dict, Any, List
from ..integrations.cv_text_extractor import CVTextExtractor
from ..integrations.firebase_storage import FirebaseStorage
from ..ai.provider_factory import AIProviderFactory
from ..schemas.cv import CVExtractionResponse, CVAnalysisResponse

logger = logging.getLogger(__name__)

class CVAnalysisService:
    def __init__(self):
        self.extractor = CVTextExtractor()
        self.ai_provider = AIProviderFactory.get_default_provider()
        self.storage = FirebaseStorage()

    async def analyze_cv(self, file_content: bytes, target_track: str) -> CVAnalysisResponse:
        """
        Extracts text from PDF, uses AI to parse it, and compares it with target track.
        """
        # 1. Extract Text
        raw_text = self.extractor.extract_text_from_pdf(file_content)

        # 2. AI Extraction
        extraction_prompt = f"""
        Extract professional information from the following CV text.
        Return structured data including name, email, skills, experience years, education, and a summary.

        CV TEXT:
        {raw_text[:4000]}
        """

        extracted_data = await self.ai_provider.generate_structured_output(
            prompt=extraction_prompt,
            output_schema=CVExtractionResponse,
            system_instructions="You are an expert HR recruiter and career coach."
        )

        # 3. Analyze against target track (simplified logic for now)
        # In a real scenario, this would use the skill_service or a vector DB
        extraction = CVExtractionResponse(**extracted_data)

        analysis_prompt = f"""
        Analyze the following extracted CV data against the target career track: {target_track}.
        Identify missing critical skills, calculate a readiness score (0-100), and provide 3 actionable recommendations.

        EXTRACTED DATA:
        {extraction.json()}
        """

        analysis_result = await self.ai_provider.generate_text(
            prompt=analysis_prompt,
            system_instructions="Compare skills against industry standards for the specified track."
        )

        # Mapping logic (mocked for brevity in this step)
        # In a real implementation, we'd use generate_structured_output for the whole thing
        return CVAnalysisResponse(
            extraction=extraction,
            missing_skills=["TBD based on track"],
            readiness_score=75,
            recommendations=["Focus on project-based learning", "Update LinkedIn with extracted skills"]
        )

cv_analysis_service = CVAnalysisService()
