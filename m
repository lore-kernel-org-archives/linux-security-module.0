Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796433968;
	b=Q9kdsJ/bCKUiBch/bHbxjqOj/F4R9zZORzJYNGpn6wZlsn6CnaFCOnIJ5pt5ZmWV0ygT
	 I0hwpcQ3cf8Fxp0f1vITpXi8EGplU9hUtE2wHN0e2VOcjuyLLQvGqC6K9OfrCOBpCMv0b
	 P/EN5eAKDE2gt4jODzP7lUrvWW8SorspDULE7VWxUkpLpIgklZbkjSlUifvwmK7l46Zov
	 C1LsKU78TNHY0RMmoWUcYJKRgwyUXgykFBmVi5LoQKLmGhBUagaPnqNSua1boNQh3ZU+t
	 cTPccBKaQL4i1KsyJnKg9vytPRU/8UIhnSQEJgOHYCZz5pi3PhuBxvIxifgrGebZwnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
	b=O/bzhbpqNHV4sTiax9p4lcLTSvQI5I9Vs2VlLL3lhxi55Y3FtwQdhixcUKON+182Tp3X
	 qgGFn7mgXJfkTJrrETT8D6Ht+4BNjjJC2VCko4UOlR1ox7BJOijvJJ8YkUEztFcNXme00
	 s9R4W5q3G5lFzjQoc1IuZZryLRfh4WblJDsSlx3HZHZ65PSaCNDQzyAeI4qGfMNRDfuES
	 ScH0P1IBFKIpYRD/R20TirpL54M6UnEctYX2ktSn+/iVt1STEZVUBQgmNlAbSNvMGLLg2
	 4wN7Y+o2uGiFwyQp5afP8FOkQl4g0CgywEGJhxUfPC08kpNQv9ave747pD8g814ooaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv998TSE;
	arc=fail smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7286F606A32C
	for <linux-security-module@vger.kernel.org>; Sat,  5 Dec 2026 01:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7286F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv998TSE
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b30cbfa628so10305787b3.0
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 17:26:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796433967; cv=none;
        d=google.com; s=arc-20260327;
        b=LdD+Ou7jljBObvF7y+fc0YS0b+0tT4ZOaVq6BVc0uE7NJxbxpxiX8O73UaJTtheevy
         aWoUBl7o9k2uaGuTQV2sGlegaOVbaHO+cw6MGfxsAF60wnG7YsklslDVe7GsyK/GQEsD
         f3veSEj7XDgHi+k/chg0WZ8noefPZs0U2bfnUADd3jCiW4J79eCFkkacrjzWY3wdqy94
         BKmbuVwLyB8guMyRy1uJ8qU+2RM35yls/UEVC6TqwFmaCMgZ6iq/1cWICx/TRcOyPy/7
         2au7sHNkVttet+cDmAoDKd0eX22qVy+TZNVxce6Bcq6I+q8bIxt9eilmI9UVLZqroMuG
         +RBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
        fh=iZvd/wgyqfl58qEj74D0hC3IQQwHF/Wcd9Kfq49X4QY=;
        b=fQPXuRPifSm9xAiBgbMwE6fQIiBzqufNdbLX9K1/KadTc1tpfxmT/aR8X6eoz4uR6h
         eIZBdLTYFohaRRKSYGF9iZ4bo2NN52koa4z1SKqnPmV6JvNhwhDquM/wlP5nWuDMziL+
         /WXktXmgtthHi/XE6onCsm3OgAVq6G8PcOiPO3tR/mLh25D35NP5Hu7rWfcD8UMLH8z3
         XqNYvhKjcboxkGt++38ykqn4hz0kNq7MUiNPD668sBXzni9N5Cq4de6cdyS+dXHNi9oF
         9AW6puGlFRP5WGkjxcmwQvaodmCcaNGQM6PnTT4CkNYTZ+fCNMVjKU34IZeGr1RuM0rl
         hpiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433967; x=1797038767; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
        b=lv998TSEuwwG1cTAHlQcJHHziJctdJG9l5YkYTyQgypMfjS3wUqmS+ZVlFYJ6TUgr/
         IMV5DkX3iBA8J1PLLXP49hf7SYKIUDKfP8MJ8BuuE5p9AJRUnsAD9YwTP3mrB7Q2W80W
         /mO8ynGD2AABDen9aEuBOxY7TTe61kHiT9FrssVkSyzq+gXpkEibVD5JYrrC91eHITp1
         qc7PVAwOArdF7FvjIN2EXKKqDuFT612uAN1eY2P4TmmzmlKuAi94QecykJMnLjpKSgzw
         O/bgz3fFTYbqtlpHAop9VjMXqr4RrUoiYo9xysExsVRd44gCvY+7XKR4wQgytt6G4r+v
         Ds2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433967; x=1797038767;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FW/1IGd1Ar3sEAvltTiwrZgPWHsHT5v1D6t1byleBYk=;
        b=tVS4deyuQIR8vy2f1upmGGg2ZXakc+F/ga1+0lOOJ7/lL8uTmbAxPGa4FHqfTn+gkZ
         s9sJ7FO8M7QHfLWCNnDgnnJeejPAn8AD+f+Jy/5WuOMcXbeR1FSscsmi0jx+7P43ZV1V
         n/UWVSAHHrHGldAsUHkVFW2iLmCO4JgZ6y2DPbISle7f7ApqRI5ASu5JIlNOB4zl31Ur
         o8xIvlK14c3dtubisYP9J7SEpmJfKvurkLgWoyXtmwhaGBTigUZbNegGc2sHFfDIw7PQ
         kW7xoV7R+l7dirDFW4vt4azdSQN2axyWnOcXH4ex/KQhMvALih5MMF1Yi7MvaYTWN6/O
         ON/w==
X-Forwarded-Encrypted: i=1; AL+hErEwiyEhYUxUBG2dkJbbDYRzaTX4RJjOLIgsaSq4Hyvh1cC/IbVOnWdbFUu5vjVpf0+vTobFIjg3iDBBNEAjdClWgiYUZN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uExLphZVuxRBuBJaLOUy39RTDpFaoxbZdEWK4kTD1SawVOVDcCq
	XN0hLcM8VzzZBhPdhrrvhk8cpxz9uRXzKhffHeOfiLkuGpJ9KT5Y5RiBBfVWnheBozhacV8xXaq
	7RKYLSGh0j70iyGbqj4TYnesIcoHo348=
X-Gm-Gg: AZFdTZeLntlBn3uk1Jo7O2aGEEmi33YvQUX1VUNO6IW2ah/k6yrRY9Y4K6mvrdELfRc
	45q3JeNovRqdbP2kJG+nVYYY2gSt7ckErd5soCuiEe0Di0uWUqm5MRvXH/8nQeAn5XCOO0wMYMg
	WNSzcYr8FrfpMfQmpxZhgTuzt3THsdZZLDTYrPU8y63jwmEpHSb7aBFAatJQ5esAwwIPY+iIOr3
	sAoPKNbXPHEoX1Af2u94NosWxwlOTDjH5MWs7adLL1hO3IwyY0wrhuRq8sSz6TtqNt/bV0xzCNG
	amMAWzgPUe/siSVcHt5PELLz7t9qIu48T1iIFMKuj9cwpRe3ix4/JXlE4js+r50qkQttWp7Js0V
	v36tfejgNjnve3oKt/9DsOgHuFSHPs+yxgS+d6qBGtYZpZSgIfSDOab9NbCXl7ojyQju/xCK1ht
	HfWtg76e8OdR9/nt9S
X-Received: by 2002:a05:690c:6086:b0:8b3:416:b198 with SMTP id
 00721157ae682-8b660658599mr19459247b3.21.1796433967636; Fri, 04 Dec 2026
 17:26:07 -0800 (PST)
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
 <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
In-Reply-To: <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
From: Luca Boccassi <luca.boccassi@gmail.com>
Date: Sat, 5 Dec 2026 01:25:54 +0000
X-Gm-Features: Aa3M54qpfyh294_2agCYt9tuOIUdNLImbZJ_fJqVGrRgEl312EzlWxLdb5GXmAU
Message-ID: <CAMw=ZnRrHzeB+woxvjV0ZkzbpGiZfxUh5GJ11wjhb7uKExBcTg@mail.gmail.com>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>, paul@paul-moore.com, andrii@kernel.org, 
	bpf@vger.kernel.org, casey@schaufler-ca.com, daniel@iogearbox.net, 
	eddyz87@gmail.com, gnoack@google.com, haoluo@google.com, jmorris@namei.org, 
	john.fastabend@gmail.com, jolsa@kernel.org, kpsingh@kernel.org, 
	kuni1840@gmail.com, linux-security-module@vger.kernel.org, 
	martin.lau@linux.dev, memxor@gmail.com, mic@digikod.net, 
	netdev@vger.kernel.org, omosnace@redhat.com, sdf@fomichev.me, 
	selinux@vger.kernel.org, serge@hallyn.com, song@kernel.org, 
	stephen.smalley.work@gmail.com, yonghong.song@linux.dev, brauner@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 01:21, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> wrote:
> > What has been changed then ?  Any context ?
>
> bpf lsm can do a part of this filtering already:
>
>   hook                 runs in  socket types      limit
>   -------------------  -------  ----------------  ------------------------
>   socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the skb
>   file_receive         recvmsg  all               final fput() in receiver
>
> unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
> So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
> unix_stream_sendmsg() has no such hook.

Right, we need it in unix_stream_sendmsg()
