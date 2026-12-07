Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676404;
	b=QbxGzSmykzlra+SxEBCZkI/+XClmV4MpXU5mi5j6cGZJOfXFUQj69zC9qkYZNfsnO8TI
	 9wDXd0Lv36CD3GmyWQ7YD3t4hyW0Yhwi5NbE2iFV1TMYpdwYgRL9xs6tl4PNoiAndYi8q
	 jGidxOvd6Gaf2JplqmcoHuA7L3355oomV5sT2+C/DEwdN+V5JJvhUNbmAPTCDrBfmlpV3
	 3SCRBuYyUhMX2iyRxWcPW+DpX+YZdizI16F4R/a7rP31B6lG3TsWEinvfbKXvFm2zoYxW
	 Fwl0PJkyaDVBM853th3lpUg7NeSqvMdjH9T+adEi6Sn3JyUgWoDQnz7ns8FJl6i1mgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fRrpQTzYeCpDQkj2sN8hXLDKhhrGAf8+yHODhHPFFKE=;
	b=gCpAynsgOCnrYHYq+20Jgi/AGlb3zOcLhN8Ssr4+22XU4AxMcBYcC8WQwDHramDE4IgF
	 eBsjXwQipW5BTQhOKE3rUU0wjb/gVZs+Z2RbfBdtk8kvjZnd+d54Al73CbIuyXFS2K91u
	 g6FeUpmclR8wc1LML4T3QqEmG/q67IvTb8TTqYnR8/sj1e8upvlilTLsr/ll87tfjgCDe
	 6xoO7WmktsP2e1eDqT1ehtaqW9+5QWL7YZYb7VrLYsoFXpFituwK1p7xGu8zpfJF/g+uF
	 ac2caeHtPRJiw+7tspoERVmp4RIQxvuzKPEtANGTxbtYULB4oqOCxrmYICbty4iznLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OswK+2xA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EFFE606A31C
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 20:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OswK+2xA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B91351F0093B
	for <linux-security-module@vger.kernel.org>; Mon,  7 Dec 2026 20:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676403;
	bh=fRrpQTzYeCpDQkj2sN8hXLDKhhrGAf8+yHODhHPFFKE=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=OswK+2xAGdnyPc7/aNxYCE4qLEw7JLTYiiVf+N8vS1c969Vi0EXxt2cjeBPla1NgL
	 guwK5Jhj8txiT0ckhG65v9+GC0sX2lEBuEMjK3+Yb6wGE2kuvm0hbCnqa1qtCJAaOp
	 CxuWopTXo+qIhrWFAgLRpfESxhdEt+SAxQpIkaA7yRFtXUWlmu4Cmdk0oPAwqJOhVz
	 A9xLGO+KMTLqgKFDbGZVZJBWv4hw9BinJLywuV2wtbVwmKVW4aKo0+FT6b8B3GrLKq
	 uRXnzSN7qwPA49XqjneAi0DwB7LnGdUqEft3lyHotO6XcGfURnLQv6VMHB+HFuZbnE
	 t5FQVOECWE17Q==
Message-ID: <sashiko-outbox-255060@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] landlock: Document the threat model
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261207202349.2805999-1-mic@digikod.net>
References: <20261207202349.2805999-1-mic@digikod.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:46:43 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207202349.2805=
999-1-mic@digikod.net
