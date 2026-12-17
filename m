Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532911;
	b=WdGtXuTmHs/orhi9tG2bCAgoCDeeb8K4G3jgU3qgGedSn0vgBLBhlZAuigjsoZI8IMe2
	 O+ZVT5jSUNklHRdXau+51mGElrtx46TGKriwojA5SIk5bxiLUe4mhT+kNhf1yPAi9RDJa
	 Cln1YQPvBn1hhC2eGSO4KF3rWwlHujnMf1U4ugaVPW79/Ns1thtTe0cx6mCXz0ogmTB/g
	 +cC2bsBPM5rt7PDwqCKUR3ho9fkivzYCKbKN1wENipid1rSgV6xP0lHpK3/P+4WZgsCIx
	 Rbwkni6UUNnhAdG+tPnBXehWzXvGkwq8qyTBIohRDDKvq7Wj5Eyc6DL/rIdx6em/eQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aExuYjKk57OhKeZJkUd9ENCKvz2Y8kSxuFKsQP3RSI4=;
	b=WHm6ebzS5G6x68PseQomLVY2Wj5PrxKBC7zCsGU6s3tbogSGxGkqcKqSyV0RvhEmeEN4
	 rlcRLlt7pxI0ClipVUpSQSPgD3o3AOGYOcKDBG5SCguhj2gK2zuC1hZ9k9CWO2JJ8SjTa
	 aLM4so19SEsCVjtaLrjwyojGBppC1DQ/L0PsAUFjANToTGQt/4Y15fM/+wfsthWQb88RX
	 Mi46fqI7woGSmAyLNIRFZpbRufxFfx34xJwrQelCjM30wi+ooqaxRiZFL/FLGEG/EKif2
	 Cx3JgPHjW8MMB7SyYrdFeLjEeEKtzCYE6Wiw6Bxg/rBGr1584HbyKK7IRVqYNL8kh8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNm9vGU1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98159606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:41:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XNm9vGU1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 585291F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532911;
	bh=aExuYjKk57OhKeZJkUd9ENCKvz2Y8kSxuFKsQP3RSI4=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=XNm9vGU1KaDjLEwyA8FiqZ1Z5lkYO81pWsCji8i/5KiIUrqcgP3zv22H88G56XWDp
	 Q+bIyR7LPAAkPMwnqBV9ovFoIMeJa8tMxCk9fsg+gDcwMy4NjDvHyX/SVswTXir843
	 dixIIInInYD7pQZmNm2CuLNvVsyZWkaNHkI0dQtC230jjjqgcVabulcoWI5QdtINYc
	 QiF1iv4AXp34rSOivl127EZ31d0D+XoAu9WvoQp5yVY6HvznaAvoqtK+D8ABh0BmJ0
	 +niTbw2+xkgqhGFAD4c0JtH4FHHrzz7GZGNdHzT+U3ZKzv63OElcbKO2Pij/uI9j/f
	 dxXThCgnk/UtA==
Message-ID: <sashiko-outbox-275940@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 17/27] selftests/landlock: Fix SIGURG handler setup
 in scoped_signal_test
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-17-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-17-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 18:41:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: missing Fixes tag for setup_sigurg_handler()
  bug fix
--

commit ab1b6cd23726bb0709abbff92510dab8909d89c1
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Fix SIGURG handler setup in scoped_signal_test
>
> Drop SA_SIGINFO, and rename the function to setup_sigurg_handler()
> without the parameter.
>
> * Drop the SA_SIGINFO flag: This flag implies that we use the
>   three-argument sa_sigaction signal handlers, which is not the case
>   here. (c.f. sigaction(2))
> * Remove the "int signal" argument and rename the function:
>   The function was already specific to SIGURG and this is better
>   communicated through a different name.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This fixes the SA_SIGINFO flag mismatch in setup_signal_handler()
introduced when the SIGURG socket test was added.  Should this include:

  Fixes: f34e9ce5f479 ("selftests/landlock: Test signal created by out-of-b=
ound message")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D17
