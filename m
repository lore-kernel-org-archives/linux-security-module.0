Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118890;
	b=2K3tTt1gpUaOpJE/pw9cIKN2FqZtL2bDJYnvIK4PY9bAnHs2sw3AcQ7tPc27sO8lBLOd
	 p9tc1VqUdyd8Z0WJXNXftBGZljN32QCzMkmmy3Rb8DT9iquxoz8X0AHxMs9W6aUYd2PjT
	 P7CrmlTEmhOicPeWsSTs6R4+JnhugRCt1uIphbnYxU2SXil1rNjaitzjI9zT6yPgTWZnt
	 9+o4/io2ePA7ILwktT2ILaNg5w4Rpisd7bRA8ARAIzqFtlF9+x3CJ7GWiMKcPNCtyr4mj
	 Tr0PZHP1aBh8l7DZW8aYMIo+3EjHSIF5+FbdlLxhhktj8dlZ7Y8Vo8ptDWTvxyFsaDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qAhgPELlqoPr6Jlmpnssd7lJOVHxnGpWaZWth5gtRfQ=;
	b=rdDIsjbmzYV0nu9pU7egCpaAbNEH3qAOkJbGLq2DrIP3zBjigtKwkQRzp8LLQzbod4Pe
	 5ccThDfR/sERCusFDM8S06DY9pTwPDC2B8+9smysc32v3qNOU/u3vcV3T+aEVpD7Hq/O8
	 WQBP5RotwhIVjQM1Ntd2+vWS7234GH0/aubaAeBqFMjY2t4/nVCIGHdNQ/tuBtU2AZPue
	 fB+Vs3Va8nFtBGFTKGOyWpzDY3DQ0NDnZzsmnWyAafd0NiT4mDxf1LM0/jRQhZG0Yz57j
	 C+upwkkYkuI8WCxq6V1fCNtE8Hr1OpPgqXd/lhODoWib3nb6BKGvTyNHdWTpwXOIUSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="exNY/SUw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3822606A31A
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 23:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exNY/SUw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D0F31F00936
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 23:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797118890;
	bh=qAhgPELlqoPr6Jlmpnssd7lJOVHxnGpWaZWth5gtRfQ=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=exNY/SUwdz8obgy4XuffacXdSecjwP1mXaqxww592pm2nz2wmYAMd0QGHsv9f/npp
	 Qr98YnsNjWosIx+TCCzp7JDY8XMe0k42/BSDl/qsFfYg/eEHK7D5L0zEVtB/LrBgTU
	 8ZLYYLXF56okOs7rJTf6d335QHrKP8tKPHeySgL0C68cue9OwaBy66wIgDbZd1Gwod
	 Me9AO/RCEJ9XDpPqNgC7OvZNLbHGhmBdv09n683enScCtNjqAZC8bWVnystNjBfAG2
	 nkxuxJ5yQJTVhfdYFLiL/t3S7+vOrGXBYIB+DFbWkgZggdR/gX+YkexX1kZqJ178j/
	 py9PlO+wVY+Ng==
Message-ID: <sashiko-outbox-266123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] KEYS: keyctl: Introduce optional
 CONFIG_ASYMMETRIC_KEY_PKEY
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261212232652.4115402-1-jarkko@kernel.org>
References: <20261212232652.4115402-1-jarkko@kernel.org>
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
Date: Sat, 12 Dec 2026 23:41:27 +0000

> Many kernels need in-kernel signature verification but do not need to
> expose KEYCTL_PKEY_* operations on asymmetric keys to unprivileged
> processes. Enabling CONFIG_ASYMMETRIC_KEY_TYPE currently does both.
>=20
> Make these operations opt-in through CONFIG_ASYMMETRIC_KEY_PKEY, which
> depends on CONFIG_ASYMMETRIC_KEY_TYPE and selects CONFIG_KEYCTL_PKEY.
> Require the new option for the PKCS#8 private key parser. When it is
> disabled, omit the keyctl() callbacks and stop selecting CRYPTO_AKCIPHER
> from the public key subtype. In-kernel verification uses CRYPTO_SIG.
>=20
> The Turris Omnia and MOX drivers use their own signing key type. Let
> TURRIS_SIGNING_KEY select KEYCTL_PKEY so neither driver needs
> ASYMMETRIC_KEY_TYPE.
>=20
> Cc: keyrings@vger.kernel.org
> Cc: linux-crypto@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: linux-security-module@vger.kernel.org
> Cc: David Howells <dhowells@redhat.com>
> Cc: "David S. Miller" <davem@davemloft.net>
> Cc: Herbert Xu <herbert@gondor.apana.org.au>
> Cc: Ignat Korchagin <ignat@linux.win>
> Cc: James Morris <jmorris@namei.org>
> Cc: Jarkko Sakkinen <jarkko@kernel.org>
> Cc: Lukas Wunner <lukas@wunner.de>
> Cc: "Marek Beh=C3=BAn" <kabel@kernel.org>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: "Serge E. Hallyn" <serge@hallyn.com>
> Suggested-by: Eric Biggers <ebiggers@kernel.org>
> Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212232652.4115=
402-1-jarkko@kernel.org?part=3D1
