Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532048;
	b=1q+iw30THxTany/QfGrCTKWQbQesi/zWBcz7F7bImwU3yhCkNQd6n6IyIIrvOtAoRKx6
	 F78ALlU9NXHy5Gumo7xPMWNVQHLSi6uYJ24XIwB/l7UqVCQjy54cVr//8UMhAwLPy0Qc0
	 l/LmBFwsn/GP2IxF/VSLkUoXHZCc8im/A6ymA+dvZsKmPXV4LPtRAJ5+zuiN2wNCLtG0Q
	 OO1CT5TMxCEzvPQoQH8rriPLIREjbhBv+pkkArQLPwO1Qp9q8tNiVOtudVtI6I6CGYjTd
	 m9Gqv8CS0sv+cEXpqoQBME0mcqVZBHLBco0YqA/Souz4v8ytcEAfgf3FVTmZmiaQF1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532048;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GQ0lxPzifj6mFf/USNr+AvArKMhfziuPa6deHd+qleo=;
	b=OoUjwpJWlxuDMUuRWf0ElNBFsyvA/RXA32Snjp7Pf5Bg8PNk5B24eE51iAa4VnfsNEL/
	 3dOKBVJaHJKEPbivzF+seqvaPlO7HDHxmWEE973r/vc6TdFN6X+gGs4Buz2RaAeRV+dgE
	 qSsNzr6qef4jBr0n18rXjR/G56WkfiH8AQyZQtzNDmwNVt5udqqdM3UuE64/26izG/evK
	 CRWISZSCztbvaKZ00WnKKarIozX26bmlns1bcN4Nq3eHn+mdqQ1NtGUlzdU1w52yGgtAl
	 1WaC+Wvv5IMZa/iEA2aGSy3NpRCzJeHsAGYdScsRIm48l1dyHkbDFe82RjBjPlR+kVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAH3TnAc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1377E606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAH3TnAc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65FA1F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532047;
	bh=GQ0lxPzifj6mFf/USNr+AvArKMhfziuPa6deHd+qleo=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=TAH3TnAcBzcOQdT7+hEn+6k+ZCjulslG6JNBP3jCPlAsq7c86jJtYaUHH4nQ7rjT0
	 dEjBBYpgCx3bpUcRxj5YFJ/cfnDkor5IDqy9lE5k7ckjeaT0qpa8+7ZV80nxq27NNV
	 FV5/c7x9WxHcDdZ8LSbdZA03q36E6tvJuBxbkOcxpxoSIcg5TlIR6e7SFhcxYoNbw1
	 5cGe610lO7wJqDS+U6WqkArlZkucyun/Mojh1tR3jdN0l8tLgpfnYwfy3kaJOdVhdu
	 UPYkgZ1rUUsDZNdrmlX4U9IFGxKSCniQCm5FKxPsAgLV1tkOaREqadNIOnhscALriA
	 HwCCMgc5l6B1Q==
Message-ID: <sashiko-outbox-275906@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 13/27] selftests/landlock: Fix memory leak in
 audit_init_filter_exe()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-13-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-13-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 18:27:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: missing Fixes tag for
  audit_init_filter_exe() leak fix
--

commit daae24bf392569e20ab3dfc69fbbb39890e31333
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Fix memory leak in audit_init_filter_exe()
>
> audit_init_filter_exe() does not free the buffer returned by realpath(3)
> when the path is too long.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This fixes a memory leak in audit_init_filter_exe() introduced when
tools/testing/selftests/landlock/audit.h was added.  Should this include:

  Fixes: 6a500b22971c ("selftests/landlock: Add tests for audit flags and d=
omain IDs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D13
