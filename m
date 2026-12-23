Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028779;
	b=AOBAhUJRQkna30mjSZkkuXwfA1ag+7oy4YVDr2Wwoeo09rDV3DE0/T5EvfxRKcIKGg0+
	 lxSmmYHp1vBp47p8vhk5eDVjTO9YCeUSQCCHvJpzQaLtWiiEV8mQ3tfuNv3XVq1GNRsfn
	 6Pkh88lrCyOruUoHpMXIyqI/QTpekPMPmj4BUcfHznSPEjlaIU/D6k8GxZU2UVfPQgMo+
	 Bg2YrHD0kHWim0CJxA3pPFBJPq14zVEBcni36QWgYaalRfzlYbHza1jia9/KiIMU4X/Wz
	 fm307PDC4zCbRxc7NSmwI4UgNnwVRV85/7395OUCtharY15NHWm24J8RNQ04HlOMBPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8QbARlMxOyDlUngIWa9cX15QUm/RUq5/Rs3pGxwhyJc=;
	b=NcD+zmek6VGg1cuvPLFajSFLMLOemvIk1HtZ0LXlZAiUITV0FgiB4d96/ouZntvQIbeX
	 +5i38GFJ+kVTf30YsKhkC84KfA99N9b/mlnP/XdE3+xgsCApTJ6cBcrp3ZKChlR2QJ+iG
	 gwrB46e4hG8D3By1buYQVRTJ///8ZliK8wuv2gxzi6WNpa88XV6sqAQELx25t3IHcrRcU
	 9njL8yg2wK0+Hu+PUehTEZS/jOZt2X/9b8tVwp5vGGSzN3Ub4lnjMtNcSREq74XBkC/Rb
	 mULXeyQBa0pSJdf7sW9X9KqsQROem448rXtCRGEt2zse4ItubyodsDM/0q/2o0VNMfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbCd4nQJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AB6606A31A
	for <linux-security-module@vger.kernel.org>; Wed, 23 Dec 2026 12:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbCd4nQJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99E9E1F000D9
	for <linux-security-module@vger.kernel.org>; Wed, 23 Dec 2026 12:26:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028778;
	bh=8QbARlMxOyDlUngIWa9cX15QUm/RUq5/Rs3pGxwhyJc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VbCd4nQJ/8AFjpHpsPrmzGCbofDibuNKgnicV956ZvfO8dzzfLhTdbV1YzPg5EH/z
	 6TNlO9yy529rGyOcXVyJd5ywtjTEwcrVPzoh5HLJ0unJpnKkXypFJqg2Ta9Jy/N+eR
	 kOsk9N3F4qvQGmGf91l7ZO0Sn/73wphbox6BDMEgwY7EovbgxK586qZQiLqt+DDUyO
	 Ct7Nk1IuQNnJ4UqXbK8qXHpnTlXZ3ITEkBSYkHJuSiAhorTzqOZ/oTXKw4ybysnUVf
	 6kxeOyEmez/uPtv/u7qVkbJ0ojEZlv7mXRswa3SHzvsYMFYKo2+AeedBcSbBZ9xqPB
	 M2kYaYJSOv9Pg==
Message-ID: <sashiko-outbox-286084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] apparmor: refuse loads into and namespaces under a
 removed namespace
Reply-To: sashiko-reviews@lists.linux.dev
To: linux-security-module@vger.kernel.org
In-Reply-To: <20261223121147.757194-1-zhenwenliang@google.com>
References: <20261223121147.757194-1-zhenwenliang@google.com>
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
Date: Wed, 23 Dec 2026 12:26:18 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] apparmor: unlocked double-read race on ns_subns_dir() in
  ns_mkdir_op()
- [Low] apparmor: missing Fixes trailer for commit 4ae47f33354a
--

commit 198afa9b9f1819e3866a6628b435864f69b21718
Author: Zhenwen Liang <zhenwenliang@google.com>

> apparmor: refuse loads into and namespaces under a removed namespace
>
> An open .load or .replace file, or an open fd on its namespaces
> directory, outlives the removal of its policy namespace, but
> destroy_ns() has already cleared ns->dents[]. A load through such a
> file then creates its directories under a NULL parent dentry and
> oopses (also for a ":ns:" profile, in aa_prepare_ns()), and a mkdir in
> the old namespaces directory creates a child of the removed namespace.
> Return -ENOENT when the namespace, or the parent of a new namespace,
> has been removed; destroy_ns() marks this by making its unconfined
> label stale.
>
> Reproduced on next-20261218 with KASAN: after removing namespace X, a
> write to an open X/.load oopsed in aafs_create() (also with a ":ns:"
> profile), and mkdirat() in the old X/namespaces created a namespace;
> with this patch all three fail with ENOENT.
>
> This problem was found with AI-assisted search for siblings of recent
> fixes; I have reviewed the analysis and the patch.
>
> Fixes: b7fd2c0340ea ("apparmor: add per policy ns .load, .replace, .remov=
e interface files")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>

[Severity: Low]
This patch also fixes creating a child namespace under a removed parent in
ns_mkdir_op().  Should this also include:

  Fixes: 4ae47f33354a ("apparmor: add mkdir/rmdir interface to manage polic=
y namespaces")

> diff --git a/security/apparmor/apparmorfs.c b/security/apparmor/apparmorf=
s.c
> index 3cfb2a4186262..18ed9b408d575 100644
> --- a/security/apparmor/apparmorfs.c
> +++ b/security/apparmor/apparmorfs.c
> @@ -2102,7 +2102,7 @@ static struct dentry *ns_mkdir_op(const struct mnt_=
idmap *idmap, struct inode *d
>  		return ERR_PTR(error);
> =20
>  	parent =3D get_ns_common_ref(dir->i_private);
> -	AA_BUG(d_inode(ns_subns_dir(parent)) !=3D dir);
> +	AA_BUG(ns_subns_dir(parent) && d_inode(ns_subns_dir(parent)) !=3D dir);
> =20
>  	/* we have to unlock and then relock to get locking order right
>  	 * for pin_fs

[Severity: Medium]
Can this AA_BUG() still dereference a NULL ns_subns_dir(parent) when racing
with namespace removal?

At this point ns_mkdir_op() only holds dir->i_rwsem, not parent->lock.
Concurrently, destroy_ns() -> __aafs_ns_rmdir() clears
parent->dents[AAFS_NS_NS] under parent->lock without taking dir->i_rwsem
(aafs_remove() only locks the parent directory inode, not dir).

CPU0                              CPU1
ns_mkdir_op()
  /* holds dir->i_rwsem only */
  ns_subns_dir(parent) !=3D NULL
                                  destroy_ns()
                                    /* holds parent->lock */
                                    __aafs_ns_rmdir()
                                      parent->dents[AAFS_NS_NS] =3D NULL
  d_inode(ns_subns_dir(parent))
    <-- NULL pointer dereference

Because ns_subns_dir(parent) is evaluated twice without READ_ONCE() or a
local variable, this is a data race and a compiler reload for d_inode() can
oops under CONFIG_SECURITY_APPARMOR_DEBUG_ASSERTS.  Moving the original
AA_BUG(d_inode(ns_subns_dir(parent)) !=3D dir) after taking parent->lock and
checking __aa_ns_removed(parent) would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223121147.7571=
94-1-zhenwenliang@google.com?part=3D1
