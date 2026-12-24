"use client";

import { useEffect, useRef, useState } from "react";

type Props = {
  text: string;
  label: string;
  playingLabel: string;
  lang?: string;
  rate?: number;
  disabled?: boolean;
};

let activeSpeechStop: (() => void) | null = null;

export function stopSpeechSynthesis() {
  activeSpeechStop?.();
}

export default function SpeechSynthesisButton({
  text,
  label,
  playingLabel,
  lang = "en-US",
  rate = 0.9,
  disabled = false,
}: Props) {
  const [playing, setPlaying] = useState(false);
  const [error, setError] = useState("");
  const utteranceRef = useRef<SpeechSynthesisUtterance | null>(null);

  useEffect(() => () => {
    if (utteranceRef.current) activeSpeechStop?.();
  }, []);

  function play() {
    if (!("speechSynthesis" in window) || typeof SpeechSynthesisUtterance === "undefined") {
      setError("Audio playback is not supported in this browser.");
      return;
    }

    if (playing) {
      activeSpeechStop?.();
      return;
    }

    activeSpeechStop?.();
    setError("");

    const utterance = new SpeechSynthesisUtterance(text);
    utterance.lang = lang;
    utterance.rate = rate;

    const stopCurrent = () => {
      if (utteranceRef.current !== utterance) return;
      utteranceRef.current = null;
      if (activeSpeechStop === stopCurrent) activeSpeechStop = null;
      utterance.onend = null;
      utterance.onerror = null;
      window.speechSynthesis.cancel();
      setPlaying(false);
    };

    utterance.onend = () => {
      if (utteranceRef.current !== utterance) return;
      utteranceRef.current = null;
      if (activeSpeechStop === stopCurrent) activeSpeechStop = null;
      setPlaying(false);
    };
    utterance.onerror = (event) => {
      if (utteranceRef.current !== utterance) return;
      utteranceRef.current = null;
      if (activeSpeechStop === stopCurrent) activeSpeechStop = null;
      setPlaying(false);
      setError(`Audio playback failed (${event.error}).`);
    };

    utteranceRef.current = utterance;
    activeSpeechStop = stopCurrent;
    setPlaying(true);
    window.speechSynthesis.speak(utterance);
  }

  return (
    <span className="inline-flex flex-col items-start gap-1">
      <button
        type="button"
        onClick={play}
        disabled={disabled}
        aria-pressed={playing}
        className="rounded-full bg-indigo-100 px-3 py-1.5 text-sm font-semibold text-indigo-800 transition hover:bg-indigo-200 disabled:cursor-not-allowed disabled:opacity-50"
      >
        {playing ? playingLabel : label}
      </button>
      {error && <span role="alert" className="text-xs text-rose-700">{error}</span>}
    </span>
  );
}
