Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796319793;
	b=RwbCKktLazGvubczIWrF8xYoyL4SW0BPkbbtRPDH72aNzy2omZr1auxsp7c9EdmSO9t7
	 ixnzm2K1wlRYD/znDvUTnJETvDivyoo/F6oi8VTnCIuv26IJxWSeVBwiLktHFSnXRO5LW
	 2GpjY0rGQ9x4qCyX56HVuLnLNIzsEdcwbfrMtlEuhubpfUSrV6BCPWPelttESaAOjtUjf
	 zq2OeEcp+9pgBUunBhAGnJN97oe/jS0l9iBJbUtTaEKFVP6dF5wkwTU5fXVvBxO/IKfob
	 LxfTEpuS0gJaZwufwwyQQ3XaxiniHCle+OPiypyqAr6XCQJGqnm2KIldMKvQFitTXoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=c3UFe45T3F/arUwcv7Jk87G69WX+xtesQEUiNDQ5HQA=;
	b=xAm7Ap0rJNMhjpa68IGctVFevBbuf7/AW3GwavoJDz0q88tZukSUdFFaMjGHefBRb+VY
	 LchKTjpmpIPmdsD47TQEcn2j/3/i0MruB0zx+uPkAQ/8YXQLPYBjCGlTtiM+vnMqf7+0I
	 Zb5CQ9zEb1YIcAFVAKyHnYnxQ7zDi+/U46RJOIxS8eF7PpsylJW7XXD6pvGarSx7PtkRP
	 hALp9RqHwuSP/V2T6Nf9/0nkWN9VzUGoamE/Li13t9BoXdSIWfXnsQOwv7x1RnpHvqUwV
	 apMPrZMtQNZasDWsNExLWhig1dU8Efc0VJH92bS17BSX6TxmOAoFugP98pAsis9WS1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HcCUBcFn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF6B1606A322
	for <linux-security-module@vger.kernel.org>; Thu,  3 Dec 2026 17:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF6B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=HcCUBcFn
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2efe591a1f6so623345ad.2
        for <linux-security-module@vger.kernel.org>; Thu, 03 Dec 2026 09:43:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796319792; cv=none;
        d=google.com; s=arc-20260327;
        b=Qzvx3q7lTkGMBk383ZkQNhxR6ShPPwei3w04+pnpKuuYeR3kK+Brcy0KK+/zPwIHZO
         B3yKcLr4b6HUMDxz88B7JKe1IaPsV2RwfugSA4aSfXlwZZeiAcuKfRBXH/s+TtBwb6da
         9mRzMU7GEz4DFpC+9dAAwn9uWaqHkWBj640egpTk43ScSw9vCzAujaWfujMiSnz0M73z
         Epn//0is7Ces9fZLhwWobeDrRgT+DpbMOg+0ptWoOyn+tfr0a3gPlp6ZSZUsbB4W+ub4
         aWUcrh2YSntyvx3r29xjw0snb3D4001pUBKmAlROTPLRiOS8g8u9vi7QQo7S3Vl/C3lz
         6ngQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c3UFe45T3F/arUwcv7Jk87G69WX+xtesQEUiNDQ5HQA=;
        fh=3GzchQWi5cjt0HU8QRLfJ1ffs+vwkYkOsVx8+ruX+ns=;
        b=mSp6M5CFZwJAXPJhjL2gPf24Us3wAiYZCN4DpaphY7zGL2mgyHZTDjM4iIYPQ3uLjs
         9B/J2ONDoC5D4h+48FeB2CxZehUyK+E3EUIHNxBzOl2h8xhDvAwIgqD0YTntMXxq+kSy
         ftX16/O+HHMEN3o1VypY32kfBzoNlaKoAMPAIG1OfmtQXMcpeC3eR/IPCgA5SdrxHF6I
         SeqATLdzVYapbptVjL549v3KrwwfTKW0hsKSc04gccfSxDAuVRxY4lskQpFrqwxTM1O6
         pDGgm/Q2524nbBWpXRGgsYUcaOvrD9f9+d0PMjG0J2RYoC3jXw5fc6wXqeRYfmumG4ww
         Zjdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796319792; x=1796924592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c3UFe45T3F/arUwcv7Jk87G69WX+xtesQEUiNDQ5HQA=;
        b=HcCUBcFn/Ex3dGMnOOlskXJX1QsVM85MFyvljfy8mqFgo9EzVMjkmuGyNUjrL/41oE
         FzWDXZqokWM9F93JAq6B1oyrRFuKzCy1GPmWaViUnGigRnSQOUtzBucvU4i8dTDNgPhF
         ljJxfE/ae6Mdhv55OhmimHUCNTp4XZu1Z1+zc8q0TppBoxIRkdgh7mDlfKN19BZ79tjZ
         hTu0F3MHJzmTSSi/Wb0bQeiAAjiiTyfAlqxtnuw+2ixFMZ5t1XTCXRi6VyM8qwTYeikB
         VXLcgF8w6l0ZoycuPdnV5kGWWTwgvpTDLR9+OJkIUAM30rLjiXF5MuWsjzPzgeCA+9mo
         BGDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319792; x=1796924592;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3UFe45T3F/arUwcv7Jk87G69WX+xtesQEUiNDQ5HQA=;
        b=2uaqhy0Jhiyo+TeDl+sAvYcXWn6bNLHzMnfzWCHgbuNNWF9hSnWq9+AhOZnWHWfUZg
         QQhHtvr1TiPI0LhToosiD5F4emoc0zTjvczyf/bbKGI6Ju8/0QCkOufyiYm5WLdla0e4
         jpZinyVuJjAGaMlL1B+n9b25BN40hpx8FY1vRx/NSdqN1neWmI/4GpcSt68TyB6Ti2ju
         d8jq4Zt9X131HwDXD6syqhdMkXBjJCR/phJhYvWm92kMsTmPVAzCz9TZyCIsX72wCLai
         49c7i429LaegD3wTwJnYAOsS6U6ZwWpm3A+ffuZ/TkBoj3KDR594aQNbeL3lNMNf/cPi
         35TQ==
X-Forwarded-Encrypted: i=1; AL+hErF39YclkxwmZP0JWzQHMV9mYFT5kG9wjXlPXwUtW1ueA7k3IxeSbR4zfvP/1Jpj7LWPrX21uf6Fg9uJ9ok5B+1d54C3/Wg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PmBpr/dXUzMFgAfcBWeaN0euNRbW0sjqu1tUefKbPTpIEgtnM
	GccNrTI+BMQ3t1TY8Zc3jj6NQQDXZA8xeh3yzV9KnJQNlhMx7c63hSj3j2K7KQyT+EnT+97e0Ng
	ZVHJiX0oCZ2p7QcHHv1JFpMB8+p4nhn9VG3jgX4TD
X-Gm-Gg: AZFdTZedffQICNSnOsIyktl/pxhdPTLurupxtEGvs05Lbp9Q5M6bSZA+QO01pX+8ogV
	hCB0NialcAbPsR1jvGK4luVIwqdyllLmUBWffmz4fZ6r71nSeDAqiY/yWGWo++Rkq0FHe9RYn1I
	//PA3Wn/4Sgf/SmjkIuT+O9QB2idTavqP2+m9uKMd9fQhpP9Hm76m02mdNHtBfQoTslyEhWo3wI
	xIYBB8Y8eQcJUHY9McH+TvSxxCrNHUSr2HhrHnyoGGGdAJJJuN95uyIAP5//6Xi8lAnJKJ2Gp5P
	oS7k0YIxSrs68z/S4MqxDeuh3EsBVBIFCrCRBQ09NgHoItKDQsYH7RlNQ2OewvncJ9Ke+NRjkaP
	DcX1lFxO0ujVM/ef4ufMvcP7HrkjbsIeJR2dPwDTMhR7iIP0vjW3dXTc58HFNREF6lq2C
X-Received: by 2002:a17:902:ea0c:b0:2ef:f3fc:e610 with SMTP id
 d9443c01a7336-2f03f1cf406mr529008105ad.57.1796319791874; Thu, 03 Dec 2026
 09:43:11 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203104244.1015716-1-a.s.protopopov@gmail.com>
 <CAOQ4uxiK4fFWXXjfT00HKX2Ew+ns=MxT8jKGVYwnhz--M-ZFtg@mail.gmail.com> <CAGn_itxFkmKYsg3iCti5KkO7f2Mz3DXS0VUQN9Q8nmmbEHAMyA@mail.gmail.com>
In-Reply-To: <CAGn_itxFkmKYsg3iCti5KkO7f2Mz3DXS0VUQN9Q8nmmbEHAMyA@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Thu, 3 Dec 2026 12:42:59 -0500
X-Gm-Features: Aa3M54rGYBfehvLjqkiVrewoykZ17Vud8UAqw1KoTcaQpm2iOaXiWPw81sBBe8k
Message-ID: <CAHC9VhSbwe8HRr1FZ963SEF=FJ6t90_gteeoxvy6NRR9n9PFKQ@mail.gmail.com>
Subject: Re: [PATCH] ovl: put the copy-up credentials when the copy_up hook fails
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	Christian Brauner <brauner@kernel.org>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Vivek Goyal <vgoyal@redhat.com>, linux-unionfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:12=E2=80=AFAM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
> On Thu, Dec 3, 2026 at 4:05=E2=80=AFPM Amir Goldstein <amir73il@gmail.com=
> wrote:
> > On Thu, Dec 3, 2026 at 11:31=E2=80=AFAM Anton Protopopov
> > <a.s.protopopov@gmail.com> wrote:
> > >
> > > The security_inode_copy_up() function calls the inode_copy_up hook of
> > > every LSM in turn and stops at the first error. SELinux and Smack
> > > allocate new credentials with prepare_creds() and return them in
> > > *new. If an LSM which runs after them fails the hook, for example a
> > > BPF LSM program which denies the copy-up, ovl_prepare_copy_up_creds()
> > > returns the error and the credentials leak. Nobody puts them: the
> > > cleanup of the copy_up_creds class skips error pointers.
> > >
> > > Put the credentials before returning the error. put_cred() accepts
> > > NULL, so this is also right when no LSM allocated them.
> > >
> > > Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security h=
ook for unioned files")
> > > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > > ---
> > >  fs/overlayfs/copy_up.c | 4 +++-
> > >  1 file changed, 3 insertions(+), 1 deletion(-)
> > >
> > > diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> > > index c147ad155b79..6195e5d47174 100644
> > > --- a/fs/overlayfs/copy_up.c
> > > +++ b/fs/overlayfs/copy_up.c
> > > @@ -732,8 +732,10 @@ static const struct cred *ovl_prepare_copy_up_cr=
eds(struct dentry *dentry)
> > >         int err;
> > >
> > >         err =3D security_inode_copy_up(dentry, &copy_up_cred);
> > > -       if (err < 0)
> > > +       if (err < 0) {
> > > +               put_cred(copy_up_cred);
> > >                 return ERR_PTR(err);
> > > +       }
> > >
> > >         if (!copy_up_cred)
> > >                 return NULL;
> > >
> > > base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
> >
> > Hi Anton,
> >
> > A fix is already staged, by the LSM maintainer:
> >
> > https://lore.kernel.org/linux-fsdevel/7695c09e696343176f9d1e1c3a3f4105@=
paul-moore.com/
>
> Great, thanks!

FYI, it's in Linus' tree as of December 1st.

--=20
paul-moore.com
