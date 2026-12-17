Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535530;
	b=QQr/5UltvHLvip34bQMiXpDKTpQKOSzC2tmatLTFvFLP6tMx6d7aHYLGrATH89WbdgPc
	 mJ5sDi6xwfl8bEtWKz6IxZH/njPWtq3KLFm8F2cp+CZ9qJNQmlHrvcgc7el9eEgVHhoO1
	 //f1RyHtPU0o+VObgsHyu09bOA5/LbegUoXoRCsxuFoR9u675PImVFf8ZcW/MYFZcrR8l
	 2N0jVOSInzZjItoHt4F2DnYm0LEY6yMFKNme/I/LUWBQN4JSkjJBEF2VTSMp4fstVgv52
	 jzaT8D2zb6pi2kbbigJwVn1sfjGQpmGYJsGtRHzyTtDzSykZtJCbycDYvhzR7CEOTnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535530;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NyhCX7h3x+WblJVdRWd8fJMtrHB68OPygwLrh1kqFlU=;
	b=NmQQf/XrZtZPjjaEI60w1oWGezPU7GHj16YMjFtmG7Npw5gpZiJ1T3w4RBPtQLM76Ge/
	 ck7iN4t9E2+sckpfe0eQuBV0SZ5SQf8G5NOr0VfxpCec6jA3OHZ1K1CiOGhFv2hldBRs6
	 ZvLW25iTJ9fb1RwYh/71yX7l56H8EWgRpM7RmJC79p5PSz44r6Vyj0x7R68CN/1/qU3ic
	 93T4pORnYtgLaHmKAgtXKa5DKBOCkfn1ZxShedC329hM8man5WDey7VaI2OXjKQDOb4za
	 iu8lJW7Oy9BLIKJPIT+r5DpsHxu6a7GdOJM6tBuE9eJQvIoFUguBPaI1/wAxMrdPVdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f4/RL6Tl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E493160A261E
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 19:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f4/RL6Tl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BF841F00AC4
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 19:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535529;
	bh=NyhCX7h3x+WblJVdRWd8fJMtrHB68OPygwLrh1kqFlU=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=f4/RL6TlD0nmY4kCaK31jpMzPOHIwkczhL3z4YmfqdWY2Lt86cYcOhgxd6sU8obh8
	 KJUI/TKlizyCwSYdqsf199JfiowZqdWgoyS9SCf9mwrTgU5lMH7KlKLA7ZiReD8OZ1
	 6Fhr6GHiucRPP2oPF0n9MmgBuihN/UGJWrxRdl89oGRPtIEKCcGmEWpVcwRhqUG1Ii
	 wefexwkhmNxJBE4xxhsYitgcH0RqHIPcdzLfYJEMModorcIKZoZhck/Yw4s55bbCme
	 8lDFYxu2wfGVg1jN9fQkmMnNQgz1K7f5pdnJZqzf959N4hkq9ePUiYUs+kUliFojSy
	 xHg3RqOmXvJnA==
Message-ID: <sashiko-outbox-276047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 25/27] selftests/landlock: Assert WIFEXITED() before
 checking the exit status
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-25-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-25-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 19:25:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: ASSERT_EQ(WIFEXITED) in
  test_connect_to_parent() leaks sock
--

commit 1799a76ffeb92eec9c2999dede156b7d1c043015
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

selftests/landlock: Assert WIFEXITED() before checking the exit status

This commit replaces EXPECT_EQ(1, WIFEXITED(status)) with ASSERT_EQ(1,
WIFEXITED(status)) in Landlock selftests so that WEXITSTATUS(status) is not
checked when a child process terminates due to a signal.

> diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/s=
elftests/landlock/fs_test.c
> index a1d361686de40..7e55b62a653d5 100644
> --- a/tools/testing/selftests/landlock/fs_test.c
> +++ b/tools/testing/selftests/landlock/fs_test.c
> @@ -4695,7 +4695,7 @@ static void test_connect_to_parent(struct __test_me=
tadata *const _metadata,
> =20
>  	/* Wait for child. */
>  	ASSERT_EQ(child_pid, waitpid(child_pid, &status, 0));
> -	EXPECT_EQ(1, WIFEXITED(status));
> +	ASSERT_EQ(1, WIFEXITED(status));
>  	EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
> =20
>  	/* Clean up. */

[Severity: Low]
Can this leave the named Unix socket file sock behind in the working
directory?

When the child dies by signal, ASSERT_EQ(1, WIFEXITED(status)) aborts the
test before unlink(path) runs, and FIXTURE_TEARDOWN(scoped_domains) is empt=
y.
A later TEST_F(audit_layout1, resolve_unix) run binds the same relative path
without unlinking it first and fails bind() with EADDRINUSE.

Unlinking path before ASSERT_EQ(1, WIFEXITED(status)) or in
FIXTURE_TEARDOWN(scoped_domains) would avoid leaking the socket file.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D25
