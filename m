Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536590;
	b=SxAtgw9JdVD3zeh2gFFep27Fcv1mBmIJa3bZHNgY3W5nRYvFCvBTzx6jFGnr0Ik2IfWr
	 eCSmwuMTfzRN28Fh45gD1Y4uVOUMiHyOZAhHBxVtm/i43Tvl+riz5/Ln6KMxrVPBc9/DY
	 6RdYYWm3IO8YP2N/XNGLC5N6pnm6h9NbJxqQJW7b1WigWEuq/hBrCsG5niJmAg5udzp3r
	 BDeT23FhjUEXJFphB4JncAVlPsmZhGRPIIPitZu0s33cKIhaD3wMTnubKPoPAjFpl8tHN
	 KepboEAUFwWDh6t5q28rfE6/t5EZMFQtthzueKwLrTb/7I8vrfVy0sAPuIBTggMjT+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536590;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vGx+rvPvhBd3kkVaC6aIDIA4y9FJYj/N8xcfe8+zyOU=;
	b=C6iX2DoAvarVrqNZzDxoMwB3GNvSpMrJHynqR+QbkymRLCP3gvpsYAqT50V0CNMnq7Pi
	 Dk89/NjypnRLDz3WYkUDFJvSgCjVOGpBrbIU+A5U5m/wAksEySjlI9D4bkW0Pv8kBnmqf
	 C7fZWNXa21y1deypz9hpE6MIupMSzhnmBxHHyJemLnQ8kIUd0hG2IGisoGRHiaKhLPE88
	 IjL9sG+FNl7l+n2FLe1dhZ1MR1ib664t3mp4/tFffVrbdQkPwVKtofCmj45Hw/pAwvSlG
	 1aMFpykWfpxRyV83oHGBiX2DFWni50d582E9v+j4+lY0sAtQBh8Drw29DgwyV8z4xAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvIFArtS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E09606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 19:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fvIFArtS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 005BA1F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 19:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536590;
	bh=vGx+rvPvhBd3kkVaC6aIDIA4y9FJYj/N8xcfe8+zyOU=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=fvIFArtSAOFVtlRMnxl5yq3BMxM2OzHWIhqVpyXkfKa5bXzopZQpsbGtAg30fZKnR
	 /nIIVt/MhyuPh4Bnm7Tyjo9m2Epz3ZBm+MS6qgssAvys7ja8084KL5Jl+BWwdGZhbc
	 Ud9Ot7agBQ8MQPZca+mkyiuWhiQ1/XmpsYbEymitOBkrjU1l87ekke8GJy+Xn8VyGd
	 T+AExryOwFTTjYw/ZzIgfCS6ZUnxDIoVFV7FWlOKYm/j00bwhRiZtN96bF49WquZpx
	 sHz7e4RR3Npr1WDQnjffEo6fJMlloA/9bwI28gzs4bJGKe0WA3+F/Fy8ORnhuCUNIt
	 TL823ELFh8aKA==
Message-ID: <sashiko-outbox-276065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/27] landlock: Selftest fixes and cleanups
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 19:43:09 +0000

Sashiko has finished reviewing this 27-patch series:

- Patches 15, 16, and 20-23: no issues found.
- Patch 1 ("selftests/landlock: Propagate grandchild failures in..."): 1
  potential issue (1 Low)
- Patch 2 ("selftests/landlock: Propagate EXPECT failures from f..."): 3
  potential issues (3 Low)
- Patch 3 ("selftests/landlock: Check the thread result in audit..."): 1
  potential issue (1 Low)
- Patch 4 ("selftests/landlock: Zero-initialize the buffer in in..."): 1
  potential issue (1 Low)
- Patch 5 ("selftests/landlock: Fix the openat() success check i..."): 1
  potential issue (1 Low)
- Patch 6 ("selftests/landlock: Fix the reported clock tick rate..."): 1
  potential issue (1 Low)
- Patch 7 ("selftests/landlock: Fix the ruleset_fd check in empt..."): 1
  potential issue (1 Low)
- Patch 8 ("selftests/landlock: Handle a missing control message..."): 1
  potential issue (1 Low)
- Patch 9 ("selftests/landlock: Assert tracefs_extract_field() r..."): 1
  potential issue (1 Low)
- Patch 10 ("selftests/landlock: Assert audit initialization in f..."):
  1 potential issue (1 Low)
- Patch 11 ("selftests/landlock: Assert helper results that are u..."):
  3 potential issues (3 Low)
- Patch 12 ("selftests/landlock: Assert audit_count_records() bef..."):
  1 potential issue (1 Low)
- Patch 13 ("selftests/landlock: Fix memory leak in audit_init_fi..."):
  1 potential issue (1 Low)
- Patch 14 ("selftests/landlock: Make audit_message large enough..."): 1
  potential issue (1 Low)
- Patch 17 ("selftests/landlock: Fix SIGURG handler setup in scop..."):
  1 potential issue (1 Low)
- Patch 18 ("selftests/landlock: Fix regex_escape() error handlin..."):
  2 potential issues (2 Low)
- Patch 19 ("selftests/landlock: Fix off-by-one in regex_escape()"): 1
  potential issue (1 Low)
- Patch 24 ("selftests/landlock: Use ASSERT for syscall failures..."): 4
  potential issues (1 Medium, 3 Low)
- Patch 25 ("selftests/landlock: Assert WIFEXITED() before checki..."):
  1 potential issue (1 Low)
- Patch 26 ("selftests/landlock: Use EXPECT for closing FDs and s..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 27 ("selftests/landlock: Use EXPECT for checks that later..."):
  5 potential issues (5 Low)

Detailed reviews have been sent as separate replies to patches 1-14,
17-19, and 24-27.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com
