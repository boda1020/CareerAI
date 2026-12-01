import fitz  # PyMuPDF
import logging
import io

logger = logging.getLogger(__name__)

class CVTextExtractor:
    @staticmethod
    def extract_text_from_pdf(pdf_content: bytes) -> str:
        """
        Extracts plain text from a PDF file content.
        """
        try:
            text = ""
            # Open PDF from bytes
            with fitz.open(stream=pdf_content, filetype="pdf") as doc:
                for page in doc:
                    text += page.get_text()

            if not text.strip():
                logger.warning("Extracted text is empty. PDF might be image-based or protected.")

            return text
        except Exception as e:
            logger.error(f"Error extracting text from PDF: {e}")
            raise Exception(f"Failed to extract text from CV: {str(e)}")

    @staticmethod
    def extract_metadata(pdf_content: bytes) -> dict:
        """
        Extracts metadata from the PDF.
        """
        try:
            with fitz.open(stream=pdf_content, filetype="pdf") as doc:
                return doc.metadata
        except Exception as e:
            logger.error(f"Error extracting metadata: {e}")
            return {}
