Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598659;
	b=5d4qktuAsVbcXIiX0rnghLuUrmyLUAS+Wx0Do+D2kRxugzudsEepz414bdYGX48lFu5s
	 0RKp4OlurARQHeYNvChsdRxXQh1NP6ODUWfavHKagxnn/shJC2jDSuc+LEbCUKcvoT1kz
	 R5aOitt6IRA6J8aqEyKCzI3gsNREtSiOGGQklViDxbsuWGt5WnmkI1yl6cIOsIsYhHFx+
	 NZbTZiIsciB1nbf+XYbBIlR6u5r1441KJ9PS3N42Sy+Gz/wm/QfzpC1M/uXgXj6GeCjQi
	 0zlJJaDYr8DFQoU7iBhqEP5o3wFo7w2A6/ABBQ7pQtM8/QOa9mWxtg8UZXOFD2XH43g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598659;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=hr0Va7JPL1bfnmsyvCMDgTZcrU2RlMQZCIY98c34tLw=;
	b=UVd7NrIi+tAw52oFQngC5zLC3hyAk43di0MfUXsM5e6oKiGou8pJpfkI75yGVpaE61oc
	 82qOEgvuemySvYi0gWVoBMwK5HojvkH1hWP85lp4epk/1Rl0eRUbpW27u+oXRDUTu0W2E
	 CbtX0TTt23u9xapH/yvxKZVRdCT1109er21tpsawjNvcMFLFggRHg7PNVoyn7X4alH9ai
	 9lnUNMd74OOCJLcKkaRJNFrrZzPbSsuFrNavhs18bKv2DgaAigD9MeTShkj4DZLeBmx7x
	 qj3lOgsT7/OzSA/JtKruErQtASOpNsZ4oSW3rUwDc8WrQlN8xAd7mnU/V/Ywh9kCIIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=De2gNbpc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194BF606A31F
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 23:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=De2gNbpc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65C0C1F00A07
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 23:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598658;
	bh=hr0Va7JPL1bfnmsyvCMDgTZcrU2RlMQZCIY98c34tLw=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=De2gNbpcjgYAUfZeIsWDB4JHe87kDRYSiclpJiZle4qlfHRa9yMbfjykTX3Gajfhd
	 RMNjnk5i2ivWXi/M8ojLa1Tz7viXaNjalAp91udTCwqi0skwzoLVDbZ6EkhvpUXaS1
	 YpaPtFnxEC+qKGR8O/Ig3hMgHQyWyyYMlMphFC/GXuCnZfRSx8j27ayBH8EJN5Jidp
	 f7ph+ncV8hlYihizT+rrk6/LmR7hmDEYquodYqkM1Im6MQygzD97mCUL6cHCiNmMHN
	 Ddrp0LETwedRj0nLM+sYsG2mTrrvHyItyHgV6zFBwPeca+ln6phSLkSBfxf01Pfb/J
	 P0F6Bzmj3ewWw==
Message-ID: <sashiko-outbox-253001@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/4] landlock: serialize TSYNC without exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261206-parolen-sensation-taschen-9b59ca9aadd5@brauner>
References: <20261206-work-landlock-tsync-v1-0-c735a72bbf27@kernel.org>
 <20261206-parolen-sensation-taschen-9b59ca9aadd5@brauner>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:10:58 +0000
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
- [Medium] landlock: missing WQ_FLAG_EXCLUSIVE in tsync_op_wait() causes
  thundering herd
- [Medium] landlock: O(N) waiter scans in tsync_op_busy() and
  tsync_op_end()
--

commit 22f21b686add2e0b08d0e0488937bd4038d924fb
Author: Christian Brauner <brauner@kernel.org>

landlock: serialize TSYNC without exec_update_lock

This commit replaces exec_update_lock serialization in
landlock_restrict_sibling_threads() with a 64-bucket global waitqueue hash
table keyed by signal_struct, letting concurrent TSYNC callers in the same
thread group sleep interruptibly until the active operation finishes.

> diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
> index c2075f54aa00a..1f4e38bcb8f0d 100644
> --- a/security/landlock/tsync.c
> +++ b/security/landlock/tsync.c

[ ... ]

> @@ -486,6 +491,120 @@ static void cancel_tsync_works(const struct tsync_w=
orks *works,

[ ... ]

> +static bool tsync_op_busy(wait_queue_head_t *wq_head,
> +			  const struct signal_struct *signal)
> +{
> +	struct wait_queue_entry *wq_entry;
> +
> +	lockdep_assert_held(&wq_head->lock);
> +
> +	list_for_each_entry(wq_entry, &wq_head->head, entry) {
> +		if (wq_entry->func =3D=3D tsync_op_wake_function &&
> +		    wq_entry->private =3D=3D signal)
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
> +/* Sleep until the operation in progress of the thread group ended. */
> +static int tsync_op_wait(wait_queue_head_t *wq_head,
> +			 const struct signal_struct *signal)
> +{
> +	DEFINE_WAIT_FUNC(wait, tsync_waiter_wake_function);
> +	int err;
> +
> +	do {
> +		err =3D do_wait_intr(wq_head, &wait);
> +	} while (!err && tsync_op_busy(wq_head, signal));
> +	__remove_wait_queue(wq_head, &wait);
> +	__set_current_state(TASK_RUNNING);
> +
> +	return err;
> +}

[Severity: Medium]
Should wait set WQ_FLAG_EXCLUSIVE in tsync_op_wait() to avoid a thundering
herd on tsync_op_end()?

DEFINE_WAIT_FUNC() leaves wait.flags at 0, so __wake_up_locked_key() in
tsync_op_end() wakes every waiting sibling of the thread group while holding
the shared bucket lock wq_head->lock.

Since only one sibling can start the next operation, the rest contend on
wq_head->lock, see tsync_op_busy() return true, and sleep again.  Across N
serialized rounds this causes O(N^2) wakeups and holds wq_head->lock across
O(N) wakeups, affecting unrelated processes hashing to the same bucket.

Setting wait.flags |=3D WQ_FLAG_EXCLUSIVE limits each wakeup to one sibling.
Calling tsync_op_end(&op) before tsync_works_release(&works) in
landlock_restrict_sibling_threads() would also narrow the window for
restarted siblings to pile onto wq_head.

[ ... ]

> +static void tsync_op_end(struct wait_queue_entry *op)
> +{
> +	wait_queue_head_t *wq_head =3D tsync_waitqueue(op->private);
> +
> +	guard(spinlock)(&wq_head->lock);
> +	__remove_wait_queue(wq_head, op);
> +	__wake_up_locked_key(wq_head, TASK_NORMAL, op->private);
> +}

[Severity: Medium]
Can parked waiters from one process cause O(N) spinlock-held scans in
tsync_op_busy() and tsync_op_end() for unrelated processes sharing the same
bucket?

Active ops are inserted at the head via __add_wait_queue(), while waiters a=
re
appended at the tail via do_wait_intr(), so all active ops sit at the front.
Because tsync_op_busy() never stops when wq_entry->func !=3D
tsync_op_wake_function, uncontended callers scan every waiter in the bucket.

Similarly, tsync_op_end() calls __wake_up_locked_key() even when nothing
waited on op, walking every parked waiter in the bucket and dereferencing
waiter->signal in tsync_waiter_wake_function() under wq_head->lock.

If one process stalls its TSYNC winner (for example on a sibling in vfork())
with N siblings parked in tsync_op_wait(), unrelated processes in that 1/64
bucket pay both O(N) spinlock-held scans per TSYNC call.

An unprivileged process in that bucket can also loop on
landlock_restrict_self(-1, LANDLOCK_RESTRICT_SELF_TSYNC |
LANDLOCK_RESTRICT_SELF_LOG_SUBDOMAINS_OFF) without hitting
LANDLOCK_MAX_NUM_LAYERS, holding wq_head->lock across N waiter dereferences.

Breaking out of tsync_op_busy() when wq_entry->func !=3D tsync_op_wake_func=
tion
and recording on op under wq_head->lock when a waiter sleeps on it so
uncontended tsync_op_end() can skip __wake_up_locked_key() avoids both scan=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-geimpft-bi=
ldschirm-hirse-11bc8481615a@brauner?part=3D3
