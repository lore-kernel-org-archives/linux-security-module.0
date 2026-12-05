Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796434958;
	b=kT8k3WHzaovQXWwwju0T952BeM4FV+cTrlxKAdtWj3QtwlS5M71y/my6KXIKd2XuLR6C
	 dwgCV+HppAd0ivzdl5NEFk4b4KLOsHOS+SQeSB427zTDs6aYAPgeZ4oMPpWLE+d+sg+gr
	 fcphbvbzIKfMzZY4TLza35icDD3pGSZ7zvzTsKUFZ0ef8Hu1jU80xcyu3w9W5qO5CwtVq
	 q/VjI+idqa/ACgIKGrdU9WMsF/rXKDjQmJyIfSzPDMDrse3TmAL4oZ7z+i0IoCnI26BII
	 JP0JgSNxhEtikr1qf4gjBwAxnfoYnWxnK9V9vCRRa2xKMNmUpgj5vXqnS5xCaO7i9Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
	b=EuQHTOC9cfOP+egJ2kBqz79rfOmmw+nfLOQVoHO7xmwJzuUPcEbF0RCgqUwNs0IkiZFV
	 diTBO/Vde7RPeZ+i0BLLsoPp9dwpFsQjf1FZohPKVWVf8WMkNVsJE2SpYXt98+ukFl2z/
	 uj+igxvYo7zxcSy66ivFFz+a3KXx/Cqmoom/Mg8ya5zr38/AnWzzWxgREeOwmncSaTMqY
	 xlvoEjDBtLWuXbtBqBCgQQhlSELy5+gWxIiJGjqYVBYE5SRzHV6LBHLX281xh7D3+qrLI
	 5J7SFxcuxs6xc40gEB04ZecvVefFL7ioCjTlPB2vHBfpSuFudTt5MhoZjHpu2klRnBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeBkIVJ7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2D0606A322
	for <linux-security-module@vger.kernel.org>; Sat,  5 Dec 2026 01:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2D0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeBkIVJ7
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5430f70c827so18518681cf.2
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 17:42:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796434957; cv=none;
        d=google.com; s=arc-20260327;
        b=GQMCnHaxdu2Zu4K2GAsQTvNg0pkLOm0QD15nip5fmx5vfzI0k57sks8r43NH10s2cj
         ieWNBklUYz52bOt3JJDLEeqqHkhdc27Xub2EnlqgPeKkhNO6JTXJNo94KAdievQAaElo
         7Q5pgDEW421Qn1rdotAF3+qdFT23S+BcVHcdB+mLvZYlrlPzJxXzXmZu7wafzU76MDa1
         UhVFxFIcgf+Pf5W/T/hNRoNgMVX+vS3kCwih5EPjRKOdomglpE+UWFlzF2/ZwPDwdi/A
         Vtqh2K267VAtk+BzJbcGHNOFGS9/UL0RSgJ5SoInTluguoJFc5ww3/FePM3yi0y2XZS9
         kJhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
        fh=fnjPeFmY+GgjvgWIE2cRqz5rWeiWdIkNh7nVuOwX/Uw=;
        b=csRL/EaV+OYEYOqZqbpInLQdCGQDoTdYcpZAQqSvFn0Xj3DAiT8CvGP0Ypz7wbvNBY
         D5nXCrgJ37B4F6tdf4ZtpkthilL5H62nn8aoqzkt7JhpcmfL1+YAnxHisqNF+0kjVLfx
         AIwCn+M9Qe9nfd1qjbMPp3NrEdRK45H5GmJDb1WDPHYQ2Q2yjQ8wZ6vQVAe43ICUCSf9
         mwPuEg4IXHJs2AJHtRlqeEJT5rRB9eunUCFnkWg0ykmrs2QTFxgdbgJA92kZ/Mla3wRZ
         d703ZAxRJ9YNFyZymSlTEGqJUTQZOP3z0Gx8wFSnkAncm+vsPTm4n4L4mcZoHjP+iTFT
         daog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796434957; x=1797039757; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
        b=AeBkIVJ7QItTyaBieOB+I6062IbZtEUXtuoszdNCA4jffpybjelCDktzIoGu8Bczvq
         u0KppDgpgHuso/TnTc7fNqX4OPLXjYiNl6Se6iEdBTYfNik/TsWLxwIG/VoBmIJGWKZm
         7Q/I5erta6A+oo/+VdNO5JcySXV66mFsQES3MZnx33NJSyhJTJ4Ome5oXbgtwshCxeg0
         SQG0RGsv00pFYdCwUNx3bA0HKRxJdNL/O2aUEivnYl4k7neiuPiAHovxQHzjbwrg0t5c
         DkbA+fwxAHRsrwCf5Xmf0kucdWyXzzixAI3jiH4DrD7Jlea98AieL0H+MYVJE+6jeZTi
         E0vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434957; x=1797039757;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZdwFQ62XqNUzhPWgpXfm0yWMtcxoXT2tl2LJyiS1Kog=;
        b=WSLO+p1N9O37YExHpWrHGn518tNJNfnqdhrYbvDSSRb+u6ST/qKQ/FugeOcRORzn7a
         hAJpR8cEZzEXPYOLi0BWTRExt69Mlo2F0WoacUN36sPyDFVb46PIAmvXvJxkzsTmT3Kc
         GlIBOA3weAkOzHEm7H5ft3yLol8xaewmXPZbm4uOz6nRfFkwpRhT/jB5WR8kX1os+YN8
         7fopfNs/alV+gYxL3l5h4+by7BniunadKGZ62irDdSPrG/o5iKRVp1shdYWKXSNjS6YS
         nTKTG0vuQ0wcOccSeh92zAiJ+a3MAYVssYEIJUK6ZU05Adg65EUmXpEs4sODr7NaJOG1
         vG3w==
X-Forwarded-Encrypted: i=1; AL+hErF//cRFtP23+C0iDDdokXxzNu6DmRZgXmh/2H/S7qZWU4BfFozvr1oebNeK587F28kOvlZ/PhNfX5wsD3DfBikV9PUGc/0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zNiYOeP7pHZndNWdSQrYjv2E/r92qii6rvMzKac7uTxHNKNOK
	SL1gowWBTE8nl2XFJ/+/MdRUjZaMy/iFbmdg1nAoIH+OXjIgrtGFd2HckQFstigntIHaxMOEqkN
	pxetd69uIJOoYWRgEss5C8SA14iAWOys=
X-Gm-Gg: AZFdTZf698mKoqYU8P/12CWahFKzElRfZXruxHdKBfDZDpURWRIHiX5Q3XtmdDQoZxj
	aNeh1/S3DjvjM7M2CGTx7puhTKq2pKCKmlK7yAoIm6VeAYb5xlkDl1Wj+tEFllLislMfIjxvjxi
	NnIO1AUTrrzFhOoUbkFFMZQTnxqWf2B5azyW2GqgWHJLRRK8tGQu+G2QCoxsA9eNnj0/58xR0p/
	+xbZNEa1sP+JRycKH/m3jiKbp+HEbpv1m6dEX0l3dEfuMJwoUK8OYxjm1R9fN2vwonovwtGC7d7
	uxyCKXyA3ERsQ946rgZr7yhJt9NrPKdISeu/i9d7LD9Gb3iQr13fnPcIW74W+H5tTYqoIT7t3Fv
	wrZOyogt7ISWZ1MMEvvaNJYKtSywuYoEB/hNDj4Ut6jEZ0vD5XXD0wxcUBry1YYyNLb0S7AI=
X-Received: by 2002:a05:622a:2512:b0:536:5ee8:cca9 with SMTP id
 d75a77b69052e-55e3895e0femr67628151cf.12.1796434956652; Fri, 04 Dec 2026
 17:42:36 -0800 (PST)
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
 <CAMw=ZnSRLFGrvOQ+sgfebvq9cAg0qAc88P3_RyUJase6Ktqjhw@mail.gmail.com> <axNoQfXHYj0K1nOl@google.com>
In-Reply-To: <axNoQfXHYj0K1nOl@google.com>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 01:42:24 +0000
X-Gm-Features: Aa3M54oTm1QkpgUGI-b90ZDiiAJYirAH1B0gT8C1oOkXCrm1oorDi-hDHk477OY
Message-ID: <CAMw=ZnTZp_MZKfi4mfwA-A0PXWu5rgRtYuzVYRe8p-RfaMKjaA@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: paul@paul-moore.com, andrii@kernel.org, ast@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org, 
	Lennart Poettering <lennart@poettering.net>
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:29, Kuniyuki Iwashima <kuniyu@google.com> wrote:
>
> On Sat, 05 Dec 2026 01:15:00 +0000, Luca Boccassi wrote:
> > On Sat, 5 Dec 2026 at 01:07, Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > >
> > > On Fri, 04 Dec 2026 16:34:05 +0000, luca.boccassi@gmail.com wrote:
> > > > Hi Kuniyuki,
> > > >
> > > > Is there any update on this series? It turns out it's something we really, really need in systemd as well...
> > >
> > > Hmmm ... ??
> > >
> > > I remember Christian and Lennart didn't want the filtering
> > > capability with BPF and rather preferred just a socket option
> > > for all or nothing.
> > >
> > > What has been changed then ?  Any context ?
> >
> > I wasn't part of those talks, but what happened is that AI tools
> > figured out FUSE exists, and our security issue tracker is keeling
> > over :-)
> > So we really need to be able to install sender-side filters to stop
> > certain types of FDs, like FUSE ones, from being sent in the first
> > place...
>
> What's the preferred API ?
>
> e.g. the app wants to preserve fd order, etc.

Given the typical way these protocols are constructed is that an index
of each FD to identify it is passed in some custom format in the
message buffer, which means it's unrealistic the filter could do
something about it, I think the sensible way would be to preserve the
order, and if the Nth FD is dropped, every (eventual) FD past it is
dropped as well, and the FD counter is updated to reflect this? The
in-band index is typically checked against the received FD count, so
this should work out of the box.

E.g. if 4 FDs are sent, and the filter drops the 2nd, the 3rd and 4th
are dropped too, while the 1st one still goes through, and the message
has a FD count of 1.

I am not a kernel expert so I do not know whether this would be
expressed in the bpf-lsm program, or in the kernel code itself.

Christian/Lennart does this make sense?
