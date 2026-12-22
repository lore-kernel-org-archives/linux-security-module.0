Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926911;
	b=aS26xLwvkuZILrP8TyKW97hc+7CE8UZYd1m64qayNbRPeOt9oS9wAop1tWyIB5lMTAIl
	 nG1HZVt32d8RJU7HsoAb/RWu9th7MM5APqGg5wgsmbrRHEnNQJ/BOkcoW8FwWLGOE1rSL
	 qy/MBEghMpmE8w4UWZsbgzp+JXGTNf3t/9aswL8eKECAXHcuFwE9U3hcsjSk3BLgDyYX3
	 qndOwhb3aWQBCnwuQg2VaG6k2e97qwgeno64FlmP+IpslnbLuvGoZR5V6D3ZimTDaPE8U
	 eWONd8K0/uJk9ukmNtB24DmQYm2LVofCj8fU4OsntupykZv1QkHpu5CMocI2MIUxSaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926911;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UH4rKRCRK9jx10r56ZcSEabjtNttv55gFWcnJQiylmg=;
	b=Z/pzgl2MWY/z0x/nt5a1ixvLeveIPSCJF/lG9WEAvowXKrnQSHuB5sV1p3v+iITZA0cq
	 wQ2srfVneIGL8tQJCOb6VDuVd+QL83yhb2Qt9gl9Epf6yk69LAEnEAqguXRFaNcv3Ov5W
	 JvfH2cwHvyllx9o5unrZnOHAY2kaSjvova0GW0wfyn89gO8pxq+mcsW/QPoNvmg35V0Yq
	 FRrO/AugP59Y6MBF9Yh3P9rtUY9N/Vw8puAJGyvr6OrXpZpIhh0CuBMylUsTTuiynOFtP
	 VL5n4rntYoXmTXo06+EZfT9DNkWPHtNCpEjkZWSUFCMvz/GH8MaclvrlHmGeTm+kT+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8jzdc22;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A07606A333
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 08:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8jzdc22
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDFBF1F000D9
	for <linux-security-module@vger.kernel.org>; Tue, 22 Dec 2026 08:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797926910;
	bh=UH4rKRCRK9jx10r56ZcSEabjtNttv55gFWcnJQiylmg=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=R8jzdc22kGPydEJijupI6CQp1EPejOw1HTKjjO/cleSHBGPuHlRN82+nb7WCEAxKD
	 RdhT9nY+kzAzBCEGjUNWLYMGWSFBCYFHr4mTh9ObcA3QGUsJZFhMhLuQRXVgSH2Lws
	 KpkAG7hVhgTgYkLHqv2Wjeo/ciHX0a1x4pbWCxcZO1l/qQFuKlmd5U3QqYmybhiglP
	 quP80XelAhmDJ8JecL/WmVM0W/3T1VNMQt3hzPOHCMuQnT5rfjgGRNwKNHkTOWX4KG
	 EZue/DpWrR2adZMY9W5y7a+pBti3RghBN0jhyTwlQb+lTbPXFM8Bf0Rbou6+PMnJu9
	 2harAHCQlQkrw==
Message-ID: <sashiko-outbox-283959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 1/4] fs/namespace: tolerate tasks with a NULL mount
 namespace
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261222-null-mount-namespace-v1-1-72d42cfeb1f9@Obsidian.Systems>
References: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
 <20261222-null-mount-namespace-v1-1-72d42cfeb1f9@Obsidian.Systems>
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
Date: Tue, 22 Dec 2026 08:08:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] fs/fsopen: late null mnt_ns check in vfs_fsconfig_locked()
  crashes autofs
- [Low] fs/namespace: commit message falsely claims copy_mnt_ns()
  replaces BUG_ON
--

commit f856b0dc3d2c0129b711d9b79b45e728eca9d22d
Author: John Ericson <mail@JohnEricson.me>

fs/namespace: tolerate tasks with a NULL mount namespace

This commit updates the VFS and related mount and namespace paths to handle
tasks whose current->nsproxy->mnt_ns is NULL, failing closed on mount
creation, reconfiguration, and namespace lookup operations.

> - copy_mnt_ns() replaces BUG_ON(!ns): forks inherit the NULL namespace,
>   with or without CLONE_NEWNS, since not being in any mount namespace is
>   trivially both cloned and shared.

[Severity: Low]
Does copy_mnt_ns() actually contain a BUG_ON(!ns) before this patch?  In
the baseline tree copy_mnt_ns() has no BUG_ON(!ns), and this patch only
adds the new if (unlikely(!ns)) check.

[ ... ]

> diff --git a/fs/fsopen.c b/fs/fsopen.c
> index c139cec2f1fe9..e4cd8da37fecf 100644
> --- a/fs/fsopen.c
> +++ b/fs/fsopen.c
> @@ -293,6 +293,20 @@ static int vfs_fsconfig_locked(struct fs_context *fc=
, int cmd,
>  	ret =3D finish_clean_context(fc);
>  	if (ret)
>  		return ret;
> +
> +	/*
> +	 * Tasks without a mount namespace can't create or reconfigure
> +	 * superblocks, not even through an fscontext fd inherited from a
> +	 * more privileged ancestor.
> +	 */
> +	switch (cmd) {
> +	case FSCONFIG_CMD_CREATE:
> +	case FSCONFIG_CMD_CREATE_EXCL:
> +	case FSCONFIG_CMD_RECONFIGURE:
> +		if (!current->nsproxy->mnt_ns)
> +			return -EPERM;
> +	}
> +
>  	switch (cmd) {
>  	case FSCONFIG_CMD_CREATE:
>  		return vfs_cmd_create(fc, false);

[Severity: High]
Can calling finish_clean_context() before checking current->nsproxy->mnt_ns
trigger a NULL pointer dereference in autofs_alloc_sbi()?

If a task with a NULL mount namespace inherits an autofs fscontext fd in
FS_CONTEXT_AWAITING_RECONF (for example after fsmount()) and calls
fsconfig() with FSCONFIG_CMD_RECONFIGURE or any FSCONFIG_SET_* command,
finish_clean_context() calls autofs_init_fs_context() -> autofs_alloc_sbi():

fs/autofs/inode.c:autofs_alloc_sbi() {
	...
	sbi->pipefd =3D -1;
	sbi->mnt_ns_id =3D to_ns_common(current->nsproxy->mnt_ns)->ns_id;
	...
}

With current->nsproxy->mnt_ns NULL, this dereferences a NULL pointer.  On
other filesystems, finish_clean_context() still mutates fc->phase and
allocates private state before FSCONFIG_CMD_RECONFIGURE returns -EPERM, and
FSCONFIG_SET_* commands remain unguarded on an inherited fs_context.

Checking !current->nsproxy->mnt_ns before finish_clean_context() for all
fsconfig() commands would avoid both the crash and the state mutations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-null-mount=
-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems?part=3D1
