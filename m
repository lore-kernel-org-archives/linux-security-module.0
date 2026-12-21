Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865312;
	b=J7no76iazF6uohSRslgCfxYdEq7E44umE/ahvBGWOkCmM9WqWF/Fnn6UzAOQ9oyc8Zh1
	 qQSBnJk/K35w5ciYuNq+dkRL/S1hQ2yvqDav/mSNEybqIB3I6gMsd9m94u6aB95/2HR5H
	 p0bJJaAH4kW6YC9vhIiIa27Sdjg7bu7UN5C2h27Zv1+ONCID9jjQajiXPnuDPafkEYB/v
	 9M/FAeKr1Q/z8zdTni7ToSkWKYxXVggtom/wcKjRQmlDxYSUZvYcRong+vR6LcIxxPB06
	 a1oEie6xebXzp7dwSGiMNq2uNB1NTASzDN1HybWMpd0EeooHB5KYmfCpI4GNCVwOFUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0SFcuJ3bhnqbSDUMe8xk61CwdJz9v+dVoBEjzo7zHjM=;
	b=K41WKnnDP4C3JmwZQwVIzNsLslI3A3gepikP0S8wgiOzQuI6T6ZC8O5pSB1rqrjpsNj6
	 lUb9FTtP5mwEHKP01Me/A+eqHMR6sFihC5S/JoZexH+dzk1LgD7RzEQsXRFj1xnqy3sc8
	 m+LGiDvQ9p2h48dj/1yZc+w3PoclF02yJgxUFu3hAbWIJu17suDckcLPjDXUwqh1ZwsTX
	 6m6hFLVuCssDCod48LaGyRC+LYvm6ctvd6M5t33SaiRfzO7ndUpva+9al485ZjnrfuBLh
	 ZaYnJ1+wxuA0nKQF+OIlAVQCGvk4Jpv8JCrhE4b8HEwrnY20FHi1b7hW2Vbi+enHNsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PTSMdUj/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D4C606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PTSMdUj/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBBD81F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865311;
	bh=0SFcuJ3bhnqbSDUMe8xk61CwdJz9v+dVoBEjzo7zHjM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=PTSMdUj/b/eoU5s22vCHAahwhcvZVY1xTAiHTmOjA+CgZ9tdYokHNLziFIrcFivph
	 qYP5wBimqX+dzv0KJF9Dq3fYDTAVoeg26u/QbVo4PrR0ezhKjnp/TSvA3Xx0Z55c8K
	 9Yal0XW+oo9vvRw5foR/EDwxriNI45y3jZhz6EeiPn5nNpoerk920hRKJQt0vBK0t+
	 DjEak+pQ6M6SWJDV0N49TIWdmE94PdOxMuFcEtJXNC/IIYBszEubbD77Xms5AZsUdN
	 gteHnR1ac5C5LzvrP+50Me0yLch4ubLp8H2S7vmjT8wO+gy2dIZdhMZwe8iCjX0ISO
	 Vnzhyob4GjKIQ==
Message-ID: <sashiko-outbox-281847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 01/19] landlock: Define structure and config
 option for supervisor
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-2-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-2-m@maowtm.org>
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
Date: Mon, 21 Dec 2026 15:01:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] landlock: SECURITY_LANDLOCK_SUPERVISE is promptless and
  non-configurable
--

commit eae58b6f881206a66fcc794536477556252d48ee
Author: Tingmao Wang <m@maowtm.org>

landlock: Define structure and config option for supervisor

This commit adds the CONFIG_SECURITY_LANDLOCK_SUPERVISE Kconfig option
and introduces the initial refcounted struct landlock_supervisor
definition and lifecycle helpers.

> diff --git a/security/landlock/Kconfig b/security/landlock/Kconfig
> index 7aeac29160e8c..66a8584fb58c0 100644
> --- a/security/landlock/Kconfig
> +++ b/security/landlock/Kconfig
> @@ -26,6 +26,12 @@ config SECURITY_LANDLOCK_LOG
>  	depends on SECURITY_LANDLOCK
>  	default y if AUDIT || TRACEPOINTS
> =20
> +config SECURITY_LANDLOCK_SUPERVISE
> +	bool
> +	depends on SECURITY_LANDLOCK
> +	depends on SECURITY_LANDLOCK_LOG
> +	default y

[Severity: Medium]
Should SECURITY_LANDLOCK_SUPERVISE have a prompt and enable
SECURITY_LANDLOCK_LOG rather than depending on it?

Because both symbols are promptless bools, SECURITY_LANDLOCK_SUPERVISE is
non-configurable and always mirrors SECURITY_LANDLOCK_LOG.  With
CONFIG_AUDIT=3Dn and CONFIG_TRACEPOINTS=3Dn, supervisor support is silently
disabled and LANDLOCK_CREATE_RULESET_SUPERVISOR fails with -EOPNOTSUPP.

Giving SECURITY_LANDLOCK_SUPERVISE a prompt and help text and selecting
SECURITY_LANDLOCK_LOG (or extending its default condition) would allow
configuring supervisor support independently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D1
