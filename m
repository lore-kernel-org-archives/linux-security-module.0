Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865476;
	b=NndFR79r7U1FZPnyU3M8UHVUwVZNKLrAzf+HglkeSaOp62uzio4p1D4Fwtp8Mim3php6
	 nnddkMeVYrliMjXViGCVyv6JdNEE/BYqUzISuNtjZ99JR8swf2+mJOtnGqHUvdrxtLN0K
	 nm+asQgx+v4fGnN70uZLopqqDvOsIWaNWkbC0i73Cq8sI/oWy+FykKey77ihfosEQACdi
	 AnWTDWoZ29Mr820UpAEGRW80+0oMiSxDFLlxoLFH0r34/Yc9ZUfnGaL67LbKHmUOoVIHz
	 JsFWRTEKTMPl14eSENnXHwwH60Z9mKobHUE607K2tvv9iuaDArcVsiLjVMokqQ6SLDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865476;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3TaSFcsSPQ7jfKz5++yyYYWnrcI8+RX0bieXO1A7kLA=;
	b=ZJj68ImFQqSLjxz1j9cU1QMihTWl8h7x5MPbAEX/EpQaKWw60rkOomtsDYl8Mm0j4f95
	 yJlv8CQsAXSWAQI1JM3nFmstYrfuk1BHvEode93Njt+/7478MDdRwflD2whY1ka+x6V6y
	 1Aan7xI7NrfpfBmHYjwZEPiJQi0UcGrxjh1bq9CPYgMkXzsKsdKboSrNpdcNxFuOQByhC
	 mEm8dT92JQj/iJsUAXP4EswLjp9zDdrmq5g9O6G1P/FASiIGr9BW3j8db3JQi3Hxd8Jxm
	 tcnoEv5Yt8Is0/W6dvlQ4BZLNF3m5nHjtJH6MnxVpW657Pq8+MVoxmfh+DcxFazD/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5MxflH1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D78606A333
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5MxflH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67E311F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865476;
	bh=3TaSFcsSPQ7jfKz5++yyYYWnrcI8+RX0bieXO1A7kLA=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=R5MxflH11hnrAvcOcX8ICzkT3sqTH+ym4FCPkP3j7lOnf5c6vHSClv4I2dZi9knsk
	 bMYZ9nFy3CM0/mi/fTAe7Hgn4LXYVMYuOAkYh5OSOiF1NNheZ+eEIyY1E2V83SlLyk
	 AeJnNyzQwlQp5fPb1NPehp70mLT303UFEQRKErguI2VbOQU05AgcpUjFAHTm9E0znb
	 SY5DAkyiG0ixQwI+s/WTAMsQLdfjM0e9ripiyshmqshYIwcOSSz30xYAH2+4saGky6
	 0K5zrcVz8ZdGfTCTb1Fr7MOsS0guCczaRHJxO+1AJwI6eQ4t4C2Ie6577A1I5YYE3T
	 EUKEicPYUiQ6Q==
Message-ID: <sashiko-outbox-281856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 04/19] landlock: Implement uAPI for creating and
 committing to supervisor rulesets
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-5-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-5-m@maowtm.org>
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
Date: Mon, 21 Dec 2026 15:04:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] landlock: unbalanced landlock_free_ruleset event on supervisor
  OOM
- [Low] landlock: fop_supervisor_ioctl() kernel-doc returns wrong fd
  type
--

commit 17263812392dbc4b6111457f31fcae195f7de9dc
Author: Tingmao Wang <m@maowtm.org>

landlock: Implement uAPI for creating and committing to supervisor rulesets

This commit adds the LANDLOCK_CREATE_RULESET_SUPERVISOR flag to
landlock_create_ruleset() along with the
LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET and LANDLOCK_IOCTL_COMMIT ioctls on
supervisor ruleset file descriptors, bumping the Landlock ABI version to 13.

> diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
> index b626de5581247..e37fcfc50f1bb 100644
> --- a/security/landlock/syscalls.c
> +++ b/security/landlock/syscalls.c

[ ... ]

> +/**
> + * fop_supervisor_ioctl - Handle ioctl calls on supervisor rulesets
> + *
> + * @filp: The supervisor ruleset file.
> + * @cmd: The ioctl command, one of:
> + *       - LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET;
> + *       - LANDLOCK_IOCTL_COMMIT;
> + * @arg: The ioctl argument (flags, must be 0).
> + *
> + * Return: 0 or a supervisor fd, or -errno on failure.
> + */

[Severity: Low]
Should this say "supervisee fd" rather than "supervisor fd"?
LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET returns supervisee_fd (backed by
ruleset_fops), not a supervisor fd.

[ ... ]

> @@ -316,18 +467,19 @@ SYSCALL_DEFINE3(landlock_create_ruleset,
>  	ruleset->quiet_access.net =3D ruleset_attr.quiet_access_net;
>  	ruleset->quiet_access.scope =3D ruleset_attr.quiet_scoped;
> =20
> -	/*
> -	 * Emits before anon_inode_getfd() installs the file descriptor, while
> -	 * the ruleset is still private to this thread: no lock is needed, and
> -	 * the event cannot race a concurrent close() freeing the ruleset under
> -	 * the tracepoint's BTF read.  This is the last point at which the
> -	 * ruleset is guaranteed alive and unshared.
> -	 */
> -	trace_landlock_create_ruleset(ruleset);
> +#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
> +	/* Create supervisor if requested */
> +	if (is_supervisor) {
> +		supervisor =3D landlock_create_supervisor();
> +		if (IS_ERR(supervisor)) {
> +			landlock_put_ruleset(ruleset);
> +			return PTR_ERR(supervisor);
> +		}
> +		ruleset->supervisor =3D supervisor;
> +	}
> +#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
> =20
> -	/* Creates anonymous FD referring to the ruleset. */
> -	ruleset_fd =3D anon_inode_getfd("[landlock-ruleset]", &ruleset_fops,
> -				      ruleset, O_RDWR | O_CLOEXEC);
> +	ruleset_fd =3D trace_and_create_ruleset_fd(ruleset, is_supervisor);
>  	if (ruleset_fd < 0)
>  		landlock_put_ruleset(ruleset);
>  	return ruleset_fd;

[Severity: Low]
Can this emit an unbalanced landlock_free_ruleset tracepoint event when
landlock_create_supervisor() fails?

landlock_put_ruleset() drops the only reference and calls free_ruleset(),
which unconditionally emits trace_landlock_free_ruleset() before
trace_and_create_ruleset_fd() emits trace_landlock_create_ruleset().  This
breaks the balanced lifecycle invariant in include/trace/events/landlock.h.

Allocating the supervisor before landlock_create_ruleset() and releasing
it with landlock_put_supervisor() on failure would keep the create/free
tracepoint pair balanced.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D4
