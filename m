Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459952;
	b=Ulp+VvlzywuJv0q11/FMrcZjcjQueEXYF1fU4+HxkFvEvOassQlmqJxwV+Y/5bo5pa28
	 nq/ilnbyqOHuLnSXwTHpSPaKBt18pQaGO6M95uxSvlUOVFN7u6RlYQ9aLrQfb0KtDnAtM
	 y6mS81GY9RI69qoP0oVLnSQkjcU5B8vDz28gZ8iSMy0TeaVnqf8mMALe1jNLPRcmsCZai
	 tLyKV5eWapwhwyR+0a7WlNNa10vtCCPu7gxetYwY8xktXR71Ubtf0+vPjH462siZc+e5u
	 I6VM+5AFq0A6U4A0ZK00ZWAVKfMbPesJAKfmLxivutWJ8AutKV9+XdNrFoY3rb5ISYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459952;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RjyyCEXlD79xUdc/vCZZM7nOxcXXPE/U8OULsn8GfEE=;
	b=v6fusL6qV104d5SfH7UEMMHjyv9FHCEqYlvP3z4H8i1/33XyGBWgeq84GjPABG655EvK
	 7AArTGL4OkDm1E8fKQ9tM7BFgpVoYd76SC1r82Zr+TBrUKsxLoDMfQrA+bOJlYEs4NXGn
	 9pia1wfzqZWfuRZfj2YXndY1blGwRaBbWLiLAMiecBctT298kpsAJXKOqjHdhQ5GObO8N
	 +EMFoNIJu4aq1GExLDRolmoVdK5Qq7sSZNWfcFdXOlrqvxh98DayRM0Zt+oZ4Qfx5CrP3
	 gs8+7geH783NbG9dJeGfOB3dFdrIncaV8ODMSZ9Aw70nVWwRe2ILiW9iBYDIkrDqqDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6ttc99o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 461F2606A32C
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 22:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6ttc99o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05C741F01568
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 22:25:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797459952;
	bh=RjyyCEXlD79xUdc/vCZZM7nOxcXXPE/U8OULsn8GfEE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Z6ttc99oTunjk2JGiqzgdZT/xRhVIQtTrrL8T2JmUuQ13f6r1AsNDPbVHDUu1GZQ8
	 yfv6xUQdEX4MFEU5ryt/58HTd+zEBwj08bOkfg2MW4Emeodoca1x4IshElhh/R152b
	 8Ia325gIujj7ARGgoYedwRTWtcbTHPKw0WbYJoAVBcZP4a4QlukKJHwHZ50BynZRll
	 Y68YzHG0u9OaVoFiHDzhxoNW8MBxAspWwS5KfNvly6vV2SykkvVqA3i/py3wT2nHFq
	 PBaS0eDdmTjyIJ1jt4YNq+TYy5Ume8IxX48IYUCXuGiSHIPIwwaPXzTFtj2I8WzoJQ
	 NGOAg48OCYG9A==
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b471f641e1so1708921fa.1
        for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 14:25:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHkXEa8qe19mcDKqDu3mW4vO8T0z9lelH2fr++gbCzdY5idF9CwqrBL5p6vrKzrmWz57Vu4+ecXwF+CwQBcu4mFOVehUcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp7wtzclWmMyxmEEQ8KTpkJPd8Gi1R7gnWjPrlW+LOMZH5w6Nf
	jA3rEf7L7mHWcODq9Ei/wSHdVYWyqAk2BDuI2JY635oLuTH4PKifSL+9sTa7qqYGIcurxnX1cIp
	/ym4Cl6W3UOvbxp6QGyrNb6etNYGokBShKLrb8WL2
X-Received: by 2002:a05:6512:110c:b0:5c3:3ec5:8ee3 with SMTP id
 2adb3069b0e04-5c55ae8ecaamr2557e87.37.1797459950309; Wed, 16 Dec 2026
 14:25:50 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-1-96cfcda62dbf@bacik.io> <CALCETrUXPdxGt4ziCtn5hkWByap58WSxZXuWRgxx-P0uOCjQhA@mail.gmail.com>
 <1797454996.4f95cbce3746e521@bacik.io>
In-Reply-To: <1797454996.4f95cbce3746e521@bacik.io>
From: Andy Lutomirski <luto@kernel.org>
Date: Wed, 16 Dec 2026 14:25:38 -0800
X-Gmail-Original-Message-ID: <CALCETrXEJdQLaQyiQR5+OejbfB2StSH9dzFg8ioXfOat2e2NEw@mail.gmail.com>
X-Gm-Features: Aa3M54q8_CAz7oI2GbTaECX2GWbboLLaJpZ6M_wAkbivgXSxjvLfUIuTodJUa9o
Message-ID: <CALCETrXEJdQLaQyiQR5+OejbfB2StSH9dzFg8ioXfOat2e2NEw@mail.gmail.com>
Subject: Re: [PATCH RFC v2 01/15] cred: add a cookie for the process
To: Josef Bacik <josef@bacik.io>
Cc: Andy Lutomirski <luto@kernel.org>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>, 
	Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	Aleksa Sarai <aleksa@amutable.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>, 
	Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Eric Dumazet <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@gmail.com>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, keyrings@vger.kernel.org, 
	netdev@vger.kernel.org, io-uring@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 2:07=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> On Wed, Dec 16, 2026 at 12:32:30PM -0800, Andy Lutomirski wrote:
> > Doesn't the fact that execve doesn't change it (and setuid doesn't
> > change it, etc) seem like a further indication that this design is
> > problematic?
>
> You're right about execve().  The new program didn't open the file, it
> inherited it, just like a child does.  It already gets a new process keyr=
ing
> there, so in v3 it'll get a new cookie too.
>
> setuid() should keep it.  That's still the same program, and it did open =
the
> file.

I don't get it.

Scenario A:

fd =3D open(whatever);
if (fork() =3D=3D 0) {
  //  hey, I'm the child
  seal;  <- not allowed
}

Okay, I guess if I open it, I'd better be the one to seal it.

Scenario B:

fd =3D open(whatever);
if (fork() > 0) {
  //  hey, I'm the parent
  seal;  <- allowed!
}

Okay, maybe, but surely the right thing to do is to seal the file
right after opening it.

Scenario C:

fd =3D open(whatever);
int pid =3D fork();
if (pid > 0) {
  setuid(10);  // drop privileges (and check return value!)

  // I'm the now-unprivileged parent!
  seal;  <-- allowed!
} else if (pid =3D=3D 0) {
  // I'm the privileged child.
  // use the fd.
}

To me, this makes no sense at all.  You could check the whole cred,
but I think this is getting a bit silly.

I still think that there are two models that actually make sense:

1. If you want a restricted OFD, use a new syscall/API to create a
restricted OFD.  This completely sidesteps all possible issues where
we need to understand what happens if you seal an OFD that someone
else is using.

2. Only allow sealing an OFD if it has no other users.

The issues in #1 are actually real, IMO.  If I seal metadata, then
read the metadata, then I would like to be able to rely on the
metadata not subsequently changing via the OFD.  But if we allow
seal-after-create, then I don't think this actually holds, as the
fchmod caller might check the seal, sleep, and then update metadata.


There's a reason that my brain dump does not permit actually mutating
an *existing* capability into a more restrictive capability.

--Andy
