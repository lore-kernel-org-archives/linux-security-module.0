Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856415;
	b=G7Ez4EScPOBCnmn09o5Mh7FYS8IJZPjEIqs3C+Of/Fm6Sq3PI4tpd5HRVaws9ziuj2Bb
	 vffyC/DAD5QIL90S/29g6XYZTcUDsEj/xJG2B+hpZksPAZS2UpSz3dsiQZZLp8RRNX/Wl
	 LFLL5FtfN4UM/w5jEn9M4EzE2zxmLORlx0NULs6Pz0NHb5FPJFUyIQmj80IqVN5JlwJrT
	 0wSk1QzYxwATAYLrRZXhW9aTkvxNexTN/oRZ2il6PU5KGsxQYE8bRapmcU6TBxrkiaz3+
	 mLo665xAUCb4xrKHUkcPYnjrod4GIHWbjad0LxuRapipn+zYve7E7go6hn/rpvKVz+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=afofDBhttN5eXif24VGRF04Dtu6SLb4ZczUuOpcXEeI=;
	b=uHi+Azc7LR1jEV6jhWygsB+/xmwQG+mbQyBap1zNq7BVzywGljb9HG+/zgPxHFlbkFSX
	 dxrOKT2Q88GhgfFx4vZqaac0dNwLXv13TIhxyHomrQVz18xTsS1su2zZIjAKk8FhV9lOs
	 zSbWteaiVYf8Jyhvrpkqhhy7ihHmWpMX4v/eNYAkIxLNR4w8DMDu+18rcWsK7TxXib3Fs
	 iq8HsB+D/Xc1ivWC9GmBwlBSRMhHZJyLuXJYPqncUGi50670OTrgI5ZfhhuwK3wt+M6S6
	 chNYaNfLU/6pcUsMvdTHhv0Vx2v8qXoxcYQUD8bGvYFvdizoUqxa2d/ZYmzjHCPQoAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=csgz5uDg;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F67606A32F
	for <linux-security-module@vger.kernel.org>; Wed,  9 Dec 2026 22:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F67606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=csgz5uDg
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so738953a91.1
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 14:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796856414; x=1797461214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=afofDBhttN5eXif24VGRF04Dtu6SLb4ZczUuOpcXEeI=;
        b=csgz5uDgs2laOPQZhMOWpTsRqTQFQZORukQZ9JIDhQcsgNrA3Bh0IDxzWT6nZtCkbv
         Y0GuFPeHXYD3x0lYWV60e9ftFsbYKT3VNDyNfpjLGPBesBguoXvt2Ncsd9lWt0GlOJoQ
         MI3pX2Q9UG23ZeaAm2iS1qpm5zLiWX6RvVB+VJGK5+BJ7yQuiz4b/t/ZkvQvawjmJiSs
         An/DgZtsZnWzxwoIqy7s3p9BzEOKoVaIKLc9oCXbw3r15fxWj2lATNAdVro7AwfGzJnk
         GDn0jFnct1q2HyjCP1cb/V3Iwp1qEw26RchFDkMnmD7qJGvjmqO11zBYKitmnkkcFAU2
         FTKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796856414; x=1797461214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afofDBhttN5eXif24VGRF04Dtu6SLb4ZczUuOpcXEeI=;
        b=rhV3JmmKJp6gKz5S1ogqUW7H4jVyVYV63EDJjL0eb2XAl4YUJEUVqEjscr41O3kCf/
         gPrn/D3cMaT2lEMosWGLNUMuKT42EMQwDDolpiVAC6gKbAZQnr2Zi/8tFQlneqt2Banv
         jcsbj1Q+zv+SKV+bAuDXk8gDiBPVC3IASDILJPFzLM0y38hn4TzOM9RKjF/Zk8Xgty+f
         S9FY4QCfDOMaR7U9LQd4z0teUI9MoIuHMxWBFINVaXc3SmZ+/sf5XgdMq1nqAgrMIR3S
         SfVkbC+8r+vgvp0FqoP3AYsrkzkGbM4o+lvVN1gLffVsUKrQgxv99FHWALw5XfyAMZMl
         XJ+w==
X-Forwarded-Encrypted: i=1; AL+hErF7Nwjs+w85RFZsjP+W+J09WPzQUJeHnhzr2np/0MWMLBgpRcCedeGi8K1CD+Cqjf2i8JiGXDAXi+BNpVfFh2I1XzbQr4c=@vger.kernel.org
X-Gm-Message-State: AB4q+uELzha1SpLrgVZOcWx+NJPYppi6xnu9Q+iuw9ixGmn8XFMkVcg8
	boT/pNbpugrOlsTZ2smAK9V6MHslhhS9LUN1peLm52dM3UaAmfjTxMsFNbK+R5brSFTNzK82vf1
	ydu/qQHvk4LrfM3a5pj60CzJtFMJcPBKT0kaRYUgAeuFAt2HZtWG5
X-Gm-Gg: AZFdTZdpU3Fh6JmCHLwCD4QVcziVoMLILxpR9OBkduyLimG5aMNwow6rvTVl45ztX5n
	AnOSywRKIcHFDOpIg5YssP+con3fEL3n2zYxam+Vh9JoKvvoUFGskIPfC6yCslOnpI6fSe1nlkM
	yT9fpUg/lRrGdyvUCgF5cpogSy8Jfoy0nlv4vx8uVJAdvqRTY6RdPM/5jUbzPKDO0WAwDrfRoqC
	yh6SE7TwyTUOZCl/FI8fFbljETySfbiAW2IPE+nRsA6MaU4bd6J8o6qCGy1zkSWDn9VUSsM2i1x
	nrEWVG4PYq6nQJUMCdjf0LsaIzFhE+D7XFsBV1tYZBoO6h1H0Z67SOwpeo9yat3qFZnJmBuIiFW
	gLQ5P3Eg8fNkz0QaCS0BihXndroE=
X-Received: by 2002:a17:90b:1c06:b0:3b8:6d65:d43b with SMTP id 98e67ed59e1d1-3b86f70c2efmr4104201a91.50.1796856414285;
        Wed, 09 Dec 2026 14:46:54 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8a0503291sm198419a91.8.2026.12.09.14.46.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 14:46:54 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Mat Martineau <martineau@kernel.org>,
	keyrings@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/2] KEYS: Refuse two keyring cycles that are never freed
Date: Wed,  9 Dec 2026 14:46:51 -0800
Message-ID: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Two ways to build a cycle of keyrings that the cycle check lets
through. The collector frees neither, so the keyrings stay
allocated, and charged to their owner's quota, after the owner's
last process has exited. Both take add_key(2) and keyctl(2) and no
privilege. What is lost is the caller's own, up to its key quota, so
I send this as an ordinary fix.

1/2: a link that closes a cycle through an invalidated keyring.
     Since v3.13.
2/2: a cycle made of one link and one restriction. Since v4.12.

Both were reproduced on mainline d14d00a5fea1 and are tested there
together (KASAN, panic_on_warn=1, and again with lockdep). The
reproducers gave the same on 36727e33dc6a, without and with the
series. They are not posted; maintainers can have them on request.

This series was produced with an AI coding assistant and reviewed by
the submitter.

Andrii Tereshchenko (2):
  KEYS: Check for link cycles through invalidated keyrings too
  KEYS: Check for keyring cycles through restrictions

 security/keys/internal.h |  2 +
 security/keys/keyring.c  | 95 ++++++++++++++++++++++++++++++++--------
 2 files changed, 79 insertions(+), 18 deletions(-)


base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.53.0

