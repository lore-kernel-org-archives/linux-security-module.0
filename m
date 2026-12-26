Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798255853;
	b=xKV+OKJFoFDMs0mkGZF26ZtBed6GSI9oITuJl+tqkvQCvDD44MG2v7hXiB30Ls3i2HWh
	 2Tx/pNtQpYFiTN22DBsuNF1mKCLcj0Ub/XoOjL8G3o/lzIZWIL3cQw33hUjdNJwkGbszO
	 400QqxKEhbirz81hgFuoIIePabS4qIf1+B8opLWGMUFNeIQy4FJQG0IbuxkxkhfEY9FcV
	 t0fSgCNqfvdvP/4rgDpeQZzMt+Lq/hJvlo9swxut3MOY3IBsWDVSS27BX73FC/berhx6Q
	 K5zx2iOfOZfcdDeYq48k4VFFx3eFdzFP/1HpTw348wjKMOyYsoZvlV+yGXQIjieSqiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qlZgXjqj26IXasts7Ka7+K9lIpUs8+yixP7qRtdtAPA=;
	b=cqbbByHnvXf1Fy1Y67Lc5ncd6szdD+k2T5NkbDvOM+o3q/Ag0CSPptVvi4xt8Gzj9PNH
	 tZj91B82WsCL4xyNnNOXRP+1DN8VbH32refHSGQibhNekpNjDkq20YBy4/scO4ybNyQX+
	 6khyLIif9gRXg4iBuDopaZF6MrGSYSgz0Aa6ii8/2bQs7pBlhs8GiCEdXgKFy+OijnF5s
	 5/tLo/EgFVNpBxUVwRiazrZvMMQDLLju1yWHZPfGEi4EoH44AMBejvg9seL16nO6hoXS6
	 cq9Zi/nKx6xmvuZVMNne0TCsHRpPXT/WaJPlGhRy577Of39O55xuKrwY17nxedd9NTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CTCbcn5f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6748D606A31A
	for <linux-security-module@vger.kernel.org>; Sat, 26 Dec 2026 03:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6748D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CTCbcn5f
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-48e5cee008bso78931fac.2
        for <linux-security-module@vger.kernel.org>; Fri, 25 Dec 2026 19:30:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798255852; cv=none;
        d=google.com; s=arc-20260327;
        b=CDYG3nf9/10slpnit2Pwdn+q5UwLy8MKAvM/F9wefsRTpAbllWerN8iEZcOxUznGqr
         5uH6Yz0fncS16Rcd26UdglvUlmuNAgY7uuHk9HYKVjuacwpPSFaT/x0Gh5TN6u7nwFgj
         C5dW+anscnq/pdmofyhDKobGkcVk29mzXwVHONOfXY9dPrkuaCuOeuuvLLT8+xlc3JBT
         5BSyuFZVLf4GuUrJaV4s7EVBIYe+Zbf9Z0UnON5qKaREqj31MtZ/o7GVHSYtTk/Xayv5
         t4UA6Wqs/YIDbxOR2R512ZRhROmjUMPvXKZfUeFHlYgqCHlsY/G4u8J194MllV3sCgne
         B3Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=qlZgXjqj26IXasts7Ka7+K9lIpUs8+yixP7qRtdtAPA=;
        fh=IwgosJoeCH7CzLVZxpZrvZFsYDrlpZqA7QnswYQl2fg=;
        b=Hc+TyHwWUZgZQdiYIeU9rFWVObSry1Jh9apgcyg7l54nw6tC8t9wQBLJjOUJgUmbb/
         PDsFLOhCtZpUG+PVZoa/EZT71YXieokMqBwMF6PckdwOB9OkkN8O9hDWpg3P2MuP+EG8
         WJrIdlmhlm0N/GSmvtXOvr5Yw37qTzsYKFxFIBnV9d1qff4DpgzxlBRt2K2LEkP98WHV
         m99XoLB2EaAParAqhaptXp4ZBIiaf+wh5qqVNY1whuz2mKxfwvRt+EpJBQrJt0Ei4b94
         eCZRkpedTb6D6OiT9ytAHUoHxjM0cj0BB/9Eo9FCWm7UkA7zQlPtBPdccaOksmX8AbZ5
         X+zw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1798255852; x=1798860652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qlZgXjqj26IXasts7Ka7+K9lIpUs8+yixP7qRtdtAPA=;
        b=CTCbcn5fVev++ZbLLt4/HQlmbdtN/SioMeoh1rcVYB/PfDk4O8aio4s7XkP3OP57vV
         3EYJV7WkN7+BGulgDDPguNwX7HinSQmZmd/4b3rbyNiseDJoWH0G/O1E/hnNcDZSdSTS
         9+WpGkqAhgOYToY8o5eM2WRlW35X9bsZexb95isIAH3kKaGKp7N8Y6yteblfSEdKy876
         cvSrKKrm/sleIxVDTJxBRQ0XCdBUU16t34Q6Fg9j2MUBOIorPASlieNAGWvOIom6MV5u
         R4w+WKwYbHkF4wA17KQ1iP/vYlo6PDViNIf828mLyHL0dVHElSMSPj5ItM18WeY2Hb0q
         R/Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255852; x=1798860652;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qlZgXjqj26IXasts7Ka7+K9lIpUs8+yixP7qRtdtAPA=;
        b=GbfKyfg1BvxHYsYAPnuOBfRu05aavdFz/kamihY57q4FiRt7mO92Tj1C9TBA4bEwjE
         bNVLYhMK6nbEtGGJ010zGtoAu8tw8GETOMm8BRxSVYGxzwyL/KDb6sX1ivyEOUK3U+ir
         Gd9964EJkkXXmXE3rCtcbIirf29ZkAPen6oPKTopSio/ODqRNRbejdjeuhCMmMO88hq1
         vsbaZxjl/RHNu4MZ5YOvKN4zGpYXmAoCTzlMH0qJoq9Z4temyIjDEJYqi9vlmB80euuk
         PqY2EjFsnVkhTY6JDALBUEiLsQykTFDMDXP3QZu0ni1d8WjaqA3gHLYvju05fa9FdCun
         5lMg==
X-Forwarded-Encrypted: i=1; AL+hErFIWSlMKE/mshFrt8JjtSd3gIXvOQ6L0AqcEp40LWl9B4TGfcmgRCrK5sLUOrdTlsvCg8h+uopJL7PjoduLXE06Ghqupz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEw7sxhK68s4nljz8VzHTvfAjtZXQqDCyvPQGKwMD9GMChRRdmc
	+BK+XbN7JD483aLb7GPTP/BnY5/bfteRQbkT3l2dHCD7ekwDmJ8UV2rLvl+168Avp6kYtzDyMRB
	rL/48LJ+kH6VbhrJ82P8dlzV4imXq1N872NZ+V0sZ3yY=
X-Gm-Gg: AZFdTZdmd2MWPCEnJYyPpAHNkAOH/nNn4tcCqF55/iZBVDcdBjnab0y9CUZWHQHimkL
	EfKfeQ5vtKMrBOSIGpsq00X/P7V/qdzD2VrAYu2WxYt9zmoghspBMoV3B/rFKhTOPxMuNQ4C66t
	l84Xn21KiG5A1srOMT+AGlVpbqmg1w5Pd1mO1b4c/tdiThBIs8BlsUl6L4I70PP46hnYqWYIMDs
	j1vbBmAmScx4tHX9Tp8phsq/9ShjNgpWL+F9ssD5hyPAmfDS/qch5os9OnB3jTj/rQLsPPy27mi
	PKSRInh+jcnq2m36SAYik3IVMWM5n5EwnSWfZaoK7nXUys8+Y6AIxB3wT+phzIcGqueXqCUV0d1
	TRp7gF+Opd/gyBV3rYDExQqNjLZWQPUziOGgSzmsJ5RdT/jlPw7VHOgI9
X-Received: by 2002:a05:6871:4391:b0:441:21b4:c9ee with SMTP id
 586e51a60fabf-51a72c8a4cbmr20204430fac.1.1798255852188; Fri, 25 Dec 2026
 19:30:52 -0800 (PST)
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christopher Lusk <clusk@northecho.dev>
Date: Fri, 25 Dec 2026 22:30:41 -0500
X-Gm-Features: Aa3M54rV73RkSjys5eiP0ZrTrAupwuIKS4TLZEcD-hH9qSzgLkxoeweXTYcho2Y
Message-ID: <CALgo1C8EVgicLX8asW3D44carsBQencDMJ1vsgmK6qcLJuJuhQ@mail.gmail.com>
Subject: Landlock network rights and cgroup sock_addr BPF rewrites
To: =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>
Cc: matthieu@buffet.re, linux-security-module@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Micka=C3=ABl, G=C3=BCnther,

Landlock checks addresses in socket_bind, socket_connect and
socket_sendmsg, but cgroup sock_addr BPF programs run later, in the
protocol code, and can rewrite user_ip4, user_ip6 and user_port. With
a ruleset that allows port 60000 but not 60001, a program that
rewrites 60000 to 60001 lets a confined task (UID 65534, no
capabilities) reach 60001 through TCP connect, TCP Fast Open, UDP
connect and sendto, and TCP and UDP bind. Direct requests to 60001
are still denied. Attaching the program needs privilege. Reproduced
over IPv4 in QEMU. The task cannot choose the rewritten port, so this
is a semantics question, not a bypass report.

Which port should the network rights govern?

1. The requested port, treating the rewrite as administrator policy.
   SELinux name_connect also checks the port before the rewrite.

2. The port actually used. Landlock would then need a check after the
   rewrite, which would likely deny connections that work today for
   sandboxed workloads behind socket-level load balancing (e.g.
   Cilium), much like the MPTCP compatibility concern.

If (1), I can send a documentation patch. If (2), how should
compatibility be handled? I have a prototype for (2); it would build
on Beomseok Kim's socket_autobind series.

Found with AI assistance (DeepSeek v4.1 Flash).

Thanks,
Christopher
