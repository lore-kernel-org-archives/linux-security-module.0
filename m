Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796385434;
	b=jJxVV1oIZLkjt+ccxi+5reyC0HlYMLrsxMsxn0w1nspmh4DfDOsH7ico7IDW4r6+ojJw
	 m9PG8t+vahFIc3ZdFL1pqefXpDeGdu3UKjC7Hf0FDMgql0oNHqcm0eYXPFNyxyaVA3JW6
	 SVYiySPoiLhvMGE9Ph/nvi/ly1NrOyIulYHZOhYpSdhMXEpAU5DEsIeq3He9/8n6SSEhu
	 Ctvslm/jaBqh4vOkg6apXiVxn0Ux9CFLcaP5KV7KX/+vU5KPheSpmuqulSXHe1Ua7/6Im
	 APY9Uw4ejh97U+ubmqWCCcGR/CXp7gvna3Q1T6Gk8pcr3EQcBe4m5Nfw8Kv37+0twDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=bdqDyzhRxsF7XM1/FtyBeLMrNhNhluGPN4lIFUa38+M=;
	b=HQgj6LSY9k8SF3LuzZi5Iq6mc37p9Wj1BF0n97viEkrnt6VYDipeDiPR1AK3+f39AAMR
	 ZBfeLWZbx0yx2cEIxwVD54ghHuaYPEcDgfATZD8KqlaWNaoXEaSnB574tgHqz5MUDJVmm
	 CTLPh03tE7aAj7kNg40c2OMeYnCyGhoXGVqdp09E3APP7jiCz25RYg/AVyu52Vt0xOfg3
	 Nnj9qN1kyqnfXlJ7xvg2T3UUUfSk5kjnagBPsy0/Cso/RCBgn/bantcFtpCodlLdYTBDj
	 ifPjkuBYE9dImF9Q/0E9V00SddQol+IyKkgkXz8TnL/sAe6JEqey/X7k53JEg1LUSnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmP9eb+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64B1606A330
	for <linux-security-module@vger.kernel.org>; Fri,  4 Dec 2026 11:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A64B1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gmP9eb+5
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso1168328a12.2
        for <linux-security-module@vger.kernel.org>; Fri, 04 Dec 2026 03:57:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796385432; cv=none;
        d=google.com; s=arc-20260327;
        b=jX1cbKYFds96XSpz8/YHLxEbY4XSleg/eJWPXAxyggm4qWedehuEbJn/rt5kszgPlz
         hSO75EOgVzH+dZ+zsvLpEGNv+IgFTj+Uw+jT0GdDcNF5AWdFFv0QezwSFzBlL0nKw1KK
         CSuPLnLTb/4op5zHXY2O/4AOBZVqKVdc53rcyk1U7vji6XCrHan4PVzv02k03KCRWWQY
         g9CgkxL+tIGAxbFfE9v6V4DMiLbccwau/Ou3SMFmg7bAz27D+SP1WlYOLMbV6FVQWP18
         x8jAqXptWORiLwdZ2MOok440AGqCSOacLmHPHi8clmGEEHvGcSlwJjKHITLt1gHBDY+v
         YRVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bdqDyzhRxsF7XM1/FtyBeLMrNhNhluGPN4lIFUa38+M=;
        fh=BTiZX97nmqocltaE0gdwJmv5ZiVHumhjv3GOnPAGvyM=;
        b=qcHrYVxDRTDZzxmajOZX3gcFB+BmybEZEQnFX7RNjUhMsGF6mOU7R75UInJ+QDmWQO
         djdOUOZiCn0UTytQB5ubI6qxLN3BLseekQC5c7w51iFpZLjvpambkNDQ1fxX6CWTe7tA
         dOTpoImI2jXQ0QISgX7bL44hIr5PMmk6QrQiZj70GzME/GEWDN/cR0USRFA/QJU3JGlY
         AjoV1FqWW+6y2W49NYKsn9/Au/yueIYCJjBRUvhGlXUNTODTEf0CtfWN5okGZyhF2Mn9
         g/Eyz5Si5vuA2WGnwHI1rXQDnx+m2KQDElJ1/mipRhQssC/MM7dmKddbCPs94/wrUhhk
         AHVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385432; x=1796990232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bdqDyzhRxsF7XM1/FtyBeLMrNhNhluGPN4lIFUa38+M=;
        b=gmP9eb+5SFON/YGE0wadJlf7qowpYLAjX5dWRLt8ZNaUMmwy9BbAy0JSXx+3omXmFf
         S9Yx4iXMY94qCktaNVSfyl+wSdSaqq7dtbFQKem/Y3lDkey1xXxPIiJ4/hQvPWfzeQcp
         oYePHTe9p3/2FlCFvsfLArIIEb+qWI0BMPOdhzdHDfClpKoPk0uROwUFhHUbdnvDsF6k
         0QBHuZwYH2fnPm9oEsGPYww7x97RCQBCdutybHWwhJlvhy5viYygAiP7Ujw3ZqPd5kP0
         cjQkrBh1EFQjmmA7ydcCscHiHfBqOe+IDvcLDAcYZQDj/n+6lKbh1AmwsWabjpBcyBBA
         algQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385432; x=1796990232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bdqDyzhRxsF7XM1/FtyBeLMrNhNhluGPN4lIFUa38+M=;
        b=BKdLYyWQI7BBmXNG4/hmXW75St+lD2xOeBgE3RTdEWoUA8hEGSpSczQ6JD9wnuN0dF
         PhgfKIQB/PvSdgi5wU6FqCRqS12kevE5eJOHNKCODjg/+vIvC3Gds+sMnislvsIF5Xln
         AY+IrQ21zBsz5m9huDsTPsOrXL1h05UI3egykx7GSkiT/x9QiV2sgzvwvQL1QSsqO+jC
         hlOL3CFUXF4WcNmq2bRVHtiEM016+2q0crT7h8DlaSUZ35vewPYB2Q0JXIrNZpSj0+24
         IUgRwABe8TmPjzsQsObWHa9e6jYKDP28YQYn/COnlCKR7isJagMz+H+D3j9LGXT/Y17f
         lWIg==
X-Gm-Message-State: APuU4Z91lkxEnNDH4sMSFyq7wyPMJkptdFTGEXoKMtKy9i+E8Y9wp2e7
	aOWBm+e6mhGO5F8WirdV2ZQ8uCR5LOlEJJAlVPgjvV/cmQvwGo6xWPr2ZrABcbWs38Le9KbXDO0
	HNCvdxasvUmQNsjxeb6wDilzPLaaP7igtB1RB
X-Gm-Gg: AZFdTZfiwuSw+T3P03PzmHrtwtEcgMDStlvBIZvwOwmT8W6IJjb+t8Xgt24lLsXwsZs
	zZCVmuJzX1qwvCakNIZkpbzfAviZT7ygJZbIrqbb79lmgnDA5XDqRoMCQy1eEhNrhZMHkSzoqd9
	6OGivNJnyIzdY38GTP1v1oq6tsimJsKIE0DwuCfMtKFToNN0SB7l+VXVDutCn1ckZG8a7kJA5vJ
	tDVYD1jzYlZHsH82NbWmf2GwtAnnQ+gTl9E76kF4xxniolv4ERg3ASiPOiIgdaAEUr8pW5llarv
	ESYzF+dzyfjMc9j3Vmi4+up7mUgZ2ySbIeAsTGazC/GunrtJslwpaxq2EG16ZdunU8p29OFeZED
	+SXue2y1CQE1KyHMwMFHYEeeyASwCRO/kgbOjngIj+V54BSxZZtB4J5K7TxxJ3QGNGqLqo/K61g
	8Hob7AKGfyZhtZ1sdHcDIompck40NVmmXwDUQVLoqVoSG0dWVthJTKQ8jbK+xmf9y5k1LFko8=
X-Received: by 2002:a05:6402:1cc9:b0:6ac:bd53:d29a with SMTP id
 4fb4d7f45d1cf-6bcc0bf908fmr1100042a12.3.1796385431845; Fri, 04 Dec 2026
 03:57:11 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204111754.1452982-1-mic@digikod.net>
In-Reply-To: <20261204111754.1452982-1-mic@digikod.net>
From: =?UTF-8?B?7J207ISx7ZiE?= <ihopenre@gmail.com>
Date: Fri, 4 Dec 2026 18:56:55 +0700
X-Gm-Features: Aa3M54rPl8di6y8JiVGBvPcOm_grqkn5drO9jlS931XdJJYs9gO8oMVw5nKC4fw
Message-ID: <CANTrAmytMSk7ONs=dLQGgMCbsbJHk91OQQ4E99eKGt0y3fXx1Q@mail.gmail.com>
Subject: Re: [PATCH v3] landlock: Do not hold exec_update_lock across the
 TSYNC wait
To: linux-security-module@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Micka=C3=ABl,

I applied v3 on top of mainline 20eef29b7c84 and ran my original
reproducer again (x86_64, KASAN, 2 CPUs under QEMU/KVM). The uid 1000
process calls landlock_restrict_self(TSYNC) while a sibling is stuck on
the parent side of vfork(), and root reads its /proc files during the
wait.

Unpatched, /proc/<pid>/stat, io and syscall block in
down_read_killable() until the vfork child exits. With v3 all of them
return right away while TSYNC is still waiting, landlock_restrict_self()
returns 0 once the vfork child exits, and there are no KASAN or WARN
splats:

[poc] while TSYNC waits:
[poc] read /proc/149/stat: returned (exit 0)
[poc] read /proc/149/io: returned (exit 0)
[poc] read /proc/149/syscall: returned (exit 0)
[poc] read /proc/149/status: returned (exit 0)
[poc] read /proc/149/cmdline: returned (exit 0)
[poc] landlock_restrict_self returned 0 (ok)

The new landlock_tsync KUnit suite passes too (3/3: marker_free,
marker_held, cred_sync_irqsave), along with the other Landlock KUnit
suites.

Tested-by: Lee Seong Hyeon <ihopenre@gmail.com>

Thanks,
Lee Seong Hyeon
