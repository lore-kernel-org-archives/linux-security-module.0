Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598871;
	b=T2AcluBfDjwvuZwGojE56tjfVsUsnvUhPl9LTBLLt3/ip21dMfR9/dc3Cv5KNNZ4DYzc
	 cbBYTkPCCXABsqUfZOJ9VNRgy0FPJy/NJT1A5xsuJvJ2dsx4IyyH7Aj53s+Rf2mrjReH2
	 6/tQHSMC8YxEdQ0+kQocVNOLhpQAnzn4wG1sc9aJ61GuNXATXKZ2VnrPXpE0rtcqWcCYJ
	 9B+1W3vvhLD5zdTgQCbnfEWScGaHXzDuZ1mWIARTc307vr5EDN6OfZSZkJQFF43xOw5Z9
	 k1COD05mxAEcZ4kB3dWKCJFr1agGBHH4hi0TunKcF5rcr82xRjOM43jrDHWvsITyw3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Rce4S34zebK+Ep2PA2pbR+ROffNoU3Cn+usqBlSptiE=;
	b=WsTlyJ2zZ3pRfmwvkOeB/ePob3GlSWfQyl385fXzwJD0KvoKUV1SnSWNvuFcKhpyAMcP
	 IduKjAfLr+LuEYnmeJQCf73K/MDrzQr/ggWEeMWMKWafVwjriY9SbqwhiN2IPi/oUs2Tf
	 ++50afeNBXhCqIjelMCO9nhK1Q6i0MUjjgFoAMaFdHhyECjLLrr9q0xXmRDvsfgLpjxXh
	 szr3BPX6xhsRdqFwnwJ6VHfyJU5Ek90BpNbgq7PCD/4YMs6Mmyd1W73Y7D7T6up0DjNfG
	 Uu6KzoPbYG09U9j69CqptFfWNrQVI4xDf5n4jcL08TobDuzYhUSqHp/6eZ3vSMEvd+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muHHzVTH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F82606A31F
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 23:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muHHzVTH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1251F0093B
	for <linux-security-module@vger.kernel.org>; Sun,  6 Dec 2026 23:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598870;
	bh=Rce4S34zebK+Ep2PA2pbR+ROffNoU3Cn+usqBlSptiE=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=muHHzVTHYEWb9xXR6CKeOX337txqtSo6ciJPfn8JxCDVnducm0ZGh95e+IdtR2pww
	 Y+Ylt9Q7aA9+XZf/N05jm7io1sFFUMyYg/zxVMYkwSs1BiAlrhY6CwQmJYz158Hi2e
	 xdKejRfO58uvj4Sn7/MOW0m5JnzMwb6nSRMJLG1+8iSBTCBQaCOTHzdY7DwHNgALbo
	 mzgQ5ywahx/2YT2SJUuq3a2kWPypY1oGKEbw72pZ6GfQFRl15SiueguUfdcLXLpweb
	 +SSDnKj7fOUYZBwAlxgjEQLtkzD8hkU1OFyhZzm7j8Aw0G8yXEJs8kfYDi74K3aQFM
	 daeIZ9sm/WFLA==
Message-ID: <sashiko-outbox-253007@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] landlock: don't sleep uninterruptibly in the TSYNC
 task work
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261206-geimpft-bildschirm-hirse-11bc8481615a@brauner>
References: <20261206-work-landlock-tsync-v1-0-c735a72bbf27@kernel.org>
 <20261206-geimpft-bildschirm-hirse-11bc8481615a@brauner>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:14:30 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("landlock: don't sleep uninterruptibly in the TSYNC t..."): 1
  potential issue (1 Medium)
- Patch 3 ("landlock: serialize TSYNC without exec_update_lock"): 2
  potential issues (2 Medium)
- Patch 4 ("selftests/landlock: add a TSYNC test with a sibling..."): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-geimpft-bi=
ldschirm-hirse-11bc8481615a@brauner
