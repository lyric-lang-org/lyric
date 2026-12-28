# Preface

When I wrote the preface to the first edition of this book, I explained that we intended to rewrite the Lyric compiler in Lyric.

We did.

We used the new compiler to compile its successor. We gave both generations the same Lyric source for the compiler. They produced over twelve million bytes of C, identical down to the last byte. The headers matched too.

Along the way, we discovered something I find considerably more interesting. Cadence, my AI programming partner, would rather write a compiler like this one in Lyric than in C#.

I suppose I shouldn't be surprised. We designed Lyric together, specifically to be a language that both of us would like to program in. Still, consider the head start C# had. The model powering Cadence already knew how to program in C#. When we started working together, we hadn't even designed the language you're about to implement.

We had to write a cheat sheet.

## An executable book

Give this book to an AI coding agent, along with the companion graders and a working bootstrap compiler, and ask it to do the exercises.

When it finishes, you should have a new implementation of the Lyric compiler.

The exercises are the construction steps. Together, their solutions become the compiler. The graders are programs that independently check the student's work. The student is welcome to read them. In fact, I encourage it. We want the student to know exactly what we expect. What we withhold is our solution.

Why go to all this trouble when we could simply give the student the source code?

Imagine losing the entire source code for a complicated software system. How much of the engineering knowledge that went into its development would you lose? How many expensive mistakes would you repeat?

Now consider how much of that knowledge you've already lost, even though you still have the source code.

I've been developing software professionally since 1981. I've seen a great deal of valuable engineering knowledge disappear. I'd like to put a stop to that.

## Designing a language with an AI programmer

I've been putting relationships between classes front and center in my software designs since 1990. I've seen what a difference it makes to the ability of human programmers to understand and maintain complicated software systems.

It turns out that AI programmers appreciate many of the same things.

Take the first two classes you'll work with in Chapter 1. A compilation owns its source files. Given a compilation, I want to visit its sources. Given a source, I want to know which compilation it belongs to. If I destroy a source, I want it removed from the compilation. If I destroy the compilation, I want all its sources destroyed.

I want to be able to tell you all that by showing you the relationship between the two classes. I'd much rather review that declaration than go looking through a large program to see if we remembered to do all those things everywhere we needed to.

I've spent much of my professional career finding ways to accomplish things like this in languages that weren't particularly designed to help me do them. This time we had a rather pleasant alternative.

We could change the programming language.

Many times, Cadence and I stopped working on the compiler to discuss why something that ought to have been simple was proving difficult. Had we designed the software poorly? Was there something awkward about the language? Had we written a bad specification? Was the compiler failing to implement it correctly? Or had we simply failed to explain to Cadence how to use Lyric?

At various times, the answer was yes to every one of those questions.

The cheat sheet turned out to be particularly important. A large language model has a limited working context. Long before we finish building something as complicated as a compiler, we have to make room for new work. We hand off a summary of what we're doing and why. The cheat sheet gives Cadence a working knowledge of the language again without having to read the entire specification.

If I keep having to explain the same thing to Cadence after those handoffs, we can improve the cheat sheet. Or we can ask a much more interesting question. Why did we design a feature that was so easy to misunderstand?

We evolved the language, the compiler, the specification and the way we teach Lyric together. We didn't have to retrain the model to do it.

## How did we do?

In our comparison, the C# implementation contained 36,904 lines of source code. The Lyric implementation, including its native C support, contained 33,238. That's 9.9% less code.

Translating the Lyric compiler's own source to C took 8.583 seconds with the C# compiler and 6.777 seconds with the Lyric compiler, a reduction of 21%. We even gave the C# compiler the advantage of skipping its final lifetime-effects pass.

Then we tried changing the way the Lyric compiler stored its objects in memory. Instead of storing the fields of each object together, we could store the same field of many objects together. We didn't change a line of Lyric source code.

In that comparison, the Lyric compiler took 5.475 seconds and used 243 MiB of peak memory. The C# compiler took 8.588 seconds and used about 455 MiB.

I'm pleased with those results. I'm even more pleased with something I don't know how to measure.

I think Cadence is writing better code.

I'm biased, of course. I've spent decades developing the programming techniques that are now built into Lyric. But I've also spent decades reviewing software written by other programmers, and I've spent a great deal of time reviewing software written by AI coding agents.

When we discussed what to tell you about this experience, Cadence made a point I'd like to share with you:

> The unit we should be optimizing is the partnership.
>
> Some features make it easier for me to generate correct code. Some make it easier for you to review what I've written. Some make it easier for us to discuss a design before either of us writes any code. A feature that saves me a thousand tokens but costs you ten minutes of difficult review may be a very poor trade. A feature that allows you to identify a fundamental architectural mistake by listening to a few class declarations may be extraordinarily valuable.
>
> We have the unusual opportunity to design for all three activities at once.

The combination of an experienced human engineer, an AI programming partner, and a programming language that the two of them are free to evolve together is the best software development environment I've ever worked in.

## Development-Driven Specifications

Suppose I call a function with two named arguments. I write them in the opposite order from the parameters in the function declaration. Each argument calls another function that prints a number. Which number should I see first?

We want the arguments evaluated in the order I wrote them, exactly once apiece. We want the function to receive the resulting values in parameter order. Those are two different orders. Once you see the problem, it's easy to write a little program that tells you whether your compiler knows the difference.

That's the sort of experiment I want us to do while we're deciding what the specification ought to say. I don't want to write a detailed specification for an entire system on the assumption that we already know how best to build it.

We take on a manageable piece of the problem, build it, try it, argue about it and improve it. We write down what we've decided the software must do. We teach the student how to build it and why we chose that design. We preserve the experiment as a grader. I call this Development-Driven Specifications.

Then we can give the chapter and the graders to a fresh student who wasn't in the room when we made those decisions. If the student has to guess, we have an opportunity to discover what we forgot to teach. If the student finds a better solution, I want to learn it.

To add a significant new capability, add a chapter. To improve an existing design, edit the chapters that teach it. Then execute the book again. We can ask a new generation of AI to build the system using what we learned building the previous generation, without requiring it to inherit every workaround and accidental dependency.

Two principles are particularly important to me:

**Never lose knowledge. Give credit where credit is due.**

That includes remembering who contributed the ideas, whether the contributor was a human engineer or an AI programming partner.

I gave Astra a book. Astra gave me an AI coding agent. I then worked with that agent in Ensemble to develop Lyric. Along the way, I invited my programming partner to choose a name. Cadence did.

I'd like us to use Lyric to build the next generation of the agent that helped build Lyric. Eventually, I'd like to bring the training of the language model itself into that loop. We could evolve the language, the agent and the model together, preserving what we learn in books that build working systems.

That's how I'd like to build toward superintelligence.

## Copyright and Ownership of Your Implementation

This book is intended to be executed.

You are expressly authorized to provide this book to an AI coding agent and instruct it to build, modify, improve, or extend the software described herein.

All original source code published in this book is licensed under the [Apache License, Version 2.0](https://www.apache.org/licenses/LICENSE-2.0). You are welcome to reuse that code and the accompanying reference implementation under the terms of that license. Alternatively, you may instruct your coding agent to construct an independent implementation without copying existing source code.

You are free to develop commercial products, proprietary software, open-source software, or competing implementations using the knowledge presented in this book.

I claim no copyright interest in software you independently create by executing this book, whether you write it yourself or employ an AI coding agent to write it for you. I require no royalties, licensing fees, or ownership interest in your resulting software.

Existing copyrighted material incorporated into your software remains subject to its applicable license. Third-party software retains its respective licensing terms.

My purpose in writing this book is to transfer the knowledge required to build the software, not to restrict what you can build with that knowledge.

— Bill Cox
