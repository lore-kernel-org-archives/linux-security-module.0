Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536050;
	b=PwELGlmEBYJvjnd45Ga/w3u9d9w9aYBuLvCM57n4l6cQsujRe2NEI2tyt8mW072YFAPT
	 pafxQ8xIzMWnO9ui6tdw7gX6i9VuvUWc9dHAFhK/wRRqlKIWmSpi0OQPF9M0YlrKrxqwc
	 fs3/A/+4NGJtSJ0YR6rsPZaNVjnrnW7TMsaGdvvUNCfl6ZVjRYAhXC/cLIHSPb6l863iF
	 e1sKeLxXEtszeal8BKqF7VZJxrtOWlPuaMYDAqR1VYZPIsz+v+HIco0FGim0qY4KVfhJk
	 TZh2JUPGbf1SI9o69KgMVCqY7zww8QED7G7o+gYgKbyTSy4OIbgVuM67Dd55N/Al/XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536050;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q4dWES6Hq7wN1YPalXHxFG6md4naZd0/ZFqrS8STxw8=;
	b=4dvQ4N6F6cIEBwXreL2LHCHtyjZF/yE4rIcrjJ0JEdb/oUWriWUYBEn+F6pKjKk8FSyw
	 Al/jjsmJYiQPZhUM94qCVVaDMcyqkbK0YHqukIbODXcbupVXNz5awby2MPE+7acvp0LEY
	 eJ7H8z370PLzf+pN5LTzOdm8FTbseFqHVWlBFkcNG5ZHssDepFCE2VVXOw+iEuPV6tKA9
	 ZUKEXOZ56CKUTN0HLlX8COQp531PRUGVPgOvN1yB07/OTO1m11qnXIwaBTNsOFM6hM1PL
	 UXRpmJPdiz2lTxK4rZkzz0Pk9OPW8RbatZY2vSH2G57zFkynJfnWcjS6cIqwQd5WRTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1zerfi2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897BF606A329
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 19:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1zerfi2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196ED1F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 19:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536050;
	bh=Q4dWES6Hq7wN1YPalXHxFG6md4naZd0/ZFqrS8STxw8=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=a1zerfi2DBTf1mH82yyFHxKbAzji9+SmMBl3Bwp4gsJG4uBYosDEIBiJBmoRhd4Ub
	 D5ZX/U28lcWE0Mf7XecepZbP8bkQHfksrYvQ2rbK/7mO2itewEoq2A0RFI+51Pbn9C
	 0Y5Ta7wygHVfJWp5Ueek2ZVqT/5ppH+f4wvuhX5D/jCx0FamWXw2gI9KtF8cAZd00m
	 H7j5PgdNEg4or3Ma1rmQnQ1wV97qpJ6vVnbPmFZDljXk5REZziRMIZQVaIvoh580Qi
	 SYG6nXqrVvwMynmUshq8GRpoJVYak4NyQ7eeWmvJj6m5MPn9x2B7Q4ysB/dCbcSlOl
	 YqzJ14sg5SxIg==
Message-ID: <sashiko-outbox-276056@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 26/27] selftests/landlock: Use EXPECT for closing FDs
 and stopping threads
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-26-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-26-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 19:34:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/landlock: EXPECT_EQ before reading thread output in
  restrict()
- [Low] selftests/landlock: EXPECT_EQ on pthread_cancel() before join in
  tsync_test.c
--

commit c788a482a5864f258c41e6689b2651c96ed5c690
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

selftests/landlock: Use EXPECT for closing FDs and stopping threads

This commit changes ASSERT_EQ to EXPECT_EQ for file descriptor closes,
thread cancellation and joins, and FIFO/child cleanup across the Landlock
selftests so teardown failures are reported without aborting the test.

> diff --git a/tools/testing/selftests/landlock/tsync_test.c b/tools/testin=
g/selftests/landlock/tsync_test.c
> index 2b53596c986e0..aff973ba4735b 100644
> --- a/tools/testing/selftests/landlock/tsync_test.c
> +++ b/tools/testing/selftests/landlock/tsync_test.c
> @@ -152,10 +152,10 @@ TEST_F(multi_threaded, restrict)
>  	EXPECT_EQ(variant->expected_no_new_privs,
>  		  prctl(PR_GET_NO_NEW_PRIVS, 0, 0, 0, 0));
> =20
> -	ASSERT_EQ(0, pthread_cancel(t1));
> -	ASSERT_EQ(0, pthread_cancel(t2));
> -	ASSERT_EQ(0, pthread_join(t1, NULL));
> -	ASSERT_EQ(0, pthread_join(t2, NULL));
> +	EXPECT_EQ(0, pthread_cancel(t1));
> +	EXPECT_EQ(0, pthread_cancel(t2));
> +	EXPECT_EQ(0, pthread_join(t1, NULL));
> +	EXPECT_EQ(0, pthread_join(t2, NULL));
> =20
>  	/* Checks the no_new_privs state of the sibling threads. */
>  	EXPECT_EQ(variant->expected_no_new_privs, no_new_privs1);

[Severity: Medium]
As reported by Micka=C3=ABl Sala=C3=BCn on v2 [1], should these pthread_can=
cel() and
pthread_join() calls remain ASSERT_EQ?

Unlike the other tests, multi_threaded.restrict reads no_new_privs1 and
no_new_privs2 right after joining.  Both are uninitialized stack variables
that idle() only writes in its cancellation cleanup handler
store_no_new_privs().

If pthread_cancel() fails, pthread_join() blocks until the harness timeout.
If pthread_join() fails, the test reads uninitialized or concurrently
written stack variables and returns while the worker threads still hold
pointers to its stack frame.

> @@ -184,10 +184,10 @@ TEST(multi_threaded_success_despite_diverging_domai=
ns)
>  	EXPECT_EQ(0, landlock_restrict_self(ruleset_fd,
>  					    LANDLOCK_RESTRICT_SELF_TSYNC));
> =20
> -	ASSERT_EQ(0, pthread_cancel(t1));
> -	ASSERT_EQ(0, pthread_cancel(t2));
> -	ASSERT_EQ(0, pthread_join(t1, NULL));
> -	ASSERT_EQ(0, pthread_join(t2, NULL));
> +	EXPECT_EQ(0, pthread_cancel(t1));
> +	EXPECT_EQ(0, pthread_cancel(t2));
> +	EXPECT_EQ(0, pthread_join(t1, NULL));
> +	EXPECT_EQ(0, pthread_join(t2, NULL));
>  	EXPECT_EQ(0, close(ruleset_fd));
>  }
> =20
> @@ -309,11 +309,11 @@ TEST(tsync_interrupt)
>  					    LANDLOCK_RESTRICT_SELF_TSYNC));
> =20
>  	sd.stop =3D true;
> -	ASSERT_EQ(0, pthread_join(signaler, NULL));
> +	EXPECT_EQ(0, pthread_join(signaler, NULL));
> =20
>  	for (i =3D 0; i < NUM_IDLE_THREADS; i++) {
> -		ASSERT_EQ(0, pthread_cancel(threads[i]));
> -		ASSERT_EQ(0, pthread_join(threads[i], NULL));
> +		EXPECT_EQ(0, pthread_cancel(threads[i]));
> +		EXPECT_EQ(0, pthread_join(threads[i], NULL));
>  	}
> =20
>  	EXPECT_EQ(0, close(ruleset_fd));

[Severity: Low]
Can changing pthread_cancel() to EXPECT_EQ here hang pthread_join() until
the test harness times out?

The idle() threads loop forever and only exit on cancellation.  If
pthread_cancel() fails (for example, tgkill() returning -EAGAIN under heavy
signal load in tsync_interrupt), execution falls through to pthread_join()
on a thread that will never exit.  Keeping ASSERT_EQ here avoids the hang.

[1] https://lore.kernel.org/r/20261204.iJah2viiboov@digikod.net

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D26
