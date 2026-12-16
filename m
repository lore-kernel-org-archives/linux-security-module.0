Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398094;
	b=Gqtk0wb/3bIAKm04UYpLN6QBEu6rKCb00yIna1nfeOsiSVRTkCo+hiI6bbvAxCnM708F
	 0vf5zrJZ1mTxEHlVVDQmPu3x76aUshar4yfhTLAVgiikbs9vUSXeO94R7yVxf2tzHnCOn
	 kxKhpKs12a1W4DSd3xv6gajveIIBa7vGSF/bObthSNoekb5GOhHq6ck8PTUXTUU0Q0God
	 /xzRWs9T6TJFx4rBnA6/cQtpUNuZ6nNezr/oXkvtVHLuHlNagWkNK57m1ykKH+50OR3Mc
	 FMfCZPFHCkapatlidcSAMO0frkxXOaL229EaId6mqh40S+tsIzrvVDWmZwmqpKpcpEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398094;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7HAV18kHJzMIgKIGnepvQEMYCzOEWRsEDj915TXc10E=;
	b=fpxyUBmgtSpabPsZ9Ou537285tKoDSAALRXLEv+zl1hI5GOMdzmGournI2HAfE7j7vx6
	 x3U81RgmuZKrFu7IlBNwBQAGFcMw1bTDflssf0uHApBWiVDh45yA/m42Nax01QsBnuQHe
	 fA1oc+3z8j3Dk9+VtDeeL+NQOTboNd1sKJ7HjpL/lE1Gc/KJqXK57V3BIUeA+CZ8JJBRN
	 boOMjblFCEv9Kj1tDJQ6WypiJfLlaArAX+Q5aDqxvY9uuNzQf7JlXrV84N6kKQTL3moEx
	 Sd2KwvKZYySXw2ldOn4neL4kLhfObwGYxExUmkJ/lWSj2tV8d2qAOF36Nxip55X0GDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iurQ9kS5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53BA606A31D
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 05:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iurQ9kS5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 218C11F00936
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 05:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398094;
	bh=7HAV18kHJzMIgKIGnepvQEMYCzOEWRsEDj915TXc10E=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=iurQ9kS5Yd9pHo9lBdZ9Gm+QzTRWYjVh5CWLR5ZVoqj3vVB/xuaB34qV+hB+qSUgH
	 pbk6fuP3tmO8iwiHQPeFyFTOlVmXteqWa+zwqikdUdqo/tc56gMgvhUk0Ll1W1IRe2
	 oE/4hzJSOokbYOx48IEeiLYtturdWzIU11mpqD5wq/tTrE1IdTTM2OjIX/Rntw+/qa
	 N8K9V2+t20jAkCI9aA7guQVRBxEhznryMoyJ9LqtZYy1d9fCQciOaVzUac7APBHaFQ
	 g0LAUy+yqQSHK7LPc5TsOYX9hvt3JPNqcg9sUp0oGRHbynYEA3y6XSLyGN9dIWyOfX
	 nNaUfqnw/wKBA==
Message-ID: <sashiko-outbox-272145@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] landlock: Index the TSYNC threads to avoid quadratic
 lookups
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261216-landlock-tsync-index-v1-1-951011252e9d@qq.com>
References: <20261216-landlock-tsync-index-v1-1-951011252e9d@qq.com>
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
Date: Wed, 16 Dec 2026 05:14:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] landlock: open-coded hash_ptr()/roundup_pow_of_two() and missing
  log2.h
--

commit d4bbe2237cf581178f2983c264ba144bb4a304ad
Author: Zhuangzhuang Wang <3050681779@qq.com>

landlock: Index the TSYNC threads to avoid quadratic lookups

This commit adds an optional open-addressed hash table to struct
tsync_works so tsync_works_contains_task() avoids quadratic linear scans
when synchronizing large thread groups.

> diff --git a/security/landlock/tsync.c b/security/landlock/tsync.c
> index cfa73a2a67cad..64a781c71775f 100644
> --- a/security/landlock/tsync.c
> +++ b/security/landlock/tsync.c
> @@ -10,6 +10,7 @@
>  #include <linux/completion.h>
>  #include <linux/cred.h>
>  #include <linux/errno.h>
> +#include <linux/hash.h>
>  #include <linux/overflow.h>
>  #include <linux/rcupdate.h>
>  #include <linux/sched.h>

[ ... ]

> +static void tsync_works_index_add(const struct task_struct **index,
> +				  size_t slots,
> +				  const struct task_struct *task)
> +{
> +	size_t i =3D hash_long((unsigned long)task, ilog2(slots)) & (slots - 1);
> +
> +	while (index[i])
> +		i =3D (i + 1) & (slots - 1);
> +	index[i] =3D task;
> +}
> +
> +/*
> + * tsync_works_index_grow - builds the index of s with room for @n entri=
es
> + *
> + * Does nothing if the existing index is already large enough.
> + *
> + * Return: 0 on success, -ENOMEM on allocation errors.
> + */
> +static int tsync_works_index_grow(struct tsync_works *s, size_t n, gfp_t=
 flags)
> +{
> +	const struct task_struct **index;
> +	size_t i, slots =3D TSYNC_INDEX_MIN;
> +
> +	if (n < TSYNC_INDEX_MIN || s->index_slots >=3D 2 * n)
> +		return 0;
> +	while (slots < 2 * n)
> +		slots *=3D 2;

[Severity: Low]
Could tsync_works_index_add() and tsync_works_contains_task() use
hash_ptr(task, ilog2(slots)) instead?  hash_ptr() avoids the cast and
already returns a value in [0, slots - 1], so the & (slots - 1) mask is
redundant.

Similarly, the loop in tsync_works_index_grow() open-codes
roundup_pow_of_two(2 * n).

Finally, tsync.c calls ilog2() without directly including <linux/log2.h>,
relying on transitive includes that could break the build later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-landlock-t=
sync-index-v1-1-951011252e9d@qq.com?part=3D1
