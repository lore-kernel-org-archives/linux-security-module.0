Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797218060;
	b=AiAPKJdCFDVtPbaF65QiRLUBfDfLtSwaw2biEK4q4f1Or/hnT7rZruWGwLdJad8nYjR7
	 NHIdzP28KlsnZDtEilBRNAwVeR1pPwnO+4rHpwtx3YFeW3VVlQHs0QfCrWM5UcdB1Q272
	 AiTv0u4WDuKngu7b7V2a/CEK8r0wCJGc5fpC25XEiOEGfQaU8IIh8vHqHRO2b45heL/xI
	 7Q9pCVChGIagffEX61pUXh8pIC07ozwZdxE/5lXdbAabthhYN0IA+hVpCDuxOfiQUWEe3
	 4zDRoDfF8ZbMiVS11dlRegGE0oMjSeVElEshNnQQmf8ZVf26IL+w4wPA20K6ueWwjmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yib3tt+vmk7F4hKyj6N+rYu4QqxUUsWlip2cbtBTVLI=;
	b=ES2mN8XUDsHzEIZGkLTADVs6uqR89NSm5SltrKa2tCnO843tUqpnJsm2tEcQm+eVmKvJ
	 gPqjvn0RYUck1wZH1ycqHpejLtFDMhwMzKi2iHoYk6RXXlOlZzpL+ttvuhdyaER6SiI9c
	 1e/BkQDk5KhlDIWZX1ybSWYo0mw3TpuB/jC0EkBqQ5nMlPgBkGJYy9xw6m8xKfstErejz
	 TJlnwxmo6/9l6NZJcgn0C5yWh3Evc8OIZeQrpmKXT/qVkk/HeMJpNgBJysUcUuzCIw85R
	 uq7qlk/GzhoKEvi9UlIA/RtnxXNp6jkjKQytCwK38PXpnSPFPUclYBZ9CRq5vd/ThQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=S9PNhCok;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ABC0606A334
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 03:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ABC0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=S9PNhCok
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1164084a12.2
        for <linux-security-module@vger.kernel.org>; Sun, 13 Dec 2026 19:14:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797218059; cv=none;
        d=google.com; s=arc-20260327;
        b=sIAd4d39oIrg5ifPDMCAiOHy3VvYZmNldj3TqJkTbX6E+NfOSVBWxSVBOeqbtmoRvz
         PtEq8KcamJVztyPjN7WQdR9v8b8Ehg+9eeewSJSfRI5ZUMYQOOuU/8sNgbh+YXPGCxrX
         KyrMPEbm9Cj6b7D72Zxa+VgPaBs53SIeoRsnejy1fZojxilnGX74WSQZCWwzRoQETKdw
         jEooqBXeSNd1w9AKFsun1JXFXY6CG324tM0oo0lZc4GMEZzlOXoOD01LZoubM/3FnUVl
         rbRiJLfFJJyMdMfUOd3jLERP7ieBSKaxQ9QpUt7VGdG8ZhuqbgV+DObO6AMkVPi8aMWg
         /QOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yib3tt+vmk7F4hKyj6N+rYu4QqxUUsWlip2cbtBTVLI=;
        fh=cWvVjQ4RtkPxA2nki+lY1q6COV+zJ8xAlioHexLCrcg=;
        b=X5NDHT9VZct3G1w0gCz7FwcQFxS9JWtQIc9s2yrAavCdVALmBMKTQk30LTrXdLwvdi
         YP8tkJ7uZ9zzXlxQn1Uf3oJnZUvzRwqbG+KRhT0a7/0gseXFweSDPUrRIGizI1ZF7FkO
         6hwA3gmv9aGazH8+kaJePTeLtRYpd5XF7HlsJBSNMD6RoEonKcLcCPDsgZrKKnOa4Dq5
         6LkIDIt22axcbIluvjolOBzd6LuC9pOPzy4UJigRJDE/N2ve7QrRZqJtPXf2KUVLHHTq
         /dZiaKD1Hed8XEmgBaLJbAEx9/nY0XqLQCGdfIKL7o91hbFmFkuuCFNi6wryY0d3t75w
         qDvA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797218059; x=1797822859; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yib3tt+vmk7F4hKyj6N+rYu4QqxUUsWlip2cbtBTVLI=;
        b=S9PNhCokfnhj6vXk6VYFOQ66uE5Z3lLkI4QhZ+tXdn/fYsCpTIMe37Z384f9b47iJr
         ieyL6MxBSW7hgowuYmqS4CuEY1heBZzMRw5oIFenkZCI/jmuHXp6pZHUR+RMt9n7+3Dr
         rtlz4hRtcJronSyYG/meJKaWYavwv2aI4mXr2NhWl8vAUICehkKXRGXixInGrin9c/nG
         zX41/cM1CQ3hWZh4r4DgmqvJ9QJw1N/y3Rg7WJhrTlltbb2uHpa1H6QAWcKekHNS4Pee
         JTkd3TMMiuLZ/1bnVwm+k54UoZp4q3+hAjCx9J8bdXwir1WhbCGafmJ4fXTqnulLg2ji
         8jMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797218059; x=1797822859;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yib3tt+vmk7F4hKyj6N+rYu4QqxUUsWlip2cbtBTVLI=;
        b=dGYR6BNnZVcg09LRyT5LUTI1PXbjXcE5CmZvV3lCci1DPbXOuYpoye1eWLVLQMBQyF
         75zueSyawXWwSFbVjsaWBqtve2gAWkadj/174fDvlMx0mMQZnDfDzOu9qQBoksbz1y+W
         lQ3TJSCraimULNV0UV+UabFJBbqZYid6Sz7514z69tySeYFPlJuo/mjDr6GYXJrKh5jZ
         jjFC7WYUGKsVAvxAcuYx5sdvoZL6v5HoodolyPu5FVRIKQG6V+IpV9mgykdZzY9D4m+J
         50r6POV2rMJiaWIQHERkHlhat6qO9QEbmimloGE/0VFkqycXfcfNbHK+RWC9udPuvoNe
         4kEQ==
X-Forwarded-Encrypted: i=1; AL+hErFy0Gy4y0xc/M77FmHv7eR5rOTqKOnVZqciKisz06fNCShiNtlQZmLv9Y2/k4/tVDXFWvXUfg2Ujhz30R7Dw+h05Eswm90=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDKmzJ/lT30UnNIY0rrvF7uQ6JrpdBOuSqZ9j+U2VFudgo7dcm
	CqWSVuyr26E/H2eoqSmtqz/cphT65pjNWntiKXOOH3qKTFDF6Ku4scRlKZQrRld3cD/fmL4u4Ua
	ZgvLzxsIUxWNP6w+zH5CLpkS3WNLcgwsrf92/eT4T
X-Gm-Gg: AZFdTZc3mk5O3F6dANO/1WVxcTD617MxvWg4bZSTdEZAP4Vp+JP7aHM9fs3sepZrSZf
	oK+4tvra/YchcYxhIDes6W2nZGy5S9z6bGoxYCp7V9aXo4jBj3MBOtyyNFMPKst7I+AutxtqSFY
	OgBbZcD3pmNnqpcvv9i/N64Z9p8u8EqxjElLhOuDREINdhmOczWkE8G0yhjmndr65dJIa/HGbXX
	i60RnjmJ1ajFBgB0MflEs9mYMU6zwPkjBD6u2Px1FU3bK0YkJUcT5Nw1nU1yFgnuc3xySnQmM9L
	g94F0QqeqGoiOGKcqlTrgmK5hlagZ4lYeVkM720y9dP/SS2U9ibPvP/BbdXUD9GPNNiMLVQ2bN9
	TDQjBCpSeaV1bcPQ+u1xfTTIZyZi25R45cvStH8wh3wDh93Al7Rqsi8s5U+Hd/lLZPBURspHaGO
	XCkx45WYcyWW+AQ8bBZsrPnlqTOawz
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id
 98e67ed59e1d1-3b8ea012902mr3435601a91.58.1797218058683; Sun, 13 Dec 2026
 19:14:18 -0800 (PST)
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
 <CAHC9VhSAZakZQjppT9ki75fgzMn5RfE+WFh+jREJU28kNa+g_g@mail.gmail.com> <axwoL9x/q2WJSkvN@hallyn.com>
In-Reply-To: <axwoL9x/q2WJSkvN@hallyn.com>
From: Paul Moore <paul@paul-moore.com>
Date: Sun, 13 Dec 2026 22:14:05 -0500
X-Gm-Features: Aa3M54rUax5GgyRil617B-7fzA9zaNXjMBE4yAhFf7WnrkFumgowA9xi0hfX-4Q
Message-ID: <CAHC9VhTV=HD4sOb1YhAJ6Q196DLYLYRUW9mc_4uo+1OyTdPFng@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] lsm: Add a capable_lsm hook for capabilities
 guarding an LSM's policy
To: "Serge E. Hallyn" <serge@hallyn.com>
Cc: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Casey Schaufler <casey@schaufler-ca.com>, Georgia Garcia <georgia.garcia@canonical.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	James Morris <jmorris@namei.org>, John Johansen <john.johansen@canonical.com>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, Christian Brauner <brauner@kernel.org>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, apparmor@lists.ubuntu.com, 
	bpf@vger.kernel.org, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, 
	linux-security-module@vger.kernel.org, selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:43=E2=80=AFAM Serge E. Hallyn <serge@hallyn.com>=
 wrote:
> On Fri, Dec 11, 2026 at 10:54:39AM -0500, Paul Moore wrote:
> > On Fri, Dec 11, 2026 at 10:47=E2=80=AFAM Paul Moore <paul@paul-moore.co=
m> wrote:
> > > On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic=
@digikod.net> wrote:
> > > >
> > > > AppArmor, Smack and SELinux check the capabilities that guard their=
 own
> > > > policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> > > > Smack's ptrace rule) with cap_capable(), usually followed by their =
own
> > > > internal check.  They use cap_capable() instead of capable() on pur=
pose:
> > > > other stacked LSMs should not have to authorize these capabilities,
> > > > which may mean something else for their security model.  This also =
hides
> > > > these capability uses from LSMs that restrict capability use in gen=
eral:
> > > > a Landlock domain that denies CAP_MAC_ADMIN does not prevent a proc=
ess
> > > > from managing AppArmor policy.
> > > >
> > > > Add security_capable_lsm() for these checks, and a capable_lsm hook=
 that
> > > > it calls after cap_capable().  Only LSMs that implement this new ho=
ok
> > > > see these checks, so LSMs that only implement the capable hook are =
still
> > > > not asked about another LSM's policy, and the calling LSM's own cap=
able
> > > > hook is not called.  The hook gets the LSM_ID_* of the LSM whose po=
licy
> > > > the capability guards, so that BPF LSM programs can tell these chec=
ks
> > > > apart, and so that an LSM calling the helper can recognize its own
> > > > checks.  Landlock implements this hook in the next commit.
> > > >
> > > > The new hook changes nothing for current users of the capable hook,=
 and
> > > > only adds a new BPF LSM attach point.  Calling every capable hook e=
xcept
> > > > the caller's would not keep this property: BPF LSM programs attache=
d to
> > > > the capable hook would start seeing, and could deny, these checks a=
fter
> > > > a kernel update, and the other MAC LSMs would be asked about anothe=
r
> > > > LSM's policy again.  A new CAP_OPT_* flag for these checks would ha=
ve
> > > > the same effect on BPF LSM programs, and would require every MAC LS=
M to
> > > > explicitly ignore the flagged checks.
> > > >
> > > > Cc: Casey Schaufler <casey@schaufler-ca.com>
> > > > Cc: G=C3=BCnther Noack <gnoack@google.com>
> > > > Cc: John Johansen <john.johansen@canonical.com>
> > > > Cc: KP Singh <kpsingh@kernel.org>
> > > > Cc: Matt Bobrowski <matt@bobrowski.net>
> > > > Cc: Paul Moore <paul@paul-moore.com>
> > > > Cc: Serge Hallyn <serge@hallyn.com>
> > > > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > > > Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> > > > ---
> > > >  include/linux/lsm_hook_defs.h |  2 ++
> > > >  include/linux/security.h      |  9 +++++++
> > > >  security/security.c           | 47 +++++++++++++++++++++++++++++++=
++++
> > > >  3 files changed, 58 insertions(+)
> > >
> > > My apologies, you had a couple of patchsets in flight with similar
> > > names and when I was clearing out my review queue I mistakenly though=
t
> > > this was superseeded by the patchset below (based solely on the name)=
.
> > > I'll try to get to this today, this weekend, or early next week.
> > >
> > > https://lore.kernel.org/linux-security-module/20261118145217.2551053-=
1-mic@digikod.net
> >
> > I'm quickly skimming the code and descriptions and I thought I would
> > put this out for a quick sanity check: this patchset allows any LSM
> > that registers a security_capable_lsm() to enforce policy on other
> > LSMs when those LSMs call security_capable_lsm()?  Is that correct?
>
> Yes.
>
> I was wondering whether there would be objections on those grounds.  But
> it's what landmark needs (well, wants).

Yeah, to be honest I'm kinda surprised this was even proposed, but I
guess it doesn't hurt to toss an idea out to see if there is any
interest.  However, in this particular case I'm not convinced the new
security_capable_lsm() hook has much value as it is currently
implemented (patch 1/6), and I don't want to change the CAP_MAC_ADMIN
behavior in SELinux at this moment (patch 5/6).

Looking at patch 1/6 and patch 2/6, we see that security_capable_lsm()
is being introduced as a way of enforcing a capability check on a
specific LSM.  Unfortunately, the only LSM to register a callback in
this patchset is Landlock, and it ignores the LSM parameter, removing
the only thing that makes this hook unique, effectively turning this
into another security_capable() hook.  This is not a very convincing
argument for the new hook.

Even if Landlock incorporated the specified LSM into the capability
check, I'm not convinced this is a good idea, or even in keeping with
the basic concept of capabilities.  If Landlock wants to enfoce
capability restrictions on other LSMs, LSMs that have explicitly
avoided this in the past, I think Landlock first needs to convince
those other LSMs to use security_capable().

--=20
paul-moore.com
