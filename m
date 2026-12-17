Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531813;
	b=jI8nbIzZ/BxkeyofMs4jJ0cY2VREaKt8pwIZR8mUVLK9bCtIBuev/Y/zEdzd4e0tof2a
	 u4NHM5vrJ5/dWhlGZbN2vpQ37F82ijiMLlU20VUvjp2NXSYscldUtldt7tK9OjRd4QxJp
	 7yQEd04Fjr6LzuuEBJeDOXx2K3TSxUVlB23zxXw0GJWsFJ1D+q4MdC/+eb1ljHGickwFG
	 CE4SBvGq1WRgBhosOdlnKtRHW0oglOEQJhY0g1Ddvkk8Dfr8Bxftvg/1aKyWEHngsFiZj
	 33wk9swFGQF/MZ/SDDGPeomHN2E2cMpEjOwKjrnALXPtvYcOjYhRqjmchZHyOtqkM3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531813;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0qKmQ1af9fJtJI/MmwLBVYO9OgZ7honvl2D04LjcUVw=;
	b=K7L04TuTSoU1RI+kHE3l6KTkX+XlhQvHwZmr0ZSkIAOQ4l1Cu4PM96HJ/cviBKIf8GTj
	 qPIFZInzcvp7O0jnBwiYtlKrz20JnCz8LytIk6KMRw6Mz8h66IlZ7n8DCew/BUY+2KO7o
	 KFmuhDyt7aNuJgJRtSD9TjkaJzNsRfRkpRdKwQ74WDrvbK0kJoqHN8YrON8+k78kFYzbv
	 AtAV2N5Ni4BU524LpVhMzjRlVkphsxsO3jYGLHFE6jJXDCBrf0qXzW2NiAPfMpQYh5ozr
	 ExR8oWMt60xtr734COymd4HHpDho2UGyo8cVLc6MpIlZwwPx30G62gx03vA8flrY78g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2k2EG4u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D31E606A32C
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:23:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2k2EG4u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F408C1F000DA
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:23:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531813;
	bh=0qKmQ1af9fJtJI/MmwLBVYO9OgZ7honvl2D04LjcUVw=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=R2k2EG4uUaY2IYqI++cac63w3e1/UeREDVrCadAv7ac/kSdiLSiUa0rwzKC4d9R0y
	 86t7AlVrIt3P5ju9EKKE7m3lZMOHuiCgsyiueRlYtf2krCwMn7iugzgaCrL3g+QBpB
	 AwfqliB0BrBvK1HcX7hezUCMCEOaHTAOAdNJCZAD8vUzFMRBUhoyEWF3NBo5gTd3Lh
	 2TUVkV0xYCxos04PgyjAuet6b+Pu2cGpHgvCSicQvyog+ID0wDwH2do44A/v2ensF6
	 xUcxraIP3ePTDu6BsqP7ai4XTzRA2bS2P/7bLx51pJ31cupcFSO8A9UKld3IAIxesE
	 5DgrMIgfjVm+g==
Message-ID: <sashiko-outbox-275898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/27] selftests/landlock: Assert
 audit_count_records() before using its result
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-12-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-12-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 18:23:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: unwaited helper and inherited audit_fd on
  ASSERT abort
--

commit 4a3c530f33c2beba8a8e2e7681c19d97d832574d
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

selftests/landlock: Assert audit_count_records() before using its result

This commit converts EXPECT_EQ() checks on audit_count_records() across
the Landlock selftests to ASSERT_EQ() so that tests stop immediately if
record counting fails instead of checking uninitialized counts.

> diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testin=
g/selftests/landlock/audit_test.c
> index 63b1b2a04eee7..325fbb9ca2978 100644
> --- a/tools/testing/selftests/landlock/audit_test.c
> +++ b/tools/testing/selftests/landlock/audit_test.c

[ ... ]

> @@ -929,7 +929,7 @@ TEST_F(audit_exec, signal_and_open)
>  	EXPECT_EQ(1, read(pipe_child[0], &buf_parent, 1));
> =20
>  	/* Tests that there was no denial until now. */
> -	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
> +	ASSERT_EQ(0, audit_count_records(self->audit_fd, &records));
>  	EXPECT_EQ(0, records.access);
>  	EXPECT_EQ(0, records.domain);
> =20
> @@ -948,7 +948,7 @@ TEST_F(audit_exec, signal_and_open)
>  	}
> =20
>  	/* Checks that we didn't miss anything. */
> -	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
> +	ASSERT_EQ(0, audit_count_records(self->audit_fd, &records));
>  	EXPECT_EQ(0, records.access);
> =20
>  	/*
> @@ -972,7 +972,7 @@ TEST_F(audit_exec, signal_and_open)
>  	}
> =20
>  	/* Checks that we didn't miss anything. */
> -	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
> +	ASSERT_EQ(0, audit_count_records(self->audit_fd, &records));
>  	EXPECT_EQ(0, records.access);
> =20
>  	/* Waits for the child to terminate. */

[Severity: Low]
As reported by Micka=C3=ABl Sala=C3=BCn on v2 [1], can these ASSERT_EQ() ca=
lls
abort the test while the wait-pipe-sandbox helper is still alive and
holding an inherited NETLINK_AUDIT socket?

If audit_count_records() fails at any of these three sites, ASSERT_EQ()
runs FIXTURE_TEARDOWN(audit_exec) and aborts without closing the pipes or
calling waitpid() on the helper.

Because audit_init() opens the NETLINK_AUDIT socket without SOCK_CLOEXEC
and the child does not close self->audit_fd before execve(), the orphaned
helper keeps the socket open past teardown and can race with subsequent
tests.

Checking audit_count_records() with EXPECT_EQ() and skipping the count
checks on error would still close the pipes and reap the helper, and
opening the socket with SOCK_CLOEXEC in audit_init() (or closing
self->audit_fd before execve()) would avoid leaking it across exec.

[1] https://lore.kernel.org/r/20261204.Eem7IuNg8Tha@digikod.net

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D12
