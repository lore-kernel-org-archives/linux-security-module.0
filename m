Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004493;
	b=lMx0JlDGdqus4a3gVOIeMxFKREDArqRawu45brktS33/ve42liAhpFcFK9Cj3s1Jb4Ey
	 4A+DTqC6oVH0FX/g92cPDDUcUNEXuhUiUNMZnBD1GfIlrevuJhGlvKYzKV6NxjlJGIf/7
	 VRzhd06y1e/SwU1M1DIMZ20HPfb7phwUuxiop+fvUeuuRLjKQ4MV/cD+glj6rJ5K6tAj/
	 DmY1nNE5jHPfQy/2rInAqc2VDJnrLLTIoNeQbhtOrfbFixzFkGZBrB/STS8jf+YAiHdL4
	 HFMQwBycU1wUvhrJztuoPFwl+s6Wl9Z2bFjvCx/28aCD2yfNUeyOsP8XU81knZi9P7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
	b=ZiVCYIiNo5BYIENv8tKjAOn+QvNZn6FhNjRTE4kMT7/LRwWHK5llBm0Lp4xMPYqqyKH3
	 PvAL/vK1PFxJ/SbJmS171Kzu7YnO1SMLYeZoCEsoMFHPQoC00//Y54N51DjNW5XBdX30X
	 fM1yPLwvLtJs+Mvni6fg9I8cU6vDc9wjlq5lnLXIhwmx4cW4UQegsv897mG42h7gtAav+
	 qGy631JDS//cwXMhX4v0TNbnNGO7h5lqwFalAAeJui2dcsb104/PXOwjtDldN0EsbWTYa
	 o7vqXheKuSr1deHd07J5ps2JKd0QRBRt3xQXuGsGJ1rdSX8rv2DU4x8Mlb/2TrJSU2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=H5XszBH1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB217606A31D
	for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 15:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB217606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=H5XszBH1
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f1d18fbb98so8091285ad.3
        for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 07:54:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004492; cv=none;
        d=google.com; s=arc-20260327;
        b=hsSUtNr+jfV1iRPlca525iOhlzpphOv+x86uQX+U09GGGy49Z/+odISYembsKk8DHE
         5CJip0mCRKVtlKl6Ou+yi0tpUB3eogknLWhgg0Aks4zgyUrosAQvx4qMAXKDTG/aZUSV
         On0VB3uDqoN8xZ9wvQlDf3L6lwrFjanUn43Kt17QChKTW+FKZy7m6j8Pcv/8WeElJ6TN
         kQw4cm7jzfNQpoPtmpSj60QEXYcYRHdKULymFkqTs8UMwH8Prpr9+aO+6rLDBpAUhN+N
         d6telQCkK6WFUJtqvs9aC9B6gCiu+JzzXd1J4MRdL7JMRz68j2X8o+sRK8aLSuZAc0Dt
         4Btg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
        fh=isfXPgHyOHrc4nPHhn2cUK6hJMzzpPn4HCcLDH030/E=;
        b=Te2mA/DOGc97uEwdQpMcETUTDsonl5T6MXvg/wk0vs4G4rWtoZcBOHZpNzSrCHTBMQ
         FwHR4kaunyL5E6wH1KJtfLqU9F5AsFvXIa2t2/fR/BdOcDVWSDIDJoh6cMyY2DPGjQXs
         AYu2hqtfhNgIVOtjfliLLsVVBWtzQ/HJzW62hb+L1wJSBmAkQ3y5MDB1MyO87rt4p0aO
         9+naxOTqrgZTTod2E5jdoLqxxWtQHAoDWj6LyEYmv26whPG9xaSyKJ2o5f4Yd9HcNpmt
         QHncijLtpS5SBfg0CoJ4LwLXEGieerIVzzCnuA29kYEYHrRgZIrmE6u60tjcM24eSUS+
         3oFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797004492; x=1797609292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
        b=H5XszBH1pIaE6Xl56U4HUIcoGNvtPrb8nVQckIkKqkCXL2JSc7nX1maLgZI6MCAJ2k
         dhBnjNkCaolw72wn/O9tCfVFwPDFOD6VLaG1qeQUFFBXWxENsDjVpLsJCRRRr+Ulg7DY
         mbkZjvc2e2UR+UGxyfiADkfn+dJHfAsRvk0GaCI5b4xQRK7LTRJwNB4Lz8zh6UXAE1il
         h3tTveFrGSHET5dDLq53X4sKaJtxl9hoJ2kUc66R9xU0mWA0NQypw3hP07Z1ovB+evor
         UkLjQ9HU1KC0+FKzW6jswElQbiOhPHK4jyjB82ScVA5Drh/5vCmwHHKTGrTRSwX24pxh
         aU1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004492; x=1797609292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vBXcswd8ncAEPHQWMKOBkFvgNFbbSO3M6nVm6JOumsk=;
        b=dB0IjekzXaB/GblbPf2VNc0l1Z2ArdvbPbOBqgH/FHloJIM0xLX1E6dzzrSZDsg9Xq
         KDepQjeoLgC/ByT0ChQNiGUG1QbLoOwcleV5aMPYD6AIdxeOUBr+Rjq/2KNhtqNMABUY
         AbS33h/8Hq7MO/xeicJeYfnvs/k2ja+PJtklVYqHUPR+OFTd0atL4ems5D0O8/WqsctF
         J36X6/2N8OuywF6CeZPFuHtKbY8AAdqCxDJMLAANcm8jGmDD/sI5Aq5k1uL5GyqEezeO
         qkzX4j/6jdE1iVCqQHhbTlONYkaqA9Yq9aSm02hfM0xBMDVBB0sXSJBNXmFM8pRjaZzd
         gcVQ==
X-Forwarded-Encrypted: i=1; AL+hErHjAMrTjzl90FXADxXaKB2cRDFJhayKIxMiHCe5IOL7UWjrqQgIhFL3VlZtxNw/MF6Ql1Ph6O2jOWIJAgfOxAW9KLkhUCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUbryyNjShQp2gb6eJcU9+5kGxnuWgoOP3tBl33TcPtjSKa+Xy
	IF5jTidg4Q+RFu0QlYsUxysoA8fcwjk/dKP9vR+xz2vGvv6O1opAocZ6LsPNXXoDwkYgYNmAZMv
	MijntGVN2+3jYEWhmDLndV7dWE8p/Qv07kMnExfTO
X-Gm-Gg: AZFdTZcPNhxafLcLSvqoPNkGF0FdgC1tP1Xbh/OnEspaNbTWCfaJxcRX3CU8AqYf3YR
	v3HNUc9YHOXISfJjxQADWbJwbjlOWtZ2Tv6je2iwFByWWRFAg53ealoAGEsRVsS7oLsEnUV7LlG
	A8L4z8GPkAo9u54XXaIka3VWtmFdzadXfhJe8U22TdGG3hjD3KBL67psdcMa6RsUlr7bpMQG3kB
	X/wQvqT/9gR3wW8wVMvdoxtT7HkFii1Z01MmYhRRIcLtJApvHitqYvRmXi/ZaciU7f3yjBsp5kJ
	a1HfsXmN4p4gyOw7SR8WYvEVMWPsWABD/9aFUmBymbR88Lkx0Pk+/Pq0YT33ANcQZmqZI8GVmQ3
	d+u3BV02vr7+9xEuBbLkxC30FLeDcNLUKV5sz04yl6cz/rcebWvpX9g==
X-Received: by 2002:a17:903:b50:b0:2cc:6018:f030 with SMTP id
 d9443c01a7336-2f47b7e70fdmr32007015ad.14.1797004492208; Fri, 11 Dec 2026
 07:54:52 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117101845.2523770-1-mic@digikod.net> <20261117101845.2523770-2-mic@digikod.net>
 <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
In-Reply-To: <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Fri, 11 Dec 2026 10:54:39 -0500
X-Gm-Features: Aa3M54rB_kE_K3_y6EvehvWy0w_IstiAc4Myjs2YnGeI-XM7763lmFwU6JNddMA
Message-ID: <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>
Cc: Casey Schaufler <casey@schaufler-ca.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	James Morris <jmorris@namei.org>, John Johansen <john.johansen@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Serge Hallyn <serge@hallyn.com>, Stephen Smalley <stephen.smalley.work@gmail.com>, 
	Christian Brauner <brauner@kernel.org>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, apparmor@lists.ubuntu.com, bpf@vger.kernel.org, 
	kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:47=E2=80=AFAM Paul Moore <paul@paul-moore.com> w=
rote:
> On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic@dig=
ikod.net> wrote:
> >
> > AppArmor, Smack and SELinux check the capabilities that guard their own
> > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> > Smack's ptrace rule) with cap_capable(), usually followed by their own
> > internal check.  They use cap_capable() instead of capable() on purpose=
:
> > other stacked LSMs should not have to authorize these capabilities,
> > which may mean something else for their security model.  This also hide=
s
> > these capability uses from LSMs that restrict capability use in general=
:
> > a Landlock domain that denies CAP_MAC_ADMIN does not prevent a process
> > from managing AppArmor policy.
> >
> > Add security_capable_lsm() for these checks, and a capable_lsm hook tha=
t
> > it calls after cap_capable().  Only LSMs that implement this new hook
> > see these checks, so LSMs that only implement the capable hook are stil=
l
> > not asked about another LSM's policy, and the calling LSM's own capable
> > hook is not called.  The hook gets the LSM_ID_* of the LSM whose policy
> > the capability guards, so that BPF LSM programs can tell these checks
> > apart, and so that an LSM calling the helper can recognize its own
> > checks.  Landlock implements this hook in the next commit.
> >
> > The new hook changes nothing for current users of the capable hook, and
> > only adds a new BPF LSM attach point.  Calling every capable hook excep=
t
> > the caller's would not keep this property: BPF LSM programs attached to
> > the capable hook would start seeing, and could deny, these checks after
> > a kernel update, and the other MAC LSMs would be asked about another
> > LSM's policy again.  A new CAP_OPT_* flag for these checks would have
> > the same effect on BPF LSM programs, and would require every MAC LSM to
> > explicitly ignore the flagged checks.
> >
> > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > Cc: G=C3=BCnther Noack <gnoack@google.com>
> > Cc: John Johansen <john.johansen@canonical.com>
> > Cc: KP Singh <kpsingh@kernel.org>
> > Cc: Matt Bobrowski <matt@bobrowski.net>
> > Cc: Paul Moore <paul@paul-moore.com>
> > Cc: Serge Hallyn <serge@hallyn.com>
> > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> > ---
> >  include/linux/lsm_hook_defs.h |  2 ++
> >  include/linux/security.h      |  9 +++++++
> >  security/security.c           | 47 +++++++++++++++++++++++++++++++++++
> >  3 files changed, 58 insertions(+)
>
> My apologies, you had a couple of patchsets in flight with similar
> names and when I was clearing out my review queue I mistakenly thought
> this was superseeded by the patchset below (based solely on the name).
> I'll try to get to this today, this weekend, or early next week.
>
> https://lore.kernel.org/linux-security-module/20261118145217.2551053-1-mi=
c@digikod.net

I'm quickly skimming the code and descriptions and I thought I would
put this out for a quick sanity check: this patchset allows any LSM
that registers a security_capable_lsm() to enforce policy on other
LSMs when those LSMs call security_capable_lsm()?  Is that correct?

--=20
paul-moore.com
