Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657107;
	b=wLs+GQzkiySHAM3JOJNXS7ckD/eSVKPs0wufph2W+e5IfwxzWutsbedrWEeE8270zZCP
	 Pp/xbwt2rOBaXE5Mex3wqGobG0B2DQ2TtRpYTUZPZaUFuyDpLbvDP9UVoQ9VlNkVhJh/w
	 xYsQIPSDBDoBYYpwM/RlyVlq2cGUq4cY0dZ/8e6HApMTI75yDzBtjW71tFZWJadMH0nfp
	 y/9exjqSVz62yv5V5JDpqhXug7hbaMANizLLiogSgnbt0DuU3yBnFsXoH3eiUohywv9Mq
	 W6SbK8q6gc79WS+9za48Q0xVa5YQ4ivP05FcRDd7khnJBZPulju5DG2AP0fGfXUoO/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=celv1675l11+WRQBwLsDH7ag5FY0X95UALtYI4D7vgQ=;
	b=XpOHv+9ZJrmp5hNPotvcNKlCKes4PrgKid1qXdL+r6Kz4zwYknzL+sJj35p67WE7PtCd
	 ecm5rjGN1Xo3QOByAqXBY65B2/DTRP6BDhAkBdaUEvclmj/BDkyg6gIrVlgJDpwQLqK4m
	 HjBnTHU/2hyXb0Q2Z8gYJYjyBzhw9dp+YD+7SOEBruLK08AxS+7utCcruPzd8j8OpLXuI
	 MTFClJ7SZGfOXBHl4TIXwF1POPI8P2E0qqSu11pkzByc9Z1k3m/mIGBHSaZp8IfxSjlhH
	 OHWz/as/nVWDo9Z9su0VS51tKdHOQdQBRrgTESTeSPIwrt1b/bWnhundWb0nQv5YrGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRIPCQ7z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D91606A32F
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 15:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eRIPCQ7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC0371F0093B
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 15:25:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796657106;
	bh=celv1675l11+WRQBwLsDH7ag5FY0X95UALtYI4D7vgQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eRIPCQ7zrUElyMfAzAzSOjzyXt72zlyv6Ql74aA7RFhcwrWtVyzGi6YX8vSa3pcDF
	 nIZ38qIX8JJMYB540zMlXoQQDlQx9Hq9SW+3v9BVhe9uZtcluluWu1DbijwZ6tQzvW
	 3BIjH3N8Bzy6b/+sFfYKOfpbr74YV90cECjFSUUKP+eh+6bchulAo/cfaQL6VTsvzX
	 rZ/SS208xFF3dzVEIj7Bl/CJv5twlGcXBuhW+ssk0/5yLJfR5wNJN8wVrdY4/1dfTU
	 CO+IBogZKGjsmyLgXJdqmI50CQNy4Sgj5itW3/FPXHW0VJ2GVSedbH9ZsZiZIhIF9+
	 fnhDP73Q77EEw==
Message-ID: <sashiko-outbox-254353@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] landlock: serialize TSYNC without
 exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: linux-security-module@vger.kernel.org
In-Reply-To: <20261207-work-landlock-tsync-v2-3-c81abb696388@kernel.org>
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
 <20261207-work-landlock-tsync-v2-3-c81abb696388@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:25:06 +0000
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
- [Low] landlock: static tsync_buckets lock array creates per-bucket
  lockdep classes
--

commit 60f0b2ba4b7eb656c8b0d66c855d1f10fb8d70a4
Author: Christian Brauner <brauner@kernel.org>

landlock: serialize TSYNC without exec_update_lock

This commit replaces exec_update_lock serialization in
landlock_restrict_sibling_threads() with a hash table of active TSYNC
operations keyed by signal_struct, letting concurrent callers sleep
interruptibly until the active operation completes.

> diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
> index 2a209c9f5411e..9a5d3e7c14ce3 100644
> --- a/security/landlock/tsync.c
> +++ b/security/landlock/tsync.c

[ ... ]

> @@ -489,6 +492,127 @@ static void cancel_tsync_works(const struct tsync_w=
orks *works,
>  	}
>  }

[ ... ]

> +#define TSYNC_HASH_BITS 6
> +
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
Will statically initializing tsync_buckets with __SPIN_LOCK_UNLOCKED()
give each bucket its own lockdep class?

__SPIN_LOCK_UNLOCKED() leaves dep_map.key NULL, so assign_lock_key() keys
each static lock by its address, registering 64 lockdep classes (128 on
CONFIG_PREEMPT_RT) and preventing lockdep from unifying ordering checks
across buckets.  It also moves the array into .data under debug configs.

Initializing tsync_buckets[].lock with spin_lock_init() in a loop from
landlock_init() would let all buckets share one lockdep class and keep the
array in .bss.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-work-landl=
ock-tsync-v2-0-c81abb696388@kernel.org?part=3D3
