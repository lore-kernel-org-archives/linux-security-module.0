Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637719;
	b=KaPnY7aNYclSGAg2DBYSdrXT98+ALmHaAJdnK4ItDg8EMjiNEKLUkzUHta0EDgt3o2dQ
	 7e6LeJWYjN0JNlQbbZOc5SpNRXq/nq4DL4VfYa6+JAi484aXNN7L++EP73MA/CU/yKdsY
	 2KMXQ+Ss8OPCYxIk2VkdohH0fioAAssyLHReJpMXMRFYuAbAWLcGr/E8GCVHVyTaHXatG
	 jJW86/7T1QS/zlPJmDw0ghQquK0Qr8wUAiA4nV+lSyx4iGivOMF/7c+qqPVfqwFInfpe1
	 s0QJF2SrrJxT04Rf5z84HAq0umNhKwY7hxGDvbEwlal4MZxaxXtz6faJVRb0eN+kxHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637719;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mXpnMfUJ96vHCliN3aBq4UR1twUUgWyaBAuT2RfCLcY=;
	b=pyx8xTAa6Z9yfl6DW6s5nEwEzNWpaUQ7TBSJmRuOyOQ6YdiKbMf7Y0yu9RtzZ9RZoUXj
	 cGhjkSbOJ/leq6cc5NTM2gLW+D6IqV4EtEztS67iTsUtpelWjinfXZWEZxGOuJhtPB79G
	 wJCt1680f8ysXP071fXced9IpH6GU5qvRoli9TAlXjMOQoREpy8yGPUQGqhzfPZ74Lgsu
	 HCc/jC33Iq2V8iHNVN8l+8h6kSrRC1zdQWovqkNOTa64mskFqrNAK1H4Jbm1LLK5joquP
	 Rjg+1Oktykcx/1KcYkwo8Bu/6FgNn/8MJTi8DvCDP03Ur2L1CEdh7eOJ4xkQZ3DQ/Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M+P/CxZB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48E1606A31F
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 13:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+P/CxZB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A1F21F000D9
	for <linux-security-module@vger.kernel.org>; Wed, 30 Dec 2026 13:35:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798637719;
	bh=mXpnMfUJ96vHCliN3aBq4UR1twUUgWyaBAuT2RfCLcY=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=M+P/CxZBlbXL6E9c72PGgmRybYR/518Gw+koiuUtaSRV7NEyRKJCSJxDMciCuqjgc
	 hgQ2d9iRDOpPM0pDJd978vSjV0z9JtBaw1fbf3FTIxDqlPlrtNy/B1fWsg8dj7tWMk
	 AHMGFwxuHuDlnXTtvQov5O8LQJv1ba08fqZpVXgqiCvpdOjYWA6G7C/Az7R9wohMe8
	 SF8Gw8NKyd13YSgzw2EEy9tNAY+ck5pVyF034tf5Gu6JuhZCgc47tqoqx2KSG+KkJn
	 dpU4rMFVWgFcLXlGzyPn96XOmnGuDUGLC3aO1FGihe+5bdWKMgtUeGOZwD8v/Zesai
	 /EQEIMqeLs3fQ==
Message-ID: <sashiko-outbox-292862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] KEYS: limit the work done by nested keyring
 searches
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261230131743.1916-1-ihopenre@gmail.com>
References: <20261230131743.1916-1-ihopenre@gmail.com>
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
Date: Wed, 30 Dec 2026 13:35:18 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("KEYS: limit the total search work while listing /pro..."): 3
  potential issues (1 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230131743.1916=
-1-ihopenre@gmail.com
