Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363532;
	b=baJqCLvU1c6dPtM9EU2qBjG+cHvw+i2LQgOfCchmk9X1SXhpEcsKBzhSmzVFclfFHBhw
	 oXh7ifNacmWYIMUwYD9up4MyPKvmy5bRk/Xz7LnP/dkBbgpUF/eBFdJTZ1dGnFv9lU0x7
	 AuCp78VmHohNQqXfbLfUkqac377fUsDfln5lTv34ffMo2J/59xSPQjM7jfzS83hGwsZ4i
	 2H85epk5KIOtb3oL82+2NtnY03Vl+eWa60c/0rR+CyBH0q4KnJCgR9jAmV+jkPwr6VkXB
	 Q0iwsPGC07DMM6d0WqhFcyYkjfESXeVw0LMZyPUEGumLyx/UvtQNxLHww969y4+OtlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363532;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ppZNMWtOjtxJnmhV0jw+BgXmhPfLpXwA+iQuYbZBgfQ=;
	b=2Aa/FtjbMKKSRteF3NKOepfiaftqVoRQ1IYsWAzCbhM8loMkfrQIh4Uwh+RjfF3M17x6
	 q15f8Sj626JVh9zOeJIVG0didzbh1XXTaue5tVFTI2Kn8AJ/nIo4BFOFfjiFTt7Eq+tpM
	 SsZuf5fsv5817EiNsOOjiBWpS7t1t/zeANTCbKPeq3t7rRtikWPjxiG7eS6A2xmMCIG1b
	 XCGkm96yGVjwGouoozKWCQpS2QvSu+ccAZJhDxvv0+WrP4IQgd/n5LRZCvYh8EuoucgGH
	 IDYyhGHNebCoQ387FmLk42LPXcmM/nUDiU7z/py4bFe/4+h5C3qYaJhof8R7A/Ok3kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tbe0Nhr3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC397606A321
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tbe0Nhr3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879841F00936
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363531;
	bh=ppZNMWtOjtxJnmhV0jw+BgXmhPfLpXwA+iQuYbZBgfQ=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Tbe0Nhr3LTGCmiy+M0284gmqIYQpt8PsCgKQAlb8pkfh+S6JVdWhePyuzasTZiAXy
	 eHLgnZX/4M4Tditnr1efaQ2tQqxrAZBIOtBeByR44R1bjTN+cCtnhsu0KVvjKHJ62N
	 Q5CkILdoghe4cxJZ0meJTX3+iqWnlBOyDFyAOmB/lWyR7vFj8gfrOuhhkM6/mZJkhU
	 F+TX0Sdz/RzbZH6AND0kvP7TS1Kp+Ghu9gmrOauC7vyOCCVDpx2miqTPK5IFtUsig+
	 Wt2AMqWA6vxnSGiM/AWzQa270Lel4wfJu2/jlie4R7maB/OLGN7xRsMv5dvwHoHKML
	 2NrGQpIwE0odg==
Message-ID: <sashiko-outbox-271355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 11/13] selftests: test the seals of open files
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-11-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <20261214-b4-ofd-seals-v1-11-568b92b95aa7@bacik.io>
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
Date: Tue, 15 Dec 2026 19:38:51 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Low] selftests/ofd_seals: constructor ofd_seals_required() breaks
  harness CLI
- [Low] selftests/ofd_seals: fixed 64-byte flistxattr() buffer in
  reopen.c
- [Low] selftests/ofd_seals: wrong Alpha/MIPS fallback syscall numbers
  in meta.c
- [Low] selftests/ofd_seals: flags.c skips on any child signal instead
  of int80_works()
- [Low] selftests/ofd_seals: unchecked ptsname() NULL and errno clobber
  in ioctl.c
- [Low] selftests/ofd_seals: leaked /tmp files on mid-setup failure in
  FIXTURE_SETUP
--

commit d9fec26b0adda398b29ddbd4dc5051dfcc416b2c
Author: Josef Bacik <josef@bacik.io>

selftests: test the seals of open files

This commit adds kselftests under tools/testing/selftests/ofd_seals/ to
test adding and reading open file description seals and enforcing
F_OFD_SEAL_REOPEN, F_OFD_SEAL_FLAGS, F_OFD_SEAL_META, and
F_OFD_SEAL_IOCTL.

> diff --git a/tools/testing/selftests/ofd_seals/flags.c b/tools/testing/se=
lftests/ofd_seals/flags.c
> new file mode 100644
> index 0000000000000..895c818390473
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/flags.c

[ ... ]

> +TEST_F(flags, the_32_bit_entry_points)
> +{
> +	int fl =3D fcntl(self->fd, F_GETFL);
> +	int status;
> +	pid_t child;

[ ... ]

> +	ASSERT_EQ(child, waitpid(child, &status, 0));
> +	if (WIFSIGNALED(status))
> +		SKIP(return, "no 32-bit system calls here (signal %d)",
> +		     WTERMSIG(status));
> +	EXPECT_EQ(0, WEXITSTATUS(status));
> +}

[Severity: Low]
Could this mask a crash in the compat fcntl/ioctl checks as a skip?  Any
fatal signal in the child is reported as missing 32-bit syscall support,
whereas ioctl.c and seals.c probe 32-bit syscall availability first with
int80_works() so signals during the actual checks fail the test.

fl is also bitwise-ORed with O_ASYNC and O_NONBLOCK without checking
ASSERT_LE(0, fl) first.

> diff --git a/tools/testing/selftests/ofd_seals/ioctl.c b/tools/testing/se=
lftests/ofd_seals/ioctl.c
> new file mode 100644
> index 0000000000000..8c1d7334f90d7
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/ioctl.c

[ ... ]

> +FIXTURE_SETUP(regular)
> +{
> +	strcpy(self->path, "/tmp/ofd_seals_ioctl.XXXXXX");
> +	self->fd =3D mkstemp(self->path);
> +	ASSERT_LE(0, self->fd);
> +	ASSERT_EQ(5, write(self->fd, "hello", 5));
> +	ASSERT_EQ(0, lseek(self->fd, 0, SEEK_SET));
> +}

[Severity: Low]
Does this leak temporary files in /tmp if setup fails partway through?
kselftest_harness.h skips FIXTURE_TEARDOWN when an ASSERT_* fails inside
FIXTURE_SETUP, so a failed write() or lseek() here leaves self->path
behind.

FIXTURE_SETUP(meta) in meta.c and FIXTURE_SETUP(reopen) in reopen.c have
the same issue if open() or write() fails after mkdtemp(), unlike
FIXTURE_SETUP(taking) in flags.c which removes self->dir on failure.

[ ... ]

> +TEST(terminal)
> +{
> +	struct termios tio;
> +	struct winsize ws =3D { .ws_row =3D 30, .ws_col =3D 100 };
> +	int master, slave, n =3D -1;
> +	pid_t pgrp;
> +
> +	master =3D posix_openpt(O_RDWR | O_NOCTTY);
> +	if (master < 0)
> +		SKIP(return, "no /dev/ptmx: %s", strerror(errno));
> +	if (grantpt(master) || unlockpt(master))
> +		SKIP(return, "no pty: %s", strerror(errno));
> +	slave =3D open(ptsname(master), O_RDWR | O_NOCTTY);
> +	if (slave < 0)
> +		SKIP(return, "cannot open %s: %s", ptsname(master),
> +		     strerror(errno));

[Severity: Low]
Can ptsname(master) return NULL here?  Passing NULL to open() and then to
snprintf() via SKIP() with %s is undefined behavior and crashes with
SIGSEGV on musl, turning an intended skip into a test failure.

Calling ptsname(master) a second time in the same argument list as
strerror(errno) can also clobber errno before strerror() reads it.
Saving the result in a local pointer and checking it for NULL avoids both
issues.

> diff --git a/tools/testing/selftests/ofd_seals/meta.c b/tools/testing/sel=
ftests/ofd_seals/meta.c
> new file mode 100644
> index 0000000000000..38e8e0d617786
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/meta.c

[ ... ]

> +#ifndef __NR_fchmodat2
> +#define __NR_fchmodat2		452
> +#endif
> +#ifndef __NR_setxattrat
> +#define __NR_setxattrat		463
> +#define __NR_removexattrat	466
> +#endif
> +#ifndef __NR_file_getattr
> +#define __NR_file_getattr	468
> +#define __NR_file_setattr	469
> +#endif

[Severity: Low]
Are these fallback syscall numbers safe on Alpha and MIPS when building
against older headers?  On Alpha, 452, 463, 466, 468, and 469 map to
unrelated syscalls (mknodat, pselect6, set_robust_list, splice, and
sync_file_range) rather than 562..579, and MIPS requires the __NR_Linux
ABI base offset (4000, 5000, or 6000).

> diff --git a/tools/testing/selftests/ofd_seals/ofd_seals_test.h b/tools/t=
esting/selftests/ofd_seals/ofd_seals_test.h
> new file mode 100644
> index 0000000000000..e19cb08d3fcfa
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/ofd_seals_test.h

[ ... ]

> +/* Skip all tests if the kernel does not have the seals. */
> +static void __attribute__((constructor)) ofd_seals_required(void)
> +{
> +	int fd =3D open("/dev/null", O_RDWR | O_CLOEXEC);
> +	int ret =3D fcntl(fd, F_ADD_SEALS, (unsigned long)F_SEAL_OFD);
> +
> +	close(fd);
> +	if (ret >=3D 0)
> +		return;
> +	ksft_print_header();
> +	ksft_exit_skip("The kernel does not have F_SEAL_OFD\n");
> +}

[Severity: Low]
Does calling ksft_exit_skip() from a constructor break kselftest_harness
command-line options like -l and -h?  Because constructors run before
main(), test_harness_argv_check() never executes on kernels without
F_SEAL_OFD and the binary exits early with skip output instead.

fd is also not checked for open("/dev/null") failure before calling
fcntl() and close(), so an open error is misreported as missing
F_SEAL_OFD support.

> diff --git a/tools/testing/selftests/ofd_seals/reopen.c b/tools/testing/s=
elftests/ofd_seals/reopen.c
> new file mode 100644
> index 0000000000000..8be40b82401e5
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/reopen.c

[ ... ]

> +TEST_F(reopen, other_reads_through_the_link_are_refused)
> +{
> +	char p[64], buf[64];
> +	struct statfs sfs;

[ ... ]

> +	/* The descriptor itself answers all of them. */
> +	EXPECT_EQ(0, fstatfs(self->fd, &sfs));
> +	EXPECT_LE(0, flistxattr(self->fd, buf, sizeof(buf)));
> +}

[Severity: Low]
Can flistxattr() fail spuriously here with a fixed 64-byte buffer?  On
systems where default xattrs (such as LSM, integrity, and POSIX ACL
attributes) exceed 64 bytes, flistxattr() returns ERANGE even though the
seal allowed it.

Passing (NULL, 0) as meta.c does, and tolerating EOPNOTSUPP while
checking errno !=3D EPERM, would avoid false failures on both such systems
and filesystems without listxattr support.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io?part=3D11
