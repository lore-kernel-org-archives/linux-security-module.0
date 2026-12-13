Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797189850;
	b=LFbMqHwHGhN4ZW0ZK4YoFm+aFabwORFJd0Gkl/IJqNiaiDh0IJTO9PwzT4BX3pE6d1qR
	 lzRynUcOSBsUUAlYId5JXB/s1no7iCkSuhFyv1k080XZBcvMR3efkfJ1yFW6w2d2kSu9B
	 Shkl+ck6BA+0ObBwS5utjd9Ng7Mg3nRvfKQZ860Xn5lvpoM72BL9X6fTZAt82NejH3pxk
	 r3/UDPGF3yXWWDCVmDB33r342fbZgpGdKFaTnUWKH1itdxOhbpckoU6CD2SfMx75Sjbbk
	 LICtMytPSzbw+TP/kJqzvOX7VevvwYFFCfUY4qqfFygoEZeBNUF8GL89nOn5ffv83Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797189850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z9RkHPApKzIxwFfb3LZRkeRDud8Y2cS+cG+pQmMeLTQ=;
	b=Ryq6C8gUxg+R3GfyZM4el/EjeE7qPcRZklq9iOVk+7bmw1REqCxQkJU3BUF/m/bs0Kiz
	 ybGQWmMqCkfc+relaL/46QmasvTOp0Z6RbLXHHiHH6dS4MnAc7yxGArLxL0P9F7jDkqZ6
	 2r8LM/ZQs8KKVrg+hf4tPnSIvZAJaAfj278aEtYf+YiXgApz+/rp8iphiVCZtmUvhyDpC
	 Liqye/I0RGybvA9rUA26eGSiDteBjljaxGhb68Mz8Ej6+1vaMtfcJEell5wx3jL2OC5/E
	 wFarHiM6+K4r01pdPJzqgVPinBe1s/ju9gXuwTULPwPDASY/O6Xj4nNbL5JyVXCNZHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmjOsWyJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3213606A31D
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 19:24:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmjOsWyJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B68241F00936
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 19:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797189849;
	bh=Z9RkHPApKzIxwFfb3LZRkeRDud8Y2cS+cG+pQmMeLTQ=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=UmjOsWyJqIhGAE1ygb8eZf4V3yQI2KzGNgt7wxbi6ABsm1z44jCtUAtowH05SJ8DK
	 OasUFqGriFy0NlIX4gc2gjz6pQJdNAA99B2Url/P5E6ZBcS8+wNYgylJ20V1FkZ3iD
	 ptVpd9wEP8lrl2SUzl4I7tb4R1nt9B5cfudG0m/hs2a+BFnXk558+AI4XxJnGFh4nV
	 QS/F6mepYPU7V0E0/UTPWF9KUodW4pmY1FYGARS7RN1FkCAuPOFsD9reAo9jzxP+KI
	 P7R8+enlTKER+a8txhKJEUG3RgFA4coUz8opvORSoQKwNXUcN+WdzGEZNnZs+OybJt
	 3gSN8FCCZ5xDQ==
Message-ID: <sashiko-outbox-267183@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] landlock: Document missing errno cases
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261213191649.199292-1-m@maowtm.org>
References: <20261213191649.199292-1-m@maowtm.org>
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
Date: Sun, 13 Dec 2026 19:24:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] landlock: sys_landlock_create_ruleset() ENFILE doc says file
  descriptors
--

commit 36547cad90f95a124209fb2526fc725873d9b756
Author: Tingmao Wang <m@maowtm.org>

landlock: Document missing errno cases

This commit documents missing ENOMEM, EMFILE, ENFILE, and E2BIG error
codes in the kernel-doc comments for landlock_create_ruleset(),
landlock_add_rule(), and landlock_restrict_self().

> diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
> index 29e9d5d7399d6..f3314284efa99 100644
> --- a/security/landlock/syscalls.c
> +++ b/security/landlock/syscalls.c
> @@ -222,7 +222,10 @@ const int landlock_abi_version =3D 12;
>   *   scoped;
>   * - %E2BIG: @attr or @size inconsistencies;
>   * - %EFAULT: @attr or @size inconsistencies;
> - * - %ENOMSG: all handled access, scope, and permission fields are empty.
> + * - %ENOMSG: all handled access, scope, and permission fields are empty;
> + * - %ENOMEM: Out of memory;
> + * - %EMFILE: Too many open file descriptors for this process;
> + * - %ENFILE: Too many open file descriptors for the system.

[Severity: Low]
Should this say "Too many open files in the system" instead of "open file
descriptors"?

ENFILE is returned by alloc_empty_file() when the system-wide limit on open
file descriptions (fs.file-max) is reached, whereas multiple file descripto=
rs
(e.g. via dup() or fork()) can share one open file description.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213191649.1992=
92-1-m@maowtm.org?part=3D1
