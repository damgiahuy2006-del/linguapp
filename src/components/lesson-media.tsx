import Image from "next/image";

export type LessonMediaData = {
  image?: {
    url: string;
    alt: string;
    title: string;
    creator: string;
    license: string;
    license_url: string;
    source_url: string;
  };
  video?: {
    id: string;
    title: string;
    provider: string;
    url: string;
  };
};

export default function LessonMedia({ media }: { media?: LessonMediaData }) {
  if (!media?.image && !media?.video) return null;

  return (
    <section className="mt-7 rounded-3xl border border-slate-200 bg-white p-6 sm:p-8">
      <p className="text-sm font-semibold uppercase tracking-wider text-indigo-700">Part 2</p>
      <h2 className="mt-1 text-2xl font-bold text-slate-900">Explore – Hình ảnh và video</h2>
      <div className="mt-5 grid gap-6 md:grid-cols-2">
        {media.image && (
          <figure>
            <div className="relative aspect-video overflow-hidden rounded-2xl bg-slate-100">
              <Image src={media.image.url} alt={media.image.alt} fill sizes="(max-width: 768px) 100vw, 50vw" className="object-cover" />
            </div>
            <figcaption className="mt-2 text-xs leading-5 text-slate-600">
              {media.image.title} · {media.image.creator} · {media.image.license}
              {" — "}
              <a href={media.image.license_url} target="_blank" rel="noreferrer" className="font-medium text-indigo-700 underline">license</a>
              {" · "}
              <a href={media.image.source_url} target="_blank" rel="noreferrer" className="font-medium text-indigo-700 underline">source</a>
            </figcaption>
          </figure>
        )}
        {media.video && (
          <figure>
            <div className="relative aspect-video overflow-hidden rounded-2xl bg-slate-100">
              <iframe
                src={`https://www.youtube-nocookie.com/embed/${encodeURIComponent(media.video.id)}`}
                title={media.video.title}
                className="absolute inset-0 size-full"
                allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture"
                referrerPolicy="strict-origin-when-cross-origin"
                allowFullScreen
              />
            </div>
            <figcaption className="mt-2 text-xs leading-5 text-slate-600">
              {media.video.title} · {media.video.provider} ·{" "}
              <a href={media.video.url} target="_blank" rel="noreferrer" className="font-medium text-indigo-700 underline">Watch on YouTube</a>
            </figcaption>
          </figure>
        )}
      </div>
    </section>
  );
}
