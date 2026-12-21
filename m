Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865398;
	b=4qNJUUHsuoGezefHuGX2j1wLIhVivt4gIrV/bZcHGYoLBScgggpZPDYGIQrUBrKPcHNs
	 QUi7jx3Tl84BnglIu4SZHq3heXJLqx4GhGb8NWwIPlWnkcLQqUMTSQhoxukngDHW1CAx3
	 h115WXhpL5uRGM6P6UnJfdePI3+LYYZfGmVE4RrFsZ+q4vJZTT7Daj12O6hKTLCgaCA/E
	 bUTwgvJlGb9WNTES6/cef6ZZ1GgwY0yaNQrU504NpAqARoCU0+fa1oOOKjP+PUtatL8Zf
	 J5a29yXAKMVSD5BEPXFJMdZL7VVPdIH7MySKwP3sPWtN/AK8inWAf0XhtRqAlctd/Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H8n+qumzNc1m9QIFcTfvqr8EBP+uNY7Gvo1LetquW9o=;
	b=oF9/pClZwVsbUWqT5+a/re27XwOA1zjc60E3kIWMSswp1cvr81wqbF5yMLIgHHU1hTDk
	 C7wW8ToLqetoGiKuVbvFIr3tfQiQFcBt2hyF/kLzqsHKsa1Hl81wG9jYoAJ118ezumUHI
	 VvggWS1ocSzF07WjVbLA0jFSUdhQ6lyHweZmCRhHpnrEhoz+WdTGA/WT9VtW1Il5EaVrk
	 LXl41+mMlPejexthIej7lZPmlAe5IZLu0IQjczJ3Vee38lOj2a4Ex26x9fkxpFLAdVJCr
	 kBKfItJLz8uI22usceSVIG/JSxP3dP2dMnkRg9be4lTAmm5MVo6jrQLSNUvCdhuRveQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYVQczka;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEEA4606A335
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYVQczka
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C14E01F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:03:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865397;
	bh=H8n+qumzNc1m9QIFcTfvqr8EBP+uNY7Gvo1LetquW9o=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=eYVQczkaOkYME6gP68OMEteMdhRK9iOfLkHpzDAIIBM7wKjU8r81ijdhFvy4VHyGJ
	 xRkiAe9aFMQ7osfhWrjbhb0B8Qjxm0+gMUw6628mtIkX/o3Mx13qne00LgYJrneNL5
	 oC7rJqQRUgKMpL5aCq2T+8fXzNAFh2HMOqqdjRUUcTVvoSunrAx2foeKYLOPhGEA0I
	 7Xnroz25OMl97GpoxgIhjvZ9P8wzmzDq6O/3kqe5/qvHBJjTASCw+CnbdFFX7COZ49
	 daBNIU82peFnrirQjrBKdLdKyF2yoAqjWCUC02irwnRUnS/s0CPzzg1Ru1P9WK5Emb
	 3P9t+Xl9UmdyA==
Message-ID: <sashiko-outbox-281855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 15/19] selftests/landlock: Add tests for basic
 operation of supervisor rulesets
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-16-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-16-m@maowtm.org>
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
Date: Mon, 21 Dec 2026 15:03:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: rule_type=3D0 masks flag check in
  supervisor_commit_ioctl()
--

commit 10a3f91ea94ee0135ac97d964c4412378d3973b5
Author: Tingmao Wang <m@maowtm.org>

selftests/landlock: Add tests for basic operation of supervisor rulesets

This commit adds selftests in supervisor_test.c covering supervisor
ruleset creation, supervisee ruleset retrieval, commit ioctls,
landlock_add_rule() error handling, and duplicate supervisor layer
rejection.

> diff --git a/tools/testing/selftests/landlock/supervisor_test.c b/tools/t=
esting/selftests/landlock/supervisor_test.c
> new file mode 100644
> index 0000000000000..ad2755022a955
> --- /dev/null
> +++ b/tools/testing/selftests/landlock/supervisor_test.c
> @@ -0,0 +1,206 @@

[ ... ]

> +TEST(supervisor_commit_ioctl)
> +{

[ ... ]

> +	/* rule_type=3D0 and unknown add_rule flags must fail. */
> +	EXPECT_EQ(-1, landlock_add_rule(supervisor_fd, 0, NULL, 0));
> +	EXPECT_EQ(EINVAL, errno);
> +	EXPECT_EQ(-1, landlock_add_rule(supervisor_fd, 0, NULL,
> +					LANDLOCK_ADD_RULE_INTERSECT << 1));
> +	EXPECT_EQ(EINVAL, errno);

[Severity: Low]
Does passing rule_type=3D0 here mask the unknown-flags check in
landlock_add_rule()?

In security/landlock/syscalls.c, landlock_add_rule() returns -EINVAL for
both unknown flags and an unrecognized rule_type.  Because supervisor_fd
is valid and rule_type is 0, this assertion still passes with EINVAL even
if LANDLOCK_ADD_RULE_INTERSECT << 1 is no longer rejected.

Passing a valid rule_type such as LANDLOCK_RULE_PATH_BENEATH with NULL
(which returns EFAULT if the flag is accepted) would test the flag check
in isolation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D15
