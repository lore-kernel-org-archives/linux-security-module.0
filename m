Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795904545;
	b=1c9d5NRi1YIWMc44vvvxwidsamFukAgOIq7Haf6a6kSmZMpJ9V9lrgC366c0vSz+8VVX
	 UThJHazf79JtkSnyG6CRhRXFM/98eaJjA1Kf5y4cdww7CGh/3lwjo5WxRQe8EuhyX4LGB
	 EU7kFHTmkTJ84I/E81maGk64yWAOWAH31FLmPKvzSY9nvH6QtO1sQwafrdvofJ1QnqbsN
	 /xIQZTnZ79AdtDETAjB4AnPLV4JEqjwy37gL8E4+X3oyr/bPSVTOEuLRwImpV3ne4Djcn
	 KHrNcJtWB2E4eW+uh4BAhRCR3xaSXPFvZozjgNbPgUrVpncFYgpWhG5MM813pxwvWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904545;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=nKgjUpw+kYlHcj+SuvAZEMEpFcJ4jiBmTXms31WB5Lw=;
	b=1XIqAULQUQU3+B5XuXSwOCWFdw5p0+BNaI+GqZQO5Dp8y4gNRfNX0XTyHM5CCqOXOM0e
	 dWpqLSlRE221evG2uBkAeaBK43wGSjcYObiuSy80sJl+D5eIc8WmIrQ80MMZrHXx5/3Jj
	 CRd0zeWBZrvHSXSizie1/nUczayAU4q2qCE3lYljnj3at290EFXoLCaJ9rF8c8hEMKUO7
	 jW5JRp+9FY6VXwlfSbWYpFNDcsOw4xdw/Gf33qF/pQUzODYMx6q6/IwfnEC6e09hnP4tn
	 q3lponeKdeDVdGMv4VsvMngawDLZsfowEkCpAgSsasc/peuZ6TxtEY1yvJdyRv2TiQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaTADvhe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB31606A31C
	for <linux-security-module@vger.kernel.org>; Sat, 28 Nov 2026 22:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZaTADvhe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D16F1F000C1
	for <linux-security-module@vger.kernel.org>; Sat, 28 Nov 2026 22:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904545;
	bh=nKgjUpw+kYlHcj+SuvAZEMEpFcJ4jiBmTXms31WB5Lw=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=ZaTADvheYFaRHtYXyj6EjxzXzeFwDqUrgZuVuT1RdYoOlwo3SdwkPkGZy8Vpr+ZOS
	 Fcua75FhiKnhi/RANSW6Foj039M42LYBmBqS8KDTif8i2HarFKl0kd7iFxDZGBtxJL
	 23p3Gv6OeAyDNaT9HYuGSNu9L0lwdQTY+Y9HuPex5baqs967Oq4Rs058fdPm7TocQl
	 lnel0dMWonWRySCzr9IKlieRJWNeX2nzIhZ5OEfNNRAfxn+hb7qpsTQkGxh0mwff6Y
	 Ck00Geb2FdclXTCAQbbhFycqVLzfJYJ46H3B9PcBc6nl32/nXHJVQcTa4rOHg1PE6o
	 OlaKNmcSHBg6A==
Message-ID: <sashiko-outbox-239092@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 00/18] KEYS: trusted: asymmetric keys
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261128215621.2253928-1-jarkko@kernel.org>
References: <20261128215621.2253928-1-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 22:22:25 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 18-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128215621.2253=
928-1-jarkko@kernel.org
