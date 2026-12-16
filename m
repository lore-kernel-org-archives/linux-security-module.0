Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458872;
	b=0kHmpxRA3Naq4ukvhW5y7+gT9t/mLQoVFArOe9VE23wSIY50EAU/bM09gmf61AtrptcN
	 kdYSkzbuAx/EoDWYP1mM6jLS9pgUFJVUzhrfAcv4gmCNHDjgjWizRwqBfUpeuTNlwkt1j
	 PK7crQTEaaq8JkNjEs9lBf2orlOdaXP47lBztflB/76sgEZ16kS4ks4KtoOkOnRHx9WwP
	 m6xecoN2oydZy0OSH2VFH9ba7SV8kUyL8q5DyuTBUFRHHDwcT5CKNrjZ5t4U+9GUNMYwd
	 fqCix1DwD4lZ4LVMXmEYwps9+NwOj/q2s8x1NTa/5CIlzhIirQh0cWpJuYjKq+kn0Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458872;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3dYhsVEey9PtvGzwiZtnn6HDcL3HmoamYNiJDxbEnZY=;
	b=3vOO5iJaCWsfQVroLi2E830EEtgWmaI7ePwlk/xnGHw3I/6SJ4miHcNkAxB8dTXiv7YF
	 A8So+jZ06o3pR9WutAV9qvVz92XKf4Z+7mDgklqr3+fwaiJ+m4nDW6IQSF349oRV0/lpa
	 y6YTsub4M/FLzmxVGZbAxxqfUYedCu+wg/3EhyrkILGT6AU319ZZxhhH8a6YJ0OLktkLN
	 vDHkjNxrjvQzVcXWMNyhJo2UVld5Ro4Bt/imVMJiu3p7u05G4rRvHfeEfNma15St14Xkl
	 Iuwsh6OqqQKUifkc491No6mh3CdV+hlR8cJUDt9pQ50qmRp6PCh4IDrXR5jofUNe6GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmGiJrLJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2260F606A324
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 22:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmGiJrLJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 929701F00936
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 22:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458871;
	bh=3dYhsVEey9PtvGzwiZtnn6HDcL3HmoamYNiJDxbEnZY=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=HmGiJrLJ1/FeB+dYPY6u5GZAvaU2OKAejPfS+71TS8/Zs5n2AdDjZmQGH3pz1JpB9
	 NC9kmgrzm56PE+SGnUulLzOibRgrheohmvBl9/by3PAyxDVqT2lZ5AaQtZktGl7RDw
	 vC0+/gkmvTi1AOuKnCAgSNMhWI/dwDRC0QJTYokZisvgKUU39CKNF//kegXAOEq8+W
	 5rH9SryRz534LBfM77TazhBvEryNRvFnjCj4TXwYND9y2VO8TiiXrNC1+6SQ4wqmF2
	 5CHvFuq138x0rIwAxl7bkLuv6EWpTEyl+r1aigBlQM6ugrEApcO5n6kzpH6odEFQ7H
	 xkkc1oEnu440g==
Message-ID: <sashiko-outbox-274089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/37] KEYS: trusted: Embedded TPMKey policy
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261216210111.2704474-1-jarkko@kernel.org>
References: <20261216210111.2704474-1-jarkko@kernel.org>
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
Date: Wed, 16 Dec 2026 22:07:51 +0000

Sashiko has finished reviewing this 37-patch series:

- Patches 1-7, 9-14, 16-18, 20-25, 27-30, 32, and 34-36: no issues
  found.
- Patch 8 ("tpm: Reuse a per-chip command buffer"): 2 potential issues
  (2 Medium)
- Patch 15 ("tpm2-sessions: Reject mismatched response session at..."):
  1 potential issue (1 Low)
- Patch 26 ("KEYS: trusted: Recognize optional TPMKey fields"): 1
  potential issue (1 Low)
- Patch 31 ("KEYS: trusted: Size payloads for larger TPMKey policies"):
  1 potential issue (1 Low)
- Patch 33 ("KEYS: trusted: Support signed TPMKey policies with P..."):
  2 potential issues (2 Medium)
- Patch 37 ("selftests: trusted-keys: Exercise TPMKey policies an..."):
  9 potential issues (2 Medium, 7 Low)
- Patch 19: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 8, 15,
26, 31, 33, and 37.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216210111.2704=
474-1-jarkko@kernel.org
