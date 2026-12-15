Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.166.143.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366968;
	b=mlpMijDBIL8u0ofIgVD5k2zIYbMTzELN8GRfXPKPD8FWRp6DI1VYFDxL7MzmzHByjsH+
	 37Ih/9e4FSs7O4P+HLyodFqOpBGq3MDQayU4YWnNWTPZYb/ZYGqPUWfKaz1h5QTIh80nr
	 7StfTpoXAgHxnWVphIzTTNqd46xm1x1dF+80ogFb2zB1WScsGgYWQME3wWjRDU8Ix6tNE
	 ECE1xc3VF/aYBpJtRbKonjQIgBDXsdqMIfoFlWTPzfoOtxJpA1owtKja+SugJX+utSkgc
	 0C6It2evjSPicDYhManvCek6lNVw/7SYz3tGbbDs9ElE1aOR/hL7kCuANIZhwdlDYgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Infomaniak-Routing;
	bh=OV4KBLfVngViwhUz64vvVvgikJ0qetAjrt4K0ytCMg4=;
	b=z+ayAmWcyOd5eAlnx6v2qPeJ+878TCUd2PPUsDISi8ETLLMIPO1hEJEn26djfooekXMj
	 KkV02b0HxZIO9d+KZEf1+yS83jzA0XYfgJS11ztwcIA53ZxcYGvCpIF1W2j0yFGex4x1u
	 aP8rzC0/HbAOyVLv6g6g2XYcq0vbbRgKSLqsG7Vgtcd/Ah+I9YTD8Agz+9m1fPRLHPyaX
	 8EQfJJx6ubOTVro+V4+ODscJMt/f6SVU6G3QW6UqUqKDdHdD07ntGDkk7Pyk02/1G2iYt
	 d36bUUL8lrCC7kTI0lUhHWTGhvWWKm3kXtrr+3OMK+6dV9ub05PF/RlHJ5zRjHBc5aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=qRHw04Qm;
	arc=none smtp.remote-ip=83.166.143.173
Received: from smtp-8fad.mail.infomaniak.ch (smtp-8fad.mail.infomaniak.ch [83.166.143.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873C7606A324
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 20:36:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873C7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=qRHw04Qm
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch [10.7.10.107])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jppjD25PVzDwc;
	Tue, 15 Dec 2026 21:36:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797366959;
	bh=OV4KBLfVngViwhUz64vvVvgikJ0qetAjrt4K0ytCMg4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=qRHw04Qmf+4ntNk3Cc2zqdwp7258GfdvzM8NLjFXWsTM6QGwm1U6M8YADqSEXShGw
	 LY/pASlfUM+UNvJvmsfh69MpNeSgalx54Nx+9Tz/bP0ezUh8ZBuxI8y0EgqZWRiWzI
	 ksk4Zz+E+kMxLBkKHklsAyCjjE5TCsjlGXszu7Mo=
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jppjB6FS2zM4m;
	Tue, 15 Dec 2026 21:35:58 +0100 (CET)
Date: Tue, 15 Dec 2026 21:35:58 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, Bryam Vargas <hexlabsecurity@proton.me>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jann Horn <jannh@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Justin Suess <utilityemal77@gmail.com>, Kees Cook <kees@kernel.org>, 
	Konstantin Meskhidze <konstantin.meskhidze@huawei.com>, Leon Romanovsky <leon@kernel.org>, 
	Matthieu Buffet <matthieu@buffet.re>, Mikhail Ivanov <ivanov.mikhail1@huawei-partners.com>, 
	Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>, Paul Moore <paul@paul-moore.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Tingmao Wang <m@maowtm.org>, 
	Ubisectech Sirius <bugreport@ubisectech.com>, Willy Tarreau <w@1wt.eu>, landlock@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Subject: Re: [PATCH v3 1/2] landlock: Document the risks of sharing io_uring
 rings
Message-ID: <20261215.ochohmieZ9wo@digikod.net>
References: <20261207202349.2805999-1-mic@digikod.net>
 <20261207202349.2805999-2-mic@digikod.net>
 <20261209.e363682beece@gnoack.org>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209.e363682beece@gnoack.org>
X-Infomaniak-Routing: alpha

On Wed, Dec 09, 2026 at 10:58:06AM +0100, Günther Noack wrote:
> (Adding Jens to the To: line -- could you please have a brief look at
> my reasoning about io_uring below and confirm whether that is
> correct?)
> 
> On Mon, Dec 07, 2026 at 09:23:47PM +0100, Mickaël Salaün wrote:
> > Sharing an io_uring can expose saved credentials to other submitters
> > without changing their Landlock domains.  Warn sandbox authors about
> > sharing submission access and explain when to enforce policy so it is
> > reflected in credentials saved by personality registration or SQPOLL
> > setup.
> > 
> > Document the warning next to file descriptor rights to distinguish
> > sharing submission access from passing an already-open file.  Use a
> > file-open example to show how a selected personality can deliberately
> > delegate authority under its saved Landlock domain.
> > 
> > This follows up on the standalone documentation patch by Noack [1] and
> > the discussion of delegation [2].
> > 
> > Link: https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com [1]
> > Link: https://patch.msgid.link/20260617.aeNg7Aeseez4@digikod.net [2]
> > Signed-off-by: Mickaël Salaün <mic@digikod.net>
> > ---
> > 
> > Changes since v2:
> > https://patch.msgid.link/20261207171850.2666336-2-mic@digikod.net
> > - Warn that sharing submission access can delegate authority through
> >   registered personalities or SQPOLL setup credentials.
> > - Explain when to enforce the policy for both credential sources.
> > 
> > Changes since the standalone io_uring patch:
> > - Narrow the credential discussion to explicit personality selection for
> >   a delegated file open and explain why registration order matters.
> > - Place the subsection after "Rights associated with file descriptors"
> >   rather than under "Current limitations".
> > ---
> >  Documentation/userspace-api/landlock.rst | 26 +++++++++++++++++++++++-
> >  1 file changed, 25 insertions(+), 1 deletion(-)
> > 
> > diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> > index 7cc5fde48262..0fa4bfb4817e 100644
> > --- a/Documentation/userspace-api/landlock.rst
> > +++ b/Documentation/userspace-api/landlock.rst
> > @@ -8,7 +8,7 @@ Landlock: unprivileged access control
> >  =====================================
> >  
> >  :Author: Mickaël Salaün
> > -:Date: November 2026
> > +:Date: December 2026
> >  
> >  The goal of Landlock is to enable restriction of ambient rights (e.g. global
> >  filesystem or network access) for a set of processes.  Because Landlock
> > @@ -688,6 +688,30 @@ both before and after the enforcement.  It is also possible to pass such file
> >  descriptors between processes, keeping their Landlock properties, even when some
> >  of the involved processes do not have an enforced Landlock ruleset.
> >  
> > +Sharing io_uring rings
> > +----------------------
> > +
> > +Sharing submission access to an :manpage:`io_uring(7)` ring can let
> > +another thread submit new requests that would be denied under its own
> > +Landlock policy.  This does not change that thread's Landlock domain.
> 
> Phrasing nit: Replace "...can let another thread submit new requests
> that would be denied under its own Landlock policy" with "...can let
> another thread submit new requests on behalf of the thread that
> created the io_uring"?  (I assume that this is what would happen here,
> and it might be a bit more specific to say it like that.)

A personality can be registered by a thread other than the creator, so I
described personalities and SQPOLL separately. I also reworded the
warinng to say who can submit work to the ring, without suggesting a
separate submission permission.

> 
> > +Share submission access only if you intend to delegate that authority.
> 
> I was under the impression that "sharing submission access" is not an
> explicit step for io_uring, nor is it an enforcable security boundary,
> because write access to the ring's memory region is all that's needed
> to insert new submission queue entries?  Am I overlooking something?
> 
> Yes, the *idea* is that most rings are used by a single thread, using
> IORING_SETUP_SINGLE_ISSUER (see io_uring_setup(2)), but that is only a
> performance optimization, not a security guarantee.  In my
> understanding, the kernel-side io_uring rejects io_uring_enter(2) for
> such rings, when the call comes from the wrong thread.  But that
> system call is only a nudge to the kernel to initiate processing and
> such -- the placement of submission queue entries happens entirely in
> memory beforehand, I believe?
> 
> 
> > +``IORING_REGISTER_PERSONALITY`` saves the registering thread's
> > +credentials as a personality on the ring.  Threads submitting to the
> > +ring can select a registered personality in the submission queue entry.
> > +With ``IORING_SETUP_SQPOLL``, the polling thread uses the credentials
> > +saved at ring creation when submitting requests, even if no personality
> > +is selected.
> 
> Since IORING_REGISTER_PERSONALITY is a separate topic to the previous
> paragraph, maybe set these apart with a suitable paragraph lead-in here?
> 
> Or just rewrite it in terms of bullet points, e.g.,
> 
>   Operations submitted through io_uring might execute under different
>   credentials (and thus, under a different Landlock policy) than those
>   of the submitting thread.  Known cases include:
>   
>   * Cross-thread SQE submissions to an io_uring.  These will be
>     executed with the credentials of the io_uring creator (SQPOLL
>     case), or the credentials of the io_uring_enter(2) caller.
>   * Explicit credential management on io_uring using the io_uring
>     *personalities* feature.
> 
> Maybe that would be enough?
> 
> > +
> > +If saved credentials should reflect a Landlock policy, enforce it on
> > +the thread creating the SQPOLL ring or registering the personality
> > +before it does so.  Later restrictions do not update the saved
> > +credentials.
> 
> Is it a guarantee that a SQPOLL uring won't execute SQE's on behalf of
> a thread calling io_uring_enter()?

On this base, the normal SQPOLL path in io_uring_enter() can wake or
wait for the poller, but it does not submit requests under the caller's
credentials. I kept the text scoped to submission.

> 
> This paragraph feels like it is "advice for users", and as such, we
> could maybe word it more strongly:
> 
>   If operations issued through an io_uring should reflect a Landlock
>   policy, it is suggested to enforce the policy across all existing
>   threads *before* setting up the io_uring.
> 
> (This is a bit stricter than what is actually required.  Technically,
> the user could also do the enforcement single-threaded only, but that
> is in itself already something that we shouldn't encourage.)

I put the whole-process TSYNC warning next to the ruleset enforcement
example and kept the timing advice here: enforce the policy before
creating an SQPOLL ring or registering a personality.

> 
> 
> > +For example, a sandboxed thread can register a personality to let
> > +another thread open a file on its behalf.  For that delegated open,
> > +any applicable Landlock checks use the domain saved at registration.
> > +
> >  Compatibility
> >  =============
> >  
> > -- 
> > 2.56.1
> > 
> 
> –Günther
> 
