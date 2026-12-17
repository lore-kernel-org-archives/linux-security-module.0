Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536583;
	b=duvGXbt93AKkfPs/xWqFus3RjcQHeQp0fgNRHcJC5Sq5ULqnskJFUFjeeAV/L4N/qu7U
	 Oc4oDMmS2EWJ+mOKFJKtBlts3ak0i8DaI/nVpY0418e7dY8R5N56Fg2mbu865AuhLnVg1
	 FvIpRGr5KAlk5lDIAlUSwMeTWn/uH8lb8ABUv+4gmH0k+IBZdONuOAhRx5Ek6Ds8lbvkX
	 H5rKjWG1VZHo4jAZfOLM1lD7fkAI2ZjVzCoSlFm80QaoWbHsuuhNDyevRzHYp1WAFT7y4
	 4qcKYge2TbglJSIGf17t/oJUO7BdEi9YrXd/mvyI8p/bnT4pITxt/fq9HzaZWjj+UlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MJFYhNBY0Omd1J+qdX7CqdU8HBc97fIKCZ/Y5MQ6jsA=;
	b=phFH8MHPmxpKW98ZdhDVZAWWgrQDd+YREJd8CBfIpPCWxf6NvWL8s+xv57jZ9yAgGEpo
	 QITxQV852eUc+9pVggXccFEFatYNeOqxMAu12hHu0nsnwncnS2NM/rOb4anlmIOatmju/
	 Libwx7Vrj2L7ZTzIYOMk9Cj6MOXIqsGNo1Cd+UpQYXc35Zl4z/sG0lr+0hcWJZmDs6lSb
	 0KhxFHcYLZezE4ncvco7+ds4yr7eHrxM8zVt1Jgf72IXFMfy7fFMqx2rtLF9ssxMQ47T6
	 x+/GHRhWwyY0LJwLdob81wvXtLWnpHabUBNhsTg8H1GOwcRrN7jHsTC2BdmYJZEJmDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vo3WoRej;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB45606A32F
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 19:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vo3WoRej
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6087E1F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 19:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536583;
	bh=MJFYhNBY0Omd1J+qdX7CqdU8HBc97fIKCZ/Y5MQ6jsA=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Vo3WoRej6YxEQIMjWZtygATUI3udCRLd/+/9vrkgGFJ3eqaen/uMHQMfs7UESVO/n
	 DjQOifKnumHXHxtG1N9gHQWK/EtMr8sTD+5T5R7+PWBBKI5AK9phr5wa+bnhGuIMFE
	 Zdin9Ti2atY3W6P8PW3oNK36068XIwsQCmdaeLMYWxgFaiG7RU4Bdbzdat5f8PTq/5
	 DsPDSnDJz2gcFaF1ruSMgJgCHnfSvNPPAjA92jCv79auz9Wbepp5xyjxCfHJ5Q6XrE
	 kPkjUsK40zZQ5q9Hu9U5gcV9+17HsD1Dm8putaOHpUcmrh9K6ZG7IMMc3wfs/oDVP3
	 8ESCZ/NQqciwA==
Message-ID: <sashiko-outbox-276064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 27/27] selftests/landlock: Use EXPECT for checks that
 later steps do not need
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-27-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-27-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 19:43:02 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] selftests/landlock: test_execute() retains ASSERT_EQ on child
  errno
- [Low] selftests/landlock: simple_quiet_rename() retains ASSERT_EQ on
  saved errno
- [Low] selftests/landlock: stale ASSERT_* comment above test_open_rel()
- [Low] selftests/landlock: forked children inherit failed
  _metadata->exit_code
- [Low] selftests/landlock: overlayfs copy-up opens converted to
  EXPECT_EQ
--

commit 6789dd93f1abafa8f4c11b7d303a5aada6d90ec9
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

selftests/landlock: Use EXPECT for checks that later steps do not need

This commit converts independent ASSERT_* checks across the Landlock
selftests to EXPECT_* so that tests continue running after non-fatal
mismatches, while switching the paired rename and exchange checks in
test_layering_does_not_break_refer() to ASSERT_EQ.

> diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testin=
g/selftests/landlock/audit_test.c
> index 392e75ddfa3c7..23ab3a696299a 100644
> --- a/tools/testing/selftests/landlock/audit_test.c
> +++ b/tools/testing/selftests/landlock/audit_test.c
> @@ -315,14 +315,14 @@ TEST_F(audit, log_subdomains_off_fork)
>  	if (child =3D=3D 0) {
>  		ASSERT_EQ(0, landlock_restrict_self(ruleset_fd, 0));
>  		ASSERT_EQ(-1, kill(getppid(), 0));
> -		ASSERT_EQ(EPERM, errno);
> +		EXPECT_EQ(EPERM, errno);
>  		_exit(_metadata->exit_code);
>  		return;
>  	}
> =20
>  	ASSERT_EQ(child, waitpid(child, &status, 0));
>  	ASSERT_EQ(true, WIFEXITED(status));
> -	ASSERT_EQ(0, WEXITSTATUS(status));
> +	EXPECT_EQ(0, WEXITSTATUS(status));
> =20
>  	/* The denial must be logged (baseline). */
>  	EXPECT_EQ(0, matches_log_signal(_metadata, self->audit_fd, getpid(),
> @@ -348,14 +348,14 @@ TEST_F(audit, log_subdomains_off_fork)
>  	if (child =3D=3D 0) {
>  		ASSERT_EQ(0, landlock_restrict_self(ruleset_fd, 0));
>  		ASSERT_EQ(-1, kill(getppid(), 0));
> -		ASSERT_EQ(EPERM, errno);
> +		EXPECT_EQ(EPERM, errno);
>  		_exit(_metadata->exit_code);
>  		return;
>  	}
> =20
>  	ASSERT_EQ(child, waitpid(child, &status, 0));
>  	ASSERT_EQ(true, WIFEXITED(status));
> -	ASSERT_EQ(0, WEXITSTATUS(status));
> +	EXPECT_EQ(0, WEXITSTATUS(status));

[Severity: Low]
Can the second forked child inherit a failed _metadata->exit_code from the
parent?

If the first WEXITSTATUS() check or matches_log_signal() fails,
_metadata->exit_code is already KSFT_FAIL when the second child forks, so
_exit(_metadata->exit_code) reports a spurious failure even when the second
child's own checks pass.  The same happens in fs_test.c's test_execute()
when a preceding test_open() EXPECT_EQ fails in layout1.execute.

Resetting _metadata->exit_code =3D KSFT_PASS in the child immediately after
fork() avoids carrying parent failures into the child's exit status.

[ ... ]

> diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/s=
elftests/landlock/fs_test.c
> index 04c260fa6bb27..0f5dd0abc8857 100644
> --- a/tools/testing/selftests/landlock/fs_test.c
> +++ b/tools/testing/selftests/landlock/fs_test.c

[ ... ]

> @@ -448,25 +448,25 @@ static int test_open(const char *const path, const =
int flags)
> =20
>  TEST_F_FORK(layout1, no_restriction)
>  {
> -	ASSERT_EQ(0, test_open(dir_s1d1, O_RDONLY));
> -	ASSERT_EQ(0, test_open(file1_s1d1, O_RDONLY));
> +	EXPECT_EQ(0, test_open(dir_s1d1, O_RDONLY));
> +	EXPECT_EQ(0, test_open(file1_s1d1, O_RDONLY));

[Severity: Low]
The comment above test_open_rel() still says it "enables to use the
ASSERT_* macros and print the line number pointing to the test caller",
while all callers of test_open() and test_open_rel() now use EXPECT_EQ.
Should that comment be updated to mention EXPECT_*?

[ ... ]

> @@ -1953,7 +1953,7 @@ static void test_execute(struct __test_metadata *co=
nst _metadata, const int err,
>  	}
>  	ASSERT_EQ(child, waitpid(child, &status, 0));
>  	ASSERT_EQ(1, WIFEXITED(status));
> -	ASSERT_EQ(err ? 2 : 0, WEXITSTATUS(status))
> +	EXPECT_EQ(err ? 2 : 0, WEXITSTATUS(status))
>  	{
>  		TH_LOG("Unexpected return code for \"%s\"", path);
>  	};

[Severity: Low]
Should the child's ASSERT_EQ(err, errno) just above this in test_execute()
also be converted to EXPECT_EQ()?

On an unexpected execve() errno, ASSERT_EQ() calls abort() in the child, so
WIFEXITED(status) is 0 and the parent aborts before this EXPECT_EQ() or the
child's _exit(__test_passed(_metadata) ? 2 : 1) failure path can run.

[ ... ]

> @@ -7102,13 +7102,13 @@ TEST_F_FORK(layout2_overlay, same_content_differe=
nt_file)
>  	 * through the merge point is still allowed.
>  	 */
>  	for_each_path(merge_base_files, path_entry, i) {
> -		ASSERT_EQ(0, test_open(path_entry, O_RDWR));
> +		EXPECT_EQ(0, test_open(path_entry, O_RDWR));
>  	}
>  	for_each_path(merge_base_directories, path_entry, i) {
> -		ASSERT_EQ(0, test_open(path_entry, O_RDONLY | O_DIRECTORY));
> +		EXPECT_EQ(0, test_open(path_entry, O_RDONLY | O_DIRECTORY));
>  	}
>  	for_each_path(merge_sub_files, path_entry, i) {
> -		ASSERT_EQ(0, test_open(path_entry, O_RDWR));
> +		EXPECT_EQ(0, test_open(path_entry, O_RDWR));
>  	}

[Severity: Low]
As reported by Micka=C3=ABl Sala=C3=BCn on v2 [1], should these first two O=
_RDWR
loops stay ASSERT_EQ() with a justifying comment?

Opening lower-only files with O_RDWR through the merge point triggers an
overlayfs copy-up into the upper layer that later phases depend on (which
also means test_open() does not always leave no state behind, contrary to
the commit message).  In test_layering_does_not_break_refer(), the
justifying comment requested for the ASSERT_EQ() rename/exchange checks is
also missing.

[ ... ]

> @@ -9742,10 +9742,10 @@ static void simple_quiet_rename(struct __test_met=
adata *const _metadata,
>  		}
> =20
>  		if (source_blockers)
> -			ASSERT_EQ(0, matches_log_fs(_metadata, self->audit_fd,
> +			EXPECT_EQ(0, matches_log_fs(_metadata, self->audit_fd,
>  						    source_blockers, dir_s1d1));
>  		if (dest_blockers)
> -			ASSERT_EQ(0, matches_log_fs(_metadata, self->audit_fd,
> +			EXPECT_EQ(0, matches_log_fs(_metadata, self->audit_fd,
>  						    dest_blockers, dir_s2d1));
>  	}

[Severity: Low]
Should the ASSERT_EQ(EACCES, err) and ASSERT_EQ(EXDEV, err) checks just
above this in simple_quiet_rename() also use EXPECT_EQ()?

Nothing later in the helper depends on the saved renameat() errno, so
keeping ASSERT_EQ() aborts before the matches_log_fs() and audit record
count checks can run.

[1] https://lore.kernel.org/r/20261204.eeMug8mohJah@digikod.net

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D27
