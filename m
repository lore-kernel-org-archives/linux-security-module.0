Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181505;
	b=JoqGDBAmkcFqQQrDdQIL4sCNVRwNG5LSVKfMs6veqEW+JDnYndkx2on7Osb4SZsIKhFZ
	 EhojOuB4UC49Jc02WU20GDcW1pbgPvSMLXwJE4kuLQdk1ieBA66QwvCfJcimHZ9yM8x0V
	 2J9cdWIs/QdU+L8XjceFnJYTQSG5ENIz8A3Y92pYhsxKKm+0sJzd0kI5jL4efkeRSf6J0
	 15WHpA4eezcsDdprQ4dTOSe/kssBJPVk9e4LuY+l440ho/Ce5PiFUL9OHcSFJfofv+l2s
	 mw6dHMFvvrHvOSawnh+Vk98jtFhqFyuCu4qqQ4+YU1+cznA/EbIiQ8McgQHRsnnSb5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181505;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2OV8vStNTlWKPV2hjWqJq4CDaO5WCUDQSDLVmERKMfA=;
	b=E5OB9+59dFOqaPJnwq4ZJxq403Y0txJTHZq7lOUrmO39nyTcunsEaH+cPhfpnrmo7T7G
	 HtzRCnROM1Ob18s4AId0Ch+TuZn2ilbCQDX18sXE3bclnLe6AA1BuPSGzwCSVtTZ0Hwv/
	 B3lnSCR8RM4vcF5w4/cxRpBhw3ujKK5vvfs7ekqD98KaPREm1Q+uOSFCaAyO3jRzj+mtj
	 RI0tQmqvN7JzgW6X4DsK384gqrkAStb5aYNWzVL1pnmzc6Z8SP0ztBCLR38YPmyaPxBKY
	 8iseP16P+BRso8jfrdMBKCXEinosabkZ+T01PPsTVlWftsPE2jOp9f1OhgMKWnM5pHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIxqRU04;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B97606A31D
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 17:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIxqRU04
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7E3C1F01562
	for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 17:05:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181504;
	bh=2OV8vStNTlWKPV2hjWqJq4CDaO5WCUDQSDLVmERKMfA=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=jIxqRU048SZSZldPNekYda/Kx3Z2BatG4vERyfBY2LvyTZco/pira0CW2wgxAcUGl
	 /SZnZIbjvjy44fo2fCnMcjm20zzQ8GnOWVufpMDH3iBJESWIIvA3Wsnps4Tc/MqsMC
	 Ogqef6J8CT4U66IOSMZ6e1Zu0riWA9TJtaL4YAT4th+v+RSRa+3dm6TqOe3wSUqb27
	 AxWlVCBrxYT241AUAZfuk7CmQQN7YF3xuTHSKq79pEUyjXJQ+i5QO+XurXmLyulPft
	 yLfjtwCUp9upZEaRHmANeqDGp5MwIkL+NzxzuqkAPLOimnkSCo0QUdUhIN96yZnLRf
	 F/9CxOCwBZ8og==
Message-ID: <sashiko-outbox-267028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] apparmor: keep the onexec stack flag out of the
 change_hat token
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261213165752.1477921-1-fabrice.derepas@canonical.com>
References: <20261213165752.1477921-1-fabrice.derepas@canonical.com>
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
Date: Sun, 13 Dec 2026 17:05:04 +0000

> struct aa_task_ctx uses its token field for two things. While a task
> is in a hat, ctx->token holds the secret that aa_change_hat() requires
> before it returns the task to ctx->previous. aa_set_current_onexec()
> also stores the stack flag of a pending onexec transition there, and
> apparmor_bprm_creds_for_exec() passes ctx->token to handle_onexec() as
> that flag.
>=20
> So when a task in a hat sets an onexec transition, the secret is
> replaced with 1 for a stacked target or 0 otherwise. Code running in
> the hat then no longer needs the secret to return to the parent
> profile (stacked case) or to switch to a sibling hat (non-stacked
> case), and the kill on a token mismatch, which defends against
> guessing, is not reached. The hat's profile has to allow the onexec
> transition: it needs a change_profile rule that matches the stacked
> ("&"-prefixed) target in the first case and the plain target in the
> [ ... ]
> changelog were prepared with AI assistance (Claude Opus 5.5).
>=20
> Fixes: 3b529a7600d8 ("apparmor: move task domain change info to task secu=
rity")
> Cc: stable@vger.kernel.org
> Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213165752.1477=
921-1-fabrice.derepas@canonical.com?part=3D1
