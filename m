Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795902118;
	b=UwZ+9V0O0JmcnAPToOmQXVINXyYME6gxj8yL887fhGVHEblArrqcGzZZWbx3QCP4lkr1
	 pW9LvBBwF0USoADYglLSZqMNnmyzpuPjrxXoaBgxEothut3eYluzVKiPVOPGJGGTvSkdl
	 zQzfG1AHxB/dR3IoOpyYtFC2s8sYQwDNjXqy1nJkyK7X61qEHCfSEqyI0CLTGnIJf9oXC
	 CkT6K1zTplo59krsHB2UQBbcLGsZf6nKAoyybyIF50SJ2IbpyoAJKizDV9GGi0UqEzm/R
	 t3cfM/QBI8RkK48++N9NGOSVvaXBuGicFrOO8Or4DujwXyeKBthDj4qobL0w2O1Ri1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795902118;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=pwwEwOBRUKpVCGFsnYzTyP8t58KAXAVlzTLp0JEwGdw=;
	b=WPDd5O5Zjxmfh2Pw+BNZwYL5XOWg2jFxGXzUroqzP3xaEWhuUhBDetJzY5zgW0LnaI6d
	 /QWUNG4k4FvBu26sBb+lu2qT5Wz2QEpRriEaTAiNva0+f/xJ01ABq3ctCOcPouRGWB+Xv
	 qR7TMYz3gHTZZWOzWam5OcWn33uuY9RYqaCC9ERfMChLizeo9Q47f4lPhoPnYhue/0RHZ
	 qMKWkvRfdDjP4X9jSFuy2upXDj413m5ePP5QABwjz7dBQf+IlLhNC705iWPWPmxbG5iho
	 h3FcfO/r85Y3t2wwxpG910z2OYBOL7BhZlBJJB0hml6xAxOZDzhFH/dwO/UfFr/JQFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5rotWBX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAE6606A324
	for <linux-security-module@vger.kernel.org>; Sat, 28 Nov 2026 21:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5rotWBX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EC6C1F00893
	for <linux-security-module@vger.kernel.org>; Sat, 28 Nov 2026 21:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795902118;
	bh=pwwEwOBRUKpVCGFsnYzTyP8t58KAXAVlzTLp0JEwGdw=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=m5rotWBXKnE0JoJGT5SVjrY7ZATRLw0OPIiX7KQljuqcUM3fmaeDhyeOGuQTTrBtg
	 7+3tJFQ9zbTC16DHCXXKKs7zPjpPrNmGHv57p9jBq/J5e15Lbtmi9RNgmJpV03tULa
	 WewzZyz3nOeYwK7K8lZ5eNutrNZD5O1ew7s9w9DN1M8pz6w+KJYN2qcmpQs/dAOwp0
	 kHNVfDbsS1ULwf1G6TIZOBxmu6sGLJ3CakgUidC1W0TRysflLrfwcMMNI8RHiFSqZM
	 DOB6CQtd8HhbKD80xIlDefyu64wXL2BCHqgaoMXVZVCPvk/46DCIOU78TLxKpbM714
	 XtShBIEuVKjEg==
Message-ID: <sashiko-outbox-239047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] landlock: Document and test TSYNC on sibling
 threads
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261128-b4-tsync-v1-0-31f0c0cef500@northecho.dev>
References: <20261128-b4-tsync-v1-0-31f0c0cef500@northecho.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 21:41:57 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("selftests/landlock: Check that TSYNC restricts sibli..."): 3
  potential issues (1 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128-b4-tsync-v=
1-0-31f0c0cef500@northecho.dev
