Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528971;
	b=Bpcc1ldklkTw+2ykAn0VGUMxRSHBjugdbuaf2QYRrykBd7yQ0Le7CAD7idwB7jFoJ5+e
	 Z6OQihiMVR9dpHrdBKnpz5tKtLZhF9waXiO71DYivWHa68V2bJaPWbLzvl9JSCCdMYjmR
	 bPGHkOeoNKziU2IpI5HU+PjfaQDejiiKzk/rQuGnK9EpzkzGxsBDcZ9HcA+uR7NTWitVb
	 Y4hYzg8p/4nfYWp1wq2FDj2/sTRGE7jo7qWAzjBFtsHXFfyvrEnRbmZY/pE4jKsNKJLFy
	 mU3KvxFcDKtVPUGfD+h0az/+jkBiSoQlh3Cr6czLi3xaKeEgPy+YPWvaoKGeV2UpAIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528971;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=omiFx/W9HmY+kj4d0tbv7ZkroaeOtu0QL0tURALHBCU=;
	b=Ute5qHPBrCL+c1aFQd1wS3hdmAoEVXP28mb3dEvMpd1zL+w48oSdGBgW3m1SqAaq7yhw
	 vmo1YxbMbzkS2wUIJPMXo0dIR8daRT7eAOMVmSmXLVUbNk+hg3HNbc5mGHB3GAXM6i/Wg
	 c66EM9LYJI3p+jdfj99tfAIE8EduEOkhWVpHw7ls5er2EKX3jVtFnkG7Dx8MKyVtYU57V
	 sTCs2KxHH9jkIgTjFktyi+bIVQtvLR0CyjS35h0zGJuwcYPK4djkdigecjk8xPPLBpEe6
	 wlLG2LPxHVjGgD7BEjKrw+VmsZaItSMocuArY/EYcH1i5WqTXjRxoEJ8MNSxXQulzKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gX32a5Fb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294B8606A323
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gX32a5Fb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFCB61F000DA
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528971;
	bh=omiFx/W9HmY+kj4d0tbv7ZkroaeOtu0QL0tURALHBCU=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=gX32a5FbJn0j/T5WvPIeuLdvvXFz5DIw6xti8rCeWSmOfP3a/KIc6tPfSLdKXgDAQ
	 3bV+9UHMQ2mNRdNN5aCV8xJNEZofCRZmfxTmQeIwu87WRJrciWVA+LIZGyDY1SKCX4
	 f+7XEcNLHnsya6TT96LWq1s5TGDs7xcAZIe/+5htzRo7At6WCOylpsNOr09bhJ8SEB
	 4cn0EGR8kLmSuw7oUHeyesSXiqwP3Ga1MPCZ5SqT+L22CZIn7jd+VRKZ4A7eg80XrD
	 c91DUToNGuA3ux2PXZqa9dkKmU406NV6Fnlfy7J+gw5LsU3rBwkspwUJ7yAtvD7yAp
	 Bvz8oiVsS3aaA==
Message-ID: <sashiko-outbox-275788@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 03/27] selftests/landlock: Check the thread result in
 audit.thread
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-3-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-3-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 17:36:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: missing Fixes tag for audit.thread bug fix
--

commit 90111ec3764a0a15e1066ad2e3adb8548634d09e
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Check the thread result in audit.thread
>
> thread_audit_test() reports failures through its return value, but
> audit.thread joins the thread with a NULL result pointer, so these
> failures go unnoticed.
>
> Check the returned value, as the other thread-based audit tests do.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This fixes a bug in TEST_F(audit, thread) where thread_audit_test()
failures were silently discarded.  Should this include:

  Fixes: 6b4566400a29 ("selftests/landlock: Add PID tests for audit records=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D3
