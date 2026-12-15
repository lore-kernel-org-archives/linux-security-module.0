Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363532;
	b=vBdo+2hdQc2X4dVecWvGi0lINk8kdBlwTNfTLKfkVAQAE4nQQPPdx9GuyDPS87P6BQdd
	 JGR0bVzp85HT8jEVXp0fDbqA+4f7F7tTlvhsQ16Is2czw5J8e71uLsmTGN1B1UotXt2eR
	 PwV0q3HOOY3e6zX3hakEtLI9f1iMOBgRLHbjPoMvkHkCI7tWlPDdHnS4SnuJ+rFZSymCG
	 AR5Dd54Z2Q4+Q0EZKxT2te4YFFGFfL1bjpl5GvF/+raYCh5Itc/zL815DhIZH4ArfXylO
	 gnxa/smcRawzmHbS33pqfvE2RehkRa6kqFuuaDHm/CkQ6P5/FXnwI0jKnceaUogXXZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363532;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wYLPprbtmtv3lYGWlsS0m6MkDa0YKfdT6I0tXcPjKJI=;
	b=HleqGuRmVlJZpjW6aa48Spl38b2S6/johX43Q5nlqmStpDbWzPpHGzWfEhRkBBptE2pb
	 1Pe+XBHCDvT9iZ1jCGYKbNAoSWMXr2YtH7Z4ULf5vCuBaNfdS15DQOfWvGvOqU6HJlQLG
	 eQzONbxWxGLV0yNWGAf6CJ7Ld3E1fCXvM9B9HciLMezxI/9WZozT9sTImQoIqq5nxZ89n
	 mnIYvcVILNNPPcAFscL9mBxhhUhkVnRcg+0GTzDh+cYgcdaQUWCO9dv7VIK74M/B3zYQ6
	 W+tVISlfTLNMG/YdQL3gItQLlTxqAjy9SbdrS9AHK9y8BqJIAn1esbqlU1YXcYXCyAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XpIABSbs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE34F606A32F
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XpIABSbs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 946661F0156D
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363532;
	bh=wYLPprbtmtv3lYGWlsS0m6MkDa0YKfdT6I0tXcPjKJI=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=XpIABSbsX9Ko6zKa+n2attaybdQ5Gjheg6tHMU/MKq25IJLY0KCfOejjpeBCRkiV0
	 Goyo0fsO83rkq7Udys/Ok9oQU4kwhs7YmO4TauHWX3citLhTNlpRKG9eQl2E1XHirg
	 aQGoalHP8ky05HRCfMiZoT/ElauGOF4tXPNcVMCA/SSs0fzesEfTVGesNbtSOYweYM
	 y+6XP+Gpt/NfmFcD2VeMc0dqgSnBHMIlED7GXDWvehsPH5zE/ZoXAFt54NpYqwB1+j
	 De90RPt9CfJJi6G83GsW2XgKqFxO3OQPa7ezHDJFOMUX09hl8ZIqtV3X6VuwsFvB7B
	 SWey/LDoeD9Ew==
Message-ID: <sashiko-outbox-271357@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 13/13] selftests: test the seals of sockets
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-13-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <20261214-b4-ofd-seals-v1-13-568b92b95aa7@bacik.io>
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
Date: Tue, 15 Dec 2026 19:38:52 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Low] selftests/ofd_seals: compat_entry() skips on int80_works() error
- [Low] selftests/ofd_seals: SO_DEVMEM_DONTNEED fallback 80 is wrong on
  parisc/sparc
- [Low] selftests/ofd_seals: owner_stays() probes CAP_CHOWN with
  hardcoded uid/gid 1
- [Low] selftests/ofd_seals: ring_run_sqe() conflates ring errors with
  CQE results
- [Low] selftests/ofd_seals: ring_init() callers format errno instead of
  return value
- [Low] selftests/ofd_seals: in_child() duplicates wait_for() from
  ofd_seals_test.h
- [Low] selftests/ofd_seals: failed EXPECT_EQ send/recv can hang or
  close invalid fd
--

commit b117af69088bd0955d389222fda61109d95ff0c0
Author: Josef Bacik <josef@bacik.io>

selftests: test the seals of sockets

This commit adds kselftests for F_OFD_SEAL_ADDR and F_OFD_SEAL_SOCKOPT
under tools/testing/selftests/ofd_seals/, covering standard socket
syscalls, io_uring operations, and x86_64 32-bit compat entry points.

> diff --git a/tools/testing/selftests/ofd_seals/addr.c b/tools/testing/sel=
ftests/ofd_seals/addr.c
> new file mode 100644
> index 0000000000000..efc537dc593b0
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/addr.c
> @@ -0,0 +1,366 @@

[ ... ]

> +TEST(io_uring)
> +{
> +	struct sockaddr_in sin, to;
> +	struct io_uring_sqe sqe;
> +	struct ring ring;
> +	int fd, rfd;
> +
> +	if (ring_init(&ring))
> +		SKIP(return, "no io_uring: %s", strerror(errno));

[Severity: Low]
Should this format the return value of ring_init() instead of errno?
ring_init() saves -errno before calling close(r->fd) on mmap failure and
returns it, so errno can be clobbered by close().  The same pattern
appears in io_uring_accept and sockopt.c's TEST(io_uring), and all three
also close(ring.fd) directly instead of calling ring_exit(&ring) like
the other ofd_seals tests.

[ ... ]

> +	if (int80_works() !=3D 1)
> +		SKIP(return, "no 32-bit system calls on this kernel");

[Severity: Low]
Does this mask a broken 32-bit syscall path as a skip?  int80_works()
returns 0 when IA32 emulation faults as unavailable, but -1 when fork()
or waitpid() fails or int 0x80 returns an unexpected PID.  Skipping on
!=3D 1 hides a -1 failure instead of failing the test, unlike ioctl.c
which skips only on 0 and asserts 1; sockopt.c's TEST(compat_entry) has
the same check.

> diff --git a/tools/testing/selftests/ofd_seals/sock_util.h b/tools/testin=
g/selftests/ofd_seals/sock_util.h
> new file mode 100644
> index 0000000000000..3165f6d997a34
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/sock_util.h
> @@ -0,0 +1,68 @@

[ ... ]

> +static inline int in_child(int (*fn)(int), int fd)
> +{
> +	int status;
> +	pid_t pid =3D fork();
> +
> +	if (pid < 0)
> +		return -1;
> +	if (!pid)
> +		_exit(fn(fd));
> +	if (waitpid(pid, &status, 0) !=3D pid || !WIFEXITED(status))
> +		return -1;
> +	return WEXITSTATUS(status);
> +}

[Severity: Low]
Can in_child() reuse wait_for(pid) from ofd_seals_test.h instead of
duplicating the waitpid() and WEXITSTATUS() check?

[ ... ]

> +/* Run the request in @sqe and return its result: what the call would re=
turn. */
> +static inline int ring_run_sqe(struct ring *r, const struct io_uring_sqe=
 *sqe)
> +{
> +	int res, err;
> +
> +	*ring_sqe(r) =3D *sqe;
> +	err =3D ring_run(r, &res);
> +	return err ? err : res;
> +}

[Severity: Low]
Can merging ring_run()'s transport error with the CQE result cause false
passes?  In addr.c's TEST(io_uring), fd is sealed before any SQE is
submitted and all four checks expect -EPERM, so if io_uring_enter()
itself fails with -EPERM (for example under seccomp or an LSM policy),
every check passes without exercising F_OFD_SEAL_ADDR.

> diff --git a/tools/testing/selftests/ofd_seals/sockopt.c b/tools/testing/=
selftests/ofd_seals/sockopt.c
> new file mode 100644
> index 0000000000000..adb67ed44332f
> --- /dev/null
> +++ b/tools/testing/selftests/ofd_seals/sockopt.c
> @@ -0,0 +1,453 @@

[ ... ]

> +#ifndef SO_DEVMEM_DONTNEED
> +#define SO_DEVMEM_DONTNEED	80
> +#endif

[Severity: Low]
Will this fallback break TEST(setsockopt_refused) on parisc and sparc?
On those architectures the kernel defines SO_DEVMEM_DONTNEED as 0x4050
and 0x0059 rather than 80, so if sys/socket.h does not provide it,
setsockopt() passes the wrong option number, fails with EPERM, and trips
EXPECT_NE(EPERM, errno).

[ ... ]

> +TEST(owner_stays)
> +{
> +	int fd =3D socket(AF_INET, SOCK_DGRAM, 0), path;
> +	char link[64], old[64];
> +	struct stat st;
> +
> +	ASSERT_LE(0, fd);
> +	if (fchown(fd, 1, 1))
> +		SKIP(return, "may not give a socket away: %s", strerror(errno));
> +	snprintf(link, sizeof(link), "/proc/self/fd/%d", fd);
> +	path =3D open(link, O_PATH);
> +	ASSERT_LE(0, path);
> +	snprintf(old, sizeof(old), "/proc/self/fd/%d", path);
> +	ASSERT_EQ(0, chown(old, 2, 2));

[Severity: Low]
Does probing with fchown(fd, 1, 1) fail to skip when running
unprivileged as uid 1 / gid 1 or in a user namespace without uids 2 and
3 mapped?  Changing an inode to its own owner succeeds without
CAP_CHOWN, so fchown(fd, 1, 1) passes as a no-op and the later
chown(old, 2, 2) or fchown(fd, -1, 3) fails with EPERM or EINVAL instead
of skipping.

[ ... ]

> +	EXPECT_EQ(1, sendmsg(sv[0], &msg, 0));
> +	memset(&u, 0, sizeof(u));
> +	msg.msg_controllen =3D sizeof(u.buf);
> +	iov.iov_base =3D &byte;
> +	EXPECT_EQ(1, recvmsg(sv[1], &msg, 0));
> +	EXPECT_EQ('c', byte);
> +	cmsg =3D CMSG_FIRSTHDR(&msg);
> +	ASSERT_NE(NULL, cmsg);
> +	EXPECT_EQ(SCM_RIGHTS, cmsg->cmsg_type);
> +	memcpy(&copy, CMSG_DATA(cmsg), sizeof(int));
> +	close(copy);

[Severity: Low]
Can a failed sendmsg() or recvmsg() here hang the test or close fd 0?
Because EXPECT_EQ continues on failure, a failed sendmsg() falls into a
blocking recvmsg() on the same thread until the harness times out, and a
failed recvmsg() leaves u.buf zeroed with msg_controllen non-zero so
CMSG_FIRSTHDR() succeeds and close(copy) closes stdin.  Using ASSERT_EQ
for send/sendmsg/recvmsg (and checking cmsg_level, cmsg_type, and
cmsg_len before closing copy) avoids this; the same send-then-recv
fallthrough is in control_data and in addr.c's udp_connected and
unix_datagram.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io?part=3D13
