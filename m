Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963387;
	b=BZPLSXG4iVToBYnnrm8jQgkJTvSa27hazltsJ7rFNVE855pv6MIR1wFCGEbGisjwp2dU
	 OgJ86LfSi6ezdIOTWnRb/y0gdBhDUx8uGA+/dufqTH34c7lf0Oeo8ZTvD8ExucvJct6bF
	 pJP3kNlcmd8Rh46SaHLoaxIqIdDvIX+sOZcMjYCO+/1fzmAeHxt6mF1/XDnt2i+A6j6Kz
	 MIgmzLc5xLVv3ggH9oyD73kf2hetmF4xjDP7OQbvucBYnPx0atCZUsSB459QYJV+PDPKi
	 nv3h+rsf4RzMVyrJYOYdZKtvM8r4UeaGBXvyXavIG4/XtnGcnAyb8H9HcjjCzsI6XHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1tEBRDqpTtYoDmV4bdXqPSJUwfYhWrTp6vqahrYyCNE=;
	b=0fxZDcTUsxBnwB2BLxeb3TSUK02cQH4yN1/QBFanDVkF5l6Gg0LwdxDTZSCtoz5Vsub9
	 d8/vRbl2/ri6TYNCeaKBstYfk2wd9TGwb951NTwQg32nvX7GJ6XlLpGIdFMgsNGRKN6K+
	 6hThRwJeTWG4J2Aig2dTCgpVRCqzjqF94AJRkywleLU7Af40tTxuQTt867qZY/iO1WC0W
	 ZDQXRQuYuk0DHH+CmR0mrjdGq8Q4BLWQsPrfKPPHSXx7ghBplqyLXgxvmfP1vGjHd1XCR
	 3mLiQfmqjUkfpZ0KWB7N2dmPOz2OqMcfo4e37py1SlIs4IBKQ7sg7/nsTtiUEGcy9ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRdCfzSC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13CCC606A31A
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:16:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRdCfzSC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 996BA1F000D9
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963386;
	bh=1tEBRDqpTtYoDmV4bdXqPSJUwfYhWrTp6vqahrYyCNE=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=DRdCfzSC15kO9tilxNs9vh7e67J18N7Z2D6iA35/4CeMxiCmGy3PLqzFljXnUhVMY
	 hzT+f6oivdjGcexjDexfaRMNwLpYwMPCw0URR1pANv9n5TSYSQNqzYeKdTXm/x0exd
	 UweQYVG/h0OlGL3OSjuleQr0R+bHuGdoGlYOFgwFeweP4E3cnfHAHwCC4rqk1xgg9Z
	 EBf8dn6SZJp0s+FagZ5y+vbIBE1ei5RCLDJdzNJ0kPwbR+YtYWmofY9q5chd6kaPW4
	 0l66J5u9jxBGRiegSz9dufxxWR/x0DcSBWRnGqJ5srOc1FRBYcLAeaxSpydfYYbOZS
	 Gq1lOjkbdVzjw==
Message-ID: <sashiko-outbox-284792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/7] selftests/landlock: Assert helper results that
 are used afterwards
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261222-selftests-refactor-v4-1-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
 <20261222-selftests-refactor-v4-1-b1eced66ad41@gmail.com>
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
Date: Tue, 22 Dec 2026 18:16:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/landlock: commit message misdescribes
  cap_stacking.two_layers change
- [Low] selftests/landlock: tracefs teardown race from ASSERT_LE in
  create_domain()
--

commit 97ed452983fa1b9a380b27b01676920055440ac3
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

selftests/landlock: Assert helper results that are used afterwards

This commit changes EXPECT_*() checks to ASSERT_*() in several Landlock
selftest helpers and moves an ASSERT_LE() check in cap_stacking.two_layers
so failed results are not passed to subsequent calls.

> Some helpers check a result with EXPECT_*() and then use it:
> cap_get_proc() in _init_caps() and cap_stacking.two_layers, and
> landlock_create_ruleset() in drop_access_rights(), create_domain() and
> create_fs_domain().

[Severity: Low]
Does this accurately describe the cap_stacking.two_layers change?
cap_stacking.two_layers does not call cap_get_proc() or use EXPECT_*();
the diff moves an existing ASSERT_LE(0, ruleset_fd) on
landlock_create_ruleset() and create_cap_ruleset() ahead of
add_cap_rule().

[ ... ]

> diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testi=
ng/selftests/landlock/ptrace_test.c
> index 36eb926484ded..1553011b0ed12 100644
> --- a/tools/testing/selftests/landlock/ptrace_test.c
> +++ b/tools/testing/selftests/landlock/ptrace_test.c
> @@ -37,7 +37,7 @@ static void create_domain(struct __test_metadata *const=
 _metadata)
> =20
>  	ruleset_fd =3D
>  		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
> -	EXPECT_LE(0, ruleset_fd)
> +	ASSERT_LE(0, ruleset_fd)
>  	{
>  		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
>  	}

[Severity: Low]
Can ASSERT_LE() here race on global tracefs teardown in
TEST_F(trace_ptrace_traceme, deny_ptrace)?

In the denied_scoped_tracee variant, both the forked child and the parent
call create_domain().  If landlock_create_ruleset() fails in both (for
example when Landlock is built in so tracefs setup succeeds, but disabled
at boot), both enter __bail() and race on _metadata->no_teardown.

Parent (tracer)                   Child (tracee)
create_domain()                   create_domain()
  ASSERT_LE(0, ruleset_fd)          ASSERT_LE(0, ruleset_fd)
    __bail()                          __bail()
                                        test_and_set(no_teardown) -> 0
      test_and_set(no_teardown) -> 1
      abort()
(harness starts next variant)
  FIXTURE_SETUP(...)                  FIXTURE_TEARDOWN(...)
    tracefs_enable_event(..., true)     tracefs_enable_event(..., false)
                                          <-- races on global tracefs

Because trace_ptrace_traceme uses FIXTURE_TEARDOWN rather than
FIXTURE_TEARDOWN_PARENT, the child can claim no_teardown and run teardown
while the parent skips teardown and aborts immediately.

__wait_for_test() only kills the process group on timeout, not on SIGABRT,
so the harness starts the next variant while the orphaned child is still
disabling the global landlock_deny_ptrace event and clearing set_event_pid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-selftests-=
refactor-v4-0-b1eced66ad41@gmail.com?part=3D1
