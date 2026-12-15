Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363528;
	b=cWCS1GRLsq/hS10MPUUJVEIwE0D86wBYMua3H2qJ4tFOjPPqzYACJgA71dazUo7AbUM4
	 PuaUqdj9WLpBfu2y162H9W4a/2Fm19SRAVLwZX+vhhFzabyhZ05NrSh/zlk6TRHWC5cnS
	 opwdcs0yD2r/jFpdL1upturx5nJkTShbZxVwjbgu07Ybe75kYxxEHid/yW1FCviMWI8Iq
	 3kdcY7E1MjHAC6VJQoV2hV1c8c5J3RNINeLCAdarZE43yaAHk2nZ6WeSUVYNf3mpwIRw3
	 3iTCzo0ns6xbfR1oh9Dxps4XwSGZHzkGKM+eCctJEsYUmM0ANBFCj9r6FAkGDizgSeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6Zornjahlzo7ouQX8GmTBq6PAz3eJpi3AN3fNcN+aiY=;
	b=HBXmwX4e920k+lc7G75Tvttl99hcgD9ZED5eQzr6vNC2qzhXfdyhj1yHS1qe5JFjtpFP
	 iFVrL0Yhkn2qrQ9q84P2vyO7ftQReofBTxJi85Kt4Y/E5aFMwwK9CW8b+ql+GHtybuIqG
	 Xdcw5hCnKHzd5hP7Tib3Fs+N8YAlYudgmIjHWLaDzeSZitdDh49N4jy555/4Z8Op/r5Aq
	 9ggEsmIobuT7vG8kI4Pne5fQMbhDr/E5z4VwxfjFbrWHqrM3LaIeipN1GmcIe2mb+vEhQ
	 U5DSd8Z/FgXwQdeG7DZXdvqQ3gMQ/BU41Hkmsymw6/KxQaC9+LdSUVfQTQ6cNWbXiYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jbn1ATmi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929C6606A324
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jbn1ATmi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66A131F01566
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363528;
	bh=6Zornjahlzo7ouQX8GmTBq6PAz3eJpi3AN3fNcN+aiY=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Jbn1ATmiswCQIAJd6x7HuT8UGP+mj3lEqSM1VT4B7L51pKJK2bTOgNOK/tObHd5db
	 sXAaln46K+/yOGQr0SR7chsGiyEGIVJXy14rqchw8iw6ofyISFA5Bb3i8Pg44p0jKz
	 0cYTXopVD9bAQxVME3lGQb83sETnr0YW4+ySml4Mys80x+ZWtYqUhYtR25DzU9Yp+A
	 OvRWwpKdX/gwg+XwbpEHZjXx8aCx8kpPiQrQU2em6CGQRceEk8olEegKjUcaFrpiL2
	 8wJWqKr0Kp+Sj0vqGMFO6xyLA8cDze6cOftoVAgBG4rZ1mj/rq8ObkO1QVQ6NI9tra
	 oAe2t3ARfwTog==
Message-ID: <sashiko-outbox-271348@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 04/13] fs: add F_OFD_SEAL_META
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-4-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <20261214-b4-ofd-seals-v1-4-568b92b95aa7@bacik.io>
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
Date: Tue, 15 Dec 2026 19:38:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fs: pipe_ioctl() missing F_OFD_SEAL_META check for
  watch_queue ioctls
- [Low] fs: F_OFD_SEAL_META commit message misstates
  FS_IOC_ENABLE_VERITY scope
--

commit c908166bfd13f738e9c001bc3cab0e2615d089e1
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_META

This commit adds the F_OFD_SEAL_META open file description seal to prevent
inode metadata modifications such as fchmod(), fchown(), fsetxattr(),
F_SETPIPE_SZ, and memfd sealing through a sealed file descriptor.

> fchmodat() and the like with an empty path already fail because of
> F_OFD_SEAL_REOPEN.  What's only in a single file system, such as
> FS_IOC_ENABLE_VERITY, still works.

[Severity: Low]
Is the commit message accurate about FS_IOC_ENABLE_VERITY being restricted =
to
a single filesystem?

FS_IOC_ENABLE_VERITY is handled by the shared fsverity_ioctl_enable() in
fs/verity/enable.c for ext4, btrfs, and f2fs, permanently setting S_VERITY
via an O_RDONLY fd.  In contrast, this patch seals ioctl_write_stream_set()
in fs/write_streams.c even though xfs is currently its only caller.

Either fsverity_ioctl_enable() should also check
file_sealed(filp, F_OFD_SEAL_META), or the commit message should be updated
to note that other inode-modifying ioctls are left to F_OFD_SEAL_IOCTL.

[ ... ]

> diff --git a/fs/fcntl.c b/fs/fcntl.c
> index a53b3862c97eb..e90cf6437e243 100644
> --- a/fs/fcntl.c
> +++ b/fs/fcntl.c
> @@ -474,15 +474,22 @@ static bool fcntl_sealed(struct file *filp, unsigne=
d int cmd, unsigned long arg)

[ ... ]

>  	case F_NOTIFY:
>  		return (arg & ~DN_MULTISHOT) &&
>  		       file_sealed(filp, F_OFD_SEAL_FLAGS);
> +	case F_SETPIPE_SZ:
> +	case F_SET_RW_HINT:
> +		return file_sealed(filp, F_OFD_SEAL_META);

[Severity: Medium]
Should pipe_ioctl() also check F_OFD_SEAL_META for IOC_WATCH_QUEUE_SET_SIZE
and IOC_WATCH_QUEUE_SET_FILTER?

For a notification pipe created with O_NOTIFICATION_PIPE, pipe_set_size()
already returns -EBUSY, so ring sizing and filter updates instead go through
pipe_ioctl() -> watch_queue_set_size() and watch_queue_set_filter().

Without a seal check in pipe_ioctl(), a holder of a notification pipe fd
sealed with F_OFD_SEAL_META (without F_OFD_SEAL_IOCTL) can still resize the
pipe ring or overwrite pipe->watch_queue->filter.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io?part=3D4
