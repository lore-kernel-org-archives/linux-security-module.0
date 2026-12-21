Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834587;
	b=QfSsRxWNba5VqpClg1wwqfkIWiqUicXgxs+yYjg01kBmNV78VUcT9el5n4APCj0kz32y
	 JglXoqSQlUBPGXcDx8K0Ie1OU/pu3M8Hm+zPmE6PpxeA1hF+IOVhbVFaMi3jP8g5PrhK3
	 hpdcF5yaGVDzUq0mc04MerBbaNR0f2LtP/SNZmgkB6L7X6FHYJ6RlS1HQMr2Gpb7w+hLd
	 mMNMsbE7Q6XOfNBawcTsvQFzfXJ+e+kaXq96Olv1TDbb/e/tPnRlaQs15c23JtN6ypT4r
	 8e3vRaw5mrAXNEdQ2bengkXFwtC8lnoJLz4djuaOdK5rK8h7RHnArZbg+4kHVUjW53g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834587;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=edMsgKsBdjt2QMpX+sK+FVnPEHwYe7q26l7zJ7SbFzI=;
	b=nlNmMD2sNV0A6kCBeFErT84xyzWM+uVflaUxXXT8xxwZnjI9WVnlZxYfzQXJn8SJX6Qz
	 VR0P9xc5K8n4lSf40P/I6t5jZoeROcTBQMjyJ2DblAw56j3ZFz6OueoEzfVHlPL3ev1L+
	 P25Gg/gYPYPZ2hoF2KP9vc+w39/ortaCGop+njURJrlzTeMeZI0uxjgVJPchK4AMlfKGl
	 Y/pPogB0ACVTs/LAQqKzkKkKPLShJ/ltoB5RqMxhWvkqDZQV6lFU1Y4VY4+YeW9xT7AUu
	 S51t6bux7KotW8lbrS59b9NOV64lbo17NbB2jgpDxYswu5+lrIqUTq5+Nwu25r0jWqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AUmBM//n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847F7606A31A
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 06:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUmBM//n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13FF91F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 06:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797834587;
	bh=edMsgKsBdjt2QMpX+sK+FVnPEHwYe7q26l7zJ7SbFzI=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=AUmBM//n2CqBPevgx1hys5sDGSJsHd5t31ImGdXXR9sMdW5wnOGfjwwhCARm39e9V
	 uCLBZkyGwhpiN5HNus/npwQTE4pKWTC8x39t6SDvOm0CCRG4kaMimU5SuNRNufm5KQ
	 VkzdmxWD7DvLdWpi9R0fn8S5mMu/G1knq5lpXUpW70yC9ca3d+/wQJLdi5vsn8FiAR
	 r4L3ogenXsMXjzkR8b/OmJAjINBb+qigW0OTOsWgHbGXx/fjh/0aHwrLlKD0b9bN6X
	 my4qmECCkaLP9NxQ3dVxjp9O6RSjAR3xUOyW9EBsD6r7TcDiEQZ1CB3kbbVUqE+5vk
	 U19LVk7MILDrA==
Message-ID: <sashiko-outbox-281022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] tpm: Unsorted collection of bug fixes
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221061422.2218551-1-jarkko@kernel.org>
References: <20261221061422.2218551-1-jarkko@kernel.org>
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
Date: Mon, 21 Dec 2026 06:29:46 +0000

Sashiko has reviewed this 7-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221061422.2218=
551-1-jarkko@kernel.org
