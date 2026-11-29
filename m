Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795989097;
	b=v/s3+WuD0wLoC+rn7vUqtUR5pfdO+1Qf3xuJ8coRBpYguFPwPbjA3wt29fQZtLRxVe01
	 rylynEPhs8atMjAXV+wfMPQlrggKtb22zH2ADYR/ycPsfOeyyECCK8jEAFrlsZX7mkvNh
	 qXkxEqt0mY7LGfTnt0ezDOr6AvzAWGeIle1QcnTwQhwVXpjNclynr7uSMTKafRM4XoGvc
	 AppZjCfEgo+YplzR5bGwiySDJ5PaIpyfSQM6gO7oV8ue/wqKPAWELC5ephrzu3UEZRVE5
	 e6Akb2xOhQ+g5xEVCo99rpKXlu3ETy77REROFPmPipNDvAIptWRr5SALhVuaAurXgeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795989097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=t+6rHnEgN7/ILg8KL0TMAbIB89nVcy+2O2FOdaxCXcE=;
	b=RBF8GTs/TuWSzUhWCQmWAwsjXRVpuFr1vGGAsZUp//xBqsnedNqiILf4QmCjKoE3Gkbt
	 IsrFf80N8R2KvT5ozZJ0TqMFLOElB1KdQAIzaq20Tq+yHiW9IacbRfvyrcP9PoO0S/Mus
	 kYTHRSpgIOlpwjACxcMCiwysvmzpHZu+GAZ1JL2kpxWTaINyTQixL8x5X4YVEpGna1o+I
	 r9znRnzmPDZB2VrDiU86hZnBzPxflG5SnveeprGyphaW48ITH0ZTDEcFYdR4WELJJ2lhP
	 C+Kwh4VBF55zjOMkt0bFBmgbxbSaB7dnFsp/WqQiYcSHLXWEXq+q9pTVVEs6RBZfFmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DXsu/ifO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081C3606A31C
	for <linux-security-module@vger.kernel.org>; Sun, 29 Nov 2026 21:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DXsu/ifO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E3081F00896
	for <linux-security-module@vger.kernel.org>; Sun, 29 Nov 2026 21:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795989096;
	bh=t+6rHnEgN7/ILg8KL0TMAbIB89nVcy+2O2FOdaxCXcE=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=DXsu/ifOMk/Zb/Ji79kHILsLBOzC0esK6ZvKXUEjsSMkIcdLPLEuJddH/6cra5VNl
	 9bu2pxVE+a6tLZNKrXI+gTIFMhhvW1u9ajnQB2frMKo+DPLezbD7Ef9Fopxsy8B4O5
	 0DG5vb//CeGI+zoGCEsRSdSknJ/hpaPqq1FKe/SmONsvNcsqaDvnPVB2+xYe0Yoyt6
	 JjGZ+x1mbnublsV4YY+6EfzbxBqJh9373IO1hlaW8JwuvRU5CGrOPJu6AwcCjWVqF+
	 ZX1fkGYsme0BVUEmPKqQ6pzDSMBXE7fZhIij/lfKRgl7pd3ltiXGprtAwRZnPx79e+
	 J+Bvdvyy0I60Q==
Message-ID: <sashiko-outbox-240066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] KEYS: Fix credential handling in lookup_user_key()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261129214115.3043489-1-jarkko@kernel.org>
References: <20261129214115.3043489-1-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 21:51:36 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129214115.3043=
489-1-jarkko@kernel.org
