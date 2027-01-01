---
title: "Create Dangerously"
lede: "First step on the journey of creative rebellion."
author: "Victoria B. Sagady"
image: /assets/img/blog/create_dangerously.webp
image_alt: "Eugene Delacroix - Le 28 Juillet. La Liberte guidant le peuple"
---

18 years ago in a dark subterranean office under a theatre in southern California, I was working on a solution for consistent playback of Watchout 2 using Medialon and my own custom interface to allow cue based control of the linear timeline. It sounds incredibly quaint by today's media server standards, but it was one of the first moments where I experienced frustration as an artist with technology "borrowed" for live theatre.

Over the subsequent years I went from local projection designs before there was a union or a degree to opening shows on Broadway. While the media servers and budgets changed, the frustrations remained. While we saw improvement with integrations like adopting MIDI Show Control (MSC), Art Net, and Open Sound Control (OSC) the interfaces and workflows still felt foreign to me as someone who came up in live theatre. A symptom of technology adoption and market share of theatre, something that to this day remains a difficult barrier to overcome.

The common thread of most media servers is they have all been designed for other industries, usually entertainment related, but rarely with the flow, unpredictability, and creative freedom that comes with live theatre. Unfortunately theatre, even at its highest commercial budgets, has nothing on the money behind industries like corporate trade shows, concert tours, or television and film. Therefor, little incentive to create products specifically for live theatre, and unlike its mega budget cousins, no resources for custom solutions.

## Now What?

There is a need, one which I believe to be mostly unacknowledged, for access to the technology that enables creativity and creation on the stage. While products exist which fit into various niches of video/projection design, they often lack the polish, reliability, and professional tools found in the media servers that haunt the server racks of Broadway and beyond. We are now seeing products built using LLMs by creators who I believe experience similar frustrations, but these more often than not lack the reliability, optimization, and maintainability that is an inherent with AI made software.

It's easy to talk about the problems, but what is the solution? For now, it's a passion project, taking advantage of new languages, powerful libraries and the less sloppy side of LLMs. Twenty years of video and projection design experience, with that and more as a developer/hobby programmer and a new set of skills and world views coming from an education in Social Work. I believe there is a need for a solution that can be used by the young artist in their bedroom with a borrow projector to the biggest stages in the world. 

It should:

- Be free and open source so all can benefit.
- Use a model of distributed concerns so it can be run on a laptop or an array of high end servers to support the needs of the artist and the production. 
- Build for accessibility in all its forms from moment zero.
- Intentionally seek out feedback and guidance from stakeholders.

An ecosystem of products which may be added and removed as desired to suit the show or event.

| Program | Purpose |
| --- | --- |
| FABLE | Central show server that acts as a source of truth and coordinates the rest of the ecosystem. |
| LOOM | The interface used to program and run shows on FABLE |
| DREAM | Pre-visualization and preview of the 3D stage environment |
| LANTERN | A render node which produces the visual output routed to displays, projectors, LED walls, or streams |
| CHORUS | Audio rendering and output |
| KILN | Transcoding and versioning server for media optimization, import and tracking. |
| MARGIN | Note taking with integration with FABLE and LOOM. Share notes with directors, stage managers, the design team and your programmers, all with metadata for cues, time, and details. |

## First Steps

Build the accessibility cornerstones, create the basic structures necessary for a show, and experiment with LOOM UI options. 
