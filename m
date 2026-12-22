Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963698;
	b=wHdW4f26jfkPqsMZGRpPIDMq8nd25oWp7x1FvRspJmWkTtIca8BDKskDUNjZ6KWPbYfg
	 lAz7T84lnjrCrmDTcCccdb1RGS54dGdAigDjfCgupcY2o3qTr7oxFs0TWpRIbEIMhnsdR
	 8jUjTwmL1GJ/zhAIVGYMGN1CCFFKP49RY4NIy3WKkTe3dlg71DPtymOUfPLgeVxaA0Kfr
	 VnBqS5wMztBUgN9PnFfTBQ5E/JzIcrt9mwrpKRIXgB88+O9nHhmGPflbKzNDND+VR+j4D
	 GdMBX9y2TVZf6m39XLV6tsFAZmm2tmx0pLMp0tx1U1vIk9IlD+jABSj7oSj5b/Vm5EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963698;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3BmxRCzERmFLYmD2GJEuM3wTLiEI0Fjaxf0sefvy+L0=;
	b=kO6WxZtmVy4NO4PaY0KJ2Y9y6aTGDkmehJ//fr0yQyPQfZclS/MYTDOEj6m9+K3MB3ec
	 lwvVrBvlxUfYM00cQ4nisLyr/rGDr6s7gEr2cWNYwFYcymyUCynLH4Ej4RAPB21S4891j
	 gQAraTmoJMMyc58XLRgOEsqhEihWzvwFL7io+xZLrWWphjKrPbRrYBn1v+Z/jyoM7I8lY
	 OeI39hKIGIQgvxkUjxgR6DLZfT5kgf3cCQxhsTuEjx4zgJeu66pK6Rq80Nguak+m0IHtb
	 sPfi6L/4MYVfzwleh/agDld8ke6iktYtUoyGkPvctaVXpYAZihRAdysIg1q7FNwMINQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ocfhw/Gh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C870606A33B
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ocfhw/Gh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D541F000DE
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 18:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797963697;
	bh=3BmxRCzERmFLYmD2GJEuM3wTLiEI0Fjaxf0sefvy+L0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=ocfhw/GhMT2q5rHXhAoAUQ1EJvrCFHCFrLHNM1tMNExc/IBaS+U/9Gsi++FjRCfer
	 HgBuHFrjODGwnsrKpbG1ttBqjW5wbsVXXIreXDSCu90nmmLXntBhTpK5XtNRruND/s
	 7CoGa+HNl4R+WUCYS1ju2/BnuneOg9vFmg2dbrVN/iqar66/wLSozjKemUYmf9WNkH
	 AleZbn2GN42CDnkjSIYF5VmR+rA0zduPDva2CddQHe62azfJW1YopMRF7H2YkmwjCG
	 mF6wdEETICtNzYHCJDX0xwg3U/UREI2FlEPMGAPJogPdN93+3UNqo5hLR/qp0DU7D7
	 D3Dr3HFqriYkw==
Message-ID: <sashiko-outbox-284803@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/7] selftests/landlock: Use ASSERT for syscall
 failures before errno checks
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261222-selftests-refactor-v4-3-b1eced66ad41@gmail.com>
References: <20261222-selftests-refactor-v4-0-b1eced66ad41@gmail.com>
 <20261222-selftests-refactor-v4-3-b1eced66ad41@gmail.com>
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
Date: Tue, 22 Dec 2026 18:21:37 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/landlock: parent ASSERT_EQ() aborts before reaping
  active child
- [Low] selftests/landlock: child ASSERT_EQ() in audit_test.c triggers
  early teardown
- [Low] selftests/landlock: ASSERT_EQ() in sandboxed child runs
  cap_trace teardown
--

commit d97970bb68894793e5cb143d23f8f4c67a087c8e
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

selftests/landlock: Use ASSERT for syscall failures before errno checks

This commit converts EXPECT_EQ(-1, ...) to ASSERT_EQ(-1, ...) before
errno checks across the Landlock selftests so tests abort early instead
of inspecting an undefined errno after an unexpected syscall success,
while keeping EXPECT_EQ() with an explicit failure check where cleanup
is still required.

> diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testin=
g/selftests/landlock/audit_test.c
> index df63cfb2e5da0..796a4bdbc0b40 100644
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
Can these ASSERT_EQ() calls in the forked child trigger fixture teardown
prematurely?

Both audit and audit_flags use non-parent FIXTURE_TEARDOWN().  When an
ASSERT_* fails in the child, __bail() runs teardown_fn(false, ...) before
abort(), setting the shared _metadata->no_teardown flag and running
audit_cleanup() in the child.

That disables auditing and deletes the audit filters before the parent
returns from waitpid() and runs matches_log_domain_deallocated().  In
audit.layers, aborting on landlock_restrict_self() after 16 layers stalls
the parent for 16 seconds on socket receive timeouts and cascades into
spurious failures while skipping parent teardown (and in audit_flags,
munmap(self->domain_id, ...) only runs in the child).

Saving the return value and guarding the errno EXPECT_EQ() with an error
check avoids invoking teardown from the child.

[ ... ]

> diff --git a/tools/testing/selftests/landlock/cap_test.c b/tools/testing/=
selftests/landlock/cap_test.c
> index 1a81d0c06c8eb..c8cdb6c9fdb19 100644
> --- a/tools/testing/selftests/landlock/cap_test.c
> +++ b/tools/testing/selftests/landlock/cap_test.c
> @@ -1669,12 +1669,12 @@ static void exercise_cap_trace_denial(struct __te=
st_metadata *const _metadata,
>  		EXPECT_EQ(0, close(fd));
> =20
>  		/* Control: an ordinary denial in the same domain is traced. */
> -		EXPECT_EQ(-1, chroot("/"));
> +		ASSERT_EQ(-1, chroot("/"));
>  		EXPECT_EQ(EPERM, errno);
>  		clear_cap(_metadata, CAP_SYS_ADMIN);
>  		clear_cap(_metadata, CAP_SYS_CHROOT);
>  	} else {
> -		EXPECT_EQ(-1, chroot("/"));
> +		ASSERT_EQ(-1, chroot("/"));
>  		EXPECT_EQ(EPERM, errno);
>  		clear_cap(_metadata, CAP_SYS_CHROOT);
>  	}

[Severity: Low]
Can failing ASSERT_EQ() here run FIXTURE_TEARDOWN(cap_trace) inside the
capability-sandboxed child and leak global tracefs state?

exercise_cap_trace_denial() runs in a forked child after disable_caps() and
enforce_ruleset() with zero allowed capabilities.  Since cap_trace uses
FIXTURE_TEARDOWN(), a failed ASSERT_EQ() runs teardown in the child and sets
_metadata->no_teardown so the unsandboxed parent skips it.

When current_fsuid() differs from the tracefs inode owner, opening tracefs
files for writing requires CAP_DAC_OVERRIDE, which is cleared and denied by
Landlock.  The unchecked tracefs cleanup calls then fail with EACCES,
leaving tracefs events enabled and set_event_pid set for later tests.

Keeping EXPECT_EQ() with a guarded errno check avoids running teardown from
the sandboxed child.

[ ... ]

> diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/s=
elftests/landlock/fs_test.c
> index e2ca70230bad8..857210c6e300d 100644
> --- a/tools/testing/selftests/landlock/fs_test.c
> +++ b/tools/testing/selftests/landlock/fs_test.c
> @@ -2062,7 +2062,7 @@ TEST_F_FORK(layout1, umount_sandboxer)
> =20
>  	/* Tests that the sandboxer is tied to its mount point. */
>  	set_cap(_metadata, CAP_SYS_ADMIN);
> -	EXPECT_EQ(-1, umount(dir_s3d2));
> +	ASSERT_EQ(-1, umount(dir_s3d2));
>  	EXPECT_EQ(EBUSY, errno);
>  	clear_cap(_metadata, CAP_SYS_ADMIN);

[ ... ]

> diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/=
selftests/landlock/net_test.c
> index 563e2214390b5..51bcb4740dde8 100644
> --- a/tools/testing/selftests/landlock/net_test.c
> +++ b/tools/testing/selftests/landlock/net_test.c
> @@ -1361,11 +1361,11 @@ TEST_F(protocol, tcp_fastopen)
>  	}
> =20
>  	if (restricted) {
> -		EXPECT_EQ(-1, read(client_fd, &buf, 1));
> +		ASSERT_EQ(-1, read(client_fd, &buf, 1));
>  		EXPECT_EQ(ENOTCONN, errno);
>  	} else if (self->srv0.protocol.domain =3D=3D AF_UNIX &&
>  		   self->srv0.protocol.type =3D=3D SOCK_STREAM) {
> -		EXPECT_EQ(-1, read(client_fd, &buf, 1));
> +		ASSERT_EQ(-1, read(client_fd, &buf, 1));
>  		EXPECT_EQ(EINVAL, errno);
>  	} else {
>  		EXPECT_EQ(1, read(client_fd, &buf, 1));

[ ... ]

> diff --git a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c=
 b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
> index df41da5f2ab0b..4c7f9c102d501 100644
> --- a/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
> +++ b/tools/testing/selftests/landlock/scoped_abstract_unix_test.c
> @@ -417,7 +417,7 @@ TEST_F(scoped_audit, connect_to_child)
>  	ASSERT_EQ(1, read(pipe_child[0], &buf, 1));
>  	err_dgram =3D connect(dgram_client, &self->dgram_address.unix_addr,
>  			    self->dgram_address.unix_addr_len);
> -	EXPECT_EQ(-1, err_dgram);
> +	ASSERT_EQ(-1, err_dgram);
>  	EXPECT_EQ(EPERM, errno);
> =20
>  	if (should_audit) {

[Severity: Low]
Do these parent-side ASSERT_EQ() calls abort before signaling and reaping
the active child process?

In layout1.umount_sandboxer, protocol.tcp_fastopen, and
scoped_audit.connect_to_child, a forked child is still running when the
parent reaches these checks, and waitpid() only happens later.  If umount(),
read(), or connect() unexpectedly succeeds, ASSERT_EQ() aborts the parent
immediately.

The kselftest harness then invokes parent-side fixture teardown (such as
unmounting TMP_DIR or running audit_cleanup()) while the orphaned child is
still alive and writing to shared _metadata or holding mount/socket
references.

Following the same pattern used in setns_cross_process.setns in ns_test.c
(capturing the return value, using EXPECT_EQ(-1, err), and guarding the
errno check with if (err =3D=3D -1)) would let pipe signaling and waitpid()
still run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-selftests-=
refactor-v4-0-b1eced66ad41@gmail.com?part=3D3
