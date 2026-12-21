Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877908;
	b=Q07Ou6uqvSwPZhzW44r31c2MAx49GI0ndAPI1r/4qHFFTukKPyYcYt4H6rgmPFmiDRLH
	 v7e/Vhl3BlJjSQ2gtVeKNQ7EMEmqBCpKMOf5uHvLCaNQjs1ZVDTFWi7X3BZiVY2E4bg+z
	 SNkLQYv+j57ZY+Oc6KFPBDL0PnAmjy0hSOY1F4Ojbz4Q/FqjssbbQrA5Mp0Stk6dzTAdn
	 XTW0nMDFddzRfNMCYsSXeG7o+e1pw/je/FFcmYxLyLEHZZ8QsOCKqduvtQLrUfQqAKlKo
	 NWvj0TpLxTlMK09sZFjcSEpQJ/oaZyaDfHk2FHfmAPPZVK2PE4CX4jOEb02b+0MzuvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877908;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dcm4XxEtKuMalE/fcqh+VwEuvWQSZPe8MRHTMQliNFY=;
	b=gMbfBDJm5rWLpnXn3h26koOUULzPG4BvqsK86yHGA0kt1yq9idkF2mZXdmhGZ6HdItsq
	 wCE07D7SqXWbMVxk85+mnWkmW9urwJNMf4FBxKEF6LaDjCwxMKXp3Jx5DWE+WO/+iFx9c
	 ZSmpk5vuz4YkjNEVfyoojVs8Kpb3Am0QrNw4WWxC2qnrD0NlLmlACloADcf9Q67b1Q54z
	 fyRidT6tbqXDKpfmojtPJN4+94kiMqveSho3ul3bOVHZTiJagifJtX1yv3i2BADQahvGE
	 eOC8ABRZDoHp6LEBrzwBzGd5LwBQ1sXZ1eFDMkRAT+/LrIaFevw79Ae01TfrAq3b3Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pqv5qHUm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28387606A6A1
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 18:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pqv5qHUm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2C431F000D9
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 18:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877907;
	bh=dcm4XxEtKuMalE/fcqh+VwEuvWQSZPe8MRHTMQliNFY=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Pqv5qHUmOMi0UOtWSfzHDR6/HNUVu8bA8WZTSVIQAHl5kez4dV7IIsVm3IjSNNiHZ
	 rk2HmVJ/Vms9Qixgw8XSwJUhhG4zQbOOx3GpMbHkGiOisrvkNv8CIgj/CwpeqzVaHF
	 HGVCg4qvbJKnDFxpKCChtuArfgnQPRF/Fh6ulCSsGwMW+l3UbZJvZ0XKYBBDSgF0Dw
	 +6qI7Abte3uhx9XfIb4FSng0XSOJwmqwHnKW8yLx9p5mOaT1mvTFki77kEHUBrXHyK
	 +f6dStdA/AjxeBFSCD0O0SActikH11Y2DQsTGDRLT0WNOnkkaz/mAVxYnv6H/p+Cli
	 u7nmOewiJ9Xog==
Message-ID: <sashiko-outbox-282453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] apparmor: Fix the return value in
 split_token_from_name() kernel-doc
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261221171316.1184659-488-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-488-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:31:47 +0000

> From: Karl Mehltretter <kmehltretter@gmail.com>
>=20
> [ Upstream commit fcd621debff51f09cc665e1063a6025d7c1bfd48 ]
>=20
> split_token_from_name() returns ERR_PTR(-EINVAL) for malformed input,
> but its kernel-doc describes NULL as the failure result. NULL is instead
> a successful result when the name following the token is empty.
>=20
> Document all three results: the name, NULL for an empty name, and an
> error pointer for malformed input.
>=20
> Assisted-by: LLM
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
> Signed-off-by: John Johansen <john.johansen@canonical.com>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-488-sashal@kernel.org?part=3D1
