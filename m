Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796466308;
	b=HDI5KYznO7U7k9drDNSpd0REwy74TgEeyjSBs5gm6gaXGNi/X1EJyJH1/RCr6pQC15Kq
	 giF5AZoAyN3ZZev+ncqpW/O+6bxGz/gblV2yo47fzXqNICYBtlvEqIxerkkAlckQgPRqs
	 Ijo1Kw5DKepMDUjyLqaE1sQ7OKY43UPEKhKWng8Hl/iMps/UqrV5WKT70VtoRLzB0Ipd8
	 s3Mvj75m3iUOWptObWGZipEsDeK+gusSNLq7rw12H8C5YbVtHH0tzLufpHbUvEVLg/PgP
	 ThyIMA6iUjTIjakRVJnmD7T5N7n2uh591rGZSEg62vVdjw6Dpq/XvwR4WK9YPA9Bo9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796466308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
	b=bPQI17vXi3vEgJis5np4TJaD+eQwf3bl7TBqqMZaUW19s/QTmAcBv9h0ImMRQnDgeiYB
	 HZl8PZbcOG/mn7WqA/0v8vmm3cDsRpox4amwGu61dsnRbGcQGp5ukxyGpHGsNo6PdByvu
	 I5aR94nYXcxqItDbJ1dRhpiMpYseNIp76xr+WhZmBQ8exqEw+tXrZBHrZrb1eZfRD6UVi
	 wXEU9HP3tqrgvcb8es/LmL1bPUwvGuyzXmUGtsEztOl75qiuoE4O1uVVC7Hzn8ivaZYqs
	 TlFq7TXwT/L/vqhOYKI2InNl9mL35zcxQa9XhXMQ3P6fds2aEnuZnu0S7oOzG2OsHdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2tjiQWO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F05C3606A32F
	for <linux-security-module@vger.kernel.org>; Sat,  5 Dec 2026 10:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05C3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C2tjiQWO
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b503e2a87bso17229067b3.3
        for <linux-security-module@vger.kernel.org>; Sat, 05 Dec 2026 02:25:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796466307; cv=none;
        d=google.com; s=arc-20260327;
        b=TJRO9kIPdjDfplLIyzeDxghDdtnAkeS5tSRAb8kavAOaEKO4QNhgmSV4VRV+hsuHs0
         KJttYk31Hab7frf4gPw0NYZcjn+fRpswOo+k4udvPHgABFnZs2c6tjnDMjYWZfytyHDH
         v1hj+GooRBhteb891chbpAFvZk9WpuldwkTy+OlQCbj3TH5ywF6RaO3ZVd5bY1I2LwlP
         YgAcZHOCtsMavelDckm4Or3HxPTUx8BfOtK2spBwMoXWRu3tl2m4B3sf1sS5B/OhC59V
         EPyRjggY485LqGSzqVWBX7vVZRjioTHMgWc7WBB8A81qczXj0oSZb7W2E07AUljxVlVr
         xBKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
        fh=/jdLDQy3mjscNspXvA0qSu2RlZU50lSByj01E3uD+4M=;
        b=dPeYqmTYwynXPG2XKYNeVwJ8YX0mhbIxOSPsHfRlhEZwq6EiGids9KXebi1aJzhkOQ
         QxoEofMQoq0aYI+j+i14rvuo2GiKi5g+aLbshHqyrDFP+DDuv6TPt7x1zLNi5xaPzJg5
         60LY6t6nsz2MCm6nnkY0eInlLn+FmpsQQhWlLAqoA3DSn4K8I7Q36qMXUXeHUcAzsHI4
         QC3TUBOG5slJ19Jtmxq3nWFc/Cy5WSBr2Zz9iXrK2Rt+3qoOskNO/LlsZw39FcduQY12
         kXUYwklcL3xBYSTaFYSrW+I/GcqoaDaOnWXOypHJdNqldGhjFpw+2Cp4IGBN/N8qgNXO
         3pUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796466307; x=1797071107; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
        b=C2tjiQWO2DokFd2lAUv/W/tcWuqZf3SdPF28aVOVlLKCRgwqXW1QHH/6nkImkR8VwJ
         QZajAxLmn9ubCOHXgOwqyOrbB/tEFhVQuE9rOZULWGP4ZZYBC4y1GyAEJyTIzJP73J1D
         jsYMkr073GVQsSdBelLzqLK8dHujuK9kfvpqHcHArU3Jve2YE41X1YVZlPZybSblOTTn
         oFOeEhSIbsn4A2fFKCSPuNU8Lt7FT47dftQd3QhpFvkmM75fz52G123ch4cRJZQyAWXb
         v+229ycgSfztQ0atxd6ipxjXNAjUyVpfLzjEoKnn0IEO2DKYzFXZa17YPP5avH1phn21
         k8TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796466307; x=1797071107;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qS1hmwayiK/PFw6JrF4CoxBGxs+KO7SxWEP/CdISixE=;
        b=UI7GCg+7+60bdfggCU6ZSkXOXf+MLZ+AAwCCR36IL+mrveCx3TSJAKmDUoIVkB8GvC
         ngQ6ZQbgSpx+1xobrrhEfmWdTlbEbD6kyhawhBKu58ODTsI1iUZFNKjDLzXbBmbC8vtZ
         yq1n9v1xStt40h6dNbF6eVdhvi0SJ3q50XEiSAFIg7w+pU0tKh61g8vSbRdu37BnitiA
         WrufIk526Jk0vH3l+8e3fd7eTze2J7gaZEIl0HKma3/GqrAlmmEXYO8jFZFn3sVzJW5u
         0xIRZ0ci//Zc4be9gFDSDXisr/hDuTz0PtePmQZayGBxw9Z/R4m/K0y3VTWDBQcgPaed
         uIuw==
X-Forwarded-Encrypted: i=1; AL+hErE/l/luP0ks0dY9/gvEOKSchETLGuCbBa0xCA+sPAqwayERvHPnapzQhcFT0HgV235xKEfBq+32VGT22hZM9GHA9E0WAmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNo/wz1GGakx/fVIN6b9OZ1hrbpLuKTBO5DTidd0FWbwPhfr2g
	DtU+afvXgGRnGxqrQy2xVJPg/qjpMrmL0ZxV9IzYcY44mBo8P3fz6N49Y6DCr26K9ZootVpYuaA
	Cp/xhj9Mmhw70n42IcCaQQfGksQky3sU=
X-Gm-Gg: AZFdTZdGOFaWg+od7VgOp/WLRp/WzgpHxh9quHST3I8ieS208hykCxqvAtR9g/w9gdL
	mHN5QjabC5Lks/sjymTdcyax4Uq9uyONujS1LecJvkBza3Zj2keFMGDPb3C7DZQdsY99UKnctPv
	C0W+UTHxS47FVLE1pGosCuabgsQiV+h8sgApGcSB8K+gFSWu1KOV3MhUc/MGT9zgN9QOIq8+bYS
	wnHEu/MZxvtbydmaga1ljTOpAARU2K0CjTAKUDyt4/WYV4zkS2gJpQrwtUCzkepmjOzGfHqbtyR
	C4JEzZLTFBJgJa5pQSAhKBMalYgnunIS8LESb1CbwWXQoLGCT1WaxntzHv3ERKUmQDhX6HYSSnD
	oMzbMHUrE0T2ef10uL4SvGT/j9hMNQq/5IBA886Pt3j2An8IwOuj8kEAxRhQ9EXG9cpmnD+k=
X-Received: by 2002:a05:690c:6284:b0:8b4:cd96:e2e1 with SMTP id
 00721157ae682-8b659dc869fmr27087597b3.3.1796466306864; Sat, 05 Dec 2026
 02:25:06 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com>
 <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
 <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com>
 <axNoQfXHYj0K1nOl@google.com> <CAMw=ZnTZp_MZKfi4mfwA-A0PXWu5rgRtYuzVYRe8p-RfaMKjaA@mail.gmail.com>
 <20261205-hetzen-zeugnis-obsolet-2b351f2b3ecf@brauner>
In-Reply-To: <20261205-hetzen-zeugnis-obsolet-2b351f2b3ecf@brauner>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 10:24:55 +0000
X-Gm-Features: Aa3M54qiCyb7UR69X4gC7FX5PYVx3eFJ3TUxOdwsw-N_KoyJkhVcH37JYwtHB0Q
Message-ID: <CAMw=ZnQ055NOk0iiSqO+x8=h47so=dkimfZseU7eLW=4DsHG8Q@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Christian Brauner <brauner@kernel.org>
Cc: Kuniyuki Iwashima <kuniyu@google.com>, paul@paul-moore.com, andrii@kernel.org, 
	ast@kernel.org, bpf@vger.kernel.org, casey@schaufler-ca.com, 
	daniel@iogearbox.net, eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, 
	jmorris@namei.org, john.fastabend@gmail.com, jolsa@kernel.org, 
	kpsingh@kernel.org, kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, 
	Lennart Poettering <lennart@poettering.net>
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 10:14, Christian Brauner <brauner@kernel.org> wrote:
>
> On Sat, Dec 05, 2026 at 01:42:24AM +0000, Luca Boccassi wrote:
> > On Sat, 5 Dec 2026 at 01:29, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > >
> > > On Sat, 05 Dec 2026 01:15:00 +0000, Luca Boccassi wrote:
> > > > On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > > > >
> > > > > On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > > > > > Hi Kuniyuki,
> > > > > >
> > > > > > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
> > > > >
> > > > > Hmmm ... ??
> > > > >
> > > > > I remember Christian and Lennart didn't want the filtering
> > > > > capability with BPF and rather preferred just a socket option
> > > > > for all or nothing.
> > > > >
> > > > > What has been changed then ?  Any context ?
> > > >
> > > > I wasn't part of those talks, but what happened is that AI tools
> > > > figured out FUSE exists, and our security issue tracker is keeling
> > > > over :-)
> > > > So we really need to be able to install sender-side filters to stop
> > > > certain types of FDs, like FUSE ones, from being sent in the first
> > > > place...
> > >
> > > What's the preferred API ?
> > >
> > > e.g. the app wants to preserve fd order, etc.
> >
> > Given the typical way these protocols are constructed is that an index
> > of each FD to identify it is passed in some custom format in the
> > message buffer, which means it's unrealistic the filter could do
> > something about it, I think the sensible way would be to preserve the
> > order, and if the Nth FD is dropped, every (eventual) FD past it is
> > dropped as well, and the FD counter is updated to reflect this? The
> > in-band index is typically checked against the received FD count, so
> > this should work out of the box.
> >
> > E.g. if 4 FDs are sent, and the filter drops the 2nd, the 3rd and 4th
> > are dropped too, while the 1st one still goes through, and the message
> > has a FD count of 1.
>
> That makes the API less useful. I would also like to use it to do
> request filtering. Say someone sends me a file with a socket xattr set
> or a pidfd xattr set - both of which can be read locklessly - then I
> want to reject the file descriptors for requests I don't intend to
> handle based on that xattr (and not for security reasons per se). They
> can be in the middle of the array. So we should simply set a -EBADF
> sentinel for the fds for the files that we dropped. Then the order is
> preserved naturally. We should probably also raise a flag so that the
> receiver can see that fds were dropped and said flag shouldn't indicate
> failure.

I didn't know swapping the fd for EBADF was possible, that sounds
indeed better yes
