"use client";

import { useEffect, useRef, useState } from "react";

type SpeechResult = { isFinal: boolean; length: number; [index: number]: { transcript: string } };
type SpeechEvent = { resultIndex: number; results: ArrayLike<SpeechResult> };
type SpeechErrorEvent = { error: string };
type BrowserSpeechRecognition = {
  lang: string;
  interimResults: boolean;
  continuous: boolean;
  onresult: ((event: SpeechEvent) => void) | null;
  onerror: ((event: SpeechErrorEvent) => void) | null;
  onend: (() => void) | null;
  start: () => void;
  stop: () => void;
  abort: () => void;
};
type SpeechRecognitionConstructor = new () => BrowserSpeechRecognition;
type SpeechWindow = Window & {
  SpeechRecognition?: SpeechRecognitionConstructor;
  webkitSpeechRecognition?: SpeechRecognitionConstructor;
};

export default function SpeechRecognitionControl({
  onTranscript,
}: {
  onTranscript: (transcript: string) => void;
}) {
  const [supported, setSupported] = useState<boolean | null>(null);
  const [listening, setListening] = useState(false);
  const [interimTranscript, setInterimTranscript] = useState("");
  const [error, setError] = useState("");
  const recognitionRef = useRef<BrowserSpeechRecognition | null>(null);
  const finalTranscriptRef = useRef("");
  const onTranscriptRef = useRef(onTranscript);
  onTranscriptRef.current = onTranscript;

  useEffect(() => {
    const speechWindow = window as SpeechWindow;
    setSupported(Boolean(speechWindow.SpeechRecognition || speechWindow.webkitSpeechRecognition));
    return () => {
      if (recognitionRef.current) {
        recognitionRef.current.onend = null;
        recognitionRef.current.onerror = null;
        recognitionRef.current.onresult = null;
        recognitionRef.current.abort();
      }
    };
  }, []);

  function toggleListening() {
    if (listening) {
      recognitionRef.current?.stop();
      return;
    }

    const speechWindow = window as SpeechWindow;
    const Recognition = speechWindow.SpeechRecognition ?? speechWindow.webkitSpeechRecognition;
    if (!Recognition) {
      setSupported(false);
      return;
    }

    const recognition = new Recognition();
    recognition.lang = "en-US";
    recognition.interimResults = true;
    recognition.continuous = true;
    recognition.onresult = (event) => {
      let finalText = "";
      let interimText = "";
      for (let index = event.resultIndex; index < event.results.length; index += 1) {
        const result = event.results[index];
        if (result.isFinal) finalText += result[0].transcript;
        else interimText += result[0].transcript;
      }
      if (finalText) finalTranscriptRef.current += finalText;
      setInterimTranscript(`${finalTranscriptRef.current}${interimText}`.trim());
    };
    recognition.onerror = (event) => {
      setError(event.error === "not-allowed"
        ? "Bạn chưa cấp quyền sử dụng micrô. Hãy cho phép truy cập micrô trong cài đặt trình duyệt rồi thử lại."
        : `Nhận dạng giọng nói gặp lỗi (${event.error}). Vui lòng thử lại.`);
      setListening(false);
    };
    recognition.onend = () => {
      const transcript = finalTranscriptRef.current.trim();
      if (transcript) onTranscriptRef.current(transcript);
      setInterimTranscript(transcript);
      setListening(false);
    };

    recognitionRef.current = recognition;
    finalTranscriptRef.current = "";
    setInterimTranscript("");
    setError("");
    setListening(true);
    try {
      recognition.start();
    } catch (startError) {
      setListening(false);
      setError(startError instanceof Error ? `Không thể bắt đầu nhận dạng giọng nói: ${startError.message}` : "Không thể bắt đầu nhận dạng giọng nói.");
    }
  }

  return (
    <div className="mt-3">
      <button
        type="button"
        onClick={toggleListening}
        disabled={supported === false}
        aria-pressed={listening}
        className={`rounded-full px-4 py-2 text-sm font-semibold transition disabled:cursor-not-allowed disabled:opacity-50 ${listening ? "bg-rose-600 text-white hover:bg-rose-700" : "bg-indigo-100 text-indigo-800 hover:bg-indigo-200"}`}
      >
        {listening ? "Dừng ghi âm" : "🎙 Nhấn để nói"}
      </button>
      {supported === false && <p className="mt-2 text-sm text-amber-800">Trình duyệt này không hỗ trợ nhận dạng giọng nói. Hãy thử phiên bản Chrome hoặc Edge mới hơn.</p>}
      {supported && <p className="mt-2 text-xs text-slate-500">Cho phép truy cập micrô khi trình duyệt yêu cầu. Giọng nói có thể được xử lý bởi nhà cung cấp dịch vụ của trình duyệt.</p>}
      {listening && interimTranscript && <p aria-live="polite" className="mt-2 text-sm text-slate-600">Đang nghe: {interimTranscript}</p>}
      {error && <p role="alert" className="mt-2 text-sm text-rose-700">{error}</p>}
    </div>
  );
}
