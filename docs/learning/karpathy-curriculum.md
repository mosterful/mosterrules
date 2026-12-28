# Karpathy curriculum

Source: Annatar.md (@AnnatarXBT), https://x.com/AnnatarXBT/status/2129115807783297267, posted 2026-12-05 (07:29 UTC), captured 2026-12-05.

> Karpathy's GitHub is a free AI degree, and the order you go through the repos matters more than any single one
>
> 7 repos, 306,741 stars, from backprop to agents that run research all night:
>
> 1. micrograd - how a neural net learns, in roughly 100 lines of Python
> 2. nn-zero-to-hero - his lecture notebooks, from a single neuron to GPT
> 3. minbpe - how text becomes tokens
> 4. nanoGPT - train and fine-tune a GPT of your own
> 5. llm.c - the same training in raw C and CUDA
> 6. nanochat - a full chat model (GPT-2 level training cost ~$43,000 in 2019, here about $48)
> 7. autoresearch - an agent edits the training code, trains for 5 minutes, keeps whatever improved and repeats all night
>
> the person who has trained one GPT from scratch is usually the one who gets handed the AI project at work
>
> how to design the harness that turns a model into a worker you can leave alone is below:

The post quotes Yarchi (@undefinedKi), an X Article titled "How to Design an Agent Harness: six decisions that turn a model into a worker you can leave alone", https://x.com/undefinedKi/status/2088611136027361368.

The post includes a 24-second video of the curriculum.

## Order

1. [micrograd](https://github.com/karpathy/micrograd) - how a neural net learns, in roughly 100 lines of Python
2. [nn-zero-to-hero](https://github.com/karpathy/nn-zero-to-hero) - his lecture notebooks, from a single neuron to GPT
3. [minbpe](https://github.com/karpathy/minbpe) - how text becomes tokens
4. [nanoGPT](https://github.com/karpathy/nanoGPT) - train and fine-tune a GPT of your own
5. [llm.c](https://github.com/karpathy/llm.c) - the same training in raw C and CUDA
6. [nanochat](https://github.com/karpathy/nanochat) - a full chat model (GPT-2 level training cost ~$43,000 in 2019, here about $48)
7. [autoresearch](https://github.com/karpathy/autoresearch) - an agent edits the training code, trains for 5 minutes, keeps whatever improved and repeats all night

## Stars

306,741 as claimed in the post.

`stargazers_count` from the GitHub API, as of 2026-12-05:

| Repo            | Stars   |
| --------------- | ------- |
| micrograd       | 19,273  |
| nn-zero-to-hero | 26,182  |
| minbpe          | 11,112  |
| nanoGPT         | 65,370  |
| llm.c           | 31,623  |
| nanochat        | 61,116  |
| autoresearch    | 101,392 |
| Sum             | 316,068 |

## Takeaways

- The order you go through the repos matters more than any single one.
- It goes from how a neural net learns, through lecture notebooks and how text becomes tokens, to training a GPT and the same training in C and CUDA, to a full chat model, to an agent that edits the training code and repeats all night.
- The person who has trained one GPT from scratch is usually the one who gets handed the AI project at work.
