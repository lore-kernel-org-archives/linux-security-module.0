Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363527;
	b=fdQN3BRzzXrZYinghFrJ/q2xkCPh58AQcDvcTGZ8CH41nWXSdxDQjYyepKyZS7JtD8p8
	 CJTEaCK9qXVAmIR4vl+oDQmckL3NbPJ1HLiMdGi6GMmCdIFnvEW9umRG7pYi+VpsKOZYg
	 2kmg216Syt7cK+rBQ/i0mMSi2W6PS8/K7hA52L5DsrujZuHzNZk5mB/d4bu6zid0JW3Oy
	 HuT46YzHyeMYvpCafvOv/f52vdwwo5k3FDJiPG6jQCU/HhNd+KoBhaLWGFIZVJxK38Jvq
	 DCIKb8rEAyJQUy7OJbV6+m8hjdNo0d96fhRHEWiApdm6pGjczkl2YIZVsun8D1NbbxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363527;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8xgPDRK4Qbr6hssAR1Sboj795V+HjhgqkxJjlR0zuu4=;
	b=AZMwrq9wJb8XzdSxglWhXY3OTJ2PvGjHC+2CEAqTTioNR3FoNWK6gWRqkdSKYR/kkXqV
	 lxFw4cGwb+N+jnAGSTnkH1O5cz9vmanTxpix5XzUp7/5yOBey8H6RMTG4UYvgT2IsdbmV
	 BNKE3SfmrozhUOhPJZoM83Q35pxvdk6ieYGO2wzd9Wb1mreszdIEwl4k5zcUf1Nm2wNtP
	 gZdGVQ+O18wp5FamIPJ7Kh4HT/W+gu5vQmmq6NYAiyObT3mvxicn6VjjkhbgjBqIGnhLe
	 FSh6XetYNfXKyfrfGUjsqJa3OClZA+PEYb3PcgmRDMrBYoaWo/y2dwUTmGqo+UryGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qa6T5T+B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921E7606A321
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qa6T5T+B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 643841F00936
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363527;
	bh=8xgPDRK4Qbr6hssAR1Sboj795V+HjhgqkxJjlR0zuu4=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Qa6T5T+BbiR30b5sqvHgPkdeu/stGZAww+fHljh3I+81Wv6IuCmVYgWoqOHe6w7Or
	 cu2Z+S9KgRRaei6VfzGqyAk94AvIEKf73rosQ8dF2jFv6iT4yaBL0gcMSNc5pJn3Qm
	 dFFla+vxqWCOUT/ZKWVRE+v6l7Prv5jHL5bYPnf6ri75vLyBOz+MlzS1ClnlGBI7fJ
	 jzV8b2V/j32s65+txMJzp+8Uq318ZcnbuAxiD6cSl8N5updwsGN+YRDA9/3K1rb524
	 SW0kNeHY54822iPeGB8dTX2udRAgOldKUO90Mh91r8rwnodjJj9wlCJod5wg0TXTGF
	 Um8GX73AdCttg==
Message-ID: <sashiko-outbox-271346@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 02/13] fs: add F_OFD_SEAL_REOPEN
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-2-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <20261214-b4-ofd-seals-v1-2-568b92b95aa7@bacik.io>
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
Date: Tue, 15 Dec 2026 19:38:47 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] fs: F_OFD_SEAL_REOPEN bypassed via /proc/pid/exe and
  PIDFD_GET_EXE
- [Medium] xfs: XFS_IOC_FD_TO_HANDLE bypasses F_OFD_SEAL_REOPEN check
- [Low] fanotify: NULL-pathname fanotify_mark() bypasses
  F_OFD_SEAL_REOPEN
--

commit b74e05709cc33d984a04653e2d8c7e774141c011
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_REOPEN

This commit adds the F_OFD_SEAL_REOPEN open file description seal to prevent
a sealed file from being reopened through /proc/pid/fd, empty-path lookups,
move_mount(), FUSE_DEV_IOC_CLONE, or PR_SET_MM_EXE_FILE.

> move_mount(), FUSE_DEV_IOC_CLONE and PR_SET_MM_EXE_FILE don't do a lookup,
> but can also lead to another open file, so they check for it too.

[Severity: Medium]
Does XFS_IOC_FD_TO_HANDLE bypass F_OFD_SEAL_REOPEN?

In fs/xfs/xfs_handle.c, xfs_find_handle() copies fd_file(f)->f_path directly
for XFS_IOC_FD_TO_HANDLE without going through path lookup or calling
file_sealed().  Unlike name_to_handle_at() with AT_EMPTY_PATH, it hands out
a file handle for a sealed descriptor.

A caller with CAP_SYS_ADMIN can then pass that handle to
XFS_IOC_OPEN_BY_HANDLE (xfs_open_by_handle() -> dentry_open()) to reopen the
sealed file into a fresh unsealed descriptor with arbitrary open flags.

[Severity: Low]
Should fanotify_find_path() check F_OFD_SEAL_REOPEN when filename is NULL?

In fs/notify/fanotify/fanotify_user.c, fanotify_find_path() copies
fd_file(f)->f_path directly when filename is NULL, bypassing the pathwalk
check that rejects fanotify_mark() on /proc/self/fd/N.

Even though CAP_SYS_ADMIN fanotify opens are excluded from F_OFD_SEAL_REOPE=
N,
an unprivileged FAN_REPORT_FID caller can still attach a FAN_MARK_INODE mark
to a sealed descriptor and extract its file handle on access, inconsistent
with name_to_handle_at() with AT_EMPTY_PATH.

[ ... ]

> diff --git a/kernel/sys.c b/kernel/sys.c
> index b341910f24ee5..044ca24f20383 100644
> --- a/kernel/sys.c
> +++ b/kernel/sys.c

[ ... ]

> @@ -1979,6 +1980,10 @@ static int prctl_set_mm_exe_file(struct mm_struct =
*mm, unsigned int fd)
>  	if (!S_ISREG(inode->i_mode) || path_noexec(&fd_file(exe)->f_path))
>  		return -EACCES;
> =20
> +	/* It could be opened again with /proc/pid/exe or PIDFD_GET_EXE. */
> +	if (file_sealed(fd_file(exe), F_OFD_SEAL_REOPEN))
> +		return -EPERM;
> +
>  	err =3D file_permission(fd_file(exe), MAY_EXEC);
>  	if (err)
>  		return err;

[Severity: Medium]
Can a file installed into mm->exe_file still be reopened through
/proc/pid/exe or PIDFD_GET_EXE if F_OFD_SEAL_REOPEN is added afterwards?

prctl_set_mm_exe_file() only checks file_sealed() before calling
replace_mm_exe_file().  If the descriptor is sealed after prctl() succeeds
(or while replace_mm_exe_file() sleeps on mmap_lock), mm->exe_file holds a
reference to the sealed struct file, and dup_mm_exe_file() propagates it.

Neither get_task_exe_path() (used by proc_exe_link() and PIDFD_GET_EXE) nor
pidfd_ioctl() calls nd_lands_on_file() or checks F_OFD_SEAL_REOPEN, so later
open("/proc/pid/exe") and PIDFD_GET_EXE calls succeed indefinitely and retu=
rn
unsealed descriptors.

Calling nd_lands_on_file() in get_task_exe_path() and checking
F_OFD_SEAL_REOPEN for PIDFD_GET_EXE would close this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io?part=3D2
