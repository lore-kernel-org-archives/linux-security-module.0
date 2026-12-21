Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865661;
	b=GzAinQx7lKcIIBImOvYoUTSSwHCiXgoKIqP43F1sgHbRz26O+CH/NwLrteaEjyXqRIcM
	 F78wL2Su6RugfxyiBhtSZZ9emi1OxxnBMXiI0xgu1HJFcS6++5EQH89MjOkOVFsHwyRZt
	 VhC3Kk9YHboBDa5otxvaF2AuMoJoeM9k9XHMBipo7RgSs/PgKpR80ZlwVzFypgbXEr09K
	 BuhTcuISR1JdhHP4nzctKRxrQvvP49crh8yhW5aqZqWL184rF2xIXWiX0Wf0Go2iSqq+6
	 6wS5iBUoCoVyroq2asOY26uKxg11FihK5bMf+w8f3/Q2Fj4nHYtHqHdLvVl20TU7I2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865661;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BFGjQh3UYngOXTNL6CwN3E8aW4Q+uew2wSFNneVwgIo=;
	b=VrmRj9kZtUvNWRxcbPArjalo4lbiz5E+3MThQCE9KC4gdacGLpFTWidcb+JIsHYDHmoC
	 qwMWUzy05pRsQiKcunb0LgJHSzR1ML5y02q+r2wIQBI5s5+Lp4jktvenkpQZiJkrvlAyz
	 Xf5tZymYlOM9+re+vbldmIpmfC7Vmvml4UrHm5Mg9gAh/TbbyrdToiFCQkbrCNRXFtG8u
	 lEo7ywWydekmLeMZHFyUqReqnpunqZ0vuZ83rS3Xrju3MOHQCxI9YlHK1eP5uAcrYeW3Q
	 DTSnK07/CBd/s3UlayffLLQ4UoiRv41kepxyLbg5HjtNMMfnvyvuwbNKi3j1tOu5NwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpV8s7xa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189BC606A686
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpV8s7xa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924DB1F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:07:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865660;
	bh=BFGjQh3UYngOXTNL6CwN3E8aW4Q+uew2wSFNneVwgIo=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=KpV8s7xaNtHQvOi6ymK53BhT6zxYbioUJSAfRhAxdTpGvFOTXTgAiNRsanAnJxRsI
	 gCHQba5K2qwSPyB9YO/I7s406i0Opf3BgZabIgU+XgeTdlMDxLH2gf1v2w4f+vD8zm
	 HLY14FyVv5Gx25dGypeiHHoKocjUoJi1w8mqvPW4HCiCAKCxYl1TBAi2TugbgBkfuv
	 e6rdOJ5qEZpRtzXReawSSJrpVw7kVg108g94w/yQxApBvcHYMg5314g93DePt3tqf8
	 cTy7HKcJBi0AlQrY/C1gYvebs/kUvBpiMe76z6LOO6nA6nmu6oKXzARLgCtsTYETeN
	 LXp6d/n6z16gA==
Message-ID: <sashiko-outbox-281863@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 18/19] selftests/landlock: Add supervisor tests
 for permission rules
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-19-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-19-m@maowtm.org>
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
Date: Mon, 21 Dec 2026 15:07:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: duplicate add_cap_rule_full() and
  add_ns_rule_full()
--

commit 7ea269409d1703890e14cdad328c491e95d1e939
Author: Tingmao Wang <m@maowtm.org>

selftests/landlock: Add supervisor tests for permission rules

This patch adds supervisor selftests for capability and namespace permission
rules, covering single and nested supervisors as well as
LANDLOCK_ADD_RULE_INTERSECT with allowed and quiet permissions.

> diff --git a/tools/testing/selftests/landlock/cap_test.c b/tools/testing/=
selftests/landlock/cap_test.c
> index 2f90bc436011d..0c13ebc262336 100644
> --- a/tools/testing/selftests/landlock/cap_test.c
> +++ b/tools/testing/selftests/landlock/cap_test.c

[ ... ]

> @@ -1468,6 +1469,287 @@ TEST_F(cap_audit, noaudit_probe_not_logged)
>  	EXPECT_EQ(0, records.domain);
>  }
> =20
> +static int add_cap_rule_flags(int ruleset_fd, __u64 allowed, __u64 quiet,
> +			      __u32 flags)
> +{
> +	const struct landlock_capability_attr attr =3D {
> +		.permissions =3D LANDLOCK_PERMISSION_CAPABILITY_USE,
> +		.allowed_capabilities =3D allowed,
> +		.quiet_capabilities =3D quiet,
> +	};
> +
> +	return landlock_add_rule(ruleset_fd, LANDLOCK_RULE_CAPABILITY, &attr,
> +				 flags);
> +}

[Severity: Low]
Can add_cap_rule_full() delegate to add_cap_rule_flags() with flags set to 0
instead of duplicating the struct landlock_capability_attr setup and
landlock_add_rule() call?

The same duplication appears in tools/testing/selftests/landlock/ns_test.c
between add_ns_rule_full() and add_ns_rule_flags().  Defining the *_flags()
helpers next to the existing helpers at the top of each file would let the
*_full() wrappers reuse them directly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D18
