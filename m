Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363529;
	b=dtAK4437y8HgrjAobNKOdGAbY58Y2SY5qQ7gGwFAhViHFXOzcQfelMGQbJo2Rg/GAgI2
	 yaKpewbBfbpFju67eKN9IdiuGUF/tGFMvZVgMgsswO42x0LFUYIwD+JMY7qUhme8zPTif
	 +eXOezIl4IJjYiz06li7/Q2JA6VRDJbV9ru+Ulwwbcc85yYgN+aXiLlJ8mhknnqM8fzz6
	 sLVGxN++NPG95ie+TIb0SnT2T6iVVJgpQdn+fQoLLbBi/EQmloCw4w1oh+EXH2sRgskTk
	 1cDwNGOJoFS9G4IzAA4RbuXKIJNPcXkuk7nGcettlFjBv3vdlJRfmKUS7Jz26Lzuqkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363529;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZtkIDKHY/G7g1MXxwVwlkWeJEhRdTf3cQ24yv3P/j+o=;
	b=3U4dlNKiQWiUBiJVahzM8I7RcbbvCaLciFxNj5GdHO9XTW9tWTWphkbaXByt+yhXTwn0
	 i8gB9DgLAtQD1wVDuDgwLqz7gblhl0wuCAfoZXyJlWnlHhu04Wa4yQgqm0f2MQj0HysUT
	 FsZIlscfkaYDYcX791mY6Goh+wlBxWysBXdShMBn7OoIkbud/RdrqFlLHQ+AbgnIXoROa
	 M9RcQKd53GXyarPlN4oTzzBouSA1z4k3u71JezCj344Gd979dKHtJ6Q0QJmB/E2AuSM9Z
	 Onz/jd2Izb7qEmA21BLZkXT6Ibsh+AOeYYLN4Gz8/kunKRflcRyzALhzD5Q2OiNnfnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWRc3Dzq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46582606A321
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IWRc3Dzq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E95921F00936
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 19:38:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363529;
	bh=ZtkIDKHY/G7g1MXxwVwlkWeJEhRdTf3cQ24yv3P/j+o=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=IWRc3DzqPhOuB5afsa12S3lqdLcZErYOryiqzf+BLgWroLrNDXIKI2yt3l+M6PLXM
	 6WP4T+oRv7K8tYq9t1gMoH6s6dhNLhB0FblLG5ZRMfRpZu3IeGdJtuQjIjGHt/9s82
	 Vo3vs6WcPVigRssCgFBTsjft5N2sziPkL3LzegZKpQZkL3f5f32lYoaRbEQOU8LDUx
	 h2s5zHDrab7sM6+gYaBK3qhGhUYPiEbdzIDAdt2Lj8RG68UwaCxN3MSouJEln2MrN9
	 lHatYX638frBWup/+Ws7UzSRrWaXRu/sRrMj0J/Q7FTR1QHFAArcAKOBvFVTMj1o1b
	 nnYJWLJcTzS9A==
Message-ID: <sashiko-outbox-271349@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 05/13] fs: add F_OFD_SEAL_IOCTL
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214-b4-ofd-seals-v1-5-568b92b95aa7@bacik.io>
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
 <20261214-b4-ofd-seals-v1-5-568b92b95aa7@bacik.io>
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
- [Medium] fs: ioctl_sealed() and io_uring_cmd() load file->f_seals from
  cacheline 2
- [Low] tty: unmarked double read of filp->f_op in file_is_tty() races
  with hangup
--

commit 7840e49762bcd42b7411bfb9d3902f11dc210073
Author: Josef Bacik <josef@bacik.io>

fs: add F_OFD_SEAL_IOCTL

This commit adds the F_OFD_SEAL_IOCTL open file description seal to block
ioctl() and non-socket IORING_OP_URING_CMD operations on sealed files,
while allowing a small set of safe ioctls.

> diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
> index 150052f6d9dbf..fc16d9f8fa10e 100644
> --- a/drivers/tty/tty_io.c
> +++ b/drivers/tty/tty_io.c
> @@ -739,6 +739,18 @@ int tty_hung_up_p(struct file *filp)
>  }
>  EXPORT_SYMBOL(tty_hung_up_p);
> =20
> +/**
> + * file_is_tty - is an open file a tty?
> + * @filp: the open file
> + *
> + * Return: true if @filp is a tty, even if it was hung up
> + */
> +bool file_is_tty(const struct file *filp)
> +{
> +	return filp->f_op->unlocked_ioctl =3D=3D tty_ioctl ||
> +	       filp->f_op =3D=3D &hung_up_tty_fops;
> +}

[Severity: Low]
Can the two unmarked reads of filp->f_op here race with __tty_hangup()?

ioctl_sealed() calls file_is_tty() without tty->files_lock, while
__tty_hangup() concurrently overwrites filp->f_op with &hung_up_tty_fops.
Besides a KCSAN data race, the compiler may evaluate the cheaper pointer
comparison first and reload filp->f_op for the second check:

CPU0                                    CPU1
ioctl_sealed() -> file_is_tty()         __tty_hangup()
  filp->f_op =3D=3D &hung_up_tty_fops
    (observes &tty_fops -> false)
                                          filp->f_op =3D &hung_up_tty_fops
  filp->f_op->unlocked_ioctl =3D=3D tty_ioctl
    (reloads &hung_up_tty_fops -> false)  <-- false negative

On a sealed tty, that makes ioctl_sealed() return -EPERM for FIONREAD or
-ENOTTY for TCGETS and TIOCGWINSZ instead of letting hung_up_tty_ioctl()
return -EIO.

Snapshotting filp->f_op once with READ_ONCE() here and pairing it with
WRITE_ONCE() in __tty_hangup() avoids both the data race and the
inconsistent double read.

[ ... ]

> diff --git a/io_uring/uring_cmd.c b/io_uring/uring_cmd.c
> index b5486b56ee0c7..9e10faf16dbbd 100644
> --- a/io_uring/uring_cmd.c
> +++ b/io_uring/uring_cmd.c

[ ... ]

> @@ -237,6 +238,11 @@ int io_uring_cmd(struct io_kiocb *req, unsigned int =
issue_flags)
>  	if (ret)
>  		return ret;
> =20
> +	/* For a socket, these are socket calls and not ioctls. */
> +	if (file_sealed(file, F_OFD_SEAL_IOCTL) &&
> +	    !S_ISSOCK(file_inode(file)->i_mode))
> +		return -EPERM;

[Severity: Medium]
Does reading file->f_seals here pull struct file cacheline 2 into the
io_uring_cmd() and ioctl() fast paths?

f_seals sits in cacheline 2 of struct file alongside f_ref and f_ra,
whereas fixed-file IORING_OP_URING_CMD submissions via io_file_get_fixed()
and borrowed-fd ioctl() calls via __fget_light() in ioctl_sealed()
otherwise stay in cacheline 0.

Unconditionally calling file_sealed() on unsealed files doubles the struct
file cache footprint on these hot paths and reintroduces false sharing
against f_ref when another CPU concurrently does fget()/fput() on the same
open file description.

Gating the f_seals check behind a bit in file->f_mode (in cacheline 0) or
a static key enabled when an OFD seal is set would keep unsealed files off
cacheline 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-ofd-sea=
ls-v1-0-568b92b95aa7@bacik.io?part=3D5
