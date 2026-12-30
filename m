Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798609498;
	b=miL+W5b4R3kbwbEEXjADhtVfZFf4Nxy3Xe/EPpCIJEDTKuBq3KpgCWYXa2lD2feI/S0d
	 leVpOlucLueNAd1FrFURvPKJkyf+QEHxQHD6c0x1v30b0EduUtD+bNXUC79vp9rfYTFA6
	 KfIn6PzqetNbqFV1z9ry/ijvOXCeIgBuuWgGKR9OkJhWZDT5yBqX+sLy30jZ1bQKgwQjI
	 t7Ci8T13iebxezcz7ndEIpmPx37zQCq0FBxswpFiSc0OZUuKhSHXS9EaiFzRXCXG7J9n5
	 5bulo89ltryz9H10qa0QliaoLz3clWhHMUGiOEpcN2eJgpcXxG+rej/HKdmz/KUMb9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609498;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g35ZMWloR340pDRRMAVYRwpu/IZITjaVSsBrCrGY+cs=;
	b=JBjsOYnxneoLnYz+lZAz0X8zlZVFWC2C44P0P9wMfqPUKtYA5t76k3QcalH4LgF13Aqo
	 KV4NkgRvWdKr/bE7Ae0hVmViqJevkZRE23UEketDgfQXsjFse3g+9uMGX/UuBRbMIJiVl
	 6NEpaGlTakFL+4XkjtvMGoZpm5qEQPtk7eYiHkwUSkuuLXsfqZ4JbgyjJQQu0xEf1Fd5m
	 lQIZhtCU/w2RM2tqWgXCx7fARRW2yf70qvgEPNrFdF4tlDxebov5m0ssuqLrJALY/6Ojd
	 km8nzRU7Xabx11Zu7CWYQ150BuAYaJG38lYzqUmjCvFOdzcqEOxdhQRtJNUr6HCVWqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e9S3/Mut";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDA3606A31F
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 05:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9S3/Mut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A00521F000D9
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 05:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798609497;
	bh=g35ZMWloR340pDRRMAVYRwpu/IZITjaVSsBrCrGY+cs=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=e9S3/MutnY5Hd1+oWBfU3YvgzEEib/EhvnCWMMq+RY0UU5KJHSJRT85gnE0vXtvgn
	 iW69spmQr29GSX9RQOWHwKhIJgVvZB+hkEJQo4JoYtfoFLbkRuEiS6xzmTIXTjD65a
	 OBg02epci+iiqR2EUyj4cNNkZAJtvB/w6nv/ueno+64PvG3AVwSXy//LzweWgHQwMn
	 PDQR8YNqiaFGcFeWofEVw2d/r8zNkjG2Q0VJP9beTWE0KWoYYQCdG+ZdfBmw09tPdL
	 icDAfx3rqrhDLzC7upj3pwIDU/lkF/r7RFugnwamd6n4mKdCLLxb8JqUm8POiT0GHa
	 IdQnhGB7n5xiQ==
Message-ID: <sashiko-outbox-292321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] apparmor: fix dentry reference leak on namespace mkdir
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261230053128.1083050-1-mr.jechol@gmail.com>
References: <20261230053128.1083050-1-mr.jechol@gmail.com>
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
Date: Wed, 30 Dec 2026 05:44:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] apparmor: Fixes tag cites 5c6c7ae93236 instead of 7bb1eb45e43c
--

commit bce75233f3fe4bb5f258324ae43919135c40cd36
Author: Jechol Lee <mr.jechol@gmail.com>

> apparmor: fix dentry reference leak on namespace mkdir
>
> __aafs_setup_d_inode() takes a reference on the dentry it initializes.
> For dentries created through aafs_create(), simple_done_creating() now
> drops the lookup reference, leaving exactly one reference owned by
> AppArmor, which aafs_remove() releases.
>
> However, ns_mkdir_op() also passes the dentry through __aafs_ns_mkdir(),
> which takes a second reference in the non-NULL dentry path. On rmdir,
> aafs_remove() only releases one of them, leaking one dentry and its
> inode for every namespace created and removed through mkdir/rmdir.
>
> Make __aafs_setup_d_inode() just initialize the inode and move the
> dentry reference acquisition to aafs_create(), where the returned
> reference is needed. This leaves __aafs_ns_mkdir()'s dget() as the
> single persistent reference for mkdir-created namespaces and keeps the
> existing reference for the root namespace dentry.
>
> Fixes: 5c6c7ae93236 ("Apparmor: Use simple_start_creating() / simple_done=
_creating()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jechol Lee <mr.jechol@gmail.com>

[Severity: Low]
Should the Fixes tag point to 7bb1eb45e43c ("VFS: introduce
start_removing_dentry()") instead of 5c6c7ae93236 ("Apparmor: Use
simple_start_creating() / simple_done_creating()")?

Commit 7bb1eb45e43c ("VFS: introduce start_removing_dentry()") converted
aafs_remove() to start_removing_dentry() and end_removing(), removing
the second dput(dentry) and introducing the ns_mkdir_op() leak.

Commit 5c6c7ae93236 ("Apparmor: Use simple_start_creating() /
simple_done_creating()") only converted aafs_create() and
aa_mk_null_file(), leaving ns_mkdir_op() and aafs_remove() untouched.

  Fixes: 7bb1eb45e43c ("VFS: introduce start_removing_dentry()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230053128.1083=
050-1-mr.jechol@gmail.com?part=3D1
