Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865849;
	b=c4q4zvRmOJjw2mysPrwRC2KLV5A7dMmERyEP5L5AxCATo0BpYvXol9P5a1QV7A+esv58
	 D41rly04ZjmHmQztv25EndijFiS1iTX5iyf2ziWegJNtYcmlBmn4D1Vx6TRa1lO2f6xDL
	 wccg5oaMGJKpotTMVdIIawEnLaPIDYenud/RQzPyi+drYzR2WNTkqTNZ18J0UDbd3qNov
	 v/WZCT0Mvwm1qTO/R1NZvvTj9W1UlLnI5/rYvMscVPfzQCDMzVs3ihsCt4imOyvakzM8+
	 kNzaQ/4XXWxESDSBPjy2Ewb0nR08c2/YRbTAxQ/h6kOtqI/qc+M259gy1v8cjisNVgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865849;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qvg/s9RHa4wVu6SQpNHtW9+HyL5Win5vBJg1+5W9slA=;
	b=MhjRUFMkK1mzjkpZNrtoHeWLxET61/md+FWrpDPB2X7NG52HSsH9myRkvnNwLMCUgBQ4
	 4ihUQBJ9/jzD2FFQvYISmkhqIv5GUOtnYQYNic7vFduYFVDmGI98UjwwtPtKl1GPRoy8q
	 VcwLs91S1EWIBvRuLPdFgDviqTcykALd4DUTIMHNVMsKxKI5NH9/gwNpf9wGg3yZyPLml
	 n+90hTTqn9wL6Umyrf3uUAN9clKr7gerzOfrlzlpM/Ti4t3BXXZKgkjpfu9UsWvVFANNk
	 kOh6ABXk6KlJsOaMpy4+TF8YkqNN3FAjv0aeodKbFK9HJLvHxuqKiY68N7OhDNWZsgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M/Tloo7o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BAC606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/Tloo7o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16A81F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 15:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865848;
	bh=qvg/s9RHa4wVu6SQpNHtW9+HyL5Win5vBJg1+5W9slA=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=M/Tloo7ohuUZ10z78tTARndKQCgn11Q5x1Zsj1xFP/yuYw6Qva7oC7z+wx71Mw4gs
	 5kw1nxr/1W4r75KFERAbR+SF4sQ+lgcKq+VPGZU9/Hh6lwudV7e/nCjHOvt59argxx
	 uOx0pLmaehmAQ1lxcLTwvEOq0B2dUQi9Rz5VpwLE/tEkk051pJld8a0VYoKLJCQNaP
	 0Ja5vKc4OvwaYOdmxII//7TpBQ8hHwjEojVanGIzSRijgnlogQs5ul83npXS9np9c2
	 P8FAelgFLQyH9i/3zaWCNCwaXd6O9llHvlhb4gkdE3iKwxreBn5to8iRtwqA+qrQT2
	 XMTSgxstKQSDw==
Message-ID: <sashiko-outbox-281865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v1 16/19] selftests/landlock: Add supervisor tests
 for FS rules
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221145202.843816-17-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
 <20261221145202.843816-17-m@maowtm.org>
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
Date: Mon, 21 Dec 2026 15:10:48 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests/landlock: shared _metadata race across forked children
- [Low] selftests/landlock: pipe EOF wake-up masks parent abort on
  failure
- [Low] selftests/landlock: ASSERT_EQ in waitpid loop leaks unreaped
  children
--

commit d37306d821fb337ca0e271a33bac01f1002687f5
Author: Tingmao Wang <m@maowtm.org>

selftests/landlock: Add supervisor tests for FS rules

This commit adds filesystem selftests for Landlock supervisor rulesets,
covering dynamic rule updates, shared supervisors, refer checks,
intersection, optional accesses, and quiet audit rules.

> diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/s=
elftests/landlock/fs_test.c
> index 26acf6435b279..807c31f0f25cd 100644
> --- a/tools/testing/selftests/landlock/fs_test.c
> +++ b/tools/testing/selftests/landlock/fs_test.c
> @@ -2473,6 +2473,701 @@ TEST_F_FORK(layout1, rename_dir)

[ ... ]

> +	/* Signal parent that Phase 1 checks completed, then wait for commit. */
> +	ASSERT_EQ(1, write(ready_fd, "1", 1));
> +	ASSERT_EQ(0, close(ready_fd));
> +	ASSERT_EQ(0, read(go_fd, &buf, 1));
> +	ASSERT_EQ(0, close(go_fd));

[Severity: Low]
Can waiting on pipe EOF here mistake an unexpected parent abort for a
successful commit?

If an ASSERT_* in supervisor_shared_unrelated_domains() aborts before
LANDLOCK_IOCTL_COMMIT completes, the kernel closes go_pipe[1] on parent
exit and read(go_fd, &buf, 1) returns 0.  The woken children then run
Phase 2 while the harness immediately executes
FIXTURE_TEARDOWN_PARENT(layout1), risking EBUSY on umount(TMP_DIR) and
leaving TMP_DIR mounted.

Writing a 1-byte token per child and asserting read(go_fd, &buf, 1) =3D=3D =
1,
as in supervisor_dynamic_rule_update(), would avoid waking children on
parent death.

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(cases); i++) {
> +		children[i] =3D fork();
> +		ASSERT_LE(0, children[i]);
> +		if (children[i] =3D=3D 0) {
> +			EXPECT_EQ(0, close(supervisor_fd));
> +			EXPECT_EQ(0, close(go_pipe[1]));
> +			for (j =3D 0; j < ARRAY_SIZE(cases); j++) {
> +				EXPECT_EQ(0, close(ready_pipes[j][0]));
> +				if (j !=3D i) {
> +					EXPECT_EQ(0, close(ready_pipes[j][1]));
> +					EXPECT_EQ(0, close(supervisee_fds[j]));
> +				}
> +			}
> +			run_shared_supervisor_child(_metadata, &cases[i],
> +						    supervisee_fds[i],
> +						    ready_pipes[i][1],
> +						    go_pipe[0]);
> +			EXPECT_EQ(0, close(plain_partial_fd));
> +			EXPECT_EQ(0, close(plain_all_fd));
> +			_exit(_metadata->exit_code);
> +		}
> +	}

[Severity: Low]
Can concurrent EXPECT_* and ASSERT_* calls across the parent and forked
children race on the shared _metadata?

kselftest_harness.h allocates struct __test_metadata with MAP_SHARED, and
every passing or failing check evaluates _metadata->trigger in
OPTIONAL_HANDLER():

Child 0                        Child 1
EXPECT_EQ(...) fails
  _metadata->trigger =3D 1
                               ASSERT_EQ(...) passes
                                 OPTIONAL_HANDLER(1)
                                   sees _metadata->trigger =3D=3D 1
                                   __bail(1, ...)  <-- spurious abort

A non-fatal EXPECT_* failure in one process can abort a sibling or the
parent on a passing ASSERT_*, and conversely a passing EXPECT_* in another
process can clear _metadata->trigger before a failing ASSERT_* calls
abort().

Because each child exits with _metadata->exit_code, one child's failure
also makes passing siblings exit with KSFT_FAIL.
supervisor_dynamic_rule_update() has the same race between parent and
child before the first pipe sync.

Giving each forked child a local copy of *_metadata (with trigger =3D 0 and
exit_code =3D KSFT_PASS) avoids the race while letting waitpid() collect
each child's status.

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(cases); i++) {
> +		int status;
> +
> +		ASSERT_EQ(children[i], waitpid(children[i], &status, 0));
> +		ASSERT_EQ(1, WIFEXITED(status));
> +		ASSERT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
> +	}

[Severity: Low]
Can ASSERT_EQ inside this waitpid() loop leave remaining children unreaped
when an earlier child fails?

If an earlier child exits non-zero or aborts, ASSERT_EQ aborts the test
parent before waiting for the remaining children.  The harness then runs
FIXTURE_TEARDOWN_PARENT(layout1) while those children are still opening
files under TMP_DIR, which can make umount(TMP_DIR) in cleanup_layout()
fail with EBUSY instead of EINVAL and leave TMP_DIR mounted.

Using EXPECT_EQ for the child status checks would ensure all four children
are reaped before fixture teardown runs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221145202.8438=
16-1-m@maowtm.org?part=3D16
