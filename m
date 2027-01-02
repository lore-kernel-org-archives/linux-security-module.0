Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893692;
	b=CKV3pKBdPgKj8BircvvqE/OtaRXl9VyIy2JzB1SlOI/CDuukQZd6sLS4ICTLtmEYTUii
	 bwFF6FRmWfn2dS7sXWJwRwRTZcuXVDFsKErN90sCVwq0r+wMsz/Ocd67A7ue5cpb8P3U2
	 VXqUu7tTFZHqHkq9fP0TBT73kQVbJf8Xm2Br6euuiRuWqYO435xHUFoP+226H7n9qCLdA
	 VNLehn2FDeF2bXOIS2En1u0rhiGiK//rHuX5xMhZ0KJawEPyVFc41Tov9UYulpVZWr+Pg
	 8a6Ga/mc23Qt3KOOcisn1+v5HKiHX8No3LWcnNyg+f4mRK2/Tfj2+M0W7cQPP9ZUXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MZMhWDxExQ+U8tIUu+BpNFG/7OLnbGDXDsJKM64ZYpk=;
	b=GBa6WOLho7LCCiUfW1ti8LWGVF5FlQDHIzHBfF1JfxDAL/OVjXSzNjhYd8KCkxcVmiDi
	 lqn4k3mzAz3z6SMj8i3qeUBswSytkdUTOGrVpfHJEuws0GcquzaEWGfmiJDWqdgSppNDp
	 Fvp7qJnwvoOgP4RqztCgRYPW9fy0FA8Kf+lrr3y+YaQI2Asyqv0bigZJr7ss8ENJ2xWYu
	 KQzFHZ2akYKu/cF7VXaTL1GbKKnOAVkk1u8gTfXguxtg2swsCFFeudRcM8YTEExaIUjKm
	 XqiqAy4pp9ekMigGCgop5OljrutSKaxWDhbA+2wghc4b/81jHgHdMVInqCWtc2eqGVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnWreMni;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADD1606A683
	for <linux-security-module@vger.kernel.org>; Sat,  2 Jan 2027 12:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HnWreMni
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78EB1F000CA
	for <linux-security-module@vger.kernel.org>; Sat,  2 Jan 2027 12:41:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798893691;
	bh=MZMhWDxExQ+U8tIUu+BpNFG/7OLnbGDXDsJKM64ZYpk=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=HnWreMniMcoPcvCbHfT3bfwVdcN2x/wzV/UvsSMi1jkDwNQ6OWWgCsHrugGZqNpyh
	 zBBt8Z6643SzMTuQO7DrxPtjewnGi5L24i+SL76J5jr+Qrka6tEqUdFb2E9c45ldOy
	 7AQW1iIP34mOTddYq8b/V2b5V/0grMmvxMxWLi/c6LlSXMcMiuYzXA3Gxn/4NCu/5T
	 40qMFNEV8SQ4ZnC5k0e2lkulEUYGboP1ATEXdWZprBF28MKOGp6Jky/CkodfbTpOkW
	 Z8RwYNenOzcbsKL4x8QgFqGKnbWBR40xwv4pXpya2+wp+NUix3jnCEVLJi/vVsJ2Az
	 K5rt+hmP39LFA==
Message-ID: <sashiko-outbox-295410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/landlock: check EFAULT and EBADFD in syscall
 ordering tests
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20270102-selftests-landlock-base-v1-1-cbdcf62d9452@mailum.com>
References: <20270102-selftests-landlock-base-v1-1-cbdcf62d9452@mailum.com>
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
Date: Sat, 02 Jan 2027 12:41:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: non-ordering, out-of-order EFAULT check in
  base_test.c
--

commit 9c0422e903cee8a05bbd8c4aedd8599bc37b618e
Author: Joseph Morse <still_@mailum.com>

selftests/landlock: check EFAULT and EBADFD in syscall ordering tests

This commit adds EFAULT and EBADFD checks to the landlock_create_ruleset()
and landlock_add_rule() syscall argument ordering tests in base_test.c.

> diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing=
/selftests/landlock/base_test.c
> index 9a1d5b8aacb89..f465bd70207f3 100644
> --- a/tools/testing/selftests/landlock/base_test.c
> +++ b/tools/testing/selftests/landlock/base_test.c
> @@ -193,6 +193,10 @@ TEST(create_ruleset_checks_ordering)
>  	ASSERT_EQ(-1, landlock_create_ruleset(&ruleset_attr, -1, 0));
>  	ASSERT_EQ(E2BIG, errno);
> =20
> +	/* Checks invalid ruleset_attr pointer. */
> +	ASSERT_EQ(-1, landlock_create_ruleset(NULL, sizeof(ruleset_attr), 0));
> +	ASSERT_EQ(EFAULT, errno);
> +
>  	/* Checks too small ruleset_attr size. */
>  	ASSERT_EQ(-1, landlock_create_ruleset(&ruleset_attr, 0, 0));
>  	ASSERT_EQ(EINVAL, errno);

[Severity: Low]
Does this actually test argument check ordering for the NULL ruleset_attr
pointer?

In security/landlock/syscalls.c:copy_min_struct_from_user(), !src (-EFAULT)
is checked before both too-small (-EINVAL) and too-big (-E2BIG) sizes.
Passing a valid sizeof(ruleset_attr) between the E2BIG and EINVAL checks
leaves only one invalid argument, so it does not verify check ordering.

The same (NULL, sizeof(struct landlock_ruleset_attr), 0) EFAULT check is
already covered in TEST(inconsistent_attr).  Moving this before the size
checks with invalid sizes like -1 and 0 would test that EFAULT takes
precedence over both size errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-selftests-=
landlock-base-v1-1-cbdcf62d9452@mailum.com?part=3D1
