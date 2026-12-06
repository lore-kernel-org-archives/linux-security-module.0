Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598865;
	b=HvBjvMfc3bwBSXBFLG6/BYPCpd788ZD1OxItUAl7eCesPeqjvHpWdmh6POXH+4YQ9doy
	 fyP0OHjHQGhr5bRKDMlEnmQtyYq7phmkDXuAYRNX05jnP2A4W1/Oc0IBE1wxOh/4nKSEN
	 L6rXWv2MqUBfRd0Xpq36fu1e3qfCfUwa2YlV+Z6md650+bQICNifAsos/Z02cTkGPveyn
	 AsdjSXcMdiYULys1tqYfQIYP6j07IOJMweImk4n3U9H16b+mTU7x5tDq0rC790wkN46jE
	 dEOXoC2itoGOkuufTByeb+0sjTBgKNWCQGSQQrBVHApwoWEG0fz0f9flmXmqcP407Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Mn1QV79wuZku08mWb1jbln86HckvVZAi1Mbt+7ttD/A=;
	b=VKi4FQrTsiQ05WdZESAdF1tZemLQvn4wwqgWg3jUPtZ6Cl4qpuRY7dL5zTIUp4zdBU6q
	 zg2P9lu1K0uHJ7lCwtFFfEYsXssbJIZMjoWm3zNOfXVLNXxRQJ8QsFzqTpGNKiIT4wnSP
	 g0UiPISZtQQjoXhbURUd5uM9ZPWEroIM1V4I+o7mneKTjLBwxo2yIR4JPZ5hRjY/riYmT
	 hmJCB/NgEB5e0Nv0LLg/bRg2K1Vjlo9helJj+A72t9kXbeuuVaSIPM2BYxFZiaZPKwr6r
	 mOU4NHfIN+pxqz96rJqwQ9sp2doWk/YfldTvFOXQOQLn4AoH3rtMhWOjDvquJ5T3T0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i3QgUp/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDF5E606A31F
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 23:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i3QgUp/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 713CE1F0092B
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 23:14:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598865;
	bh=Mn1QV79wuZku08mWb1jbln86HckvVZAi1Mbt+7ttD/A=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=i3QgUp/xzQegVLrWDHWawsvKvkPb/vkeLIaLbi7XMZht5Jxevl/z+nDfUr7OXyR1A
	 TeMfv0rW3iynmW9hcc6tfKzv2QxP3g/TRwCKZvBQznizuc8GOg54+Crso9TsyPyeNb
	 lrCFa7DHtpkiGNEWIg0F200+La6hO0MdHV+li9qd3oCcVH/vPN2jMy05TVEDpzqM82
	 HWxg7pmw9h7iIzkQLJaQiy3spk1WWefQTsr9qYwbfhqO5rabtC1wkmzMQ7QgHOAdrg
	 /uT7lEUKsiBi41/qDcOKsxuk40EmmFR/BPz5Yi3giZ1R1fIrHKtzW+Khs5AlCj8SNc
	 3F/kBGL2HAGOQ==
Message-ID: <sashiko-outbox-253006@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] landlock: don't sleep uninterruptibly in the TSYNC
 task work
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261206-geimpft-bildschirm-hirse-11bc8481615a@brauner>
References: <20261206-work-landlock-tsync-v1-0-c735a72bbf27@kernel.org>
 <20261206-geimpft-bildschirm-hirse-11bc8481615a@brauner>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:14:25 +0000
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
- [Medium] landlock: killable wait in restrict_one_thread() breaks TSYNC
  atomicity
--

commit 964624fe1b70f7c34366ff7e96d9f7b63eac9fd7
Author: Christian Brauner <brauner@kernel.org>

landlock: don't sleep uninterruptibly in the TSYNC task work

This commit changes restrict_one_thread() to wait killably on
ctx->ready_to_commit instead of sleeping uninterruptibly, aborting the
prepared credentials and bailing out when a fatal signal is pending.

> diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
> index cfa73a2a67cad..06e033c782228 100644
> --- a/security/landlock/tsync.c
> +++ b/security/landlock/tsync.c
> @@ -131,8 +131,15 @@ static void restrict_one_thread(struct tsync_shared_=
context *ctx)
>  	/*
>  	 * Wait for signal from calling thread that it's safe to read the
>  	 * preparation error now and we are ready to commit (or abort).
> +	 *
> +	 * A sibling that doesn't get to run its task work holds this up for
> +	 * as long as it likes, so don't sleep uninterruptibly.  A fatal signal
> +	 * kills the calling thread as well, so just abort then.
>  	 */
> -	wait_for_completion(&ctx->ready_to_commit);
> +	if (wait_for_completion_killable(&ctx->ready_to_commit)) {
> +		abort_creds(cred);
> +		goto out;
> +	}
> =20
>  	/* Abort the commit if any of the other threads had an error. */
>  	err =3D atomic_read(&ctx->preparation_error);

[Severity: Medium]
Can aborting here without setting ctx->preparation_error break TSYNC
atomicity when a fatal signal races with complete_all()?

caller                               sibling
landlock_restrict_sibling_threads()  restrict_one_thread()
  /* all_prepared done, err =3D=3D 0 */    wait_for_completion_killable()
                                       /* SIGKILL arrives */
                                       abort_creds(cred)
                                       goto out  <-- err stays 0
  complete_all(&ready_to_commit)
  wait for all_finished
  return 0
sys_landlock_restrict_self()
  commit_creds(new_cred)
  trace_landlock_enforce_domain(
    ..., true, true, ...)            <-- sibling still on old_cred

Because landlock_restrict_sibling_threads() does not check
fatal_signal_pending(current), it completes ready_to_commit and returns 0.
Any other sibling that wakes after complete_all() sees x->done !=3D 0 in
do_wait_for_common() and commits cred despite the pending SIGKILL.

sys_landlock_restrict_self() then commits new_cred and emits the
concluding landlock_enforce_domain tracepoint (complete=3D1,
process_wide=3D1), violating its documented invariant that the entire
process is enforcing the domain.

Before SIGKILL triggers do_group_exit() and sets PF_EXITING,
task_work_run() on the aborted sibling also keeps running queued callbacks
under old_cred, including io_uring tctx_task_work_run() submissions whose
io_should_terminate_tw() check does not test fatal_signal_pending().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-geimpft-bi=
ldschirm-hirse-11bc8481615a@brauner?part=3D1
