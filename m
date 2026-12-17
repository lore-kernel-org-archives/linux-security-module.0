Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530194;
	b=xHuQjLtsL8PicmpMdSRiqARPwGvQNOH3iA9Vm29DhfvV/DThyKoo8ZThqCApG1L4YVvE
	 7yrMEKcGmeXMcyDSjD9nDqAxhCt9AxDyLmKna1JJrtMFgBKqM5f8OQQLVUmhd0s590d+b
	 tzJNf86eDuzptgLdtUV9yLcR4zT2p0zAvz+RTLAmafarYeubdnIGy7LXwHGSNCZssRAEG
	 p9owILCPh4lVmOmrmqQpQRbqicWIrY7s57VTAKfD1B/4P8bTJKqJFpanorJmYawArLizI
	 801rt8vt+PxFsC1vpqhm5usG5trIDTtiAvROHNyhnOPucur0JGvZa0RuUiO5bFnpFIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pk99ZpkcXwZYLiVGDuR+FR73eB2HvPOlE/o81nTvylc=;
	b=OZbRwEP62/jvWYdl33/mVOygRjStG47MFT94Zby4v+LmAEssVGkbJL2MpPXji5Mw4Tzl
	 5DsQ9LD1qzo7NrCW10EI5JYpQupLrkMExzKaHIMdPgvrbinN4PVLxnz8R7NQKu1PeofV4
	 cE52mDg6QUbXkf+LxxEc0IBfJ3+RFD3TrhJDNAyUV1kEtIoYHfw36BGrRD5IZ2wt/Q5NA
	 yG2aSNd+MeYOEhaeRxBaph2STHNqT9uV0h5Rgq96s9jisM1eoqRlEd2JtmHyW9am0d6GY
	 P422/3KhP9oeEZiz7xUVfDhCUVT/w/jxVW79BixbuCFHG3Y1MGwzbXVSYCPsBqXUwwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xr3IYl/2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51E2E606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr3IYl/2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D89131F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797530193;
	bh=pk99ZpkcXwZYLiVGDuR+FR73eB2HvPOlE/o81nTvylc=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Xr3IYl/2VOrzJBWD3V34xu2sKbFehAhrn5rhOvQSbw7A3jhMhv0KnoNtB4+uqlwTe
	 DESnERq2IWJTIOLUYquLYo8O4bKavM056W9HrqfqCS9cE+3IPJvDMexgsrh0b9mXLZ
	 Puha2ado1/NfNGQ8dQrgfMP6CplYckbJsNue0+LQ1f9rj7JfDb+3xH7YdzSyUCPFOf
	 jM9bPLM5v7hb9mkvazJfmjOSQl5BtKkccd+w4rk02F+NbVYh6DmfCcRSL3F45EQmWR
	 HW501Ysk3vOtqA0C3DjmOmYLPZwtZLUaOEiU4nINexf5zRhwRun4w24yaPXFsUDvm+
	 W3Q8EjCxg16kw==
Message-ID: <sashiko-outbox-275843@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/27] selftests/landlock: Assert
 tracefs_extract_field() results that are used
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-9-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-9-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 17:56:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: missing Fixes trailers for uninitialized
  read bug fix
--

commit e0dd3b55d31fd9bac5cd06c70020ba79b58b25f6
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Assert tracefs_extract_field() results that are used
>
> Several trace tests check tracefs_extract_field() with EXPECT_EQ() and
> then compare the extracted field.  If the extraction fails, the field
> buffer is left uninitialized and the following comparison reads it.
>
> Use ASSERT_EQ() for these calls, as the other trace tests already do.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This fixes uninitialized buffer reads when tracefs_extract_field() fails
in trace_test.c.  Should this include:

  Fixes: 2651712a15a0 ("selftests/landlock: Add trace event test infrastruc=
ture and tests")
  Fixes: 15dd86021b57 ("landlock: Enforce namespace use restrictions")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D9
