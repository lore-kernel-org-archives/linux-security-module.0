Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927014;
	b=WPbe8mSAIg5p3JzNOoZGLXrRYvV06gzyzTpW1Qed/UkO4xxq5VLuQhp+g4MB7DQVtd6h
	 uf9V924gUUkJte49FYc7FpCTQPxeWEO6qeyLvMzbihk+5t3SRukMjH8kTRenEjNkzjQmM
	 3zrJxCh5e0KOMWh4MRad85rp8ViiIfADHFMA57R17NtmzWFTnxhvEuq7VXxx5Hccr7i+2
	 nCA9rhWPXREN5860BbnRhP6ySPjBf6lX2E2MIHd1uPYapvniRPuf0owwoW2aKmdve/Dp+
	 zkMWhOwQDitD5oNWjYK3ajSoLaSpNUejZAsLGUO13w1YZMOvVLaPRDPq6F2QVPvTkBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927014;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A5oBKN7dApQ1cepQUS8Q+FqMGYMPzAo8VjNItFv45Bs=;
	b=xiLmXmGZXPxgZapD/FcspkkM2N6s3RyXVj3ghSz7yCJV+/ahIqoGklqbnivhOBSHisiG
	 WUG6u3qq5b4gp39M6PMV0IHTZNhJM/cGxLX4pbU7uUdn5xdhcAcixXGyNgzwHAPauR+EC
	 ExQc8Tp3cj8KHlcHBPJctlXEY0jCnREeN3sfMSvUdST1fUFc7C8ZlIqs4dQDD+OMBE9KS
	 15NiLYsi25JO2dp7yLfH8LwAwVnntCXGQ1xUUejaOqRonJnMKbx8Ikoul9BncWYtX1Woj
	 +H7afiZsrMX9ktX8Ry/Kc12nMKTNIoIRDZUX/FIaDKFHUbp5+JbUPWjpprf7UEqpbow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyE6cIrH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B327606A334
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 08:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyE6cIrH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B5E51F000D9
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 08:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927014;
	bh=A5oBKN7dApQ1cepQUS8Q+FqMGYMPzAo8VjNItFv45Bs=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=CyE6cIrHbmq2++PZEt0OKNBd8Nrny4+tcf3KELruhcyxPJXg+k6tgQlxmlsBRi7fF
	 jxBEBWieXMlXrxjVz2EjNs10t2WlP1xL/hL5d9GRtwh23mzZmWiD078s5pZQrgRkF/
	 8vTN4VR8JqtGiaYYksF/WF5wzN5MExFmIvQKqMNwrmf2li4JwskrrTwKOywMufRMtV
	 GFIPnDCCrXIO5nzGD4LbrvBX2ZnVV6c+/znT8PvP852lwvhyxlh7RNuASVRL+gC/GL
	 ukZbwmHQqMqw30Q8RtkO3VgTceWhblOEwmCD9MoMxShgmPrDbHS9xKn+gTLMTbtdVo
	 DEInnajkVccIQ==
Message-ID: <sashiko-outbox-283960@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 4/4] selftests: add null mount namespace tests
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261222-null-mount-namespace-v1-4-72d42cfeb1f9@Obsidian.Systems>
References: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
 <20261222-null-mount-namespace-v1-4-72d42cfeb1f9@Obsidian.Systems>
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
Date: Tue, 22 Dec 2026 08:10:13 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] selftests/filesystems: non-portable constructor signature in
  report_euid()
- [Low] selftests/filesystems: duplicate mount-API wrappers in
  null_mntns_test.c
- [Low] selftests/filesystems: missing config skips and fragment in
  null_mntns
- [Low] selftests/null_mntns: wrong fallback __NR_fchroot on Alpha and
  MIPS
- [Low] selftests/null_mntns: unaligned downward-only stack in clone()
- [Low] selftests/null_mntns: leaked /tmp directories after mkdtemp()
- [Low] selftests/null_mntns: sys/mount.h before linux/mount.h breaks
  glibc 2.36
--

commit 303d0e8ac9d85303fcc8af2944e8d1388c81e36b
Author: John Ericson <mail@JohnEricson.me>

selftests: add null mount namespace tests

This commit adds a new kselftest suite for the null mount namespace
(setns(FD_NULL_NS, CLONE_NEWNS)) under filesystems/null_mntns and adds
Landlock namespace restriction coverage for it in landlock/ns_test.c.

> diff --git a/tools/testing/selftests/filesystems/null_mntns/null_mntns_te=
st.c b/tools/testing/selftests/filesystems/null_mntns/null_mntns_test.c
> new file mode 100644
> index 0000000000000..549d183760fee
> --- /dev/null
> +++ b/tools/testing/selftests/filesystems/null_mntns/null_mntns_test.c
> @@ -0,0 +1,719 @@

[ ... ]

> +#include <sys/mount.h>

[ ... ]

> +#include "../../kselftest_harness.h"
> +#include "../statmount/statmount.h"

[Severity: Low]
Will including sys/mount.h before ../statmount/statmount.h break builds on
glibc 2.36?

statmount.h pulls in linux/mount.h, which unconditionally defines enum
fsconfig_command and struct mount_attr.  On glibc 2.36, sys/mount.h defines
those same types unless linux/mount.h was already included first, causing
redefinition errors.  Including linux/mount.h before sys/mount.h avoids the
conflict.

> +
> +#ifndef __NR_fchroot
> +#define __NR_fchroot 472
> +#endif

[Severity: Low]
Is 472 the right fallback for __NR_fchroot on Alpha and MIPS?

On Alpha, fchroot is syscall 582 while 472 is move_pages; on MIPS, syscall
numbers are offset by 4000, 5000, or 6000 depending on the ABI.  When built
against older headers that do not define __NR_fchroot, sys_fchroot() will
invoke the wrong syscall on those architectures.  Sibling headers like
wrappers.h handle __alpha__ and _MIPS_SIM explicitly in their fallbacks.

[ ... ]

> +static int sys_fsopen(const char *fsname, unsigned int flags)
> +{
> +	return syscall(__NR_fsopen, fsname, flags);
> +}
> +
> +static int sys_fsconfig(int fd, unsigned int cmd, const char *key,
> +			const void *value, int aux)
> +{
> +	return syscall(__NR_fsconfig, fd, cmd, key, value, aux);
> +}
> +
> +static int sys_open_tree(int dfd, const char *path, unsigned int flags)
> +{
> +	return syscall(__NR_open_tree, dfd, path, flags);
> +}
> +
> +static int sys_fsmount(int fd, unsigned int flags, unsigned int attr_fla=
gs)
> +{
> +	return syscall(__NR_fsmount, fd, flags, attr_flags);
> +}

[Severity: Low]
Can this reuse ../wrappers.h instead of duplicating sys_fsopen(),
sys_fsconfig(), sys_open_tree(), and sys_fsmount()?

tools/testing/selftests/filesystems/wrappers.h already provides these four
helpers along with the Alpha and MIPS __NR_open_tree fallbacks, and is used
by the other mount namespace selftests.

[ ... ]

> +__attribute__((constructor))
> +static void report_euid(int argc, char **argv)
> +{
> +	if (argc =3D=3D 2 && !strcmp(argv[1], REPORT_EUID_ARG))
> +		_exit(geteuid() =3D=3D 0 ? REPORT_EUID_ROOT : REPORT_EUID_OTHER);
> +}

[Severity: Medium]
Does report_euid() rely on a glibc-specific constructor signature?

Passing (argc, argv) to .init_array constructors is a glibc extension; musl
and other libcs invoke constructors as void (*)(void).  Under musl,
report_euid() reads uninitialized registers as argc and argv, which can cra=
sh
on startup if argc happens to be 2 and causes exec_reports_root() to fail
because the child falls through to TEST_HARNESS_MAIN.

A void constructor checking an environment variable passed in envp via
getenv() (like report_caps() in selftests/namespaces/setfcap_test.c) is
portable across libcs.

[ ... ]

> +TEST(setns_null_ns_link)

[ ... ]

> +	/* The other namespaces are untouched. */
> +	ASSERT_EQ(faccessat(procfd, "self/ns/net", F_OK, 0), 0);
> +	close(procfd);
> +}
> +
> +TEST(setns_null_fork_and_unshare)

[ ... ]

> +	/* A failfs root counts as chrooted: no user namespaces either. */
> +	ASSERT_EQ(unshare(CLONE_NEWUSER), -1);
> +	ASSERT_EQ(errno, EPERM);

[Severity: Low]
Should these tests skip when optional kernel features are disabled instead
of failing?

setns_null_ns_link() fails when CONFIG_NET_NS is disabled because
/proc/self/ns/net is absent.  setns_null_fork_and_unshare() expects EPERM
from unshare(CLONE_NEWUSER), which instead returns EINVAL when
CONFIG_USER_NS=3Dn or ENOSPC when user.max_user_namespaces=3D0.

The tmpfs tests (setns_null_no_mount_changes(), setns_null_ignores_setuid(),
and setns_null_rmdir_mountpoint()) also fail rather than skipping on ENODEV
when CONFIG_TMPFS=3Dn, and the directory is missing a kselftest config frag=
ment
declaring CONFIG_NET_NS=3Dy, CONFIG_USER_NS=3Dy, and CONFIG_TMPFS=3Dy.

[ ... ]

> +TEST(setns_null_rmdir_mountpoint)

[ ... ]

> +	ASSERT_NE(mkdtemp(template), NULL);
> +	ASSERT_EQ(mount("tmpfs", template, "tmpfs", 0, NULL), 0);
> +	/* Pin the namespace, or leaving it would take the mount with it. */
> +	nsfd =3D open("/proc/self/ns/mnt", O_RDONLY);
> +	ASSERT_GE(nsfd, 0);
> +
> +	ASSERT_EQ(enter_null_mntns(), 0);
> +
> +	/*
> +	 * A mount in another namespace would be detached by rmdir; without
> +	 * a mount namespace the mountpoint counts as local and stays.
> +	 */
> +	ASSERT_EQ(unlinkat(tmpfd, name, AT_REMOVEDIR), -1);
> +	ASSERT_EQ(errno, EBUSY);
> +	close(nsfd);
> +	close(tmpfd);
> +}

[Severity: Low]
Does setns_null_rmdir_mountpoint() leak the temporary directory in /tmp on
every run?

close(nsfd) unmounts the private tmpfs, but the test closes tmpfd without
calling unlinkat(tmpfd, name, AT_REMOVEDIR) to remove the directory created
by mkdtemp().  In addition, any assertion failure between mkdtemp() and
cleanup in this test, setns_null_ignores_setuid(), or
setns_null_rejected_when_chrooted() also leaves the /tmp directory behind
since they do not use fixture teardown.

[ ... ]

> +TEST(setns_null_shared_fs_struct)
> +{
> +	char stack[NULL_MNTNS_CLONE_STACK];
> +	pid_t pid;
> +
> +	if (geteuid() =3D=3D 0)
> +		ASSERT_EQ(drop_to_nobody(), 0);
> +
> +	/* A CLONE_FS sibling shares the fs_struct: bump fs->users to 2. */
> +	pid =3D clone(null_mntns_park, stack + sizeof(stack), CLONE_FS | SIGCHL=
D,
> +		    (void *)(long)getpid());

[Severity: Low]
Will passing stack + sizeof(stack) from an unaligned char array to clone()
crash on PA-RISC or fail alignment requirements on strict architectures?

On __hppa__ (CONFIG_STACK_GROWSUP), stacks grow upward, so passing the top =
of
the buffer makes the child write immediately past the end of stack[].  In
addition, stack[] has only 1-byte alignment rather than 16-byte alignment
(e.g. via __attribute__((aligned(16))) or malloc()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-null-mount=
-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems?part=3D4
