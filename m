Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797837432;
	b=IBebsT2BOcZTX82+jaIFNR5Sw2SWmC+rhjOE8AVc4aCefX5JlB6ta9ZxPQbSB1yiqS4B
	 TxztOHBr4ZUnG2HxHv9reqkcJEyR4vV3cInb+QGcKvlDKvGOz5mL93uOpCNcSFtpRSObT
	 IScneI7XtYDpK1vZ0f0qHWPuHn8ibfxB7N/4eAuTxnaja/qxkvDFF3Mo5g9ce0Y475uHv
	 A/O+0LroJkS95kE1kUCC5BjMTFQt2SGuuhVYUnGgNTcN6uQxd+YOviSPjGZj1mZ4NvaP7
	 ZmZKM326GBpZ7SdaAD7D963Zn5MKZo4OFEB0opU1P76Zu7pMzwwMMkldiLHoHWLaEFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iCoacHhrt7Mg7Fr7L2C32Y8QL9gG4DDIvMrPgYZefto=;
	b=nmg+/8x6VQ/D8xGDi+3TyFBkrIBczlzOYzjzh2B0DqvDe44tofZKRNeQWZLneQ/WxAdZ
	 IDxiJKp2sRea9ukoXPhiwG0FZd5Xa52z47ufI4ziQ0avXgZYF+dWUZMr/h8wJB6bFJEIU
	 3xHRKhlMzF9ZYIrsTes8eamj4fxkpI9bhO8Fz4iNinXD9w57pxNulHUu2LluNaLznTQDV
	 ne5tk4OAJN+mEANWa1tBTgDx5St9LYZjWpPWFWrtf19SDpMFz6BtZ+PTwBrLk4PCcMIDh
	 QbIoM/A2KYXcbhi07VDAJ7a7OiH/vxYN63Nq8u+9jhKF8JQkq3zSH3Zu2sl86kf6B+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3PaEvGa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F97606A333
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 07:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F97606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q3PaEvGa
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-681efff3512so591160d50.1
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 23:17:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797837431; cv=none;
        d=google.com; s=arc-20260327;
        b=qrMkA24Lx+YyGti7rcg1tFcIjujsDCcBx1LbpZZ6VgggGS7KQnLJ9RwrPU74cjQe3y
         hbpHBY+hp8cMSaun/5kq8C1k7rk+TtnPV8+o9A1eioCNFkcnr7GZ3HTBpzdijLFeSQ/C
         GyD5/hzovn21lUGtXiScYYmUWf4/ylcsUZoqeQxMmje8dxdepn0bkVWND99Q7njOIs3V
         OI+BAmdihY/M157IeI9zxH6FVgzJLqwTn+IF2sNlvUREuO55YnOGw+EqT12+qJclm8Pp
         F8sZFtDD5N79WRRNudR63jfT4Lgbur3MDcx2jfy9G7NECntkpS0+k1Ocu4T7GwHDSJAE
         0HjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iCoacHhrt7Mg7Fr7L2C32Y8QL9gG4DDIvMrPgYZefto=;
        fh=7ARNBwWiy7+ODLNsL9XuQ/IRPcP6uaBcjnGlrehzbBo=;
        b=Lmv/y0Ws3sEsCazyg6OxhcDfqfYkrdv0Ynuz7/dNT4wrV0dFRnV6m9dDR376jIiZuw
         1U5hyYQKLtjuiimmOIAvXo2S1E37ZYn2Plzj7IaYYXRxoAvBdEaVkUgu32QpEbIeIOym
         wIUscPWYyGHwxnU4sDlevQZZ1VL/lZWctjD3boFG0PEyDJBTQDffSLz3p7GB3cGed7l4
         E5Xf2TiA3SbYYIJU1stVfQNbBUuBDMUp4iz66IQBLPk5dlnufTaZ62FSnDhZ3X6ep4E4
         xd7+KkHmagsgHD5iPd353rfWX38f2/fEawuXK/KxUGmRSBY/UFVAcRa+hHABK3QohhKm
         7aDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797837431; x=1798442231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iCoacHhrt7Mg7Fr7L2C32Y8QL9gG4DDIvMrPgYZefto=;
        b=q3PaEvGauXskXIPBYH+1o73Gh7AYR0CFOfFgMBCvW+KQ3bvGTqIBVHFRfACqEenchj
         xaLphAcoNo7RzJzMfb7UEJzrl80ociAhybjbxZ7DKfY9XDdwPya0kIOjMmhlJrIWxGui
         c8fTgS2agsivV+x50h64LcXsxVi+uM5imrUYVNMSGrq/ylJYAlukX2f09aHXNd3iFJLU
         vEyWXQl0T0MFuzp9immVPufIIFgbg6i/e/IqXXFz1Bb6Dpvt9CSQgBWGzWB0rxrOZdSQ
         CwvkJbr1lfa1nXY6mZfBmTid6haSDohKrN1P8q4NUYHs15d5iEyFl2Cp4ypDZ+w8kx1d
         38JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837431; x=1798442231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iCoacHhrt7Mg7Fr7L2C32Y8QL9gG4DDIvMrPgYZefto=;
        b=nJSlhT/BQ6jYCLBPKuCIy+oEHYBKyJPTZCKCWMeP06lD68O9Nveb4jkaQjQl0y3oAQ
         u1IyDDFIQz/EmHMQKBtSmmE0/fImBZPd2XeWaVQsc0rHd9Tbqp9VQhk1Jz/x67CiIENx
         fGUo0FqrShmyuWY0V8KwJnPWefSg+TqPswF6t6KgpVLhpTlbK+OmtP/3ru7L/ll2XcJA
         9iqq60V8CBeD4Nrfwl1tpdVaA/+jEo0KZYT7ITIwEqVoDY4jZHFslL3OufsiOS/CXgHt
         HxS3u4kAhlFSo20+vpBo4rpiO3CCt73tAP+Cu6IKeAV+EndStHJGKo/GRDtgRCeYbGaE
         F5SQ==
X-Forwarded-Encrypted: i=1; AL+hErGGb+UYxFBximhAqqwOUhH2TxFaucVz+02vJehCy5PcKDX7g3cQhddcNcmNNPNB41bZ5vKgFoDsp5DYNkTxh2Bjz9QOlQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLnfYLOf5iw1qA85vZtkF0Pv43VBqQCEBlf7BYqPnuppLKDcnM
	Ce1K/Dv06O5cz3sTwOwDwnDGbp2lMZEDOoBwydr0ylJlO9Xxn8Vn32QxOdQ5RNDA2Kw/2ZCWQSt
	66oDDPv6HPRq8WxA3DYPe+fPLK2UW8dE=
X-Gm-Gg: AZFdTZeWa/fDao094VeR5sp4+TjAYSJf+BJSvtIkMVay4Ol9BaNUEW3aZUPcVeVhDsr
	zYMM7fLZAMP4wbvKV00X+eh84sxfLCl2Tq7EHn6ceJyCUUNXmwhGpdXEYQorZyeMaDpREj11RzE
	GhnOYxOLlNILt+7WUgslI8oOK0VBERCGHiQ0AKvGQ0tQ4z3DGFEc+ocylQ4UjgmAqVohB7tMov1
	QJqmO9boSRzJfZKLc+fyfbRmp8P6bX6Io3UHLtdFJG85/RX2eXz+2MXZHXgSvqB+6A2iuoZUy0G
	8SB/hxhwQQqR+cDRVbwe8i+jFjqFC6CvL0UkgAEycllCSiP/IFcr68S2U/GhzVkbvyLCbRQ+bUB
	aFt5GWMIk5Hc2MPhiF7HPsTA6MUVUjHpIrZtwTy6c+Rs0oMx+RZO8FWVumq66jG/zUHVJWomPyy
	feya38KMychFg7prYX
X-Received: by 2002:a05:690e:4088:b0:681:ee41:e7a3 with SMTP id
 956f58d0204a3-681ee41f374mr1069847d50.92.1797837431380; Sun, 20 Dec 2026
 23:17:11 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+qTYFNvQ2KtvmNnCRQP1P00D5X+VfOtUZ=69KRNLqB889Em9A@mail.gmail.com>
 <20261220.ibonahj8Aeth@digikod.net>
In-Reply-To: <20261220.ibonahj8Aeth@digikod.net>
From: Mallika Suri <mallikasuri10@gmail.com>
Date: Mon, 21 Dec 2026 12:47:00 +0530
X-Gm-Features: Aa3M54p71Yz2u8Ycoya5vP1CY94BPHyiNh0VV8J2Q-YWu1_P3Q8aILtuBHeyTNg
Message-ID: <CA+1-q-xfFSToLWv93coY_kvBD33pVjPebOtenLbWFK7UuA5P-A@mail.gmail.com>
Subject: Re: Landlock and checkpoint/restore (CRIU)
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: Mallika <whoismallika@gmail.com>, "gnoack@google.com" <gnoack@google.com>, 
	linux-security-module@vger.kernel.org, areber@redhat.com, 
	Andrei Vagin <avagin@gmail.com>, Tingmao Wang <m@maowtm.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Micka=C3=ABl,

On Sun, Dec 20, 2026, Micka=C3=ABl Sala=C3=BCn wrote:
> There is an ongoing work with PIDFD_GET_INFO/SECURITY that would make
> that possible.  I plan to send a new version in January, see
> https://github.com/landlock-lsm/linux/issues/26

Great, I'll comment there with what CRIU would need.

> For now, all the required information is available through tracepoints,
> but this requires to track these events for the whole lifetime of the
> system, which doesn't look like a good fit for the CRIU use case.  Is
> that correct?

Yes. CRIU usually dumps a process that started long before it, so it
wasn't around when the domain was created. It needs to read the state
from the running task at dump time.

> - Landlock domain IDs: is that ok to not be able to restore/fake one?

I think so. CRIU can't keep most kernel generated IDs either, mount IDs
and inode numbers change after restore too. What matters is knowing
which tasks share a domain and how the layers nest, so the same tree
can be rebuilt. Audit logs would just show a new ID after restore.

> - Landlock rulesets: I guess we'll need a way to dump them as well?

Yes. Per layer we'd need the handled access rights, the scopes and the
rules. Path rules are the tricky part, CRIU needs something it can turn
back into a path at restore, like an fd. Then it can rebuild each layer
in order with create_ruleset, add_rule and restrict_self, much like it
already restores seccomp filter stacks.

> Thanks, I'll Cc you on the PIDFD_GET_INFO/SECURITY patch series.

Thanks! I'll test it with CRIU when it's out.

Mallika

On Sun, Dec 20, 2026 at 8:51=E2=80=AFPM Micka=C3=ABl Sala=C3=BCn <mic@digik=
od.net> wrote:
>
> Hi Mallika,
>
> On Mon, Dec 14, 2026 at 05:47:32PM +0530, Mallika wrote:
> > Dear Micka=C3=ABl and G=C3=BCnther,
> >
> > A process sandboxed using Landlock appears to silently lose its sandbox
> > after a CRIU checkpoint/restore operation, as discussed in the followin=
g
> > issue:
> >
> > https://github.com/checkpoint-restore/criu/issues/3415
> >
> > Currently, CRIU cannot determine whether a task is running under Landlo=
ck,
> > which means it cannot detect this condition or refuse to dump the proce=
ss.
> >
> > Would it be possible to expose this information, perhaps through an ent=
ry
> > in "/proc/<pid>/status" or a flag in "PIDFD_GET_INFO"? Alternatively, i=
s
> > there an existing mechanism that I may have overlooked?
>
> There is an ongoing work with PIDFD_GET_INFO/SECURITY that would make
> that possible.  I plan to send a new version in January, see
> https://github.com/landlock-lsm/linux/issues/26
>
> Please comment on the issue for related feedback.
>
> >
> > Looking ahead, would it be feasible to provide a way to retrieve Landlo=
ck
> > domain information, including layers, access rights, and rules, potenti=
ally
> > with access restricted by "CAP_CHECKPOINT_RESTORE"?
>
> Yes, I think such feature makes sense.  We need to think about an
> appropriate design to properly dump the Landlock domains and other
> states.
>
> For now, all the required information is available through tracepoints,
> but this requires to track these events for the whole lifetime of the
> system, which doesn't look like a good fit for the CRIU use case.  Is
> that correct?
>
> There are other points that need to be taken into account:
> - Landlock domain IDs: is that ok to not be able to restore/fake one?
> - Landlock rulesets: I guess we'll need a way to dump them as well?
>
> >
> > I would be happy to contribute to implementing either approach.
>
> Thanks, I'll Cc you on the PIDFD_GET_INFO/SECURITY patch series. When
> that would be done, I'll propose a design (and request comments) to dump
> the required Landlock states. It would be very useful if you could
> work on the CRIU side to validate these patch series and make sure they
> fit well.
>
> Regards,
>  Micka=C3=ABl
>
> >
> > Thank you for your time and consideration.
> >
> > Best regards,
> > Mallika Suri
