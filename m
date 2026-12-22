Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797927068;
	b=x0yVKGTCsrq+MorJFXnE+ctvgyjmn4U9BbFCxEbCGuCF0Mdou1vkbJWmPI8IpKNoyIoZ
	 cCP30lEa4RsJZxRmBFoP3dAuuvHtFzkHJZ4F9Ifrg5Mz+BmXvf7S41PhHWEnopqSBE5eB
	 0aZdHE8MBDgqOqObYMc4ztIRmWpZnm4oKMBjq3BlV7GVAkLBwXMYF62CGrmk0fTELlK+3
	 RB0rg2UMVTdfStATVitp/LwL8BTI/dCew1CauxSNFEO95Ib2KqNpjtOrt0hy9xUYGeCf5
	 DirOEV/wzsvGA8Vbod1M2hIsDIb89NsiSEmmjZtfAxLQDHbfSQ2AcewxvSglRggaZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927068;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JPNUUYg+W+cIPkUFQc1e1OQ7aBFuiY55ogpILaPvurc=;
	b=WQ2IC83a8TAr9nD0U+R0nN9Fd5ltq1O/PdzFHOmnJ0aVxr+XZj+7astUwnpSo2dtwIni
	 L8ZAvPUPv8rLnOX4yXffozs/ZFojShChGzAHef/DQUcrj20POm+X1NynPGzWxZIwE8EF8
	 0IILtX/Og2USrajuzL6ir7ofhHSKILOE/HlEa6spZAmf5pkrfVS2LQFZQbdu6+dCWrx8y
	 rgLR0kRTXa3MKBiep2jugWw27UlXWpU95UcG5beWimrKI6Mbr1kSjAy3iCxV9JJkSuyj7
	 4B9m5vzqm+bztpm4ixQwJ8aViOVIN/lqUBU3d2qVbStBN3fUU5vnXns9bSHQGMvVNHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpDGbN3K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AB2606A31A
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 08:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lpDGbN3K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7DE1F000D9
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 08:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797927068;
	bh=JPNUUYg+W+cIPkUFQc1e1OQ7aBFuiY55ogpILaPvurc=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=lpDGbN3KKnhiMi7Y2NBYYuel5IzPL2Gs6eXmZxNct7ZOW8m+1CwBq9l25ioq/qTpu
	 FDoxVFaI2OP8GDBX6HLqMZ+l2NPqyDGZt2zaHiLaV/DaUGnkLAusFEU7YymLp3iH+6
	 Duz+rYDFvrTa+h29XUNypCUhmgZJ5R+iBZNDOlkaGZJwmnc4TZLOy9OpTwx3vPZHBR
	 FfaiD9nV79hUqZk48P9W2xWqUiYNZbXiOz+nNbae+xIhj18vrh/yrnR4D7NeXIOJIs
	 rTtT9DwghR5dcurx1ON390xJhztRO2EC85/FoDNq/aeZy7Tyc7gaoGiLtUrI3XIlEn
	 dRB0UPA6LnwMw==
Message-ID: <sashiko-outbox-283961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 3/4] nsproxy: let setns() enter the null mount
 namespace
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261222-null-mount-namespace-v1-3-72d42cfeb1f9@Obsidian.Systems>
References: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
 <20261222-null-mount-namespace-v1-3-72d42cfeb1f9@Obsidian.Systems>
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
Date: Tue, 22 Dec 2026 08:11:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fs: TOCTOU race between chroot and fs->users checks in
  mntns_install_null()
--

commit 0962f53023b74c7d11603ce5299559a6c9e2e720
Author: John Ericson <mail@JohnEricson.me>

nsproxy: let setns() enter the null mount namespace

This commit adds the FD_NULL_NS sentinel so setns() can leave the mount
namespace and move the caller's root and working directory to failfs,
either via setns(FD_NULL_NS, CLONE_NEWNS) or via a pidfd targeting a
task in the null mount namespace.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index a1b3fd5d51bd4..2760b1385bd17 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c
> @@ -6999,6 +6999,65 @@ static int mntns_install(struct nsset *nsset, stru=
ct ns_common *ns)

[ ... ]

> +int mntns_install_null(struct nsset *nsset)
> +{
> +	struct nsproxy *nsproxy =3D nsset->nsproxy;
> +	struct fs_struct *fs =3D nsset->fs;
> +	struct path root;
> +	int err;
> +
> +	if (!ns_capable(nsset->cred->user_ns, CAP_SYS_CHROOT)) {
> +		struct path cur_root __free(path_put) =3D {};
> +
> +		if (!task_no_new_privs(current))
> +			return -EPERM;
> +		/*
> +		 * Moving the root to failfs lifts the old root's ".." barrier,
> +		 * unless the root is already failfs, e.g. when the mount
> +		 * namespace was already left.
> +		 */
> +		get_fs_root(current->fs, &cur_root);
> +		if (!failfs_mnt(cur_root.mnt) && current_chrooted())
> +			return -EPERM;
> +	}
> +
> +	/*
> +	 * As for joining any mount namespace: a CLONE_FS sibling would be
> +	 * moved onto failfs too, while staying in its mount namespace and
> +	 * possibly without no_new_privs.
> +	 */
> +	if (current->fs->users !=3D 1)
> +		return -EINVAL;

[Severity: Medium]
Can a CLONE_FS sibling race between the chroot check and the
current->fs->users check here?

CPU0 (unprivileged, no_new_privs)    CPU1 (CAP_SYS_CHROOT, CLONE_FS)
setns(FD_NULL_NS, CLONE_NEWNS)
  mntns_install_null()
    get_fs_root() -> not chrooted
    current_chrooted() -> false
                                     chroot()
                                       set_fs_root(fs, new_root)
                                     exit_fs()
                                       --fs->users (2 -> 1)
    if (current->fs->users !=3D 1)
      /* sees 1 */
    set_fs_root(fs, failfs)          <-- chroot barrier lifted

Because current->fs may still be shared during get_fs_root() and
current_chrooted(), a privileged CLONE_FS sibling can chroot() it and
drop its reference before current->fs->users !=3D 1 runs.  The caller then
replaces that chroot root with failfs, lifting its ".." barrier.

Separately, current->fs->users is read without locking, racing with
exit_fs() and other writers that update fs->users under
read_seqlock_excl(&fs->seq).

Checking current->fs->users !=3D 1 under read_seqlock_excl(&current->fs->se=
q)
before inspecting current->fs->root and calling current_chrooted(), as in
fchroot() and userns_install(), would avoid both races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-null-mount=
-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems?part=3D3
