Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535096;
	b=ZwiIyNA0RXm4vrr+l76UaTDoqiOoftuP1DLIlwr4qf3d9ulRs3acmhNOiEr6vN0sAXyY
	 Od6quaW9oO6bKtURH7FROzFwYayvh5+7ziNJ7PCZuewpfGjnetVEP6muioAERtBEPZ9j3
	 nqHETxxmaTfSSPsMsJSGO2ZUidIEvJT0QJlSzRvSyagpIs+wy/UtdY6ZLB250x3kKeYvD
	 wnoXWrRYfJvKLtFAZZWHU1wH09Dh+T7ZQA/Dh13hJwO6+kyJhxKR7a5ft0P/j8VU+wPGg
	 bPt5ADWJJ9eCKTRWrz7zeo6HqJwiqZIewodF7hu27aBd0Wyc9WPJdEgjLJGYCmsGYUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EZfu/wxTK5hVXzIfl6Q3rkt7T/cEU4Sx+Q7QqU9oTh0=;
	b=OAbt/2NTA+uFCrJHbI2IM846exxSrlz3GQueCpbVjBOwwBFzht8dpOeyaIRGCg80sNy2
	 GsoF42VlDB0GMA+Y8cDKJtP8MPRKlQ9Yl7RSufc5E6cIIBGCH7SrB7voWphOtsZQeCnBX
	 2zsKdAzNwPMvDXTA5jnRxpFCJF+dgWU5hziSCcIwxgdZz0rX+YmYTi/FFbSyGZxUgLe1S
	 aH58JloX0zvAXIwELxJaLEVKvs1ePC5d7m5Hn9AvzrrrOsFXcvdnMACOJt+WQ/LfYdejN
	 r2vuUKBcuKXE/cXFuBCt5Bgt0OFevYH/XZYPM5j4YnfCt5rzlmjlt/bKUvlnhY5Eazw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Og+drBxC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430B7606A33C
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 19:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Og+drBxC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB3ED1F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 19:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535095;
	bh=EZfu/wxTK5hVXzIfl6Q3rkt7T/cEU4Sx+Q7QqU9oTh0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Og+drBxC6iH0HtH+ZbypMg55/JXqAoR6YVOqytr1HXhdBqNcGLnkdQt/8Cs/CZm4E
	 wAozy4oTqg/35n3WuRPo3mEUBM6BgtKBYYJs6tRwae0FH3va2wvVl8RF/ee88JHZXP
	 X9wM+U/HBTdnguiUTfJGY2H8+w07HZMYMwac+h798hBArLEm03rSDzz38/dty6m3/H
	 ixboDD9+kEAgVB5Ybr0mPAm4ue5x+A+Zoujmc8Z2f+tjno3VYu7Ywh+OnbMlH+GF1n
	 m8DaK8QmltrgCW6pUgg80d/dAWwHHzHv9x9QRpwtRZvaIIEMW4mN9ny9Atc4o5P+oF
	 pF41J2jgh6u9g==
Message-ID: <sashiko-outbox-276030@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 24/27] selftests/landlock: Use ASSERT for syscall
 failures before errno checks
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-24-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-24-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 19:18:15 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] selftests/landlock: ASSERT_EQ() after PTRACE_ATTACH skips
  detach and stops peer
- [Low] selftests/landlock: child ASSERT_EQ() in audit_test.c triggers
  early teardown
- [Low] selftests/landlock: ASSERT_EQ() in ns_test.c skips child cleanup
  on success
- [Low] selftests/landlock: ASSERT_EQ after PTRACE_TRACEME deadlocks
  ptrace_test
--

commit 067cfef8d5fc41176d54c24bf8976fe7a448417d
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

selftests/landlock: Use ASSERT for syscall failures before errno checks

This commit replaces EXPECT_EQ() with ASSERT_EQ() for syscall invocations
that are expected to fail before checking errno, so that tests abort early
if a syscall unexpectedly succeeds.  It also changes an errno check in the
errata test from ASSERT_EQ() to EXPECT_EQ().

> diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testin=
g/selftests/landlock/audit_test.c
> index b38d0c5d58697..392e75ddfa3c7 100644
> --- a/tools/testing/selftests/landlock/audit_test.c
> +++ b/tools/testing/selftests/landlock/audit_test.c
> @@ -100,7 +100,7 @@ TEST_F(audit, layers)
>  			EXPECT_EQ(0, landlock_restrict_self(ruleset_fd, 0));
> =20
>  			/* Creates a denial to get the domain ID. */
> -			EXPECT_EQ(-1, kill(getppid(), 0));
> +			ASSERT_EQ(-1, kill(getppid(), 0));
>  			EXPECT_EQ(EPERM, errno);
>  			EXPECT_EQ(0,
>  				  matches_log_signal(_metadata, self->audit_fd,
> @@ -119,7 +119,7 @@ TEST_F(audit, layers)
>  		}
> =20
>  		/* Checks that we reached the maximum number of layers. */
> -		EXPECT_EQ(-1, landlock_restrict_self(ruleset_fd, 0));
> +		ASSERT_EQ(-1, landlock_restrict_self(ruleset_fd, 0));
>  		EXPECT_EQ(E2BIG, errno);
> =20
>  		/* Updates filter rules to match the drop record. */

[ ... ]

> @@ -711,7 +711,7 @@ TEST_F(audit_flags, signal)
>  		EXPECT_EQ(0, close(ruleset_fd));
> =20
>  		/* First signal checks to test log entries. */
> -		EXPECT_EQ(-1, kill(getppid(), 0));
> +		ASSERT_EQ(-1, kill(getppid(), 0));
>  		EXPECT_EQ(EPERM, errno);
> =20
>  		if (!expect_audit) {
> @@ -736,7 +736,7 @@ TEST_F(audit_flags, signal)
>  		}
> =20
>  		/* Second signal checks to test audit_count_records(). */
> -		EXPECT_EQ(-1, kill(getppid(), 0));
> +		ASSERT_EQ(-1, kill(getppid(), 0));
>  		EXPECT_EQ(EPERM, errno);
> =20
>  		/* Makes sure there is no superfluous logged records. */

[Severity: Low]
Can calling ASSERT_EQ() inside the forked child trigger early fixture
teardown before the parent finishes its audit checks?

Both audit and audit_flags use non-parent FIXTURE_TEARDOWN().  When an
ASSERT_EQ() fails in the child, __bail() invokes teardown in the child and
atomically sets no_teardown to suppress parent teardown.  That runs
audit_cleanup(), disabling auditing while the parent still proceeds after
waitpid() to call matches_log_domain_deallocated(), stalling on 1-second
socket timeouts per layer in audit.layers and skipping parent munmap() in
audit_flags.signal.

Switching these fixtures to FIXTURE_TEARDOWN_PARENT, or keeping EXPECT_EQ()
and gating the errno check on a failed syscall, would avoid tearing down
auditing from the child.

[ ... ]

> diff --git a/tools/testing/selftests/landlock/ns_test.c b/tools/testing/s=
elftests/landlock/ns_test.c
> index 40239b14a8542..23a5129be5cdc 100644
> --- a/tools/testing/selftests/landlock/ns_test.c
> +++ b/tools/testing/selftests/landlock/ns_test.c

[ ... ]

> @@ -753,7 +753,7 @@ TEST_F(ns_create, clone3)
>  		_exit(EXIT_SUCCESS);
> =20
>  	if (variant->expected_result) {
> -		EXPECT_EQ(-1, pid);
> +		ASSERT_EQ(-1, pid);
>  		EXPECT_EQ(variant->expected_result, errno);
>  	} else {
>  		ASSERT_LE(0, pid);

[ ... ]

> @@ -1425,7 +1425,7 @@ TEST_F(setns_cross_process, setns)
> =20
>  	set_cap(_metadata, CAP_SYS_ADMIN);
>  	if (variant->expected_setns) {
> -		EXPECT_EQ(-1, setns(ns_fd, CLONE_NEWUTS));
> +		ASSERT_EQ(-1, setns(ns_fd, CLONE_NEWUTS));
>  		EXPECT_EQ(variant->expected_setns, errno);
>  	} else {
>  		EXPECT_EQ(0, setns(ns_fd, CLONE_NEWUTS));

[Severity: Low]
As reported by Micka=C3=ABl Sala=C3=BCn on v2 [1], does aborting with ASSER=
T_EQ() here
skip waiting for the child process on an unexpected syscall success?

In ns_create.clone3, if sys_clone3() unexpectedly spawns a child when a
denial is expected, ASSERT_EQ(-1, pid) aborts without waiting for it.  In
setns_cross_process.setns, an unexpected setns() success aborts before
releasing the child via pipe_parent[1] and calling waitpid(), leaving the
child to hit EOF and abort as an unreaped orphan.

Keeping EXPECT_EQ(), waiting for and releasing the child as needed, and
checking errno only when the syscall failed avoids this.

> diff --git a/tools/testing/selftests/landlock/ptrace_test.c b/tools/testi=
ng/selftests/landlock/ptrace_test.c
> index 4fd2b440aa455..ea8e4be6659e9 100644
> --- a/tools/testing/selftests/landlock/ptrace_test.c
> +++ b/tools/testing/selftests/landlock/ptrace_test.c
> @@ -204,7 +204,7 @@ TEST_F(scoped_domains, trace)
>  		if (can_trace_parent) {
>  			EXPECT_EQ(0, ret);
>  		} else {
> -			EXPECT_EQ(-1, ret);
> +			ASSERT_EQ(-1, ret);
>  			EXPECT_EQ(EPERM, errno);
>  		}
>  		if (ret =3D=3D 0) {

[Severity: Medium]
As reported by Micka=C3=ABl Sala=C3=BCn on v2 [1], does ASSERT_EQ(-1, ret) =
skip the
waitpid() and PTRACE_DETACH cleanup if PTRACE_ATTACH unexpectedly succeeds?

When the tracer aborts without detaching, exit_ptrace() does not clear the
tracee's exit_code, so the SIGSTOP queued by ptrace_attach() leaves the
tracee stopped in TASK_STOPPED.  In the child here, that stops the parent
and hangs the test until the harness timeout; the same conversion for
PTRACE_ATTACH on the child later in scoped_domains.trace and in audit.trace
leaves an orphaned child stuck in TASK_STOPPED.

Keeping EXPECT_EQ() for PTRACE_ATTACH, running waitpid() and PTRACE_DETACH
when ret =3D=3D 0, and checking errno only when ret =3D=3D -1 avoids leavin=
g the
peer stopped.

> @@ -218,7 +218,7 @@ TEST_F(scoped_domains, trace)
>  		if (can_trace_child) {
>  			EXPECT_EQ(0, ret);
>  		} else {
> -			EXPECT_EQ(-1, ret);
> +			ASSERT_EQ(-1, ret);
>  			EXPECT_EQ(EPERM, errno);
>  		}
> =20

[Severity: Low]
Can ASSERT_EQ(-1, ret) after PTRACE_TRACEME deadlock the test if the syscall
unexpectedly succeeds?

If PTRACE_TRACEME returns 0, the child is now traced by the parent.
ASSERT_EQ() then calls abort(), and the resulting SIGABRT stops the child in
TASK_TRACED instead of terminating it, leaving pipe_child[1] open:

Child                              Parent
-----                              ------
                                   read(pipe_child[0], ...)
ptrace(PTRACE_TRACEME) -> 0
ASSERT_EQ(-1, ret) -> abort()
  SIGABRT -> TASK_TRACED           <-- blocked forever on pipe_child[0]

The same deadlock occurs with ASSERT_EQ(-1, ptrace(PTRACE_TRACEME)) in
audit.trace.  Keeping EXPECT_EQ() here and checking errno only when
PTRACE_TRACEME returns -1 allows the child to write to pipe_child[1] and
exit cleanly.

[1] https://lore.kernel.org/r/20261204.saph4sah8EiT@digikod.net

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D24
