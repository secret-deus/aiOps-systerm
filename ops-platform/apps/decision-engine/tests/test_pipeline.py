"""Tests for the decision engine pipeline."""

from decision_engine.pipeline import DecisionEngine


def test_pipeline_evaluate() -> None:
    engine = DecisionEngine()
    result = engine.evaluate({"foo": "bar"})
    assert result["action"] == "success"
    assert result["context"] == {"foo": "bar"}
