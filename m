Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583423;
	b=hZzaLjkEGX3AKN+TLP5WgYQk0WBG2yK/mIC7ngtwGleR57txXOPAoTjQx4aGBTMvErkm
	 QlTd1iwwNIQQUKxaH0SpTSJKTPfdA27YsEa94/7hMk4kmLQxL1jpl7kTYagmbRF1t1pvF
	 Qyq4v3tk3rswDy2wDGnxGp5zZcUNUDake+Mki5I2UWKwzvrIcmaCCsrJW1rgVNcQBVS25
	 SlyP9gcuOdAYdmtww7xMJvCMqUqZkTg+2541cv8Snc1YGAvFJiDnqvyTaFdfI9piiWzb1
	 VyRvomVfqp7cpemlfwmju6iUkzzbcHqLDcl6czqWK8JG1LB+QWchLgjpK6B2gqT0xTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583423;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bDLdlwd3NrmSomVEvk9+qpvJVmBNM2tXpc0/X06P68g=;
	b=HqzBkTHWccFVOQ0rHwhqKs+jDNtjZihOg/uPRT2ReOa26nEKwhN6QVjGpc+TIUXD3pEi
	 U+hkjMxPQpLofK7TkavDiJp8C14Jx8aP1WAq/wvkvKsK9TDXOC4LSd0ACKEw5L+EnWgS3
	 ExYVSrVR85yVrLwhNYS0aPb5fIjT2+sQ22TQPOzOb/CSFnpGrik0K0Hdz71CEtbe+JYlr
	 pCiVzVFcqAXG8/xXK0GeZQNJZo84Cu9TdwjssaXvOAghN2LbqL8rLpEVLv/KvpnJyAsXR
	 3QU+GRewzujCnFT5Q7FQ6LtWI+UK+C+tklngS088g3Mv40lbm90x0lCVyhpt1ky2Cnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NrRHrt9/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51340606A32D
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 08:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NrRHrt9/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D87AF1F000DA
	for <linux-security-module@vger.kernel.org>; Fri, 18 Dec 2026 08:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583422;
	bh=bDLdlwd3NrmSomVEvk9+qpvJVmBNM2tXpc0/X06P68g=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=NrRHrt9/YDx+ZQJgybsk7oNFQBOlULcNfeD/kjJDI3WSPPgC4lV98X3RQm0Lpg6bK
	 AIKrF0hib3QCWV71FTa6eKJbJG/tbctoXlvSmvCbC9vJcWTYGcvkLAPPOoe3isQ2qY
	 s4wOHvdELaEksM6Uucwfi6OqBGBG6N4hyKuYe+h44c6Ac8IHiiiaLQmcYJXrh4VTG1
	 FrDErgKsY5qxB/NSFq6rzIbRjswNFtsLa/2Y44GybiL74fueKHQ9AA76TqP0TFPHa+
	 serurAJB1912aY31afTW8B+hRvobY5yjaEqnG6CLyS/gZZqt2qgPtmB10k7qIUw46j
	 YD/uESaZt6FWQ==
Message-ID: <sashiko-outbox-277020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] landlock: Simplify layer mask initialization
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261218083537.632613-1-cui.tao@linux.dev>
References: <20261218083537.632613-1-cui.tao@linux.dev>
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
Date: Fri, 18 Dec 2026 08:43:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] landlock: test_init_layer_masks_zero_request() skipped without
  LANDLOCK_LOG
--

commit ee895cb84bca1c6642ccb87eb0f25b779c170d14
Author: Tao Cui <cuitao@kylinos.cn>

landlock: Simplify layer mask initialization

This commit drops the early return for empty access requests in
landlock_init_layer_masks() so the existing loops always clear the layer
masks, and adds a KUnit test for empty requests.

> diff --git a/security/landlock/domain.c b/security/landlock/domain.c
> index 71756c68d08e7..4c0a0defb8fb3 100644
> --- a/security/landlock/domain.c
> +++ b/security/landlock/domain.c

[ ... ]

> @@ -665,6 +661,38 @@ optional_access_t landlock_get_quiet_optional_access=
es(
> =20
>  #ifdef CONFIG_SECURITY_LANDLOCK_KUNIT_TEST
> =20
> +static void test_init_layer_masks_zero_request(struct kunit *const test)
> +{

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(masks.layers); i++) {
> +		const access_mask_t access =3D masks.layers[i].access;
> +		const bool quiet =3D masks.layers[i].quiet;
> +
> +		KUNIT_EXPECT_EQ_MSG(test, 0, access, "layer %zu", i);
> +		KUNIT_EXPECT_FALSE_MSG(test, quiet, "layer %zu", i);
> +	}
> +}

[Severity: Low]
Should test_init_layer_masks_zero_request() also run when
CONFIG_SECURITY_LANDLOCK_LOG is disabled?

This test and the landlock_domain test_cases[] registration sit inside the
#ifdef CONFIG_SECURITY_LANDLOCK_LOG block, and the loop reads
masks.layers[i].quiet unconditionally even though that field only exists
when logging is enabled.

CONFIG_SECURITY_LANDLOCK_KUNIT_TEST does not depend on
CONFIG_SECURITY_LANDLOCK_LOG, so builds with CONFIG_AUDIT=3Dn and
CONFIG_TRACEPOINTS=3Dn silently omit the test and leave the non-logging path
of landlock_init_layer_masks() untested.

Guarding the quiet check with #ifdef CONFIG_SECURITY_LANDLOCK_LOG and moving
the non-log tests and kunit_test_suite() registration outside that block
would cover both configurations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218083537.6326=
13-1-cui.tao@linux.dev?part=3D1
