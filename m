Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668071;
	b=Iauti4K/QG4IbjaGCVSiayS9pA2w+tpVpk3tsw6ahkeUwLE6SeiKYQmIcexP//Df8n+J
	 akYl3g2lo3qkPpHYS2TXiHimQ23EAGanaarmY88yv1/lqq7dz1LGbAMJKoAyr2jDBD7nv
	 4Vf+zgcTRRtO0uuGPF0C9inMHHiLUXab1PYyO5AMvot5rHzwp1dcMtEb1IpibA0FC3868
	 J258jEG3iUGO64EMjGg2ZNmKdRks44LiXJhXCKuLDPfHo4AOmlwF3aW+VIPqqWQ6qc+iX
	 1+STSTaxICk7hOUpnS8Hkg7/m6w/D2oLujOzQO3/WClnHDO1B4+QmJoNuorYPZo/Inw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668071;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0iUbMzOkFvx3arRCBadFlySlocLxzsT2xThyPiScYk0=;
	b=5O0oZND5WG5lg/z4DGOhxdsp5ltZe21k9kSe4TG/U5Y0DYfpVNCcytD1NKba6po2ffrF
	 xlBZzYKR4LmiETpVfL4yRWdgSjxfwe7fEtErpQnyeEj4rTuKK7tBfkX3a4LGthrw9450d
	 CpTUHJ4xCb7dQhlVFiIJmSXkN68AkHwR2wmtOgXl6fnwZgXe92wgTeFOVhhrsZGbxmHsa
	 6t8FwoRMuaTs7Rpie1HfEVx4tg6cZTdnlEB0jqxJsW/dwJPq2JYtosHO2F5oPMtr6Z67u
	 O9KwB7rTnQokZXGWEYNWpVMXXeFYXtk8d0V8Uo6PnVVZsG+eRunpX+NKvbxsND79K0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huBF0Bx7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC48606A31D
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 18:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huBF0Bx7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEEBB1F00936
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 18:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668070;
	bh=0iUbMzOkFvx3arRCBadFlySlocLxzsT2xThyPiScYk0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=huBF0Bx7ZCowuSf+5/w1UGcYuS7Tbr2gYzijUGDcoDLZgavKpQQpDeeYwiY/ulpTR
	 ToipuLCMRTSquu1Vq9oYhhnQygFuPIYT6p+dBd/w05SuBFYIAHGzOXLwd6AB2n+mZF
	 bvDrRYiOyXnAoa+WMtTuvWOwH0vLBwFkpfY4NNh83pAoznJdiK6m5/xS7KoykEPrtt
	 BdFKM6k6pS1rTzOmMq0pqUWDyUsRC/WF7Ry9Q17w+X1NmHBJkdSkPy7qcK9M/rmJlG
	 qGkKqwtD/TvJfp6qE1KGjOPXM4AOrX8dA1SQDk6v1686V3XY87b+PncT3ssEZ+MIYN
	 VXcn9Il27ZvUQ==
Message-ID: <sashiko-outbox-254727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] landlock: Document delegation through io_uring
 personalities
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261207171850.2666336-2-mic@digikod.net>
References: <20261207171850.2666336-1-mic@digikod.net>
 <20261207171850.2666336-2-mic@digikod.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:27:50 +0000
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
- [Medium] landlock: io_uring doc omits SQPOLL sq_creds and shared-ring
  caveats
--

commit 809909983541b78e47853430ffe034d9a042c122
Author: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>

landlock: Document delegation through io_uring personalities

This commit adds a "Delegating io_uring requests" subsection to the
Landlock userspace documentation explaining how a thread can register an
io_uring personality so another thread can open files under the saved
Landlock domain.

Link: https://patch.msgid.link/20260728084509.218288-1-gnoack@google.com [1]
Link: https://patch.msgid.link/20260617.aeNg7Aeseez4@digikod.net [2]

> diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/use=
rspace-api/landlock.rst
> index 7cc5fde482623..5a1b99e89e31c 100644
> --- a/Documentation/userspace-api/landlock.rst
> +++ b/Documentation/userspace-api/landlock.rst

[ ... ]

> @@ -688,6 +688,21 @@ both before and after the enforcement.  It is also p=
ossible to pass such file
>  descriptors between processes, keeping their Landlock properties, even w=
hen some
>  of the involved processes do not have an enforced Landlock ruleset.
> =20
> +Delegating io_uring requests
> +----------------------------
> +
> +A sandboxed thread can register an :manpage:`io_uring(7)` personality
> +with ``IORING_REGISTER_PERSONALITY`` to let another thread open a file
> +on its behalf.  The submitting thread selects the personality in the
> +submission queue entry.  Any applicable Landlock checks on the open
> +use the domain saved at registration.  Sharing the ring FD does not
> +select a personality or change the submitting thread's domain.
> +
> +Register the personality after enforcing the intended policy.  A
> +personality registered earlier retains its original credentials;
> +selecting it does not apply Landlock restrictions added since
> +registration.

[Severity: Medium]
Should the statement about sharing the ring fd be qualified for
IORING_SETUP_SQPOLL rings and rings with less-restricted personalities?

io_sq_offload_create() saves ctx->sq_creds at setup time, and
__io_sq_thread() runs requests under ctx->sq_creds.  Since Landlock
does not implement the uring_sqpoll LSM hook, a sandboxed thread with
a shared or pre-sandbox SQPOLL ring can run requests under that domain.

Landlock also does not implement the uring_override_creds LSM hook
checked in io_init_req().  A sandboxed thread holding a shared ring fd
can therefore explicitly select any less-restricted personality
registered on that ring.

Without these caveats, sandbox authors may share an IORING_SETUP_SQPOLL
ring or a ring carrying less-restricted personalities across trust
boundaries, or set up an IORING_SETUP_SQPOLL ring before sandboxing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171850.2666=
336-1-mic@digikod.net?part=3D1
