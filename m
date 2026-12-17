Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528651;
	b=vL1Un14ceOF7+QPgtQFym7syd9FptpYkPL44/aVKWxfEI/iyUSZTFO289NEaCouTrRAG
	 fp6Kpp6VcKGcGv4EerIZT4d6ChWtaw5rG42c0SsnfUFZr4spjmVJP8p0S84q+jwnqvIEc
	 UtxYEVDIxuY9oMrKBGE5Shxg9h815X4Ph58Lk388SvPYPCPrx/rBTQo0qTOmFk6KBY6gQ
	 rxkv2F5o/d/Ev4Smi98/XM1ZsyfCcsixI+bJCu6AdQyJPaI5MSnwAmHC4aCpd4sxb35g0
	 cc59Lmz+IM2qN2pMAZckuDfzNI89R8k/IGy5wEaDSkfQTr9MLDsCjwSgViQDmwz3HBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528651;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4qyosF4F64MGuq37T49yFxjoSo5W7bxfWNKzUiZi+iQ=;
	b=WhPBlUHe8S76u7I1Yp6lHllBbb59bFIYRyTUdylhtbTJ0MZAPMxHtSdXDCP14uCxZ1NI
	 FXLr7crahcPXQ0VuVT+BjCsglmBokqx28oJfoi+vz7dQI2oKfb9Zk05lpK8Xmu/jOTro5
	 A1wzOQkL9r1vgjiR6F/jrRodcV3VJ+yUkvnNNPyoq8iC/POkokTZe2XZXi4idcyMxYRfT
	 Y2MOp6A2aU455KI9O7mKUe/r0pckHxRolwpJBtf8xOIdoo4YkzyIjG/beiAQhUL317qSz
	 Y2ksB/Vxujwg30YT4zbAdy6kT7VsD4cMvidRnUS2UzTnjc9AmGlDH1LuITVX2wstuYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTadc1Ly;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2B6606A6A0
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HTadc1Ly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16FC1F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528650;
	bh=4qyosF4F64MGuq37T49yFxjoSo5W7bxfWNKzUiZi+iQ=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=HTadc1Ly+nXGj4h3RxczuERgg3WAjP2i07wj12Ij+K8HO09biCOgluc4MHl8yYbxl
	 cbvRvNpR/adIKZ14fl/yr5b0AIOm+vDbCZSu+pgbkiV/XoM3P6pv5xXL0ujrD5z2hL
	 eBlx/9nbtVNDJQUmvc1s9u8g/eZ4xvYvbL170hG5HEuLhK3r0sXty625UvRQJLXaQ+
	 TvUB7FhtXc6/o81BB+qm2zt8y2hxMaShVeK7vyMazDr4MtXVULTs+N7rhsLUL+n8sI
	 9tH5ZY6l+DrINLSezsueJ9HVrbe2jpLT2EyMEphZ3AqK3vfKliAVbqtMNao/HQZWWB
	 F7zztVRLuXHzw==
Message-ID: <sashiko-outbox-275771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/27] selftests/landlock: Propagate EXPECT failures
 from forked children
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-2-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-2-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 17:30:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/landlock: commit message contradicts TEST_F MAP_SHARED
  metadata
- [Low] selftests/landlock: Phase 1 EXPECT leaks into Phase 2 child exit
  status
- [Low] selftests/landlock: shared exit_code leak and race in
  deny_scope_fown()
--

commit 9846c40e06c9ba005b6ea1d0b38f5a7742222e07
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

selftests/landlock: Propagate EXPECT failures from forked children

This commit changes forked children in audit.log_subdomains_off_fork and
trace_fown.deny_scope_fown to exit with _metadata->exit_code instead of 0.

> A failed ASSERT in a forked child calls abort(), so the parent sees
> the child die from a signal and the test fails.  A failed EXPECT only
> sets _metadata->exit_code, and a child that exits with a fixed status
> of 0 hides that failure from the parent.  The child in
> trace_fown.deny_scope_fown has this problem.

[Severity: Low]
Does _exit(0) actually hide child EXPECT failures in TEST_F() fixtures?

Both trace_fown.deny_scope_fown and audit.log_subdomains_off_fork use
TEST_F(), where __TEST_F_IMPL() allocates _metadata with
MAP_SHARED | MAP_ANONYMOUS.  A failing EXPECT_*() in a forked child writes
KSFT_FAIL directly to the shared _metadata->exit_code, and __run_test()
already fails the test from that value even when the child calls _exit(0).

> diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testin=
g/selftests/landlock/audit_test.c
> index 4bea8c880a4d3..502a0825d8778 100644
> --- a/tools/testing/selftests/landlock/audit_test.c
> +++ b/tools/testing/selftests/landlock/audit_test.c

[ ... ]

> @@ -347,7 +347,7 @@ TEST_F(audit, log_subdomains_off_fork)
>  		ASSERT_EQ(0, landlock_restrict_self(ruleset_fd, 0));
>  		ASSERT_EQ(-1, kill(getppid(), 0));
>  		ASSERT_EQ(EPERM, errno);
> -		_exit(0);
> +		_exit(_metadata->exit_code);
>  		return;
>  	}

[Severity: Low]
Can a Phase 1 EXPECT_EQ() failure in the parent leak into the Phase 2
child's exit status here?

Because TEST_F() shares _metadata across fork(), a failure in the Phase 1
matches_log_signal() check sets _metadata->exit_code to KSFT_FAIL before
Phase 2 forks.  The Phase 2 child then exits with 1 even when all of its
own checks pass, causing ASSERT_EQ(0, WEXITSTATUS(status)) in the parent
to fail and abort before the Phase 2 audit checks run.

Later commit "selftests/landlock: Use EXPECT for checks that later steps
do not need" changes that parent check to EXPECT_EQ(), avoiding the early
abort, though the Phase 2 child still reports a spurious non-zero exit.

> diff --git a/tools/testing/selftests/landlock/scoped_signal_test.c b/tool=
s/testing/selftests/landlock/scoped_signal_test.c
> index 259cdcc8aa5cc..47307dd2e242c 100644
> --- a/tools/testing/selftests/landlock/scoped_signal_test.c
> +++ b/tools/testing/selftests/landlock/scoped_signal_test.c
> @@ -1090,7 +1090,7 @@ TEST_F(trace_fown, deny_scope_fown)
>  		ASSERT_EQ(1, write(pipe_child[1], ".", 1));
>  		EXPECT_EQ(0, close(pipe_child[1]));
> =20
> -		_exit(0);
> +		_exit(_metadata->exit_code);
>  		return;
>  	}
>  	EXPECT_EQ(0, close(pipe_parent[0]));

[Severity: Low]
Can parent EXPECT_EQ() failures leak into or race with the child's
_exit(_metadata->exit_code) here?

Because _metadata is MAP_SHARED in TEST_F(), a failure in the parent's
close() checks or create_scoped_domain() before it unblocks the child sets
_metadata->exit_code to KSFT_FAIL.  The child then exits with 1 despite
passing all of its own checks, triggering a spurious failure at
EXPECT_EQ(0, WEXITSTATUS(status)).

Once the child unblocks the parent on pipe_child[1], its plain read of
_metadata->exit_code also races with non-atomic stores in the parent's
subsequent EXPECT_EQ() close checks:

Child                             Parent
write(pipe_child[1], ".", 1)
                                  read(pipe_child[0], ...)
                                  EXPECT_EQ(0, close(pipe_child[0]))
                                    _metadata->exit_code =3D KSFT_FAIL
_exit(_metadata->exit_code)       <-- data race on shared exit_code

Keeping _exit(0) avoids both the leak and the data race while still
propagating child EXPECT failures through shared _metadata.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D2
