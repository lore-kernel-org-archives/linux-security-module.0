Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658517;
	b=OD4eKX/CWCoalxBlnfuHg2LQagTodwvl9jfLOLBx11qO6BupehZO75nUp35VyNtWk4Au
	 d+swFx2iccTT1aJHtCmfuXou5ATbJ6/fqDePKWQ8H2rI/sgYxWGkSKPBg3GMgoUd7D5+f
	 J2S2uxi/eEnKcvwDvKyrkg2OrIMw7YjFaMtq/aqEwbiIHndgYvnEWwk7hrPRaFqDhPxsN
	 +Oi/o5YS+ritHJ8MU3kTwg+XgWuLvCpwXZ5tuxo1ac7MhTyfbVzTu90eCm3zfRRweeGxN
	 EI4CaWvl+svJPd9fRlrht7t9kAvftIiKLgFEu95oA6ELNNkW/j8T7zLmchkBTASR2Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/8Cq03P8XPN+MXW+3cj4MiwdInzAXkJalf+Z/A6TQuw=;
	b=j/690PWs+4oFBmXCS2lzvHGAcmsl/Y7EcP/kt7phm+ylo4PYkbXlpYIiqriocPlEnxtx
	 Jdyi7y//06PdS6XBkWW/txljSx25uOwxJvigrGXwYdUQ810opyFX4R6AlT4d9Pkg1B4c0
	 gA7Cy2DthLy1BVW4gIoNmwUjVeE44TDgF5YIogTjVYke6ce2c4Q+TsMJ+aw+ZvBVSgpWi
	 JLs7nwOIwDsboNf46X3X6XwoRNY6Hr6+NKEvJI8UVR2Rp25CX/RJZ800DV+7TAVZuew6Q
	 eyY6h9Z+u3Azpgi5jL7Fdzm/rw6N0YflFDz6hOoM7K4CmIpCTEkuXoAp5pT20bRbFPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="obgSsR/O";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22BED606A31D
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 15:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obgSsR/O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 994C21F00A11
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 15:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658516;
	bh=/8Cq03P8XPN+MXW+3cj4MiwdInzAXkJalf+Z/A6TQuw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=obgSsR/OjL2Gqy5zqrwqWztJPGO47FMnGAxi3NNIhx3vGvZo+bdciJxxmU9N+aIws
	 8EkMpAGgYkAGmZeke4yikayS5ww1IwPyjJkH8XHEwNIQCyf5Acb0zHaiE9uAJlYCgt
	 f18etqpXs1jVC8J77dgB4CI2jp/bNpprSDCyUPGzxdG9rwc+dJQHJwAMgQSn+L0XMi
	 szUvGWc82P5HENOpT/47MoI4YumttjWfHwGoB/LoJtZBj7J0qun3NL36Ny1yXegFBN
	 M4X1/H+C9NQKqsZ5ybrXR6+o3+wfvKfapm6wU3xm26MuxWQweLndAmA1qBfc1wHSPf
	 kYzl4/T0TAFhA==
Message-ID: <sashiko-outbox-254387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] selftests/landlock: add a TSYNC test with a
 sibling in vfork()
Reply-To: sashiko-reviews@lists.linux.dev
To: linux-security-module@vger.kernel.org
In-Reply-To: <20261207-work-landlock-tsync-v2-4-c81abb696388@kernel.org>
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
 <20261207-work-landlock-tsync-v2-4-c81abb696388@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:48:36 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] landlock: -ERESTARTNOINTR leak in
  landlock_restrict_sibling_threads()
- [Low] landlock: static tsync_buckets init creates 64 separate lockdep
  classes
--

commit e07bf454f24cfdd72c4c772f715c556971645fe8
Author: Christian Brauner <brauner@kernel.org>

selftests/landlock: add a TSYNC test with a sibling in vfork()

This series reworks Landlock TSYNC to avoid uninterruptible sleeps and
exec_update_lock serialization, and adds a vfork() selftest.

> diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
> index cfa73a2a67cad..9a5d3e7c14ce3 100644
> --- a/security/landlock/tsync.c
> +++ b/security/landlock/tsync.c

[ ... ]

> +static struct tsync_bucket {
> +	/* Protects the operations in the bucket and their waiters. */
> +	spinlock_t lock;
> +	struct hlist_head ops;
> +} tsync_buckets[1 << TSYNC_HASH_BITS] =3D {
> +	[0 ... (1 << TSYNC_HASH_BITS) - 1] =3D {
> +		.lock =3D __SPIN_LOCK_UNLOCKED(tsync_buckets.lock),
> +	},
> +};

[Severity: Low]
Does static initialization of tsync_buckets[] with __SPIN_LOCK_UNLOCKED()
create a separate lockdep class for each bucket?

In commit "landlock: serialize TSYNC without exec_update_lock",
__SPIN_LOCK_UNLOCKED() leaves each bucket lock's dep_map.key NULL, so
register_lock_class() assigns each static element address its own lock
class.  This consumes 64 lockdep classes (128 on CONFIG_PREEMPT_RT, where
the inner rt_mutex_base wait_lock key is also NULL) and prevents lockdep
from tracking dependencies across buckets as a single class.

Initializing the bucket locks in a loop with spin_lock_init() at init time
would give all buckets one shared lockdep class, as recommended by
Documentation/locking/lockdep-design.rst.

[ ... ]

> @@ -621,19 +756,26 @@ int landlock_restrict_sibling_threads(const struct =
cred *old_cred,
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
>  	 * Decrement num_unfinished for current, to undo that we initialized it
>  	 * to 1 at the beginning.
> +	 *
> +	 * The siblings use shared_ctx on our stack, so we can't bail out.  A
> +	 * sibling that already dequeued its task work may first run other task
> +	 * work for as long as it likes, so don't trip the hung task detector.
>  	 */
>  	if (atomic_dec_return(&shared_ctx.num_unfinished) > 0)
> -		wait_for_completion(&shared_ctx.all_finished);
> +		wait_for_completion_state(&shared_ctx.all_finished, TASK_IDLE);
> =20
>  	tsync_works_release(&works);
> -	up_write(&current->signal->exec_update_lock);
> -	return atomic_read(&shared_ctx.preparation_error);
> +	tsync_op_end(&op);
> +	return err;
>  }

[Severity: Medium]
Can landlock_restrict_sibling_threads() leak -ERESTARTNOINTR to userspace?

In commit "landlock: don't sleep uninterruptibly in the TSYNC task work", a
sibling woken by SIGKILL in restrict_one_thread() writes -ERESTARTNOINTR
into preparation_error.  Because complete_signal() wakes threads one at a
time, an earlier sibling can set preparation_error before TIF_SIGPENDING is
set on the TSYNC caller:

CPU0 (signal)         CPU1 (sibling)          CPU2 (TSYNC caller)
complete_signal()
  signal_wake_up(S)
                      restrict_one_thread()
                        wait_for_completion_killable()
                        atomic_cmpxchg(..., -ERESTARTNOINTR)
                                              atomic_cmpxchg(..., TSYNC_COM=
MIT)
                                                -> -ERESTARTNOINTR
                                              return -ERESTARTNOINTR
                                              __exit_to_user_mode_loop()
                                                !TIF_SIGPENDING
                                                <-- -ERESTARTNOINTR leaks
  signal_wake_up(C)

Without _TIF_SIGPENDING or _TIF_NOTIFY_SIGNAL set on current,
__exit_to_user_mode_loop() skips arch_do_signal_or_restart(), so the
kernel-internal -ERESTARTNOINTR (-513) escapes to userspace or a ptracer.

Calling restart_syscall() when err =3D=3D -ERESTARTNOINTR would set
TIF_SIGPENDING on current and close the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-landl=
ock-tsync-v2-0-c81abb696388@kernel.org?part=3D4
