Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182575;
	b=5nPvgCst3HajAY5XMAvrxCxQv0J80yc6EfdgEGtFdHDOq/XAihq/yUsOKjRLcU5ycV1M
	 WgHKW5BRxrw/HShL1Y+LJhDlumBtli8HUBWAQ41Tm2xQnbYo+sIEqSOn0yLqMEV3VSBUq
	 JUlVm1Hv6AKmy7vSgJfKe+qvkwgxLM8PYaI7ut8t1XpkRw2gRVHz3764mPnpJy/2rS/8P
	 xBOBmwXYXpoZY20nn1AYP6wiJqUMzWtGiwGMQoVa+3Sxuv+5AyCRMuBpxsr5fU1pQ9jAi
	 VQdhESlhbQpcBPttvhHuIOuRpD9fIARoQwbyEAnyTuUReHh0uwBdy7Djmdg30UOZkpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182575;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=TEhnynePEOlozClTGbldsnN8AkINInASxOvi2iFn14c=;
	b=kDr/TmUI8j870n01jQLMOtlSTQftRQqcEb+XwlLmn0ceC0kYgBkg+SZvh5R2/qZ6O5gS
	 PXX7I8IaWvSzLVJ/Ooadi+dWPYM9jHMQl4IrL8TXU3X5sE3d85LF3agf3qSjJfeMvRQvS
	 /wgJYpR9FQb+xobDoOucWxFVX5TCWDMWntjY0Iiy4DF2xUdh20DN+6UypQyOljXa+YAXf
	 byl8PRZepAKmg20IzEhnew4Zuv5Xty8nHJH1BGdWth+A/Bd386PI2NZD/AZ7n8dNdgpYm
	 vD7VxzYT1ttLxHoMWAT68uuPNXOtDLDbmuD/s+mmfHlBAqSz66MC//qBCPZswDn6HRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3DohjXp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A8F606A325
	for <linux-security-module@vger.kernel.org>; Wed,  2 Dec 2026 03:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3DohjXp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C512C1F0089F
	for <linux-security-module@vger.kernel.org>; Wed,  2 Dec 2026 03:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796182574;
	bh=TEhnynePEOlozClTGbldsnN8AkINInASxOvi2iFn14c=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=j3DohjXpkVCmHA/K6/Za9i2zCbwDmdCPFdTgP0umLA7VYVN7uV3n0Cdz0Y+3JBdfQ
	 7nd63MSVrWKhco1jww9olxbVOE6xqmfWV4UDsZ7WUP3+cYzMEI57U+cGANGMof5Fue
	 qN0ixwkqIxPlXbb8W1d66q8mmXi9cLJZX6hK7zc9eoM4uCyexKQlRZswtwazNHT1hs
	 c6d2K/31TMl9HtEv8XyJGZLXX3ZlXz1nDh9lLZLpZQTic88wbCxjugN2ei7iagpGs/
	 RUT/iu3VkD2jCzThG6Pb3r5N8RYBrNl6KqR8HhnzLcsGuWVKgD1Z9WXBJP1E7eLcxq
	 YrVyKBb6wJGeA==
Message-ID: <sashiko-outbox-244790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 0/5] RDMA: Prepare for boot-time page size
 selection on arm64
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261202032044.1705331-1-ericcurtin17@gmail.com>
References: <20261202032044.1705331-1-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 03:36:13 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patch 1: no issues found.
- Patch 2 ("RDMA/mlx5: Use PAGE_SIZE_MIN/MAX in build-time page..."): 3
  potential issues (2 High, 1 Low)
- Patch 3 ("RDMA/hns: Size the doorbell bitmaps for PAGE_SIZE_MAX"): 1
  potential issue (1 High)
- Patch 4 ("RDMA/efa: Check EFA_CHUNK_PAYLOAD_SIZE against PAGE_..."): 1
  potential issue (1 High)
- Patch 5 ("RDMA: Avoid compile-time PAGE_SIZE in FRMR pools, IP..."): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 2-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202032044.1705=
331-1-ericcurtin17@gmail.com
