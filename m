Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363532;
	b=W+QcgEmDCERkGJj7LmP7H5d5qlqDa2QWZB0ZUjPZ0n982WOkJtPfs9WdwRc+OrHC9Dv9
	 S025Q593sXfsTsyPnFKGT7YuSIHkP6FriG46bd6Uk/tUh+I3yEpAS+qQSpsfdLIgtvFmO
	 B82zmQRQjdgpyrvZjG2+q1S4s1qshXNx2wxy40IrjF4v0JoFx5x553b0+tyVN/EFFRAsY
	 ie+SzglFzUmQW2Z0ng6yliGt5A5i0Wl/X+/6d7k6AF8dNqUiwSHRbip30gKYASgi6SetG
	 uigdh9HtBtjHwNo93E6s2VpYC9fYRLPfGk7JMnCokT3mkZbYkfKVRdizwePE8h8DsAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363532;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hfB/Dtnh8eVHhCw9WNJyMK2dPDtLyT0cNo6h75+V7ww=;
	b=FqHCHWBSoXtE7diXr15iBCjN4VayRryLxJUY0j72xuRCxCqmMOX0jZ2e2mCFuez4huxG
	 1qtP5DlSAnrG1/2g6NDASJcIXtunteDh/WodGRO5kFO9azEyX5DjMwaAUN+tg53uNXIpY
	 SybQmNI6CUWga+/JfHtSctSv0PsMXNjRw+7OIp0ORDkaANhFe1GwscVD+NSv3iO0LgJqN
	 z/Vn3IKQ6U45Gi5pvHjdTHWI4BGM8RQno9gNNRe0lNO2e9LoS8pC+rGVI4ekP+Jn6sVrU
	 RRggLU1i6VByaO1RMCFSA1owX1NQM/+uNnItOAqWBpnAC1C19j+1mPxhOdBaid7JW6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvmGUw7Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A726606A32D
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XvmGUw7Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1814C1F0156C
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363532;
	bh=hfB/Dtnh8eVHhCw9WNJyMK2dPDtLyT0cNo6h75+V7ww=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=XvmGUw7QsnUaehk9kcti3vsYuyH9YxhICuAge/PaFThwro2dBnwdaG0d3uI3/TFN0
	 J+zTXCzQu5a2XigHRxFh8T/2gQ84n2jMuEMAjwrmBlLHxgK5R4u5ONe5PdS58Dns09
	 M5w0XPDkp1khHNvbBW///VbBjE2qZv1B3C4KgKZ8SVJupbHCsoKdv0vVbVH0Ha7UJY
	 lBZRb8koSGJAMxX6RYc97XvMokjuDi3t4Drl0P+qkesG/BIIOgSqXwfnXHn31aKyct
	 O+tewz3ixHt2w76QEnsDq6B/jphyP0mtC4lnC49dyd5xhz5Y0H7cp+ymFfU6I+Pu86
	 06TmGtQaWYQ2w==
Message-ID: <sashiko-outbox-271356@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 12/13] selftests: test F_OFD_SEAL_BENEATH
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-12-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <20261214-b4-ofd-seals-v1-12-568b92b95aa7@bacik.io>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Low] selftests/ofd_seals: a_binary_still_runs() fails instead of
  skipping script
- [Low] selftests/ofd_seals: missing /proc guard in
  no_cwd_and_no_root_of_it
- [Low] selftests/ofd_seals: storm_goes_on() uses wall clock before
  round 0
- [Low] selftests/ofd_seals: no_eagain_under_a_rename_storm fails on
  openat2 ENOSYS
- [Low] selftests/ofd_seals: FIXTURE_SETUP(beneath) leaks temp dir on
  failure
--

commit 0c31ae4aecb20cdacd2d92982b8f62635999b358
Author: Josef Bacik <josef@bacik.io>

selftests: test F_OFD_SEAL_BENEATH

This commit adds the beneath selftest under tools/testing/selftests/ofd_sea=
ls/
to test F_OFD_SEAL_BENEATH lookup containment, seal inheritance on
subdirectories, and restrictions on turning sealed directory descriptors in=
to
paths.

> diff --git a/tools/testing/selftests/ofd_seals/beneath.c b/tools/testing/=
selftests/ofd_seals/beneath.c
> new file mode 100644
> index 0000000000000..bea75bff6b67b
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/beneath.c
> @@ -0,0 +1,1201 @@

[ ... ]

> +FIXTURE_SETUP(beneath)
> +{
> +	char p[160];
> +	int fd;
> +
> +	strcpy(self->top, "/tmp/ofd_beneath.XXXXXX");
> +	ASSERT_NE(NULL, mkdtemp(self->top));
> +	snprintf(self->root, sizeof(self->root), "%s/root", self->top);
> +	ASSERT_EQ(0, mkdir(self->root, 0755));

[Severity: Low]
Does FIXTURE_SETUP(beneath) leak self->top in /tmp if any assertion after
mkdtemp() fails?  kselftest_harness.h sets no_teardown during setup, so
FIXTURE_TEARDOWN(beneath) will not run to remove the temporary directory.

[ ... ]

> +TEST_F(beneath, no_cwd_and_no_root_of_it)
> +{
> +	char p[64];
> +	pid_t pid;
> +	int status;
> +
> +	ASSERT_EQ(0, seal(self->dirfd, F_OFD_SEAL_BENEATH));
> +	snprintf(p, sizeof(p), "/proc/self/fd/%d", self->dirfd);
> +
> +	pid =3D fork();
> +	ASSERT_LE(0, pid);
> +	if (!pid) {
> +		if (fchdir(self->dirfd) !=3D -1 || errno !=3D EPERM)
> +			_exit(1);
> +		if (chdir(p) !=3D -1 || errno !=3D EXDEV)
> +			_exit(2);
> +		if (chroot(p) !=3D -1 || errno !=3D EXDEV)
> +			_exit(3);

[Severity: Low]
Will the chdir(p) and chroot(p) checks fail instead of skipping when /proc =
is
not mounted?  Unlike proc_fd_link above, this test does not check whether
/proc/self/fd is available before asserting EXDEV, so chdir(p) fails with
ENOENT and exits with status 2.

[ ... ]

> +TEST_F(beneath, a_binary_still_runs)
> +{
> +	char *const argv[] =3D { "true", NULL };
> +	int plain;
> +
> +	if (copy_program("/bin/true", self->dirfd, "true") &&
> +	    copy_program("/usr/bin/true", self->dirfd, "true"))
> +		SKIP(return, "no true(1) to copy");
> +	plain =3D dup(self->dirfd);
> +	ASSERT_LE(0, plain);
> +	/* It may be a script, or go by a name that the copy has not got. */
> +	if (run_at(plain, "true", argv)) {
> +		close(plain);
> +		SKIP(return, "the copy of true(1) does not run here");
> +	}
> +
> +	ASSERT_EQ(0, seal(self->dirfd, F_OFD_SEAL_BENEATH));
> +	EXPECT_EQ(0, run_at(plain, "true", argv));
> +	close(plain);
> +}

[Severity: Low]
Can the pre-seal probe with plain miss a #! script true(1) and cause the
post-seal check to fail instead of skipping?

dup(self->dirfd) clears FD_CLOEXEC, so before sealing alloc_bprm() does not
set BINPRM_FLAGS_PATH_INACCESSIBLE and a #! script runs and returns 0.  Once
sealed, load_script() returns -ENOENT and EXPECT_EQ(0, run_at(...)) fails.
Probing with self->dirfd (which keeps O_CLOEXEC) would skip as intended.

[ ... ]

> +static int storm_goes_on(int round, time_t began)
> +{
> +	return round < STORM_ROUNDS && time(NULL) - began <=3D STORM_SECONDS;
> +}

[Severity: Low]
Can using wall-clock time(NULL) before round 0 cause spurious failures in
no_eagain_under_a_rename_storm and a_storm_never_carries_a_walk_out?

If CLOCK_REALTIME steps forward by more than STORM_SECONDS or the parent is
delayed before entering the loop, storm_goes_on(0, began) returns 0 and
EXPECT_LT(0, round) fails; a backward step defeats the time cap.  Using
CLOCK_MONOTONIC and allowing round =3D=3D 0 avoids both.

[ ... ]

> +#ifdef __NR_openat2
> +		fd =3D syscall(__NR_openat2, plain, "a/b/../../a", &how,
> +			     sizeof(how));
> +		if (fd >=3D 0)
> +			close(fd);
> +		else if (errno =3D=3D EAGAIN)
> +			asked_again++;
> +		else
> +			asked_other++;
> +		fd =3D syscall(__NR_openat2, self->dirfd, "a/b/../../a", &how,
> +			     sizeof(how));
> +		if (fd >=3D 0)
> +			close(fd);
> +		else if (errno =3D=3D EAGAIN)
> +			asked_again++;
> +		else
> +			asked_other++;
> +#endif

[Severity: Low]
Does this fail EXPECT_EQ(0, asked_other) if openat2() returns ENOSYS at
runtime?  Unlike TEST_F(beneath, openat2), this loop counts ENOSYS in
asked_other instead of skipping the openat2 checks when the syscall is
unavailable or blocked by seccomp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io?part=3D12
