Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760449;
	b=tVP6Zlc1riaQXehtiOLxFa8r1TZHih1BKkcUvpX8NYuLaOKhtjmwBzgLFjWt0yzp/YTd
	 ErIIOvfgnwfmVb6n0IRrZv6Ow13CbUucREiTPcKw1dh6dbTuKb0s2pS3eBIYJ6pp5gmR1
	 /tvKRHsTkKY5Bm5V6/5q3NWSl5HETMOzb3hiu3DZ1dnuR7LmPPC1RAnE2h+0wgQD2RT5S
	 heZQ/2UJmYGXtS2p0UbHpOyxhcvptZsRW0wJF3X3kDkyLS87oLsu4owcf5114Jp/mqmZB
	 9yD5E51mi+VaWxJTmd8IoYR4nUaNfLR0ekHQrC7+QB2diAqPfjm1ZNRW4vrggpJCBQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760449;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j6L5L249dk7wrKSA3gZ1bhuSWvPEQreco1mWsFHIvkY=;
	b=PAh7CN3vySo4aV+39b88hig5HFTrmPoSheK01MXD/LtdWgHghz3Tgi07cn022PpO9Phc
	 Faoot2q3siCAy63rMdy8gI2Q5FJouZqkVCfHlEFoDm5ukHP7vu64nhPpm77U//zDaL2R4
	 16ZKnls8U6qBdydpQAKHat/TZkW62GExreExIdaA/f9J5z7+z66nNEWqOFnyqXN/Taq7A
	 u/gnhoacGM3lXZNvRNi9qM59JHHr2NOA5P3OopZCyvD2d/R6PKGJrEA0oq1N8wMNqQVLs
	 Yu6Ri8EP0vkBwXOA60rphdYxVpHmtIEdEDvW9VlA1b8pNoOjEOKPdg39ZchjPsWdhLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhQIZ39F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B170E606A31D
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 20:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhQIZ39F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3382A1F00936
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 20:07:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760449;
	bh=j6L5L249dk7wrKSA3gZ1bhuSWvPEQreco1mWsFHIvkY=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=XhQIZ39F48yt0YXC6LsZYgFrIJTrReqP94Bnn02uNXAep9a0f521KseHHN3sXlQs6
	 DGdXSDkjcqvBEQ75NJCzXRgJjexIN78zIExQbUiIKw2XSXnSnEIjr+gGnzS3S2CR6+
	 NSgBFSvjufRd3ri6lC48d62MGvaM/hMgvA8SjQWtkRUVb9VuJbNwc3bdjS28QoLiAj
	 LVudH7zU/ezbdA5mtJFAYb8rMI0X9WGaaVm4eqeOgRDyc393mYndoueUYK106ZcSzo
	 BPLDeGW1Rdlc3/OjY562j5iWGyHyZyUfY5RUyAyvIUKwe6E/Z/UrktiqB6Dulg0DwH
	 FJ16yvzP5uyGg==
Message-ID: <sashiko-outbox-257384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cred: annotate struct group_info with __counted_by
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261208-cred-group-info-counted-by-v1-1-11163d3c0bde@cressey.dev>
References: <20261208-cred-group-info-counted-by-v1-1-11163d3c0bde@cressey.dev>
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
Date: Tue, 08 Dec 2026 20:07:28 +0000

> groups_alloc() allocates gid[] with gidsetsize elements and stores the
> same number in ngroups. The static instance, init_groups, has no
> elements and a count of zero. Annotate gid[] with __counted_by(ngroups)
> so that CONFIG_UBSAN_BOUNDS can check indexes into the array at run
> time.
>=20
> Signed-off-by: Ben Cressey <ben@cressey.dev>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-cred-group=
-info-counted-by-v1-1-11163d3c0bde@cressey.dev?part=3D1
