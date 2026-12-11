Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797004071;
	b=TovlBrXsTCOxAUuJXzsCv2mG3uhXlhxp6FEIuaAAQOpuonUxUEmKp7pTqQMloLcg2VDY
	 NtuMA9LXIh826d18AR4ZAIQQOzu4Vx2yeKkU53hrh/OX/tuZOqOjEsCDdIqKZQak2HCEM
	 5N3fbgdNuvMAwSKRYdmyerpnpD9+qYmtWoaKUDcjOXoLbYJU5fPsqyn24C+/IS0ZFFi+G
	 b2Fqytj4KvDAbyYZBDOGlVMovgDGawi3W5IYN7iw12+qy7fcIXyP3Xiyw6A5CqT9r/iWP
	 GGujpBzwW/RtnC+j/ADKi1WcAxbOeGTmLH86uEmFLDkOh33hzPHYEgY+ttuUEdEiqig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
	b=z66CMCyvkdrUzb8n7tdtNIyE+b/Ci5GtNaK9xQ2nrHuhhlRiwhqpYooOV4TDFxAoCIGz
	 ysi+GImIqaJtlytrT21fgWvFYXdV4cHvNIOtJ3Yd43dR/oM7UQc+f4q/ueMboOurwPd54
	 GCpDw4a5B/VrgSJhtm6qVwBosFavx1ABnWenXZlnMt7+82ocC+/cAC/z6en3EJvUnmGgI
	 TwPaJr2uFKq4mj2nMyFU5dpPMLx1Os0FRH8DDGfDqOyRnOdSCqIAl9s4lLgU+WskolNGr
	 OpkhXpmAe/ezzNmJjrb/C4LPGS7eJieBc4XwqiUnXlOtgj4vASthBrCWoPf22wbssNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IxPDTmSh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA7E606A330
	for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 15:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA7E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=IxPDTmSh
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e62bd929acso472077b3a.1
        for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 07:47:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004070; cv=none;
        d=google.com; s=arc-20260327;
        b=gNCY+niNn6dpZyYSAxsa21ry3Yl5nf6AWTrZwhJ+xL4dtZdDjv45tqLmtiUB+fuEqa
         KJBz6tglIFwUj2BXr0KQlGrKZYTwMogN6rd+T627g3BkQSb5vs0ANoM8FJRL8HxNJnx6
         R+8J8my2BEOSjyQRN5rK+iHVC7tzeV0WdtJn1lKIV/MiimD7URwub6i31ze4cvzgSxYd
         cNowEheFVI8UledShte9AY0Mnr94hi5DDXQ6awqb9NvlMKv49gvu1CdJCwEi+Bji1+hP
         IdQGfPxh0Z+MlvEyGYctvkNbJT9hj6IHcJqklmOjkHwixkAFzRJNI10qwoRi/imQX8Sy
         Tt0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
        fh=IT9chfCIrFOhZakWKbMdmzJ5rDT0FVewEKDLgoZXSVo=;
        b=ZX67OxMOy/df3QLRb9t11ZMVLQoFaMqVDwOZFiKzOreDKtn2oB/HfZZ/XnSncJRwGN
         Kfnd93S2UU87hlH6xmTXngqOar9aA7LplopjNPct3hvXILv285t3KMhZ/KuF55lMSHpB
         cVduj1JU8mve5AVhlkPdQxHB1KV1zw2/am7pn7jL9jDwFvNxdctqXq3JeMJbAZlmPOrJ
         /PcmvaQutFJCYvxY0EZ1BkdfZlW+hiWLtOxUlb7JOvZ2NMvrdjqw97IRfUgQ0P4/nQT2
         lf50E5ysvYk3DgBgiZXYLVsNlvGooAf2gpzgd3QlzXpOf+S788CCdpCe82T1rPatPWIi
         UU6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1797004070; x=1797608870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
        b=IxPDTmShBv+GgAZQ5iVVIfaoYlEbXtl57A9mleB491YoW+luUBlaAsmfJpSMb0oB3d
         DpE8OcmPqBUP+31/YqohL0hKMpva9ij6i8PLWs06COGpuxu1QmgR1KuXpcE8M9ZyOrHH
         5fss6wHWvgTLUccG3FRoLHhqu6dSLBA6poNAnaJGP145f3J16bVC0jjaOTzJoW5IsQTw
         ejZvEjuJOW/EFTiqBIuucJwsw9JhP62e3wwiYFAl2oKiKVDrQ3KnZLkoTn97lSVs4H6D
         bZY1oOc17nTkdXiXK0Z4gsv3CF9/nlb/UFpfP2WR5NEfZ/ugFKNMU2CBjkixrWmNfCPr
         ynOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004070; x=1797608870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iAZayCuqRtJF+YOZsX2Pb+o1HoGw9mrZHtx8fVOsJEQ=;
        b=pUzrUEcWVUtS8LDTQu7GSL8wwxdQ5ra+uA+fUYreJ9BV0T6WSzvsqTeNuXPDjxevjM
         ly1781blZz1iuLFy1o4+lzC9NmrM9nntc8vxKCgTUmT3ZZMnG1u3+nBasUHTnzvZoniW
         fkwZhmEJE0ZOx9iJIaWeCBkk9h3dV+yvp05JLVyyRNRpi6muMWSnmX3geXGkJ0JorZkw
         CWHXugTid8JBJMU5oCrCVn9AXe84BBO/RI+BRFukCSNcLOYjK/DfxG14vgZBgV08InZK
         FIcqKLCHoetSMvShdO0N4nktm3pvaAWZSSdSPLStgIjsAqim4Wc6UeoC/ihYFnh0xYV7
         Qmyg==
X-Forwarded-Encrypted: i=1; AL+hErHkxnrNV7es2C4YRfazd+jBNnH7etKFgunbtavSB5yQEtBByooF3Swt/jPhcoFDwzweSGzcuKYVrGhyOS/389/3mvFyNag=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTg1HgtdCOdmYt/gC6bC0bvL2MlNSFrLiVtntvLZpUmcz1fI+1
	VdUGFmZ+7mc3r1dhwQ2pNrTnVCZWOYrW2kmAsCRB1RSs/TsqY46ZL7VIGUhzlWB4ck/FaKtnD0L
	JFl00tBraWYmv5UsumYO06o134jhWM7GiHIpbvaxa
X-Gm-Gg: AZFdTZfvzloGLCNsQP/LEPXEvmQUCR+g+tpRo+n0kmP/aUAvA6hr9tkgLHpNZTMm9cA
	DQoUSRMITI77ETaFksyNHX4LwbhBT0YLem0ib47jGEB68YmL3NeTONf6cipNxSr3qv70AL1g/C6
	Lt3Lq7xavIYwM+ckASXGxZGnb+bIKPHUYeLAw0kVQKMNuLJMHT87BDVi5/NoL983e72KtPYg6VI
	FWt/GJmKLaQXEX7U82cO06gvD1lzupnVrQZ33hq+ZN6GnfGF3OY5W/iglp2ZIm75VnIFX6c9hMh
	hNqyqGvgHwCoeEcHEPJf9R4Z1Ng4xbT8SKYqgn3tAnXqe5JKpMQ9aaW00TQ8yd2YQjVXJpm7os0
	Oj6oIkNjCHNRixXuV4PjTOEfggl150Nqv4+VfQWAZgDNoKFrPClj1LpA1NbZP4E2pKotx
X-Received: by 2002:a17:90b:4e86:b0:3b8:4e7c:ad7c with SMTP id
 98e67ed59e1d1-3b8ba80dae5mr2424124a91.33.1797004070455; Fri, 11 Dec 2026
 07:47:50 -0800 (PST)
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
In-Reply-To: <20261117101845.2523770-2-mic@digikod.net>
From: Paul Moore <paul@paul-moore.com>
Date: Fri, 11 Dec 2026 10:47:38 -0500
X-Gm-Features: Aa3M54pSaEM3sO4FW6rFY4WC4yu50Ga0-mLL2htDWfsC3VHvWhGDakFkI5vf2G4
Message-ID: <CAHC9VhR=nDNKhGs8zJb1aR+7WUXKb+vdcwKAkUxJhRFuiUkCNA@mail.gmail.com>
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

On Tue, Nov 17, 2026 at 5:18=E2=80=AFAM Micka=C3=ABl Sala=C3=BCn <mic@digik=
od.net> wrote:
>
> AppArmor, Smack and SELinux check the capabilities that guard their own
> policy (e.g. CAP_MAC_ADMIN, CAP_MAC_OVERRIDE, or CAP_SYS_PTRACE for
> Smack's ptrace rule) with cap_capable(), usually followed by their own
> internal check.  They use cap_capable() instead of capable() on purpose:
> other stacked LSMs should not have to authorize these capabilities,
> which may mean something else for their security model.  This also hides
> these capability uses from LSMs that restrict capability use in general:
> a Landlock domain that denies CAP_MAC_ADMIN does not prevent a process
> from managing AppArmor policy.
>
> Add security_capable_lsm() for these checks, and a capable_lsm hook that
> it calls after cap_capable().  Only LSMs that implement this new hook
> see these checks, so LSMs that only implement the capable hook are still
> not asked about another LSM's policy, and the calling LSM's own capable
> hook is not called.  The hook gets the LSM_ID_* of the LSM whose policy
> the capability guards, so that BPF LSM programs can tell these checks
> apart, and so that an LSM calling the helper can recognize its own
> checks.  Landlock implements this hook in the next commit.
>
> The new hook changes nothing for current users of the capable hook, and
> only adds a new BPF LSM attach point.  Calling every capable hook except
> the caller's would not keep this property: BPF LSM programs attached to
> the capable hook would start seeing, and could deny, these checks after
> a kernel update, and the other MAC LSMs would be asked about another
> LSM's policy again.  A new CAP_OPT_* flag for these checks would have
> the same effect on BPF LSM programs, and would require every MAC LSM to
> explicitly ignore the flagged checks.
>
> Cc: Casey Schaufler <casey@schaufler-ca.com>
> Cc: G=C3=BCnther Noack <gnoack@google.com>
> Cc: John Johansen <john.johansen@canonical.com>
> Cc: KP Singh <kpsingh@kernel.org>
> Cc: Matt Bobrowski <matt@bobrowski.net>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Serge Hallyn <serge@hallyn.com>
> Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>
> ---
>  include/linux/lsm_hook_defs.h |  2 ++
>  include/linux/security.h      |  9 +++++++
>  security/security.c           | 47 +++++++++++++++++++++++++++++++++++
>  3 files changed, 58 insertions(+)

My apologies, you had a couple of patchsets in flight with similar
names and when I was clearing out my review queue I mistakenly thought
this was superseeded by the patchset below (based solely on the name).
I'll try to get to this today, this weekend, or early next week.

https://lore.kernel.org/linux-security-module/20261118145217.2551053-1-mic@=
digikod.net

--=20
paul-moore.com
