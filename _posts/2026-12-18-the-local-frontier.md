---
layout: post
title: The Local Frontier
categories:
  - llm
  - local
  - ai
date: "2026-12-18 13:05:39 -0500"
---

If you look at posts on [X](https://x.com), folks will show a comparison of a new model released in the [AA Intelligence Index](https://artificialanalysis.ai/evaluations/artificial-analysis-intelligence-index). When you see it, typically, folks feel what you can run locally is way behind the frontier (which, eh, probably true):

![Frontier models at max reasoning compared with local models]({{ "/assets/images/local-frontier-max-annotated.png" | relative_url }})

The only local models I currently have displayed are [NemoChonk Nano (Mistral 5 Nano)](https://huggingface.co/mistralai/NemoChonk-Nano-95B-A7B-Preview), [Qwen4 35B A3B](https://huggingface.co/Qwen/Qwen4-35B-A3B), and [Inkling 2 Mini](https://huggingface.co/thinkingmachines/Inkling-2-Mini). These are models I can run locally (and questionably reasonably) on my M4 Max 128GB Laptop, and on a RTX 5060 Ti 16GB using [basalt](https://basaltllm.com).

In the image above, it looks like our local models are just plain bad (except compared to Luna/Haiku). But this is when we're trying to compare with "pushing the Frontier."

Realistically, at least for me, I run cloud models at their default/Medium reasoning levels. Now, let's look at the charts with the Frontier models at medium reasoning, compared to the "max" of what we can run locally (this might seem unfair... but eh, we're trying to be somewhat realistic on how willing we are to push locally to get something we'd typically run with a subscription):

![Frontier models at medium reasoning compared with local models]({{ "/assets/images/local-frontier-medium-annotated.png" | relative_url }})

Now, I feel this looks way more promising. All of a sudden, we see NemoChonk Nano at the levels of Terra, Grok 4.7, _almost_ Hydrogen, and above Sonnet 5.5. We also see Qwen4 landing between Haiku and Sonnet. Inkling 2 Mini between Luna and Haiku.

AA is not an accurate representation for how the models will feel. If you follow benchmarks, you know models can be benchmaxxed and perform pretty poorly in the real world. Each model also responds differently to **your** prompting style, which is where everyone will have a different take on the same model based on how it performs for them.

Now! It may be tempting to try running local models to save money, but realistically, it does not. You will not run these as fast as a cloud provider can, so you're getting a slower (and worse) experience which also eats up your time too. Your time is money, and the longer it takes you to get something done, the more it costs you. Also, you are not running multi-agent workflows with local models in a reasonable amount of time, so if you're interested in swarms/subagents/multiple sessions... It's just not realistically happening on local hardware. I think some folks convince themselves they'll run enough tokens through to make money back on the hardware... but probably not.

If you're working 1-on-1 with Qwen4... now that's a reasonable ask, maybe with some subagents here/there. NemoChonk so far is really smart, but insanely slow compared to Qwen4. Qwen4 _feels_ comparable to cloud model speeds (until compaction 🪗).

Now... Why am I arguing against local models and excitedly talking about them 🤔?

Personally, I think they're wicked cool. Running things comparable to the Frontier (of last year... months ago?) on a laptop just seems magical. There's also some sense of freedom and privacy being in full control of your models and harness. Basalt also makes it so a lot of people (with decent gaming rigs) can run Qwen4 reasonably well. I have friends who cannot/will not spend money on cloud providers, but are interested in running models locally, and I just feel a lot of folks got rug pulled when almost everyone stopped having a free tier for coding agents.

For me... I'm leaving Microsoft 🤣, so I'm trying to find ways to get my token fix while minimizing costs (ain't no way I'm paying $200 a month for my own tokens...). I'm currently looking at the [opencode go $10](<https://opencode.ai/console/go>) + local models + possibly a $20 [ChatGPT Sub](https://chatgpt.com/pricing/) or [Claude Pro](https://claude.com/pricing)... or possibly just the opencode go $40. This might seem odd for a former Microsoft employee 🤣... But my pretend retirement might need to stretch and I still need to build... and daycare ain't cheap (this is the main reason 😅).
