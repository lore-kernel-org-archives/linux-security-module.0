Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963846;
	b=IxFO6sYWLHRx/EdTWQ9q3/wu5O/cSsjKTV/3WkK8kOV3SOrpc4wxOI3ybP+t8RFVCdDN
	 R/UOEPsiK5MvEGQW+bhRYxWybIrqpz2lPHxhQ3hWgwJlCGrQ40cT6utW8p9GAErzeiC99
	 A8FGry1HFJiZe5SUs7AXnRA4vD4Ka46bLRvQWDs6d2dXrZgZBykO1AimCBRrNdk0YZu11
	 jBKT8MHnSMp8pNouFx81ljsQj94mGkxSjAp5uIlENi+BRIoa37HeJ3R6XXPtOPenmw/v8
	 xu03wWk+4r41F1hfbN6PndgHzolcq9Oqkgov0/8y/O6Uh0KSxBigliZZQ/JVmyiVROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1MOGx6AshEm093SGFq0hSwn+IrVtcC9LzaMwSGPOyuI=;
	b=4UdNrWZxi7VD5+JUYRpq3J6QYzHptks7MJi9dceMxDbZ0iOngSGQfBkJqmKyY0YpVEBk
	 /s07qo27O7gYOLFi2WNYrrKvock9qF3m2ls3JJ4hiyNEpIkEhUt2xvyMoOYf2EQZa83O+
	 dnEtprFZVP6GSKRZZxadJN2bw180LTJn/SE7Rd6uxLBd6HeCgbJYtsIMBOOEUsbiQ3aSj
	 OXlsZQkBvXlQya3NUtj44mGyyb0/Dt3XYKltzaEVA1sS5wRsG8+jZ3D6hDXpOaT/1m+FX
	 pfjIWh6viIcBGRNrhLhoSD+lJL/b825IVxqYkVlY3HJ7eZtkf3XFVAkem/9QgDzNPPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3Z5hEpQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 849BC606A336
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3Z5hEpQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 579C91F000DA
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:24:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963846;
	bh=1MOGx6AshEm093SGFq0hSwn+IrVtcC9LzaMwSGPOyuI=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=b3Z5hEpQ/ybsWaWYwxwP8u6bYQVIz7RWfrK8on7NoCt/nXBJFtI+JDdogh90Paeio
	 lP9Zon3ZLik2aUN2iEQ4eDPIH0OJtPbAGUxredyR9FXfn/KHFKD7bGVJy3lmNo6RKn
	 KeRaQU2X72AO1w9egvuB4aG/Q/lZRAo5fhT80YjMtdd6wamtzo4K55nznd8kIdb8Lf
	 cBpY6eIKkzxsxJxe8zdpXHZRIssqxnJJBcbG+wYeQOHwE2CjOLJeGzE1lQy/0T8pNj
	 68uio5NHoSE+qyREpapOJb0OIS6NHBShyh9OEmw128UroqQnR6GJpylqLmdUUbit41
	 DvSJOHH8PZZtA==
Message-ID: <sashiko-outbox-284807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/7] selftests/landlock: Use EXPECT for closing FDs
 and stopping threads
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261222-selftests-refactor-v4-5-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
 <20261222-selftests-refactor-v4-5-b1eced66ad41@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 18:24:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: commit message contradicts diff and misses
  tsync_test.c
--

commit 9e2c2c3c16931aeb23f04bcc2a73ab4a9f738acf
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Use EXPECT for closing FDs and stopping threads
>
> Closing FDs and cancelling or joining threads whose results are not
> used is teardown, whether it happens at the end of a test or in the
> middle of it.  No later check depends on it, so a failure should be
> reported without aborting the test.  Use EXPECT for these calls, as
> most tests already do.  The same applies to removing the FIFO and
> reaping the child at the end of named_pipe_ioctl.
>
> The close(0) in ioctl_error() stays an ASSERT, as the following IOCTL
> relies on FD 0 being closed.
>
> Cancelling and joining the threads in tsync_test.c also stays ASSERT:
> if a cancel fails, the following join can wait forever, and the
> no_new_privs values checked in multi_threaded.restrict are only written
> when the threads are cancelled.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
Does the commit message match the diff?  The subject and first paragraph
say this converts thread-stopping calls to EXPECT, but the patch does not
modify any pthread_cancel() or pthread_join() calls; it only changes
close(), unlink(), and waitpid().

In tools/testing/selftests/landlock/tsync_test.c, tsync_interrupt and
sibling_in_vfork still use ASSERT_EQ() on pthread_join(signaler, NULL) and
pthread_join(sibling, NULL), which are not cancelled threads and are not
covered by the cancellation rationale in the third paragraph.

sibling_in_vfork also keeps ASSERT_EQ(0, close(result[1])) for closing the
parent's unused pipe write end after fork(), whereas the analogous pipe
closes in ptrace_test.c are converted and the second paragraph only notes
close(0) in ioctl_error() as remaining an ASSERT.

Should the commit message be updated to match the diff, or should those
remaining teardown assertions in tsync_test.c be converted too?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-selftests-=
refactor-v4-0-b1eced66ad41@gmail.com?part=3D5
