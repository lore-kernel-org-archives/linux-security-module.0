Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348100;
	b=R4Fp6z5h8nfs6/CY356pBUDvUyzKDzQcAM4DHkDpCNdhExBzFmebYcR4ZuUn3UxCAVN3
	 ZLIw7HHRu6EPCDTE69QlYaUqJbYlItzf3AzlmsJUwoKsMJXCfxlmHo9cgO8fiMlMTiEaY
	 iCknn8+2J2HscOewAgl7yoWpXebDbTWCLNTSK7S57NtZ2zsJIqu3MGBnaMNygnMCfh/pW
	 OfpfUJyhAKSDA4hQMvYXU1ri9lO/QeoE2+Zj1kiYD9BL3CB6wW4Tc84IexlwZ+SHjfzfA
	 M4IMsDdckHR19X31/D48LNWtJhlFblRUKYbp3Uavsf4Lo8Q7SyCRcyWhMCX7lpoZuZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=bmgbgpPQ5cVA1KqRgQkbChd44AKCzrnga+dJ2qSS4is=;
	b=IomebwHX22FbnaKNyCmOYvDXQ8/0avFSgcmcTbTaMtL9/6rbgxH7pxxgAQhYuURi/kpg
	 IAwIrcnbMJAFypUEDXQwXv+Phcd8RSkb5+5PXev01Kk+lElu+s1XnZmJK26tugQIojtUq
	 Lj0Pw6ilrK/SWVoXHfgJqDH3U7bHe2HVIwcdywGzRo3lYSLC7Mqo+KbTogxOFRiZt4NHD
	 mkeW/HlBfU6gXntKAlZIwDTAQoJZq42JxIGTbt4S1W3ckMkmDu4nPvzE6zlc8wJ4yuSTQ
	 kD01HttsyK3nmRna+CVPWLw0410ZiwyHYLE2knZrX/iojHwjdCYaLKdAiB3JV+yEFsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--gnoack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aitVIF4q;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C33606A329
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 15:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61C33606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--gnoack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aitVIF4q
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c525e30e645so80065166b.3
        for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 07:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797348098; x=1797952898; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bmgbgpPQ5cVA1KqRgQkbChd44AKCzrnga+dJ2qSS4is=;
        b=aitVIF4qOuKPiI1nIsSWqHOJvw4DMEgj7IGoTczrvznxf1yD2CayW+tr+lW4xtNSc9
         Ksn6YokfliD3stGDJSo/knmomMiOZot5RuyDSEQHQPbhDa1FkqXY9QxrcgPFA8P3aePg
         YXGneqrUgmwi/9FO6NG3q+0izEbi8OWUkgfAGASKx75cPQyygYJ7nzmhBM/D25ZvP2ln
         qKerpPxG56eyTgQfucoRTXgvrK71VikyRdEeo4hRiS++KYW1p3azi5JX61WSAmSkP3jq
         zr0X9OqK/f57oR/t6axrdOMVJTVcr/SoZnyBfBGw48O2VnlGbGkdGVWvf9+JoWxOmEy9
         1KZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348098; x=1797952898;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bmgbgpPQ5cVA1KqRgQkbChd44AKCzrnga+dJ2qSS4is=;
        b=gaQoZ1a3J3LRCCuABcrMUuSXGXuMeYWJ80aHpy8whZC9HPZ+6psBUZJ3uGwuELzd0l
         sbCIGnpYty+79WhGiwNlOrLZ23Ei5EQXKeQG4TKvJixJsT0VUgIP7f2DofPA2J9VIDSo
         XlYSG/Sqas7lk7pit+otZvMMay4bgrxOj319P0DFFDx5kpMR3UVdJVwzRcUknk/K6Gbh
         8UJetsMzIFkvyGh20Ro56+AF+O3gx3gbeRiL3jInGVIHhOs9BmABEwDjsc+lIUN1I11R
         avSpVrahN2bqOx7nrZr89D6pVABY/lSi5B7iSaPXSJUoqgxJUTReDmqY6MlxeuJQBz9B
         8/TQ==
X-Forwarded-Encrypted: i=1; AL+hErH8epZXjaFvBPi0q+Lb4rdiKf6Rf9cC5we4zC1Eilx3JtWAP1ks8KPcHyYDeL+lUgRaWH9vK+TVnj663NYqD2BQs4gXj5Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uS+Q/6hE6MFjXEgDGiuJ486h6aKzNmOzY5Dmq4t6OkAMMYqpz
	gVmicn6FzU64zcLvaoZSGAFWarx69C7mpQh4NhjTIRgYaDk0cTuhX6p/iFQnEFpdexjIOM034fP
	m0juIPA==
X-Received: from wrri6.prod.google.com ([2002:adf:fc06:0:b0:4a3:6d62:8107])
 (user=gnoack job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:5190:b0:c55:a097:ae23
 with SMTP id a640c23a62f3a-c564b7c6002mr240438566b.15.1797348097160; Tue, 15
 Dec 2026 07:21:37 -0800 (PST)
Date: Tue, 15 Dec 2026 16:21:34 +0100
In-Reply-To: <20261214-b4-ofd-seals-v1-5-568b92b95aa7@bacik.io>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io> <20261214-b4-ofd-seals-v1-5-568b92b95aa7@bacik.io>
Message-ID: <ayFa_gNSr8VDK6lt@google.com>
Subject: Re: [PATCH RFC 05/13] fs: add F_OFD_SEAL_IOCTL
From: "=?utf-8?Q?G=C3=BCnther?= Noack" <gnoack@google.com>
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, "=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?=" <mic@digikod.net>, Jens Axboe <axboe@kernel.dk>, 
	Eric Dumazet <edumazet@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org, 
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 02:37:50PM -0500, Josef Bacik wrote:
> A task that's only supposed to read and write a file can also use it for
> all the ioctls that the driver has, for example to reconfigure a tap
> device.
>=20
> Add F_OFD_SEAL_IOCTL, which makes ioctl() fail with EPERM before the file
> system or the driver sees it.  IORING_OP_URING_CMD fails as well, except
> for sockets, where it's for socket calls.
>=20
> Only a few ioctls that don't do any harm still work, such as FIONBIO,
> FIONREAD and those that isatty() needs.  Some drivers just look at the
> number of an ioctl, so FIONREAD and the tty ones could mean something els=
e
> to them.  So only let these through to files that are known to have them,
> and add file_is_tty() for that.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
>  drivers/tty/tty_io.c           | 12 ++++++++
>  fs/ioctl.c                     | 52 ++++++++++++++++++++++++++++++++++
>  fs/ofd_seals.c                 |  3 +-
>  include/linux/tty.h            |  3 ++
>  include/uapi/linux/ofd_seals.h |  2 ++
>  io_uring/uring_cmd.c           |  6 ++++
>  6 files changed, 77 insertions(+), 1 deletion(-)
>=20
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
> +
>  void __stop_tty(struct tty_struct *tty)
>  {
>  	if (tty->flow.stopped)
> diff --git a/fs/ioctl.c b/fs/ioctl.c
> index b3a9eee7f1d73..95b29f8e41a0f 100644
> --- a/fs/ioctl.c
> +++ b/fs/ioctl.c
> @@ -24,6 +24,8 @@
>  #include <linux/fscrypt.h>
>  #include <linux/fileattr.h>
>  #include <linux/ofd_seals.h>
> +#include <linux/termios.h>
> +#include <linux/tty.h>
> =20
>  #include "internal.h"
> =20
> @@ -590,6 +592,48 @@ static int do_vfs_ioctl(struct file *filp, unsigned =
int fd,
>  	return -ENOIOCTLCMD;
>  }
> =20
> +/*
> + * F_OFD_SEAL_IOCTL only allows what is known to be harmless, so that it=
 also
> + * covers the commands that somebody adds later.
> + */
> +static int ioctl_sealed(const struct file *filp, unsigned int cmd)
> +{
> +	const struct inode *inode;
> +
> +	if (!file_sealed(filp, F_OFD_SEAL_IOCTL))
> +		return 0;
> +
> +	switch (cmd) {
> +	case FIOCLEX:
> +	case FIONCLEX:
> +	case FIONBIO:
> +	case FIOQSIZE:
> +	case FIGETBSZ:
> +	case FS_IOC_FIEMAP:
> +		return 0;
> +	/*
> +	 * Some drivers only look at the number of a command, so the rest is
> +	 * only for files that are known to mean the same thing by it.
> +	 */
> +	case FIONREAD:
> +		inode =3D file_inode(filp);
> +		if ((S_ISREG(inode->i_mode) && !IS_ANON_FILE(inode)) ||
> +		    S_ISFIFO(inode->i_mode) || S_ISSOCK(inode->i_mode) ||
> +		    file_is_tty(filp))
> +			return 0;
> +		return -EPERM;
> +	/* isatty() and the window size */
> +	case TCGETS:
> +#ifdef TCGETS2
> +	case TCGETS2:
> +#endif
> +	case TIOCGWINSZ:
> +		return file_is_tty(filp) ? 0 : -ENOTTY;
> +	default:
> +		return -EPERM;
> +	}
> +}

FYI we are solving a similar allow-listing issue for IOCTLs in Landlock as =
well,
where we allow "harmless" IOCTLs: See documentation for
LANDLOCK_ACCESS_FS_IOCTL_DEV at
https://docs.kernel.org/userspace-api/landlock.html#filesystem-flags.

=E2=80=94G=C3=BCnther
