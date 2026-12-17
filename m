Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467672;
	b=0jnUt1Eb3QLcr8U/44SNYgUP/M6JPcnFe765oySVxvs2j7ObVJ5i15fAcS2zWKAJZtIN
	 AYtGAjMyGhvvWamHuIUJYNKRgc+83HixNbyU5sBZF7oNF05zzYSaHSbg87FixNJg1H6EG
	 vJpD83EyXx289FcS4TaNOItoxYokFvlfoBJJ02d0YN6WiVMDXKEKgniJOX1+YUzbLPUrK
	 iLlICGQ7NGs2CbkUbUuTa0rI9dNCZDSUhOWewYDuSl1A7enyWRF4udqruAg0OHgBdASGT
	 0ZWHd0d+2GJtOAab6f9K7IFeZA5txFdi+pbqhILDeCtQ3/wqjTYJPIeRtGMPLby93AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467672;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5o3DzWDip2QHKNgPXVb9QBAzU7rot8Oc3pnUO9wZR2s=;
	b=3MF3Ita1tUwCedM5O2qxjmBIyrxukQl4mnb8/veuMSEGmyLZwgcMymkvO0DKPT1AIfxc
	 kagW2HOwoWSRo28jMkh1bC6Mor/rxQwNW1JV4USplzlbSRCva8vu3x4qWq8keIeltkhsT
	 kTeAg3eUyR9J0yizNdvnQ/RxL2gBZUz3gVvrEg//7U4ZDbvot88cFCa5AO6gBajrs7z/g
	 u4hTHZ2N5Pk0nlsgOOWI8YGv64x3yZKJ/XCn47qR9xlihiabKgeH4txG0jtx6TdbDgavW
	 tOxgdvUgSWyBNbv7FMlbq9dGGjfvrh6V8oYjWe7hCcqU4wwL9NrCcYxaP/s6JpcCFww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EyNVGO/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5773606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 00:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EyNVGO/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86CE81F01565
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 00:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467672;
	bh=5o3DzWDip2QHKNgPXVb9QBAzU7rot8Oc3pnUO9wZR2s=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=EyNVGO/nhOfbYupHmZZrh1vrz6oTdQnILmftaHg1ubg+NyrscDMtn2STlWZDZ45Vi
	 sKloiaNNRkBuFlJEkwun18qGAFGH1u8AR9hS9H1HqLjhdrZF/FKThAb3ZfDxAYVcjD
	 ijfjdehctkKRfzkjCsQmmYrwDqnYxFcM5QEsd2cyi4FvdKVZTsooq6hRzrRrZkyTS6
	 mrf2UZcgPwUeR0CE1FdTQSLKshg7eIz6J1t/y5wmwh0Ruzn+OMyrSXJcyt8F8v5Jlz
	 qzG6eUFpTj4yFBxixZy75Xzj83O+j4eq2fYLY1NRf8MxlpoX4qZcQuWQ3T1V/FPn0r
	 7EIhyRF2kpM0g==
Message-ID: <sashiko-outbox-274267@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/37] KEYS: trusted: Embedded TPMKey policy
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217000802.3450604-1-jarkko@kernel.org>
References: <20261217000802.3450604-1-jarkko@kernel.org>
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
Date: Thu, 17 Dec 2026 00:34:32 +0000

Sashiko has finished reviewing this 37-patch series:

- Patches 1-7, 9-12, 14-18, 20, 21, and 23-36: no issues found.
- Patch 8 ("tpm: Reuse a per-chip command buffer"): 1 potential issue (1
  Medium)
- Patch 13 ("KEYS: trusted: Allow TPM2 blobauth up to the largest..."):
  1 potential issue (1 Medium)
- Patch 22 ("tpm: Allow persistent hierarchies in tpm2_create_pri..."):
  1 potential issue (1 Low)
- Patch 37 ("selftests: trusted-keys: Exercise TPMKey policies an..."):
  5 potential issues (2 Medium, 3 Low)
- Patch 19: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 8, 13,
22, and 37.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217000802.3450=
604-1-jarkko@kernel.org
