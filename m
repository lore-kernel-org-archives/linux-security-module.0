Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418176;
	b=yl0UyOTmYfLuk9hLepp2LSia+g8RoCCPnJg3hbdd1l7s5Xg94mkDyPnWaws8kwoMWb8Y
	 EF5ely5x+GsNGGWLjYzVvRENLc6ogKRZ2SkvmAsY2cDooGvmMmQnWecN74w847HyySZte
	 ExiwZJ2DLkLnncjfespzUL354MGf3Oje1hZ8VV8nI+0a0HEAoSXlIpMF67K5HO2XINZco
	 NgygExr9O7q9Rf3S9UMuqCEXVDlKDQ5qDQNAgd9ANCjGBcMtUkP9pkog50E8PhgKnF0Es
	 Gxwk9Ktkb8gTOQgWliaqaVbcyn469/ZOxtK2AnaWCBGcKZOdXRUdXGngUPodSyxSaFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418176;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rJFOioLP5b8FmSer7W514AbYYhqZwYszh9eXQjhn4Js=;
	b=3M5vgPevzlQsStJAFJCLE3ngGJOTMkZ384jQV78Ou549lvLGJ8RnLBj5MbR5pM0C5xyy
	 Z+MWwSSarhTDxQbT0/ZlKRkTNYsQWcpfy0+IdQiFWYdqy1qCy6tmCMPhYtuxFrCksNtLt
	 mzT9SoMLBDrC5fWAls6lYNQbJXMOy+G5uBUszTuG8ibHRKO50oK6AvAsRrgh0ipw3Um5L
	 tx4o1Th+V4NcM21iuKV3yaJ23fDiGGCn44DASAi9v+7+I5wpCdHpO5ShEjHJ/x5sP44HY
	 sjDBzqwwrpfnhvCS2a9JoZJ9paXze96i9gFskRBX1QiBAT3g3ICGavuRIHbCom9b4cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nQoct/Vl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD84606A31F
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 10:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nQoct/Vl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E952E1F01562
	for <linux-security-module@vger.kernel.org>; Wed, 16 Dec 2026 10:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418176;
	bh=rJFOioLP5b8FmSer7W514AbYYhqZwYszh9eXQjhn4Js=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=nQoct/VlJi1hmqGmneAMW4nOOwXU6l0TVP9qXCLmf/ASi5qVWFVUNMmlisB2xeuKD
	 E6ww/uh/PI1TUfWo6Q55PcxglEcFvf2LVmVpI0M/xvAUuCzgoxhAff2Y/SMBQvyWL1
	 AoSi+D+ZHTZPh7dBztIWNfUvhXlvsvnUC55ZTo3zB3GV1tt3tcDiYoRJXiGZxJoD8w
	 RyZnyIgcN80Y4HmSKl8sJODy6RapS1CM0c9KEe5Lj95p5MVhayduF6sKc5LATjHTpU
	 L49UCDquoq5YeGeFakgJW/qpFE6E6/LOvbOIpnhJgLDjajtXty3oq0iCU7w8iuM0rw
	 Rp0u3UH7ti+Ag==
Message-ID: <sashiko-outbox-272796@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/2] landlock: Document the threat model
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261216104457.377718-1-mic@digikod.net>
References: <20261216104457.377718-1-mic@digikod.net>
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
Date: Wed, 16 Dec 2026 10:49:35 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216104457.3777=
18-1-mic@digikod.net
