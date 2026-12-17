Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531178;
	b=fB96jQTH3TpHU9SfJXO++2SgVzS92gWRIFv8fa7UYik26VVRq0dym5T82TNrS/sTZFC0
	 1OYjVjJ2/ibphfi+MEhDebA4EqPHDxSqBEWPRrbErKtMb+OHK/qwdfLRV2yCK7DsmlOsZ
	 o6YBtCrqIrfZ+lBp+zz/KZrKnrr1k7Ur8Swr/4he+i+RpQGdFvwXE/TafJH438YVau9fG
	 MuiWmSbo95SUjdKiQsUVGgDaHK1Dz+XhZX/J2PdRG0c9er/VRahcfC8J81a15i8JoMZjn
	 Z5J+YTkC+9XYW5EtSCMCSz+ybYYXtn1PL61EwDY8fyDJ0btQoVg8G4LrNq+Q+yBjV/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531178;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lZUaSaon/BOk0oLPOzAY4WYwkIfmxRL0Q4ATTJ2hnEM=;
	b=XJXi9Shc0TICQvhRcf1540bsMV+fqWKAZnJO64CnF1Kc56kl88owgqvXAxL2Y4/4Vj2E
	 2HDMnHXyG+HBLn6eeeY0DUW5LzzAyQzCcvg5K1apfD12gi3/HO++C/YESTtgRdBmZE0Dq
	 aIipjcAo7QvHz/yuGaA51tOTx4Nxr94Q0YvM0UCRqD1FqWkga0aOdLtoJorfomGg6vYB8
	 vGUyhxS+lL17nuea52b9dk7xe6A1x7d4IgDUsujq0ucLLTCWOpBBIjLrkf9WX/El5hPSk
	 emoQrdZOquuSCDWM39DCMSn13RZO/sBBJPlpOOb0Ns4mIyBYSzzdvq/LRIPC1iPXjQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Gpf/TOJ9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB74606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gpf/TOJ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92AFC1F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:12:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531178;
	bh=lZUaSaon/BOk0oLPOzAY4WYwkIfmxRL0Q4ATTJ2hnEM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Gpf/TOJ93qcpeplJA1+iEvs35Ru9No4YUNpOe5N00edbLz/KwQ3NmFhl4m1SFORZq
	 ncjNrBbdmfO5aeIMoReBwqnZCkVnx2Xq6aQnhiFiv4uTyZM9d5HAmNTr2IUx8td+j1
	 U717tdwAJs/RIi/DoQwgNfRy+6nvSsjnktrzE2t+XMA5X1bsLDvzHZafRylpY6MqCk
	 sRTGWUbboxyZ+/NhJ+44wGJjgE22rWXT/gy/pSsemWoki64ltQ05ZQ2RkvQ7f00ILI
	 rYOzWUAeROhNttzGhD/LXRfxkOW/I4xOw/TVIbOOmiYB4QW44rnwkQo81VDC2zzdcx
	 GpZAGPpDJV4GQ==
Message-ID: <sashiko-outbox-275878@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 11/27] selftests/landlock: Assert helper results that
 are used afterwards
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-11-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-11-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 18:12:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/landlock: tracefs teardown race from ASSERT_LE in
  create_domain()
- [Low] selftests/landlock: teardown race and hang from ASSERT_LE in
  create_fs_domain()
- [Low] selftests/landlock: _change_cap() abort skips audit_cleanup() in
  teardown
--

commit 51f42c2195359f10a21cfe93cf9fc7a9f95f773d
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

selftests/landlock: Assert helper results that are used afterwards

This commit changes EXPECT_*() checks on cap_get_proc() and
landlock_create_ruleset() return values to ASSERT_*() in several
Landlock selftest helpers.

> diff --git a/tools/testing/selftests/landlock/common.h b/tools/testing/se=
lftests/landlock/common.h
> index 28375d0383d5b..d26002a8ee16d 100644
> --- a/tools/testing/selftests/landlock/common.h
> +++ b/tools/testing/selftests/landlock/common.h

[ ... ]

> @@ -93,7 +93,7 @@ static void _change_cap(struct __test_metadata *const _=
metadata,
>  	cap_t cap_p;
> =20
>  	cap_p =3D cap_get_proc();
> -	EXPECT_NE(NULL, cap_p);
> +	ASSERT_NE(NULL, cap_p);
>  	EXPECT_NE(-1, cap_set_flag(cap_p, flag, 1, &cap, value));
>  	EXPECT_NE(-1, cap_set_proc(cap_p))
>  	{

[Severity: Low]
As reported by Micka=C3=ABl Sala=C3=BCn on v2 [1], does aborting in _change=
_cap()
skip audit_cleanup() during fixture teardown?

FIXTURE_TEARDOWN_PARENT(audit_layout1) calls remove_layout1() and
cleanup_layout() (which call _change_cap()) before audit_cleanup().  If
cap_get_proc() fails, ASSERT_NE() aborts and leaves global audit state
behind for subsequent tests; returning an error would avoid this.

[ ... ]

> diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testi=
ng/selftests/landlock/ptrace_test.c
> index 10371c1830ad1..b951889cd6ca1 100644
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
Can ASSERT_LE() in create_domain() race with global tracefs teardown in
the next test when landlock_create_ruleset() fails?

In TEST_F(trace_ptrace_traceme, deny_ptrace), both parent and forked
child call create_domain() in the denied_scoped_tracee variant.  Because
trace_ptrace_traceme uses FIXTURE_TEARDOWN, the child can claim the
shared _metadata->no_teardown flag on failure:

parent                            child
------                            -----
create_domain()                   create_domain()
  ASSERT_LE(0, ruleset_fd)          ASSERT_LE(0, ruleset_fd)
    __bail()                          __bail()
                                        no_teardown =3D true
                                        FIXTURE_TEARDOWN(...)
    no_teardown already set
    abort()
<harness starts next test>              tracefs_enable_event(..., false)
                                        tracefs_fixture_teardown()
                                          <-- corrupts next test's tracefs

__wait_for_test() only kills the process group on timeout, not on
SIGABRT, so the orphaned child can disable tracefs events and clear
set_event_pid while the next test is already running.

> diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c=
 b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
> index 5e82246237807..55a1599819c81 100644
> --- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
> +++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
> @@ -40,7 +40,7 @@ static void create_fs_domain(struct __test_metadata *co=
nst _metadata)
> =20
>  	ruleset_fd =3D
>  		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
> -	EXPECT_LE(0, ruleset_fd)
> +	ASSERT_LE(0, ruleset_fd)
>  	{
>  		TH_LOG("Failed to create a ruleset: %s", strerror(errno));
>  	}

[Severity: Low]
Can ASSERT_LE() in create_fs_domain() race FIXTURE_TEARDOWN against the
parent's socket binds and leave TMP_DIR behind?

In TEST_F(various_address_sockets, scoped_pathname_sockets), the forked
child calls create_fs_domain() in the OTHER_SANDBOX variant while the
parent concurrently binds stream_path and dgram_path inside TMP_DIR:

parent                            child
------                            -----
                                  create_fs_domain()
                                    ASSERT_LE(0, ruleset_fd)
                                      __bail()
                                        no_teardown =3D true
                                        unlink(stream_path / dgram_path)
bind(stream_path / dgram_path)
                                        rmdir(TMP_DIR)  <-- ENOTEMPTY
                                        abort()
...
no_teardown already set  <-- TMP_DIR left behind for next variant

Because _metadata->no_teardown is shared across fork(), parent teardown
is suppressed and subsequent variants fail mkdir(TMP_DIR, 0700) with
EEXIST.

Additionally, if the parent writes to pipe_parent[1] before the child
aborts, it hangs in read(unnamed_sockets[1], ...) until the harness
timeout because closing an AF_UNIX SOCK_DGRAM peer does not return EOF.

[1] https://lore.kernel.org/r/20261204.IeToh1phai9E@digikod.net

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D11
