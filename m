Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655129;
	b=asWMlMZ3DTzguEpLfTQsdD0cTdx0ddFJWA96bmnKKDHI6q9wcUFRvrCdqUeTonfROcFX
	 lwJHIFsHGuuegmGlXZ81wzb/6an1qVObnQnwKdY7gKSTPXfiA2VtvOdbFh1nP4LMo5tYv
	 22UCmmlyQ6jeQ8JiFsdka/E9venYl4I9RZi/DYq7bjeevq1U8FRtL8aYvSlWYwm22VL7y
	 JcsB4doRrgTt0KXkxjH8yTnMKqHFgrCJzvutQgPsT2i/fJBg1imQinlLzg6mN6nFY08k4
	 5+on3cdxYBilCCOwRF3jZqiZOCeDaWfEXEBIC3QZflShdMu+PsGVjdOXTUGw0fQ+9wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cXDn2aC2JZZ1T4QomSnXLIHB9xcr1v9TYRRlK1SUz/Y=;
	b=J9vxx9xeQO5zgQ1fP6dGJxSLXPFHKtw/PRHFYiEe8QGy5ByuZsvUCCTW0ODwXIZPzmuW
	 VKmC5VTfZ3MRilCzh3gdzThrB0XK8EtzESElvKiWPc93yiO5aDw794Pf0x068+wp8AaCU
	 yYP1/togQhWHXe7BGu90am0TAluycUCoj5wVyJBiSS1kOf2YKSXLmj+PfvQERuOU/AWcp
	 r5EgiXd7Sd2LVsQ1gJRnB8i5stSiQznptwRZRPEJFyz9gv17+trToM8M8j0ZgroXUPW4P
	 XyZa29ShgChK1a1Raz0V16igof0+erBxxK7eSyc2/i+AROrbVLjierH7nkDNzPcwsPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8Bu7aCf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8E9606A31D
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 14:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8Bu7aCf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8437B1F00A11
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 14:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655128;
	bh=cXDn2aC2JZZ1T4QomSnXLIHB9xcr1v9TYRRlK1SUz/Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Z8Bu7aCflRHpdWMldQPuMTmoXCrzjAQydpAKey3fZuYjvZzRRoGbTyxr3Id6W6+60
	 RbUPqueTpbsa5c0XeC9bpiHLcIlborpNTGuSfV/UJrYd+3nOb+WRWeWuIov84yAsHM
	 QmYDcExHRlP2y/1Kv7Y56FYRsKLOvq035lrXzMYrjEFeRu47iB5Lcx0q0Ie5JuIcjB
	 QV1f0tSDmLfRehkGaKgyshEahT8bO9mo/uvks7EwtYQGHBVezj3OlmtO6w8LA+aRhP
	 +Di00ZYx2lbZdDvrLNw+LM3774BYjZ9sSG6qp6J9v7AbV5efn7m6oQOqEi2qE6l5oL
	 5+hOAnqE6wIyw==
Message-ID: <sashiko-outbox-254288@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] landlock: don't sleep uninterruptibly in the
 TSYNC task work
Reply-To: sashiko-reviews@lists.linux.dev
To: linux-security-module@vger.kernel.org
In-Reply-To: <20261207-work-landlock-tsync-v2-1-c81abb696388@kernel.org>
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
 <20261207-work-landlock-tsync-v2-1-c81abb696388@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:52:08 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] landlock: TSYNC can return -ERESTARTNOINTR without
  TIF_SIGPENDING set
--

commit 2aa988d0c4bed63620f3b63249415f80f2406792
Author: Christian Brauner <brauner@kernel.org>

landlock: don't sleep uninterruptibly in the TSYNC task work

This commit switches the sibling thread wait in restrict_one_thread() from
wait_for_completion() to wait_for_completion_killable() and uses
atomic_cmpxchg() on preparation_error so the calling thread and killed
siblings coordinate on whether to commit or abort.

> diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
> index cfa73a2a67cad..948acf679b706 100644
> --- a/security/landlock/tsync.c
> +++ b/security/landlock/tsync.c

[ ... ]

> @@ -129,14 +135,18 @@ static void restrict_one_thread(struct tsync_shared=
_context *ctx)
>  		complete_all(&ctx->all_prepared);
> =20
>  	/*
> -	 * Wait for signal from calling thread that it's safe to read the
> -	 * preparation error now and we are ready to commit (or abort).
> +	 * Wait for the calling thread to decide whether we commit or abort.
> +	 *
> +	 * A sibling that doesn't get to run its task work holds this up for
> +	 * as long as it likes, so don't sleep uninterruptibly.  A fatal signal
> +	 * kills the calling thread as well, so abort the whole operation
> +	 * unless the calling thread already decided to commit it.
>  	 */
> -	wait_for_completion(&ctx->ready_to_commit);
> +	if (wait_for_completion_killable(&ctx->ready_to_commit))
> +		atomic_cmpxchg(&ctx->preparation_error, 0, -ERESTARTNOINTR);
> =20
> -	/* Abort the commit if any of the other threads had an error. */
> -	err =3D atomic_read(&ctx->preparation_error);
> -	if (err) {
> +	/* Abort unless the calling thread decided to commit. */
> +	if (atomic_read(&ctx->preparation_error) !=3D TSYNC_COMMIT) {
>  		abort_creds(cred);
>  		goto out;
>  	}

[ ... ]

> @@ -621,9 +631,12 @@ int landlock_restrict_sibling_threads(const struct c=
red *old_cred,
> =20
>  	/*
>  	 * We now have either (a) all sibling threads blocking and in "prepared"
> -	 * state in the task work, or (b) the preparation error is set. Ask all
> -	 * threads to commit (or abort).
> +	 * state in the task work, or (b) the preparation error is set. Decide
> +	 * and ask all threads to commit (or abort).  A sibling that gets killed
> +	 * while it waits for this aborts the operation only if it gets there
> +	 * first.
>  	 */
> +	err =3D atomic_cmpxchg(&shared_ctx.preparation_error, 0, TSYNC_COMMIT);
>  	complete_all(&shared_ctx.ready_to_commit);
> =20
>  	/*
> @@ -635,5 +648,5 @@ int landlock_restrict_sibling_threads(const struct cr=
ed *old_cred,
> =20
>  	tsync_works_release(&works);
>  	up_write(&current->signal->exec_update_lock);
> -	return atomic_read(&shared_ctx.preparation_error);
> +	return err;
>  }

[Severity: Medium]
Can this return -ERESTARTNOINTR to userspace without TIF_SIGPENDING set on
the calling thread?

Returning -ERESTARTNOINTR requires signal_pending(current) to be set so
__exit_to_user_mode_loop() intercepts it.  Here a sibling records
-ERESTARTNOINTR on its own pending SIGKILL, and
landlock_restrict_sibling_threads() returns it straight out of the syscall.

Because complete_signal() iterates over the thread group sequentially, a
sibling earlier in the list can wake and abort before TIF_SIGPENDING is set
on the calling thread:

CPU0 (SIGKILL)        CPU1 (sibling)      CPU2 (caller)
complete_signal()
  signal_wake_up(S1)
                      wait_for_completion_killable() -> -ERESTARTSYS
                      preparation_error =3D -ERESTARTNOINTR
                      abort_creds()
                      num_unfinished--
                                          atomic_cmpxchg() -> -ERESTARTNOIN=
TR
                                          complete_all(&ready_to_commit)
                                          return -ERESTARTNOINTR
                                          __exit_to_user_mode_loop()
                                            <-- leaks -513 (no TIF_SIGPENDI=
NG)
  signal_wake_up(C)

If the caller reaches syscall exit in that window, -513 (-ERESTARTNOINTR)
leaks directly to userspace.  Recording -EINTR in restrict_one_thread() or
returning via restart_syscall() when err =3D=3D -ERESTARTNOINTR would prese=
rve
the ERESTART* invariant.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-landl=
ock-tsync-v2-0-c81abb696388@kernel.org?part=3D1
