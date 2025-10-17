"""Entrypoint for the decision engine CLI."""

from __future__ import annotations

import logging
from typing import Any

from .pipeline import DecisionEngine

logger = logging.getLogger(__name__)


def main() -> None:
    """Run a smoke task for the decision engine."""
    logging.basicConfig(level=logging.INFO, format="%(asctime)s [%(levelname)s] %(message)s")
    engine = DecisionEngine()
    decision = engine.evaluate({"sample": True})
    logger.info("Decision engine result: %s", decision)


if __name__ == "__main__":
    main()
