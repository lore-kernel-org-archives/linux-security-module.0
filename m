Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363529;
	b=jCvHF16nqgH66IJeQiw2G7lHC1iQe+rD/YstDn+vdyVE337+fOaYWcP8Xbs2QO0J8pAX
	 q5u7UwowQ+zloVlQ5rv0/CYYbgVmtiVUvY4ix3Y+Jo5HUQjatEPmMTiZcUyR4nyAKzKqu
	 bcgehaPtQo8NsKPRh88RpRId76gnFw+Ps9W/DFnoOAkc/Y8bhK2JHDD/IbEq0kHGVsGTP
	 yHHdCZwGbWxvibAe4tNJnDwxNYvEoy5kIuB4AacuYuhyex9gTjO6h+pkxjO0dJdjGJvJ0
	 yObqsLPQQGNKgW8aQEFwgDaL+8YKQWp+6ZnlDteioUAQTfRxoz0smDpAp9WYZ4jQ/aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZFrOZXrYjxkIKzPaJ52sZaLQqTVn8RgxIycqAjSGbtM=;
	b=j28M9fbO8/pv3IhahYxiRRCNA7+XsYFPM7l0Q+bLqVb5CuAR9xUrMdfIswa5JuW2migv
	 qevVqS55D3Fqj89SZsJCrN3VVVafq9aK5itIYWImT5eSBdbnXTTMTNLeLA1oMQKdBpRtQ
	 t+OtQ966RDQcNxfYS2r7rKqwno7HoeRWXgBTLRG++XLon6h41sHHIax/mre7V/uOpWoWH
	 S9r2Z+Q/tuw39/Yv0a5FVpsJKV+IcvIa4XqEGPSQrHCIYROYbVsQ9BQ+vo6cpw9yb+ZOQ
	 jTvQO7t3Y2VzuOB9g4TfpdwiW/9fWYrbuD2ulLL+C5XO+u4Z2yoG1DwxFnRhsOyB58Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTled4KT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B52606A327
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTled4KT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 776231F00936
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363529;
	bh=ZFrOZXrYjxkIKzPaJ52sZaLQqTVn8RgxIycqAjSGbtM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=dTled4KTApgiVEogDI6txyCUF7c0ikotSoWWREg9ZpHC9Xn2Go8ip07s/zdutcsmO
	 +mRES4ng/gow3+cADEEkXcrtFTPy6K+htdIjxHIe1RK5S4vb9poGEZFo7tGTG4UBTk
	 19D54jveDafnaidW0mJ+ovbgPepHitTkD/b2ILffCcLusz9dj6WEB+7yIWLCKRk7d6
	 lsrwvaOr/b+7b1Nlc1hjxyfXRELnzp1hE9Qtbwo9dmhmghqSB/XRyWZieTdeaqd0+L
	 WtngkzLdOOE8wUP5Davb5cScqOGtol18Dgu/CXKJ+Q8L8dtyqG4FLiH0juhZWF6eCv
	 fW9A7JnkPZdtw==
Message-ID: <sashiko-outbox-271351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 07/13] fs: add F_OFD_SEAL_BENEATH
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-7-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <20261214-b4-ofd-seals-v1-7-568b92b95aa7@bacik.io>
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
Date: Tue, 15 Dec 2026 19:38:49 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] fs: open_by_handle_at() bypasses F_OFD_SEAL_BENEATH via
  regular file fd
- [Medium] fs: dotdot_raced() leaves m_seq/r_seq stale causing repeated
  path_is_under()
- [Medium] fs: path_init() reads f_seals on cacheline 2 sharing a line
  with f_ref
- [Medium] fanotify: fanotify_find_path() bypasses F_OFD_SEAL_BENEATH
- [Medium] xfs: handle ioctls bypass F_OFD_SEAL_BENEATH
--

commit 0f924e379e8f9468573dc612c633ae8a0d253de0
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_BENEATH

This commit adds the F_OFD_SEAL_BENEATH open file description seal for
directories so lookups starting at a sealed directory stay beneath it,
newly opened subdirectories inherit the seals, and operations that convert
the open file into a path are rejected.

> diff --git a/fs/fhandle.c b/fs/fhandle.c
> index 0af3f557eaf67..4770245eef29c 100644
> --- a/fs/fhandle.c
> +++ b/fs/fhandle.c

[ ... ]

> @@ -173,6 +174,9 @@ static int get_path_anchor(int fd, struct path *root)
>  		CLASS(fd, f)(fd);
>  		if (fd_empty(f))
>  			return -EBADF;
> +		/* The handle may be of a file that is not beneath @fd. */
> +		if (file_sealed(fd_file(f), F_OFD_SEAL_BENEATH))
> +			return -EPERM;
>  		*root =3D fd_file(f)->f_path;
>  		path_get(root);
>  		return 0;

[Severity: Medium]
Can open_by_handle_at() still bypass F_OFD_SEAL_BENEATH by using a regular
file opened beneath the sealed directory as the mount anchor?

nd_inherit_seals() only propagates seals to directories, so opening or
creating a regular file beneath the sealed directory yields an unsealed fd
on the same mount.

Passing that fd to open_by_handle_at() bypasses get_path_anchor().  When
may_decode_fh() omits HANDLE_CHECK_SUBTREE (global CAP_DAC_READ_SEARCH, or
CAP_SYS_ADMIN over s_user_ns with CAP_DAC_READ_SEARCH), the caller can open
an unsealed fd for the sealed directory or an ancestor directory.

[Severity: Medium]
Should the XFS handle ioctls also reject F_OFD_SEAL_BENEATH to match
get_path_anchor()?

On XFS, xfs_khandle_to_dentry() and xfs_khandle_to_inode() do not check
F_OFD_SEAL_BENEATH.  Without F_OFD_SEAL_IOCTL, a CAP_SYS_ADMIN caller can
use XFS_IOC_OPEN_BY_HANDLE (or the other *_BY_HANDLE ioctls) on the sealed
fd to open an unsealed fd for the directory or any file on the same mount.

Rejecting F_OFD_SEAL_BENEATH with -EPERM in xfs_khandle_to_dentry() and
xfs_khandle_to_inode() would keep XFS consistent with open_by_handle_at().

> diff --git a/fs/namei.c b/fs/namei.c
> index 81af41d36e220..23b1bc7589e3f 100644
> --- a/fs/namei.c
> +++ b/fs/namei.c

[ ... ]

> @@ -2292,6 +2304,23 @@ static struct dentry *follow_dotdot(struct nameida=
ta *nd)
>  	return dget(nd->path.dentry);
>  }
> =20
> +/*
> + * A rename or a mount raced with "..", which may have led above nd->roo=
t.
> + * Callers of openat2() asked for a scoped lookup and have to retry.  Bu=
t if the
> + * lookup is scoped because of F_OFD_SEAL_BENEATH, the caller does not e=
xpect
> + * -EAGAIN, so check where the walk is.
> + */
> +static const char *dotdot_raced(struct nameidata *nd)
> +{
> +	if (!(nd->state & ND_SEAL_SCOPED))
> +		return ERR_PTR(-EAGAIN);
> +	if (nd->flags & LOOKUP_RCU)
> +		return ERR_PTR(-ECHILD);
> +	if (!path_is_under(&nd->path, &nd->root))
> +		return ERR_PTR(-EXDEV);
> +	return NULL;
> +}
> +
>  static const char *handle_dots(struct nameidata *nd, enum last_type type)
>  {
>  	if (type =3D=3D LAST_DOTDOT) {
> @@ -2322,9 +2351,9 @@ static const char *handle_dots(struct nameidata *nd=
, enum last_type type)
>  			 */
>  			smp_rmb();
>  			if (__read_seqcount_retry(&mount_lock.seqcount, nd->m_seq))
> -				return ERR_PTR(-EAGAIN);
> +				return dotdot_raced(nd);
>  			if (__read_seqcount_retry(&rename_lock.seqcount, nd->r_seq))
> -				return ERR_PTR(-EAGAIN);
> +				return dotdot_raced(nd);
>  		}
>  	}
>  	return NULL;

[Severity: Medium]
Does dotdot_raced() leave nd->m_seq and nd->r_seq stale for the rest of the
path walk?

Those seqcounts are only sampled in path_init().  After a single unrelated
rename or mount anywhere on the system, __read_seqcount_retry() in
handle_dots() stays true for every remaining ".." component in the walk,
calling dotdot_raced() -> path_is_under() each time.

On the same mount this repeats O(depth) is_subdir() parent walks, and inside
a submount path_is_under() takes the global exclusive mount_lock via
mount_locked_reader on every subsequent "..".

Sampling fresh m_seq and r_seq with smp_rmb() before path_is_under() and
storing them in nd on success would avoid re-running it unless another race
occurs.

[ ... ]

> @@ -2838,6 +2879,17 @@ static const char *path_init(struct nameidata *nd,=
 unsigned flags)
>  		if (!*s)
>  			nd_lands_on_file(fd_file(f));
> =20
> +		if (unlikely(file_sealed(fd_file(f), F_OFD_SEAL_BENEATH))) {
> +			if (flags & LOOKUP_UNSEALED)
> +				return ERR_PTR(-EPERM);
> +			nd->start_seals =3D READ_ONCE(fd_file(f)->f_seals);
> +			if (!(flags & LOOKUP_IS_SCOPED)) {
> +				nd->state |=3D ND_SEAL_SCOPED;
> +				nd->flags |=3D LOOKUP_BENEATH;
> +				flags |=3D LOOKUP_BENEATH;
> +			}
> +		}
> +
>  		nd->path =3D fd_file(f)->f_path;

[Severity: Medium]
Does reading fd_file(f)->f_seals here pull a second struct file cacheline
into every non-AT_FDCWD relative lookup?

For single-threaded *at() lookups (files->count =3D=3D 1), fdget_raw() ->
__fget_light(fd, 0) avoids touching f_mode and f_ref, so path_init()
previously only touched f_path on cacheline 1.

In struct file, f_seals sits on cacheline 2 alongside the atomic f_ref
counter.  Checking it unconditionally doubles the struct file cacheline
footprint on unsealed relative lookups and introduces false sharing with
f_ref when a directory open file description is shared across processes.

[ ... ]

> diff --git a/include/linux/namei.h b/include/linux/namei.h
> index 2aae71fb39093..12feca607336c 100644
> --- a/include/linux/namei.h
> +++ b/include/linux/namei.h
> @@ -26,7 +26,8 @@ enum { MAX_NESTED_LINKS =3D 8 };
>  #define LOOKUP_CACHED		BIT(9) /* Only do cached lookup */
>  #define LOOKUP_PARENT		BIT(10)	/* Looking up final parent in path */
>  #define LOOKUP_INSPECT		BIT(11)	/* Caller won't use the file, only look =
at it */
> -/* 4 spare bits for pathwalk */
> +#define LOOKUP_UNSEALED		BIT(12)	/* Don't start at F_OFD_SEAL_BENEATH */
> +/* 3 spare bits for pathwalk */

[Severity: Medium]
Is fanotify_find_path() missing F_OFD_SEAL_BENEATH and LOOKUP_UNSEALED
checks?

When filename is NULL, fanotify_find_path() copies fd_file(f)->f_path
directly without checking F_OFD_SEAL_BENEATH; when filename is non-NULL, it
calls user_path_at() without LOOKUP_UNSEALED.

With CAP_SYS_ADMIN, a caller can mark the sealed directory (or its mount or
filesystem) and receive events whose create_fd() -> dentry_open_nonotify()
returns brand-new unsealed fds, bypassing the invariant that turning a
sealed open file into a path fails with -EPERM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io?part=3D7
