Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693448;
	b=Wb40fKFOkyz9MaD4lUh2KnUmzNpNgv2pCbHb+Onj9OeerOZYT7VVWuUeKJTl0owo2QrW
	 MaKitADq1wqPsGM5f6IjwpRIg4xyBuuM0ig5ViOLSFYdGyhb0UWA85/WLwATTEF1AITb4
	 nes8YAotVBhGNkMvE5BPxzwlAEvcpc0mjMGfS2w1Dc/hVXPmJfLClvzlsQX5n52L3Lycy
	 yD8lChjCnYRA0+6KnSoa8X3ha/i/NpJp/zHDD/bhKnWtitzSAznAYaBdNXvL4KCDHEm3L
	 +QWVY3La5pYETMkLW9O1B2KM1bBZOQa/JUNXuNnz5T6tbsgNatAJp+AUz4fZEJeD89A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693448;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RDQVmnXBmo7uoJoFcHQztvriiPcZKLDhzLnJYjhLMNc=;
	b=lcULvlKLEtNv8vI2W0QQX0DprNFPAmb33mQ6xT0oQEbTyvJEF91WyvQ5JpclLFFr0obC
	 CGE1FulJr73C7pBKu96pstP2pw8y1Jy0cy4xjcC1O6PFYcTZON/m4hewBJwngYGHcL41P
	 T+wXO42eCuWIPf3cPtn+eNthK3msAYZXpPpzEwMvBodQdk688T3LUZeA/fWNVNIcqGR+4
	 s6x6YGzwAdY2pAbnXUDyoCuWG5TZGSykAMJalz3VHyoIZDvBg+7iTEWIvi4qYAOrPDld/
	 7UFyfsqL349eU/1NXiNVUHCK9GrvXM9QVMF+qvyOz/tmwneYDC32sUvuEj9/jHzfF5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZC0GBC7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9115606A336
	for <linux-security-module@vger.kernel.org>; Sat, 19 Dec 2026 15:17:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZC0GBC7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C1FD1F000DA
	for <linux-security-module@vger.kernel.org>; Sat, 19 Dec 2026 15:17:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693448;
	bh=RDQVmnXBmo7uoJoFcHQztvriiPcZKLDhzLnJYjhLMNc=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=OZC0GBC7s7p3P8bY/+IvptP+7kN7K2JO+sdsJcVeoPTPuIY0BqFvpnUzYBCFOM4P3
	 4ekueWt/4d/Zc6We9AGvnfzPU3euL/++Mu2wxL5oltNPcczoLycfqIGcftb9Pm7jvY
	 qVQGujspzCkX0wJ6K900f3g+xHWek8EyF6QHxQQksEhW8tDvFRrJipQRFBjmj4hs4G
	 racHmc41bDQ4UJlrHPzgc7zuWQ/umauCtKzVC7VuYcI9yzV9FUt4tJYpHcQUX9/etF
	 In7JMugm6TaXOhh6y/xFyJEXIDdNtZ4B/IMTtDk3APwWkefYL4dXhy8dKY7hkICsrq
	 Y1PlxgnKD8ahw==
Message-ID: <sashiko-outbox-279591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v3 00/15] fs: add seals to open files
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
References: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:17:28 +0000

Sashiko has finished reviewing this 15-patch series:

- Patches 1, 6, and 8: no issues found.
- Patch 2 ("fs: add F_OFD_ADD_SEALS and F_OFD_GET_SEALS"): 4 potential
  issues (3 Medium, 1 Low)
- Patch 3 ("fs: let openat2() open a sealed file"): 1 potential issue (1
  Medium)
- Patch 4 ("fs: add F_OFD_SEAL_REOPEN"): 1 potential issue (1 Critical)
- Patch 5 ("fs: add F_OFD_SEAL_FLAGS"): 1 potential issue (1 Medium)
- Patch 7 ("fs: add F_OFD_SEAL_IOCTL"): 1 potential issue (1 Low)
- Patch 9 ("fs: add F_OFD_SEAL_BENEATH"): 1 potential issue (1 High)
- Patch 10 ("net: add F_OFD_SEAL_ADDR"): 4 potential issues (3 Medium, 1
  Low)
- Patch 11 ("net: add F_OFD_SEAL_SOCKOPT"): 3 potential issues (2
  Medium, 1 Low)
- Patch 12 ("Documentation: describe the seals of open files"): 1
  potential issue (1 Medium)
- Patch 13 ("selftests: test the seals of open files"): 12 potential
  issues (1 Medium, 11 Low)
- Patch 14 ("selftests: test F_OFD_SEAL_BENEATH"): 8 potential issues (1
  High, 7 Low)
- Patch 15 ("selftests: test the seals of sockets"): 8 potential issues
  (8 Low)

Detailed reviews have been sent as separate replies to patches 2-5, 7,
and 9-15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-ofd-sea=
ls-v3-0-93593b025d9b@bacik.io
