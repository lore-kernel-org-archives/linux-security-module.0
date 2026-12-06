Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598112;
	b=Sm36qh6cBckfJSwez9HRVxYazV/nwQ0FooXlF8B3B3uqgv71Jx0459HHSba/jqBRyocg
	 JZmxylfEYYVoP8+bO0HniUjSm4xe6Q2T4hsYUJzYlQflH6QFHuS0dhurs1taDmG6rb2mm
	 sp7MOr5xT/u/35ekf/TOcHi+X7Ynvjhg367XjdqRbIWsNl4vaJ5ngiCtVqNFbtb0MKyjV
	 poZvTqxYrSlcWpQmJz6WBQCWEK7WaBmwnK4Ku70j17MQMGOAXM4Sja/jlCrLpDZsHiNz6
	 Oko52KwoMQkMsa6fKI9Gkj3PDm0Lh8qzooQrh9+N1wHfTi91MDM6Tyz4l0qIayoN2DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598112;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=IscZ868dW9A4afe5VOYSjlxNA11Ae4bgHup+9HsaqqU=;
	b=xVO6IwZwZWVqKeeVJOuydN/xNMTzk6XPBAWfW5zJFRKMPNayrtAGXmf/RvvnVhE+n+AN
	 8zNReAXV5SHkKwTM/X0gjZ8BS/wvuw8Uqwvgm0iljxwGtbXxD+o0ZNdKmUIfO5RjaN0IJ
	 Qsx9ABxjDHbWw+mtulsNTBHPxmu9M48mVAH/JyA3vMvTp09Y7YJ4Vogrx9nwVn9bJzay0
	 XtZHpmBGkj5sd9hF5bpIL2A3pMxHU/mGbLbsdI9Ok37LWvTOGj7KwNykOVVuTKPRrUUHS
	 K+auFB6qweB0xD4z+j5CgcREII9/ISDiXkj3UmLptwMaqFYFEf1S3qhy5kOWR5QpdOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvG1z0wr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CB3606A31F
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 23:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvG1z0wr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 989271F0092B
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 23:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598112;
	bh=IscZ868dW9A4afe5VOYSjlxNA11Ae4bgHup+9HsaqqU=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=hvG1z0wrPtAbGl/Z+uBieFlwFIyJ57gZejKqte3NcjZDmw19r8SJX8gpDj1phO92t
	 AApNitaxgdAVD4bM6CZvt13fN+JCeOg1VdePFokYI8DqxtaDltNNHG1UhpxPZjGv4G
	 o+SArgUOyBqfpsw5QSDZheN76VvBEd+2VqEtka13jWvn2sgFzyMyOGdMM7M6pBhhPK
	 +pIzP2hN1I10nc7eQM68pMN9ZrwWqNtMFFHjzMPS0XS+08VPwm0Znrq3wtpDWZquVr
	 j0P2nRHPQHtVG8SF57LhawUeZ91dQUkwM4TvjTbWVh2bJOaI+GmHfU/KFDFfR6HOts
	 /9KRzUW/jBsCA==
Message-ID: <sashiko-outbox-252990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] selftests/landlock: add a TSYNC test with a sibling
 in vfork()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261206-tricksen-pfade-alufolie-ea2543b74c72@brauner>
References: <20261206-work-landlock-tsync-v1-0-c735a72bbf27@kernel.org>
 <20261206-tricksen-pfade-alufolie-ea2543b74c72@brauner>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:01:52 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests/landlock: unclosed pipe write ends in
  sibling_in_vfork()
- [Low] selftests/landlock: unhandled vfork() failure in vfork_sibling()
--

commit 5c2f81b7a8f1cf5a98dab077d2f721a83890c0b6
Author: Christian Brauner <brauner@kernel.org>

selftests/landlock: add a TSYNC test with a sibling in vfork()

This commit adds a Landlock TSYNC selftest verifying that a sibling thread
sleeping in vfork() delays landlock_restrict_self() until the vfork() child
exits while another process can still read /proc/<pid>/stat.

> diff --git a/tools/testing/selftests/landlock/tsync_test.c b/tools/testin=
g/selftests/landlock/tsync_test.c
> index 2b53596c986e0..554ce41cff59f 100644
> --- a/tools/testing/selftests/landlock/tsync_test.c
> +++ b/tools/testing/selftests/landlock/tsync_test.c

[ ... ]

> @@ -319,6 +321,107 @@ TEST(tsync_interrupt)

[ ... ]

> +/* Sleeps in vfork() until the child exits; the child signals @data firs=
t. */
> +static void *vfork_sibling(void *data)
> +{
> +	const int *ready_fd =3D data;
> +	const struct timespec stall =3D {
> +		.tv_sec =3D VFORK_STALL_MS / 1000,
> +	};
> +	pid_t child;
> +
> +	child =3D vfork();
> +	if (child =3D=3D 0) {
> +		/* One for the TSYNC caller and one for the reader. */
> +		if (write(*ready_fd, "..", 2) !=3D 2)
> +			_exit(1);
> +		nanosleep(&stall, NULL);
> +		_exit(0);
> +	}
> +	if (child > 0)
> +		waitpid(child, NULL, 0);
> +	return NULL;
> +}

[Severity: Low]
If vfork() fails or the child fails to write to *ready_fd, does
vfork_sibling() leave the parent and reader blocked in read(ready[0], ...)?

Because ready[1] stays open until the end of sibling_in_vfork(), neither
reader sees EOF and the test hangs until the kselftest harness timeout.
Closing ready[1] before returning from vfork_sibling() (after closing it
in the reader child) would unblock both readers promptly on failure.

[ ... ]

> +	reader =3D fork();
> +	ASSERT_LE(0, reader);
> +	if (reader =3D=3D 0) {
> +		char path[64], buf[4096];
> +		int fd;
> +
> +		/* Waits for the vfork() child and for the TSYNC call to start. */
> +		if (read(ready[0], &c, 1) !=3D 1)
> +			_exit(1);
> +		usleep(200 * 1000);
> +
> +		snprintf(path, sizeof(path), "/proc/%d/stat", getppid());
> +		start =3D now_ms();
> +		fd =3D open(path, O_RDONLY | O_CLOEXEC);
> +		if (fd < 0 || read(fd, buf, sizeof(buf)) <=3D 0)
> +			_exit(1);
> +		read_ms =3D now_ms() - start;
> +		if (write(result[1], &read_ms, sizeof(read_ms)) !=3D
> +		    sizeof(read_ms))
> +			_exit(1);
> +		_exit(0);
> +	}
> +
> +	ASSERT_EQ(0, pthread_create(&sibling, NULL, vfork_sibling, &ready[1]));
> +	ASSERT_EQ(1, read(ready[0], &c, 1));
> +
> +	start =3D now_ms();
> +	EXPECT_EQ(0, landlock_restrict_self(ruleset_fd,
> +					    LANDLOCK_RESTRICT_SELF_TSYNC));
> +	tsync_ms =3D now_ms() - start;
> +
> +	ASSERT_EQ(sizeof(read_ms), read(result[0], &read_ms, sizeof(read_ms)));

[Severity: Low]
Should both processes close their unused pipe ends right after fork()?

The parent keeps result[1] open until the end of sibling_in_vfork(), so if
the reader exits early (for example if /proc/<pid>/stat cannot be opened),
read(result[0], ...) never sees EOF and hangs until the kselftest harness
timeout kills the process group, masking the reader error.

Likewise, the reader keeps ready[1] open.  If pthread_create() fails and
ASSERT_EQ() aborts the parent, __wait_for_test() in kselftest_harness.h
only kills the process group on timeout, not on SIGABRT, leaving the
orphaned reader blocked indefinitely on read(ready[0], ...).

Closing ready[1] and result[0] in the reader and closing result[1] in the
parent before pthread_create() would let EOF propagate cleanly on both
error paths.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-geimpft-bi=
ldschirm-hirse-11bc8481615a@brauner?part=3D4
