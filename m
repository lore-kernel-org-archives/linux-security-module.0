Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363528;
	b=1RUD3UuUxvBN1Yu81QdTEvWUSGRYh7toouHOandHgSJhVWr+gTEF48Ap8nzKtMIePy7y
	 y6zv/WHYFdDYtIjHG/ik7E39tYBdSBBnvWECBtsA2tmWedHjUX/lay5Uqjn8LAKVQlR4M
	 wuOTZN2qOgvvFbLezYQQ6aVL4MiUv94VDtF3AddN2CCmEGJsaHSn2LCdPmKlBpAODjDIe
	 DyU5BbdlLq0bmDKLUPwLGz+sZ1RUcIcOWG/hkfq51NGllxA6bJbhEKDahBOMflJH948+D
	 Id5gXqcEJ10ttkGw1/GkcsyCJotmL3fktpAsNLwh+tGnkpWwhsAhmLeoJz1Y8YOKgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363528;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S/QgV63q3yXigXfbK+O/V8s7Yr+ZWvxfONcUcCXUCqA=;
	b=g0MW4DFtzmFKBFpzx/B7qPDaIf1G+Zrk30HGTEu51f4xMWUl3NLYRsIjdkB3YQudJnGF
	 7mKhg2knsXzDXb1sf3Sl5HX4TvU+2dEt/f+k6nRbelrU/+UnfVKLxvtb4MRB7fHv5MQs7
	 OisgK7yG6WJUkKk+CxLMA/VmauJtOucvxdeNv+kbZd5vR09Mi7x+7T46W0JpfndeqWqA4
	 cW+WQECBM8vNDn7cvo0sCxcBoTP2jNy2On5LTElgWTYvxkdAMPhOO4tCa3xN0v2meVv48
	 uvvss+7kkqWmf3ac6qKWMFAu8jOm35aTUXlE9GyL/mwyvR/qZeQojZUSlSdDgAf8S0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPZ1+xMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426D7606A31D
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NPZ1+xMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFC301F01567
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363527;
	bh=S/QgV63q3yXigXfbK+O/V8s7Yr+ZWvxfONcUcCXUCqA=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=NPZ1+xMI2P+CP5YoPeG+tJ25bUEbheCd1/hCB3X0R8XI/0ZaNJUAjuobFHjqc2PKq
	 QBqmh5PtXF88xg1GJRJsckI/Z6XL8PqAnnWmdndFBlxIWrF/VGe43HNkEbgI8iyRps
	 BRPT5Wlw6Tv89BIIobLQK3la/w0ZaOCduikPL8Mo5ah2c03JMUj50M2aNUEeJC58wk
	 mwN/wlSKql7o3u9l6nDFreE2lCzIOdVeFmLH+Y3KYiyXK/zxbIlz9pQOFvF8XJt1S8
	 TjdUUJxsVr/JPtD2wMQiF5K+OjexY4ivtmmfxAaq6rI9rcmYEnxhnETix+rHRoFUBG
	 41b5kEvibEQ1g==
Message-ID: <sashiko-outbox-271347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 03/13] fs: add F_OFD_SEAL_FLAGS
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-3-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <20261214-b4-ofd-seals-v1-3-568b92b95aa7@bacik.io>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] fs/coda: coda_open() ignores F_OFD_SEAL_FLAGS on
  host_file->f_flags
--

commit 2ed6dc20b756d82f18642480776b58b8c0bfe1ce
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_FLAGS

This commit adds the F_OFD_SEAL_FLAGS open file description seal to forbid
changing file status flags other than O_NONBLOCK, the file owner, or the
async signal, and rejects leases, delegations, dnotify watches, and unflagg=
ed
autofs pipes on sealed files.

> diff --git a/fs/autofs/autofs_i.h b/fs/autofs/autofs_i.h
> index 7729a876545d3..2c453340db11f 100644
> --- a/fs/autofs/autofs_i.h
> +++ b/fs/autofs/autofs_i.h

[ ... ]

> @@ -229,6 +230,9 @@ static inline int autofs_check_pipe(struct file *pipe)
>  		return -EINVAL;
>  	if (!S_ISFIFO(file_inode(pipe)->i_mode))
>  		return -EINVAL;
> +	/* autofs_set_packet_pipe_flags() turns on O_DIRECT */
> +	if (file_sealed(pipe, F_OFD_SEAL_FLAGS) && !(pipe->f_flags & O_DIRECT))
> +		return -EPERM;
>  	return 0;
>  }

[Severity: Medium]
Does coda_open() also need an F_OFD_SEAL_FLAGS check before modifying
host_file->f_flags?

In coda_psdev_write(), CODA_OPEN_BY_FD resolves a userspace fd from the ven=
us
daemon via fget() and returns it through venus_open() to coda_open() as
host_file, which coda_open() then mutates directly:

fs/coda/file.c:coda_open() {
    ...
	host_file->f_flags |=3D coda_file->f_flags & (O_APPEND | O_SYNC);
    ...
}

When a user opens a Coda file with O_APPEND or O_SYNC, coda_open() turns
those flags on even if host_file has F_OFD_SEAL_FLAGS set, bypassing the
seal.  Rejecting a sealed host_file with -EPERM (with fput(host_file) on
error) when O_APPEND or O_SYNC would be added, or checking in
coda_psdev_write(), would enforce the seal consistently with autofs.

Separately (pre-existing), coda_open() modifies host_file->f_flags without
taking host_file->f_lock or updating host_file->f_iocb_flags.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io?part=3D3
