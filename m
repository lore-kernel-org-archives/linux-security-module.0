Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796310759;
	b=soCMtth7BRbxfXdT/u6L254Vp3xpRlJPI1WijDANAkgWB3fMmolWXdtRkd6u0PbBGzpW
	 Wu0MYeIQek/RCFNS8vloF+zS3r6ra1JtkIbcSlBQVP8pF5QZVlQ0yrV1MeSfwXun1NJ4I
	 FBRzqnnASkeJCIjhssKj6YlXXJdsZpo7KQ/eC153OsWe7I5Bofj7ZtT8ysB4IHaGMdScp
	 2o3zrt7g9NiPYd5rGIkiVcI+zX+P7MARzTANoOoDQXkLWWkfgZABfJQZHNAbjNyncsxRV
	 5UACHt7zw9r2gynVGnfaxXD6tk8fk/IIvcpATdKqamp+2ORKWE+4eYgNEpalKc4tgTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8TWHK6vo9CY2t5+S/KMpO/AAwvlpmtPdTQL5Owaf7E0=;
	b=U2PD2uR3G0bW2yUWQaPmM/CIy8DN2mnqXgHapfaUdJfzjMJmeognRBdzCuhARx4IcwMP
	 RiDQPXzEcfpBZCdnxcfdJ6sFUcz07r8282d2YwtLwAUU6opddqQUpSfT0VU8/d8XgkFD4
	 Pu1w5FONPvowDZJiMAPVN0i9bV5ArCBJt+QacXtLeyWOBKjxnmB075/khiSV0YwXcPYyf
	 P1RvaUk01PRYpXJ94EVAZoJr81CEl53kNhidTXQNWySM06+aBMEvHaR3uNQ6hnSZoRVQW
	 8VLs3JEOgaydqY6AYWEVSIT3qqW5XECBNmHYHiznQ5L6AJySSmSclluMzK3Wuq+Wq8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANKMYLEY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58403606A32C
	for <linux-security-module@vger.kernel.org>; Thu,  3 Dec 2026 15:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58403606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANKMYLEY
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4c685c751so128975057b3.1
        for <linux-security-module@vger.kernel.org>; Thu, 03 Dec 2026 07:12:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796310758; cv=none;
        d=google.com; s=arc-20260327;
        b=QVVQhIYEqkZvMqs5L2OkT+t1h2/8WrLBMcqOe1mYmZlyzUkMVJWqi7JV/BuiLHqcBN
         1SJ/wMMqS+uAqnZNkiitFx3I7gPXkhX34Es0xfHdH8NtztcdbJlgLEUGa9UwuUN6k4AD
         AsQSEzqbX84q6Nry4UaxfbQg2o5tf8p7U1QcYXoiX6a25XwZYLRfFqLgJ6jht0QeFcFS
         T208VehR+re9iyWQO6Jj6Gct+JpYU56FL0nxzgoB/k3bUnwNEMQ7rVDFxq6HRvLTrdUm
         cudmXVvobHOxa4XWYIzqeIQ4jhZy7iuzHkl3v9LHO8l5/lzC96g5s0btk4JH37KWf8EF
         QHPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8TWHK6vo9CY2t5+S/KMpO/AAwvlpmtPdTQL5Owaf7E0=;
        fh=pbnhB514CaeSq/FMREctfVoihtO9HBKyvaEPM91mwpM=;
        b=ozrcDpRpDIkjPmV9gwVCwdve2L9Fu5Jb+p+UWVyi2bN2qAzR/8Dpm1lddTYb06xd2R
         LOWIrs1OUvNTN7thyEAe1JFTWezeQulQPCqFiuxbu+r8w3/VyCpvvqxHzvHl8ekZtMDe
         yrTLncz7A/NrnHi3QCZL2yw7QlavsCogv2J0v7ftBfWFKNml5uIRUabYZ8Qs8zDs7aca
         /HfA3JFr5YbQP1SEM6n3Ne5E6wmmwwZvkuwqag248RQqfnsAOllEWooFsABimr/TIj4m
         ELqo+lt6BMNAKdcAU3DSjbQj5Ohirv+jqRIceuUgPmOX0cRdIUj64KZ+nnqciY0wdpet
         yOfw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796310758; x=1796915558; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TWHK6vo9CY2t5+S/KMpO/AAwvlpmtPdTQL5Owaf7E0=;
        b=ANKMYLEYj8doMHtTjpkPosNTROgn9oZf/Cv/RmFWNIg1sVLCb3SluFLukdD5O49AMM
         hXzrH+/n3VHPmZdD8biggIEMz5XELiqMDA407GL7rBnkV6J3syCWWEPvtE6qQACFrei2
         Wh2CRWQtXc1AczMwkUrsIOCwk9gJB1/V4pblUt58rmTJXJnXJXpsS8b8adv01r4wG7R8
         WWqkWLa9x+093pyX72DIcO5oHQyUEDu8J4sZI6cOjBpPeOFkfa2OWE2eFa9lgsTjMlAQ
         iF+dlSm66matRt34B+V9GG4ufpZx38QGNUhWvZAX+mQrIp05uDsXPjcQ6VaLs6BwwwIt
         AJGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310758; x=1796915558;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TWHK6vo9CY2t5+S/KMpO/AAwvlpmtPdTQL5Owaf7E0=;
        b=V86YHpwwh1mGIywfPMdSG9p5M1QglN6xw+kAo7bg+5SdjdkBaHGSSPZ9PIAdvgGFtY
         2Z4dVGXUehWSPKW4fPZtWw87YDJvRuqP57USZPY98aEsVmr0hacdXgp+1QgJEE7FjYy1
         QfZofz82hYrdaalIUNfZTqQ3kYqB/9i7S+Qe8FsSewbzIW8AkaaSMqO/jrfI+qXV9C6r
         MEdl9fsEjOY62P9k02dZg5rR/35LXz2Xh5VumdnEUp4fsTe5XL34p4m1cczQ7azePsBp
         EuRMimK2cgFVQBIan5mCeMivjvUG7B2Y/0P/K1HQ7xseFTRiVqmpQEngIkLNAW90iVH7
         kxJg==
X-Forwarded-Encrypted: i=1; AL+hErEBGPmXBtElqZkVBuDg5ko593/EwbL83QWbN4hxpUr5YdxPH0zB34GlcrZZdF/GBfNwXkt0GIx/yIyBI/+BZR8RvF4Sp1w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xRQ5ZvstehbzwKHgmRWKQil3qURuQom5LQ//XTYNiQk+z/j70
	TaC15UsExvI6rtDQY0xdBb1CN5moHzYBCENkvPwDtIDvw4WKY0rQL3opRd49y1Y9FPCX/JU2n+D
	yZvSlFJ8Wy792LLw9ibEkoaJvm1/erbo=
X-Gm-Gg: AZFdTZeIS6vWHf764q7QqrcYZyKbXz+oX7ZIghIxVtFrp5lEUbEFAvFc8gTWtkaOKDW
	6rpvdMrunGCdATSOFufDn3Q6ZW+tD1BLd0vWOt7jjfC/3HsfhC76iAJ0jj7dnWBNpRO0z3febnF
	qa6uMNr5Q/gPaBoBk245gzMS/PGytSc8wDo3qTsUFY/n5IJdYHrQ8eZhXFxPUCmU++y003KpgPz
	aTy3zXpAuX9/1VWurQBblYedbDQ+luzG7Ac0fHYaPQ3B0Bj3pa4rF4uRrVEp1EQoLw/GUH+Uqtw
	T1Gqd0USOKJ3Bx9/MPpzpy+t3q7wAmUNR/Ml85BunayLh32rKJrM43NE8GC4Nl50pUYM8s+3Mll
	rkiF7WoVgb+4Ubw7yxpUcHfGK7KwXyhkZPBVPMg==
X-Received: by 2002:a05:690c:3693:b0:8b3:1324:a74c with SMTP id
 00721157ae682-8b52047d8dcmr158988417b3.53.1796310758469; Thu, 03 Dec 2026
 07:12:38 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203104244.1015716-1-a.s.protopopov@gmail.com> <CAOQ4uxiK4fFWXXjfT00HKX2Ew+ns=MxT8jKGVYwnhz--M-ZFtg@mail.gmail.com>
In-Reply-To: <CAOQ4uxiK4fFWXXjfT00HKX2Ew+ns=MxT8jKGVYwnhz--M-ZFtg@mail.gmail.com>
From: Anton Protopopov <a.s.protopopov@gmail.com>
Date: Thu, 3 Dec 2026 16:12:26 +0100
X-Gm-Features: Aa3M54rdK5oB-wRg5ebqYSquVREpQP-X8zITlrxF3Gp9dbSivxlM5HMnpeB-9T0
Message-ID: <CAGn_itxFkmKYsg3iCti5KkO7f2Mz3DXS0VUQN9Q8nmmbEHAMyA@mail.gmail.com>
Subject: Re: [PATCH] ovl: put the copy-up credentials when the copy_up hook fails
To: Amir Goldstein <amir73il@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Vivek Goyal <vgoyal@redhat.com>, linux-unionfs@vger.kernel.org, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:05=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Thu, Dec 3, 2026 at 11:31=E2=80=AFAM Anton Protopopov
> <a.s.protopopov@gmail.com> wrote:
> >
> > The security_inode_copy_up() function calls the inode_copy_up hook of
> > every LSM in turn and stops at the first error. SELinux and Smack
> > allocate new credentials with prepare_creds() and return them in
> > *new. If an LSM which runs after them fails the hook, for example a
> > BPF LSM program which denies the copy-up, ovl_prepare_copy_up_creds()
> > returns the error and the credentials leak. Nobody puts them: the
> > cleanup of the copy_up_creds class skips error pointers.
> >
> > Put the credentials before returning the error. put_cred() accepts
> > NULL, so this is also right when no LSM allocated them.
> >
> > Fixes: d8ad8b496184 ("security, overlayfs: provide copy up security hoo=
k for unioned files")
> > Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> > ---
> >  fs/overlayfs/copy_up.c | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
> >
> > diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
> > index c147ad155b79..6195e5d47174 100644
> > --- a/fs/overlayfs/copy_up.c
> > +++ b/fs/overlayfs/copy_up.c
> > @@ -732,8 +732,10 @@ static const struct cred *ovl_prepare_copy_up_cred=
s(struct dentry *dentry)
> >         int err;
> >
> >         err =3D security_inode_copy_up(dentry, &copy_up_cred);
> > -       if (err < 0)
> > +       if (err < 0) {
> > +               put_cred(copy_up_cred);
> >                 return ERR_PTR(err);
> > +       }
> >
> >         if (!copy_up_cred)
> >                 return NULL;
> >
> > base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
>
> Hi Anton,
>
> A fix is already staged, by the LSM maintainer:
>
> https://lore.kernel.org/linux-fsdevel/7695c09e696343176f9d1e1c3a3f4105@pa=
ul-moore.com/

Great, thanks!

> Thanks,
> Amir.
