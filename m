Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077780;
	b=x9h/rEeG2DctTixot+iXM5B2MIHK/2Jfks5FELez5kSdSRna2UdW+RFdc2cwenCuaoaX
	 UgZ14cN3ibbGv4E3TVp0j8R/uDMSgqL8KqxjspKdNsKfyvQtDCprSn0yZ18l0nI3kLyxL
	 3zIr3wt4aW5tt2N4f0EUkLXCuIwzuSxXCo4W6d/cShzYSjBOryZ0zNWWnI7qQClh59H7b
	 2A9RyX7yQAfJ4guB3ebQY+PdHs58uBqQf0kVKus7Em6i/PWmgDaK1ZthJsfQ6oeWhzVeT
	 NhJJu/2G5I6bP6A11osoolfx5XfmHENaRZXP681+ew/mxVzZHqI67mAHXV5y/JMHuyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject;
	bh=H4VKmRLKC+F6vvi1CD/rn0mA7+VFl82npy3XQpOnceY=;
	b=mSc1BZOmfhgo2wXL00I5nKoE9KBrjUDreTrw19aMTVhfwXaIsD7+o+YaIdO9lLMQUKuw
	 bmkpH57p2pHZlc1afU9FXXcj7CMir/96Xrgok3Lbc5ZjRrDzAl/bTl+j5upLba3BmpTfx
	 vdT9eHL88gYnEmCFzycl/a4rj1iTDFks4GGA4onpfKQtqJAdUa6zVhT6QBsgARElfbkRG
	 RpN8Bquseh3o+xNyUU0N6eyiK2sz1owbNKZ2t9M/yqSYgSUPzJe2zH9FM/ysdMcOHTV+o
	 CbwrhVpO/YK6T5/HvCgrrRbS7JBUV+r4qo3XI2h1Dy62Bm6KtIeL4yNQzDdssmJJpDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QX8rJoIb;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70BC0606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 22:29:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=QX8rJoIb
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91e7af9a67fso67466526d6.2
        for <linux-security-module@vger.kernel.org>; Mon, 30 Nov 2026 14:29:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796077778; x=1796682578; darn=vger.kernel.org;
        h=subject:cc:to:from:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4VKmRLKC+F6vvi1CD/rn0mA7+VFl82npy3XQpOnceY=;
        b=QX8rJoIbJ79xfdB33FsDEm7QRxxrXiFgXoJ9iMdypCUQ/jV5sGtKMW97k26VBtyIDh
         mgiInHomguGDEfJb2zBHAVaDaNrQ2SNUkeWSLBE/Vym/ARILQTRWeoTw14sEyuT0CAnP
         Z+5iXrMIrIUO0FaH3jlNUAt2Y+sycaOkQX9uFW3R8sqFpQMA0edIU5shqCzRg0/js495
         Q2N0UoQVLfAP2JPl3d7Zrpxr9CCv28C7f1HTXMzhzK8QTnqF1rh6BOHytAYdBUcnzTW3
         97xB6vrzY2nCb5uwLs/U9mub2UX+7kFLET0KbtD9GVPSmlneOQZCziIJYt+euDam4EAM
         UIlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796077778; x=1796682578;
        h=subject:cc:to:from:message-id:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4VKmRLKC+F6vvi1CD/rn0mA7+VFl82npy3XQpOnceY=;
        b=gFhwAUv9aKdyZLiAZ5DLSWfD4qKJzFYMuAt40WiNB8/FXPCcinW8D2X/qXRnIMDa3i
         55jiMTw68jrQ+rhtKc7gm0/GPdMUDI6l6H6abON5bopNHLTMM8Xr85XFncPFkypiySpM
         JYAtUEi5XoLK7Mbovcl4TNfXzqami5GaIg9/6/Hi+ff4+zZh28AIvlD6fTL88JIW2uzL
         R2k88NCJ1myDZryphKgSrIasEJGr21SRM91C7C39427vP12x9Xj+BdpHv/iHj56iawOK
         rjBRLJjMKnm9KG3+qWkahi55q1HUHPJS1uOu0zx6Avh2vaj7SrH8mu8EkGRZi3HP6t2z
         NBvQ==
X-Forwarded-Encrypted: i=1; AL+hErF0kYHt4ZzeoJZzNpAh2kOUYHH4FYxOZD15RcTBJ34VaL+oGgKdUodgFG2c9j6hMTrUhRiRiaFeubbkwTMCADQcXkLVz8A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G8DnLbF1/RJNmovj4LTHAFxQN4seqNj1qvQop2io9mDS/l+XU
	nBXjjrXWhdiGSyYOwjxwZEqmiF53HqyWyOI2k2qQ+tzVPxQZLxY2/ze0Z3QYm71N0Qca+3y9dPf
	DqiE06g==
X-Gm-Gg: AZFdTZem5TWiC2th2pX5a+mj6JVXHejX01bwGUga/3koDll1EYiyn3zGx8laVL6ENbY
	RQh+Rv8MclsbdTLu7wzk6RC5gTD2+yqWKj+qjUbfFZFPYHZz26XhwZhtKaiv4cBxcjrB1htMdVR
	mJ4IF/jNc3umvbqJQsN0f7OIn41BmmeHSMC/SyvcmnUo8QgD31xeQVc3EKUE4GjqqH4LujTzLi2
	1K2njXHyQNum+YtLlOex9EZEXXs6ggbYimvWzdXqn9UHb0jr4YLLT5vngkRvQRzDaX0uoCmhQFn
	7OiLq7gHIXHtauy3SfubBcXQ7TWjUi0tOINDx2bTjWhS7UW1+lOdWFDJAhlM8iRJ+Z4zO/O9wAV
	o10aw9oRNzlmVVwZFBRV7rQAcNa+gmCTkgwXcFXJnMbKpfQ12nO034jNHcQ3DbZVZjxxZFK3cid
	NESamcmYog6z8WO0t5Ci4cG/6U5HJz1nLGVzBjICv3WLbMEwVBhm3Aurv+JnwFnveUzqTRb552J
	vf83q/6UFOqch7Fvigl7h+qK3J+LE1kHO9jo1WC1Lora76al2lPyedholPCCnbQJIGLetevmMa5
	w/UCuGyOdqJ7K65tHBZkmxyDZQLeD7UFGwBF/NX2b1AnehKqstkoy07tb+tkcxbyJmLRUwCSy6a
	YZ++CsfxBaoQwFF81tYeCToQLL72Isw==
X-Received: by 2002:ad4:5ae1:0:b0:921:55b1:8b37 with SMTP id 6a1803df08f44-92155b19119mr536998336d6.11.1796077778318;
        Mon, 30 Nov 2026 14:29:38 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a1d948sm305710606d6.40.2026.11.30.14.29.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 14:29:37 -0800 (PST)
Date: Mon, 30 Nov 2026 17:29:37 -0500
Message-ID: <13945934a668581f5cbe71802d2ffbb2@paul-moore.com>
From: Paul Moore <paul@paul-moore.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: selinux@vger.kernel.org, linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] selinux/selinux-pr-20261130
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Linus,

Two SELinux fixes for the next v7.4-rc release: one tightens a size check
in SELinux's labeled IPsec code, the other ensures that the source and
destination port of network related SELinux audit denial records
(commonly known as "AVC" records) are properly initialized.  Please merge.

Paul

--
The following changes since commit b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f:

  Linux 7.4-rc4 (2026-11-22 14:57:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/pcmoore/selinux.git
    tags/selinux-pr-20261130

for you to fetch changes up to ccdf17db1bca87a0a8cce47d51a3cb21290b8536:

  selinux: reject a 65535-byte xfrm context that ctx_len cannot hold
    (2026-11-23 21:19:45 -0500)

----------------------------------------------------------------
selinux/stable-7.4 PR 20261130
----------------------------------------------------------------

Arina Kharlamova (1):
      selinux: reject a 65535-byte xfrm context that ctx_len cannot hold

Eduard Orehov (1):
      selinux: initialize sport/dport in __ad_net_init()

 security/selinux/hooks.c |    2 ++
 security/selinux/xfrm.c  |    3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

--
paul-moore.com
