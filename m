Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326458;
	b=zZY2Bpy7bMPH5BxzivBthXGKKWs41J4xm81HvzvpDyPF0i6s4wcyafIUSP+JMhg6dUjH
	 0qHfhdX/Lwrd+ZWCqEChAUfZ4PJcuO9IN3n8dpv01jw4+S/JqXbyxrT1jYRglxQsE3lbL
	 OiNNF3fJJLMWgUTMPyN7OFZz+jaYhkGEhi+snX/Bkfz7PKuU5QWMtY5kcRputMinFIy4X
	 DtKjc8WVN97IbydM9sQqUZiC6wuoru3/rEaA4v+s9hXTlkukxiFluHJBXzOJS5DMzK4Jg
	 egwkU7tJVSJdziX7C3h155g4zshUOWa6cb3NTsw29D99zjtAkNOOZwZoBr7jzRBUXVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326458;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wt8NvR7YpLXRpL3GaIY0SdiOolFgm4ywC/vIWJ9NIk4=;
	b=b8TmInQjYM5Qrx38jhmmKyInJh0ZLrfv05UkbmU9RVm9rZ08KbRnsXZ5R7NM+28aZILe
	 2UDlHbH7hNb9oX40u6K1Muq8029bDHlEm8glhdtx5PSRKRH2N/G+vOWMGJo5TWcLP8+Ua
	 CNdyPMD1Y8cxCR1xUfYMRbYPNjUTdi30v+zKXxMOZho+wNZ4QJ8TsTje1mWDbiY6WRchu
	 8h8Eo7Pqgke1lpYpFwJkjhumdBpFtKOIYvB8MQTA8AgTxy1SP8wr2E4ANiM1XiJfkTm+E
	 1P5gWsLwxUh4YiGI/vh17bJH5xQU6SecIsBEGiE7Om7vlrubIkqMKR3DVS0IwY0vf3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSZzWqox;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6292C606A31D
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 09:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSZzWqox
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EFEE1F01564
	for <linux-security-module@vger.kernel.org>; Tue, 15 Dec 2026 09:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326458;
	bh=wt8NvR7YpLXRpL3GaIY0SdiOolFgm4ywC/vIWJ9NIk4=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=SSZzWqoxrHQIsnZt4Vuy0Tp9Q6ZhV2ra+hpNd8qky1p/SHFvY3EtGBGGOomnPVpXO
	 UC9uonKXRMM8naOJHAV4sjJTMkWLyk3lyiYNLT8lm9p0k24BVvmfZKpXYr9agsSQ55
	 /4kx4zU3Q97OpjfQG03PRK99Gz9dzAdy4QAZHjCPaJOcV+3+AoZ7TXz6z1Vzf1YoDf
	 4iGIZMi8MoBPC7myzvviJ/8mblwkdp+HLhDz2hyl4nIWDxx0kMMecYiEp/6yNqX/Hl
	 4Ey7d2Aamv0f4RVpj/Lnd+peJlFZuydLQaugPPJNQiim/FQPQvRXMTjhO+zASC97rW
	 +bQXjXNfpSAcw==
Message-ID: <sashiko-outbox-270293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/9] Extend PKWM to support user-created wrapping
 keys
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261215084516.445037-1-ssrish@linux.ibm.com>
References: <20261215084516.445037-1-ssrish@linux.ibm.com>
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
Date: Tue, 15 Dec 2026 09:20:57 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-6: no issues found.
- Patch 7 ("pseries/plpks: add HCALLs for PKWM wrapping key life..."): 8
  potential issues (2 Medium, 6 Low)
- Patch 8 ("keys/trusted_keys: enable PKWM wrapping key selectio..."): 1
  potential issue (1 Medium)
- Patch 9 ("pseries/plpks: expose PKWM wrapping key management t..."): 8
  potential issues (5 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 7-9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215084516.4450=
37-1-ssrish@linux.ibm.com
