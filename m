Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845298;
	b=gS0P1j8ZNJBskUgmlVylarlDOX4UX1qyRMNI8YManjQouL4H7TTGZCnHhYxuvhD+tsfD
	 EkynURYgIR5jNea2TCLtRHdll7zzaOIk3rdSUtKgPO5N+K5QJgpaycD8LtBktQ5I3ha50
	 my7OJ/eSvg1KPnhlqvQrl7IDV6HTIpn5BvqwYQCUK2hjgt/pUbtkfWfTNBapzNMEBxyZo
	 9SJVgMvig4JesIs7gBMrlbrZTfcAGMxx7wc5vcqH9DVK/quKnvmUGp/wU1xVUgn+0M6yO
	 Gll5Mev6F2dsJjO4qw65NBZQsJPSweUESHI3QsFX4JXLy/VJAkpHbmYBJDmUM5KPn1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dHomtXubWjd0nmdk+tkkWdjXR7e6zijTqo+Uhbr0DoE=;
	b=V/HzPrRgFXU2we6EDCjdkfanvAF+YbzR9BIYd2yXUkQHaOh+zxVtTiQF2mxdrLa9h7NU
	 msUQUW0SrUwDz7o/WMCG97rB+ng6IOopl1sQRMgD2yWOSitlMffW4h/KgjwAhDnzRNJ7J
	 NRSj8jJKenrkV9HYsGpS4egZrx4AGeeZe2NYcqZnfpk8hreVru7FmvTbx5okhJzq4gjdH
	 2cpCfVL30/aT8/yJiIVNo6v61guS3wpy7hNu9rFG+1E/nHXGrFb4aqzGtBK6ZW8N8tltG
	 I9VrRgplj2hbJOMnXUXvVowMC10Xg8DFtJJlD+hrcHtAZTyhNbYxzjGy9I710Up0c3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRZ3CDLV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6AA3606A338
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 09:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iRZ3CDLV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 789181F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 09:28:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797845298;
	bh=dHomtXubWjd0nmdk+tkkWdjXR7e6zijTqo+Uhbr0DoE=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=iRZ3CDLVU5e04EMzohZAosr0mx4semXA6fZKIOhYyFEoOVbzlBjbPlAXsLiWqotd1
	 rcal3gLQh8e/dtiMkd/7YfNyoFiHAmccu6EqwWthDTzZX+SsbrTuDe2TXW7naMKnEg
	 Y2u8kxlEZ0W5WTyBlVY697YUo7N+BJ8UGULLoXzKwF7UA/AqrdWGBwAnac4nW6k4jR
	 PzKTt2Wq9sALIxyfPvOeYplCZMncP2HYSVOluSlm+bkRpjwirxAUHsWNTAluRUUr00
	 SCxAtNgdbP+AAYR3oqwMdEB63YQSdZf3LyY1wy8xTeWXQSV6jcEth6HMTJLNY28nSP
	 8IlMTOrGxjrfA==
Message-ID: <sashiko-outbox-281339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 0/9] Extend PKWM to support user-created wrapping
 keys
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221090402.848667-1-ssrish@linux.ibm.com>
References: <20261221090402.848667-1-ssrish@linux.ibm.com>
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
Date: Mon, 21 Dec 2026 09:28:18 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-6 and 8: no issues found.
- Patch 7 ("pseries/plpks: add HCALLs for PKWM wrapping key life..."): 8
  potential issues (2 Medium, 6 Low)
- Patch 9 ("pseries/plpks: expose PKWM wrapping key management t..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 7 and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221090402.8486=
67-1-ssrish@linux.ibm.com
