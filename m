Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765258;
	b=F/MO+RC4SPqZVTqCimubXP6HOFOa8gplv8c5fpGJ541Q+AGe0Es3jlWCrkSxhkMvnj13
	 LOFM98OwHjlUybIMXzRYR8nokThu55HtINuJb71RM6+VB9ZhKfHZJ1V3p9Ea9+Dm0gIrI
	 QJUtiOj6QNXIdlPzbPqxFLFgxGHxkXhMFNKJ6yJkAHUp6724ea1WJPI0yqhjDB659FkQ+
	 fAwYZnczyHJEvMyUJSw2hs6HTLfnPOBXNgfW0K6FyxJA/YJg8eFyIsRB7Ajxiq/tt1Au2
	 PbEnbcET6EXxbwxK3K7TxlZewgNFOH1edMLHKCwW+kvTgGOyGC9/rPEWjzF1kvHHdvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E0aHxPBHXFINElM8ZM0uYq34egtkwWgibSFIjdkUapg=;
	b=i5fy/tF4vn2IYo9mNnfag5c7wLcAC1Un2qP4qPKZmJ5iJjCfgqWPmgE65Mae8y3Kzg7I
	 b0XoIU0eLj2rDvgL7zG12lspt0D8c0R5+6KkpUDKZix6qkzqbQmAP+Pi/Qv2hafHtPCjT
	 N8G5x006BMBUg4Sa7s+6UbKv4lc40kwXDaPOpkRopDsnph46p0lWoIXs7OuCTOwYatdm8
	 iVLCweksmb8HC327Nd+XLk9dtBLEs3QckGoKAWu4moAV/Yx+YOovv1wxO+2vzp/NaRDLT
	 45a1VD8kEhpsd5bSu3QeieXc+HN33AfQLj6/2rgHfxvn1+DRvW7auaAAR98XAlfKqjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MN2rY5M6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 435A6606A330
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 21:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 435A6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MN2rY5M6
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f03f3631b2so1925595ad.2
        for <linux-security-module@vger.kernel.org>; Tue, 08 Dec 2026 13:27:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765257; cv=none;
        d=google.com; s=arc-20260327;
        b=WpMePxrwnUGimI33Ln62rP34kTqZsMgltaleP8vV8yl8IbCzFJhGfhfd4EAAT8q0bJ
         h0cOs6doJ3NgA0b3d/G9kebiMa/bosGDz7WQLMYdvC6yKONRuP8A/TE6NUKOkaJvCQo5
         WRvqrZOGgUt5ORQOP4s/2wn/Ou17NoJPou/Uv6QNQgC2mGbX3QEX1SfJvrzmkDl+7PvS
         pLSMh5Acn1W/VamSKkEOwIt+kRHtcPm40IWQ/Tikzq0Lvt4Ph8aXymQske6MDCqaUxJ2
         8akb72UaT2eMiKw7Kz40GOmjNrd7YlBC5nPegdo/YdC/6HhXPK6WlWfnlckUqrvEDNt0
         Wl4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E0aHxPBHXFINElM8ZM0uYq34egtkwWgibSFIjdkUapg=;
        fh=hpRkSY4NhvIdekM9DcPPO/lnEdDPZLulbxVQXIls7xU=;
        b=MJZUyq4GydULEfMq5BpviJhwUsYvqWnpq/CcUJLbVKxI4ZqXRctWgSiENyTCcgYO7t
         X1ST73n7pQKy4DT7n982oou27IVv+X9D4akQwb35sw9keH7//7SPl+99KJaJmrd3sCDZ
         rM/aLf97JNIJnG5mh3ILvdBCbZMxukbfBVVL0l9UjDLgiJ4rWne2k1scZe9p9iWDxwnQ
         1VOJTO+Xr3pQiSsYWtdXz83YDeqrKiPryTUYkGy/P5aMWvBIVghVadV8tpuyxvRVB6+j
         0/njEJarolwgT/f5LE8Zs/71zq1kyRskYkpBs9sipfczk4fKlOQ9sJXGrYhPSoKwQLZ+
         Ppag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796765257; x=1797370057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E0aHxPBHXFINElM8ZM0uYq34egtkwWgibSFIjdkUapg=;
        b=MN2rY5M623mwPqfm4jsfMjnZfC089gonUFCxgbmYEcxeoQnQJg6xEOnKKwdUhJkAFc
         R/KKCNnxdpi9EKKzzd5uJq2arBfcz/P0V9x3Nj43gZXlRCXONV+paULgG9pX1syLKFOY
         pr4QvHWDqrqxVWDaXKwIpmr57UMbSuK0IN5WXQKbifQD+zNampGbOiwr4Y0mY6qaQtDW
         gMN4ZB51tQlYX2x4MHsqrIkuqDOyDT+GBeaQ1z9YMgCuiZSsGTrff70evFniwoXg+bQ5
         55d3nEHTKEh0KkIOL0oIlTKbBHvv7TFzXaVtn+yuO+pdudIsJ2T9+vbXe1pPH8hkTRHI
         ITjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765257; x=1797370057;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E0aHxPBHXFINElM8ZM0uYq34egtkwWgibSFIjdkUapg=;
        b=WC15aThrGTDdIP4Aprz6/o7RmYTXF5M66TuX0CzKhgeZX2GIbnwXA2ZmHEux3jer17
         HCnYSCnWuW1MsDeydvPMJcFwMM8oDSc5H5Xl/9Meu1E1SkBnxOYY7VPXEREc/XKH9Qz1
         pEcGaGjKiXKJ5M2LcPye9H99DdbJdLC/D2Qnu2seQJAh0wRt95jlbpScP4KB5uwkeRUE
         W6COvcKLwckU59ldYwI6LRbRebtp2emM19ZKpm/6nF5E9jjzSh1wVQH4SW1OY+0/gvvJ
         3kqyBr+62R/Uw80ekLszUS8tv4k8EHO+AWCoHQDaSG2LRzqJaESH+KghWJiyDvldGBvP
         cpbQ==
X-Forwarded-Encrypted: i=1; AL+hErFtMLRAUa1jtmb9sy8WPVZ0Q83n54g5Sx4T9c58icjmZYxXm7fBg4lcn+eu3849qvi4iw1mGpGUEXAy74wb5X7fd4C+iog=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHgGZ14k1eKRnho+MB3LddHTKGnnWPQSiuTAtSJFIBxqknaCh5
	OByF3bKyIUKvuOFlzwfv77NaZ8OLISdnSK2xSPHsbnGvXIa1FdUZzU8PlIJ6z1jQXo1h1sWV0hy
	vs1O/+mKhvSi/PgBpUGR3igeRDRCL7KgWA0Ncnq92
X-Gm-Gg: AZFdTZdFQW7ClRaE3ozNsp5Iz7EatvCfqPntWCsCntnvUD5A0qj88h6v9HSMeh5u7hG
	Y3V3EPD06tOn+SNzLaQOWQ583hBDvnMJEMFajp4F8LiXklfpfJ3CR+G/RZZer8DMHNXlzfH+iTy
	JEOQh+g95TaMJYyarVuBAJ3Gahe2Ztgkn2DelXG0pVe6HZeUatOEOM0VCEV2ceqZZLEEKKwKlgv
	yTftTidyMn+kAGtxI57kZc/xK7sHSUBFxVSzj+2UUZcAaW8R2mOuFmvffhyupXl1fXTIRNJq6ER
	T+6ncVvWgFHTB8b04qWdeFhEZzeERiBgcFkgnpH/YwizX9VAhZDyRp5E+2yZjBYQgYbBiaxMJVh
	ghagdV/HdwJdK/FRAO9G3srvRhDyso4mnD4u1PGwkew5jPvcRsRQSuSiceeG6K4ylafIU
X-Received: by 2002:a17:902:da90:b0:2ef:fb5c:36d8 with SMTP id
 d9443c01a7336-2f42c5373b3mr5643315ad.29.1796765257618; Tue, 08 Dec 2026
 13:27:37 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127092325.3563681-1-xiaolinkui@126.com> <20261127092325.3563681-2-xiaolinkui@126.com>
In-Reply-To: <20261127092325.3563681-2-xiaolinkui@126.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 16:27:23 -0500
X-Gm-Features: Aa3M54o2kGFoSh-YK7Px5ZgqaeEMJjqSrsxSP6bNjO44FBXA5y7ftxu5ZztCF78
Message-ID: <CAHC9VhQqFM0cu0hXbSaxXbn2LgWWefkc0m-1ymhmc-+=A2YvOQ@mail.gmail.com>
Subject: Re: [PATCH net] netlabel: fix duplicate IPv4 entries in the
 staticlist dump
To: Linkui Xiao <xiaolinkui@126.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, James Morris <jmorris@namei.org>, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Linkui Xiao <xiaolinkui@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 4:24=E2=80=AFAM Linkui Xiao <xiaolinkui@126.com> wr=
ote:
>
> From: Linkui Xiao <xiaolinkui@kylinos.cn>
>
> netlbl_unlabel_staticlist() keeps its dump progress in cb->args[]: the
> bucket, the offset of the interface in that bucket, and the IPv4 and IPv6
> offsets in that interface.  It clears iter_addr4 once the whole IPv4 list
> of an interface has been walked, so if the skb fills up while the IPv6
> list of the same interface is being dumped, cb->args[2] is saved as zero.
> The next round resumes on that interface and dumps its IPv4 entries a
> second time, which shows up as duplicated lines in "netlbl_unlabel -l".
>
> This needs an interface that carries both IPv4 and IPv6 static entries an=
d
> a configuration large enough for the dump to span more than one netlink
> message, but once it does the duplication is reproducible on every dump.
>
> Clear both address counters when an interface is started instead of when
> it is finished.  The skip counters still have to be cleared only after
> their own list has been walked in full, otherwise the offset saved for th=
e
> interface where the previous dump stopped would also be applied to the
> interfaces that follow it.
>
> netlbl_unlabel_staticlistdef() dumps a single interface and never resets
> these counters, so it is not affected.
>
> Fixes: 866358ec331f ("netlabel: fix our progress tracking in netlbl_unlab=
el_staticlist()")
> Signed-off-by: Linkui Xiao <xiaolinkui@kylinos.cn>
> ---
>  net/netlabel/netlabel_unlabeled.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)

This also looks good, thanks!

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
