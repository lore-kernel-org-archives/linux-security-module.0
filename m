Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730390;
	b=PGbuWXzhAZuD4w+J7pkf+Q67rhFTVEXIomGUo3h5GLgvaVEHK1pdbrVu3njUO1+7Osev
	 seD/H7AJE/mwQxpxdpG9CqDDRX4jru2XBYaozjipw4JifP5ZX6f+qfyW6nVjmEsumlfpH
	 EFFqDtMF6RomnWaiAbU2le5FZWMKiIeNp2/aEYWbv3c5y9lr271GNXGyS65tjeG3RrAvq
	 Kuo1P+j2/8vTPsTjdEK+3eAeUimfd1w5jFw557vBeJd/jDD3ROdg5LYnncETIwykvu/ba
	 o//Db8csl1ZFg+LG+Lce0F2kZlavm+4MKeS/FndTRu1ZmvxDTo3fNEB4hVDOIVFwBOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730390;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UrBoOQDq76TxtUD0MC6PpSWwhE4sne5SUg8LpjTyVZI=;
	b=c4EavaJGPlWlOBuRb/BE+exK+YujZrpxSyPrzcsN9OMJaC0hLLz7we6zF+OgaJaq7uJf
	 XIMiMAzSOxEz+eRIaj0ZHpsnEL1rN2dq/N3O7HbjEmZb2nvFWLXPfVBFukMdKqm7hkJMx
	 71t0wQ2Qb+K2f6WljsTKSChbJlkL3vV10c/+HlVHq9INUIWieWgcETz2r3n4XE27txcr0
	 raq9Hs5kcC4X7lL2PJu70hD4CeF2TCJ/mZRkotvlW4M1UpI6WxWOEmgi42IIToj1t7/rf
	 SSFTkRGbsup5dHGHUJBJumKC9/PI0Z8hS9yhBA0LAk2RMITwWgbhn54+ZVRGcKrwOww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr71CcZI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D16606A32F
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 01:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vr71CcZI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E09051F000D9
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 01:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730389;
	bh=UrBoOQDq76TxtUD0MC6PpSWwhE4sne5SUg8LpjTyVZI=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Vr71CcZIxiYYIdvBTAuPafy6LM+/SDbELfwpc67VKL+B0A5715WTKremin7B36lVq
	 ghySWGuE6PTaKm/0No+oH884AZPlk28twyrasq6Uz7OLEXSNLr1/Y6Jqn4RSTcssdp
	 K3hIDZyeEhpNqNifbuvQch12+t32Q4pWTVUtnUQdyr2mBtrAgso+TyohooK0tK1n7w
	 V6aE706XPhSwrhC1Angy8piriSEtSU15J9OmfWIh4u/7oxSFxnkuWkp3pzjQQ5o1ER
	 VbEkE3c+zNlm9KSbKw8VngP+RboG1K9gBpoDA2kM7UajhAbyyFk08Ez65LUQL/pJ8q
	 XlhBOKHTeIL+g==
Message-ID: <sashiko-outbox-280013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/25] tpm: Refurbish tpm_transmit_cmd()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261220011037.1461168-1-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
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
Date: Sun, 20 Dec 2026 01:33:09 +0000

Sashiko has finished reviewing this 25-patch series:

- Patches 1, 3-8, 10, 12, 13, 17, 18, 20-22, and 24: no issues found.
- Patch 2 ("tpm: vtpm_proxy: Honor O_NONBLOCK on reads"): 1 potential
  issue (1 Low)
- Patch 9 ("tpm: Look up command attributes once per TPM space c..."): 1
  potential issue (1 Low)
- Patch 11 ("tpm: Reparent /dev/tpmrmX to chip->dev"): 1 potential issue
  (1 Low)
- Patch 14 ("tpm2-sessions: Resolve handle names before building..."): 1
  potential issue (1 Low)
- Patch 15 ("tpm: Reuse a per-chip command buffer"): 1 potential issue
  (1 Medium) and 1 related pre-existing bug
- Patch 16 ("tpm2-sessions: Drop TPM2_NAME_SIZE"): 1 potential issue (1
  Low)
- Patch 19 ("tpm-buf: Remove buf->handles"): 1 potential issue (1 Low)
- Patch 23 ("tcg: Move algorithm identifiers to linux/tcg.h"): 1
  potential issue (1 Low)
- Patch 25: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 2, 9, 11,
14-16, 19, and 23.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220011037.1461=
168-1-jarkko@kernel.org
