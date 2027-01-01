---
title: "Create Dangerously"
lede: "First step on the journey of creative rebellion."
author: "Victoria B. Sagady"
image: /assets/img/blog/create_dangerously.webp
image_alt: "Painting by Eugène Delacroix - Le 28 Juillet. La Liberté guidant le peuple"
---

Eighteen years ago, in a dark subterranean office, I was creating a cue-list-based interface for Watchout 2 using Medialon (at the time, WO2 had no reliable show control options). It sounds incredibly quaint by today's media server standards, but it was one of the first moments when I experienced frustration as an artist with technology "borrowed" for live theatre. Neither of these products was intended to be used this way, but with classic theatre ingenuity, I was making it work.

Over the subsequent years, I went from regional video design gigs, back before there was a union or a degree for it, to opening shows on Broadway. While the media servers and budgets changed, the frustrations remained. There were improvements with integrations like MIDI Show Control (MSC), Art-Net, and Open Sound Control (OSC), and the speed and power increased, but the interfaces and workflows still felt foreign to me as an artist in live theatre. I believe it is a symptom of how theatre adopts technology and how little market share it holds, something that to this day remains a difficult barrier to overcome.

Media servers have typically been designed for other industries or applications, without the organic nature of live theatre and all of its quirks in mind. Because of this, their workflows and interfaces can feel built for engineers and technicians rather than artists and designers. The price of the software, and in some cases the hardware it must run on, puts a barrier between these tools and many artists and productions. So little is made specifically for live theatre, as even at its highest commercial budgets, it cannot compete with the resources behind corporate trade shows, concert tours, or television and film. Instead, we've managed to make other people's software work for us, but none of it is ideal.

## Now What?

Free and affordable tools do exist, and they matter. Without them, many artists would have nothing at all. Their creators have opened the door to projection for many people, and that is something to build on. Yet the most reliable and capable tools, each built with its own niche in mind, are still out of reach for many artists, and everyone deserves access to them.

What about LLM-generated software? These new tools for democratized development are exciting, but fully agentic development often produces code that human developers may struggle to debug and maintain. That code may be fine for LLMs to work with, but when there's a problem and the LLM is out of reach, whether from cost or an outage, someone still has to be able to go into the code, know what it does, find the problem, and solve it for the client. At the end of the day, someone is accountable, and when the show crashes, you can't shrug, point at the LLM, and say it's not your fault. In live entertainment, it is imperative that the software and hardware behind the show be predictable, faithfully reproducing the design night after night.

It's easy to talk about the problems, but what is the solution? Even in the last ten years, the tools available for development have come a long way: programming languages like Rust, modern graphics libraries like Vulkan or wgpu, advances in hardware, and LLMs that can accelerate research and development when used responsibly. We now carry powerful GPUs in our pockets inside our smartphones, capable of rendering content that media servers once struggled with. All of this points to improved access, and to a distributed system that can take advantage of the various pieces of hardware the average person already has available.

I believe we need a solution that can be used everywhere by everyone, from the first flicker of an idea on a bedroom wall to opening night in a sold-out stadium with the whole world watching.

The software should:

- Be free and open source so all can benefit.
- Use a model of distributed concerns so it can run on a laptop or an array of high-end servers, supporting the needs of the artist and the production.
- Offer artists different ways to express their creativity, with complex technical control in layers to peel back like an onion.
- Be built for accessibility in all its forms from moment zero.

The result would be an ecosystem of products that can be added and removed as desired to suit the show or event.

| Program | Purpose                                                                                                                                                                        |
| ------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| FABLE   | Central show server that acts as a source of truth and coordinates the rest of the ecosystem.                                                                                  |
| LOOM    | The interface used to program and run shows on FABLE.                                                                                                                          |
| DREAM   | Pre-visualization and preview of the 3D stage environment.                                                                                                                     |
| LANTERN | A render node that produces the visual output routed to displays, projectors, LED walls, or streams.                                                                           |
| CHORUS  | Audio rendering and output.                                                                                                                                                    |
| KILN    | Transcoding and versioning server for media optimization, import, and tracking.                                                                                                |
| MARGIN  | Note-taking integrated with FABLE and LOOM. Share notes with directors, stage managers, the design team, and your programmers, all with metadata for cues, times, and details. |

## First Steps

- Lay the foundation with accessibility support, including keyboard navigation, screen reader support, adjustable contrast and text size, and internationalization (i18n).
- Establish the basic data structures for shows, cue lists, and cues, along with how that data is saved and recalled.
- Connect FABLE, LOOM, and LANTERN so they all provide consistent representations of the show.
- Experiment with LOOM UI options and get them into the hands of artists early for their feedback.
- Build in the open, and seek expert feedback from end users with disabilities or other barriers to access.

[Learn More & Get Involved](https://www.github.com/misrule-org/misrule){: .mr-btn .mr-btn-dart}

---

_This post was written by the author with minor spelling, grammar and editing assistance from Claude Sonnet 5.6_
