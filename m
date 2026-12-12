Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086944;
	b=HE4nV5G40Pry/XHyG1jQBKao6RimeX35cYDJ4Cc4Eqa9zZlAVYYDAw8L5nYbeXPThlgW
	 QSi9cNh+MaW7hDJAxeOZZWoBWTRAzoCuu54+SNkTsKZwWEDcM4gyqEcCDDaJbhBGFuxy1
	 rHSdEyCuj0KjNeQ33nJTweQdKcXpo58OfkSgIci7jnPOQlkFzfIAINxufMYqyyxw1Q38s
	 Stt1VWzv/Eq7p8wiuCSdAhwZ7Yk2DVXDwi3zBmsK3L4y11t4k8ha8g4UdNBAM4jUYtKCs
	 C0aGaA21GryRW7a7HmQEohPVEwL6cGkU+RoLaV6WbQqFy96alrLF1PD1/kVZhw06bMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qYOPlvJ1gp3Rb9gypwq8uJksL0olHTS3b3pkTWKNkg0=;
	b=slyB6blvdbfDtwzZMbCePMp2jovs72IPRoeCbWuSsKjrr2iPr5LaCpkh/QyppgPKFg7y
	 j99fuoDT/tcTvgZIpU0sbf96OANyts2pIchHnwVA8zWfCaN1gwFINCuHaji1N4kQlJrFp
	 uhgZvTZ7QsgROna33u89qIQq33fKYJd60lVJtbzeebdDluSq8QbaEHGYyUS2yziHk+3yo
	 uBSJVTkwGKf4Chv9bqhuI/2ry2M/kNUkLtbaciPdyZVoRV0FY8q88TDobTL49/kOnLi21
	 qLxb1hP6fAtGntcdt0sJyQeJD9+kT6uVYWIUvBxZqAQWiUQYBk6dkBwZBdsY3XIKP8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojMV+U4d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2712B606A325
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 14:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojMV+U4d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECFC31F00936
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 14:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086944;
	bh=qYOPlvJ1gp3Rb9gypwq8uJksL0olHTS3b3pkTWKNkg0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=ojMV+U4d9aXIeUMBZyo75RTcsrBPswfoUYsoBXNXGAuO+9z/N2eBxP59/tOrFfS12
	 kypaBIh/G+7cqDrnUQCMlaJgSsV6lUBj3ZL1KcB6KgIxykAZqFSEh9dmLETvF4rrk0
	 Fe23D0g9lwPt2SAFh0VUzfQosS5H5ZWlfjBwTOJVGFv0pUp0TroXIQ7xEwSbp8L9FQ
	 yAQKb/qNVnCFhmZmXg7wuVVyPcWzVNbCfxX8bu/aN4Cw10tIDXZ7ggYVWChStWHrKE
	 d+mRGuHytRHLM8EsyRXB6GJ0GBvyp3XYEW4QiWUUsY7oQ5sJzwQYyO51Jn1Egb1Egt
	 wCulYWbNCGc9w==
Message-ID: <sashiko-outbox-265670@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 00/10] Deliver TLS session tags to
 upper-layer consumers (NFSD)
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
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
Date: Sat, 12 Dec 2026 14:49:03 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 2, 4, 7, and 8: no issues found.
- Patch 1 ("handshake: Add tags to "done" downcall"): 2 potential issues
  (1 Medium, 1 Low)
- Patch 3 ("lib: Add KUnit tests for the stringset data structure"): 1
  potential issue (1 Low)
- Patch 5 ("handshake: Pick up session tags passed during the DO..."): 1
  potential issue (1 Low)
- Patch 6 ("handshake: Add a kunit test for the completion gate"): 2
  potential issues (1 Medium, 1 Low)
- Patch 9 ("NFSD: Implement export tagging"): 2 potential issues (1
  Medium, 1 Low)
- Patch 10 ("NFSD: Add allow_tags to the netlink export interface"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, 5,
6, 9, and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-tls-sessio=
n-tags-v4-0-849356f6c73c@kernel.org
