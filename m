Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857739;
	b=eFqm9MzXj9cTP82VPzDh4/MOBAqRagRcU2g9L8JWFK5/p9fEbYsjvE5853AzrO2KD6xy
	 hWA70Oh7jLQ+wuQ3aO1l+xThGnNCMIucKHpURNIEAf22JuGyIbqb3ZAIwx1HGOYi4yF3S
	 EI7zf8Ga/P3ck9pR3LkpcGPiXUQbyuE3yDYvvLACPDUcNyv8FkMoKrG+JJNo5Pk/rShmU
	 XjxaI6RQQO3izP2UJ7Aqm/eeJVl+5C1dpyYrhUV3BW3PGMt6OSlhSZL3lVC40lWm0KOV1
	 2gAyMqIQBbUt9aBRnZ+awIVhe9C1tTq2aKbCxHIzLd9kXFGVgoi7+l+VwKR0y7DO8Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FrE6glOyqFcDLGZmT4dDAGphyJhWRYayUYr48MLOb0s=;
	b=eIhKnm2MgL9U4Y8Y7JcNZgEfMG/YVblQafglaTqbuq/2q8Hx/SXJ5GXfK3R2eEagUlaB
	 OYMQL1ZEf4PIttEDBc66oCNmTEPjecy1Kin+mQuC8WFJUchB6GvMvXQyvvCAXXpe+QRhg
	 NjwZzBg1MuJQv/JEepN/XnxTi23ZadkfbWCusXmDkcb+7a1KMgUW61UPjSLttTeZNQxHw
	 OoNEQnLQ/ktUQgSzXIdNKyxUZYzBPCKMimM4+oFnLYa1Tqn8+X7VZj3lvFZw17eP3/Rlu
	 mwQhvqawNMUlb92aXPx5r0RjdH/GbNxWMtwp7e1ePi1OAKs7GsBzd6m7a+fWDZa5ctA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwy27ykL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48DC606A31A
	for <linux-security-module@vger.kernel.org>; Wed,  9 Dec 2026 23:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwy27ykL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 996021F0092B
	for <linux-security-module@vger.kernel.org>; Wed,  9 Dec 2026 23:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796857739;
	bh=FrE6glOyqFcDLGZmT4dDAGphyJhWRYayUYr48MLOb0s=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=kwy27ykLiV+IhWtr3l89kzLkCyaHICG1FcJgzXqo1RbEdnjyTwPb/W8/VWxOEfMD2
	 km1B1NOFG65bVTrvmwhdEKy7LD16XhQ8wfkS+nVKfJ4BWzqzLtrvM6DsS6edv6sYaV
	 OokWH45t7rVuogSV9WMqcG0roFd3LWSHRvZLwmlMB2yS9yEP+j22/QMSOmd/wBFboX
	 h2WB9X36YWcPBUlcXWSkkKtj3aCdHD4MV0kmn9LhKX9rO/noPgaAE61AZI4IkwWspN
	 vCNu3qwfrulr0Jz9ZeCmAgx9VKsODlIh603+jB3wCJsolMfZNUndhOTaV/wjZJYNdI
	 JSrq8+H2CDzBg==
Message-ID: <sashiko-outbox-259851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] KEYS: Refuse two keyring cycles that are never
 freed
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
References: <7ddda417-d788-418b-bdce-b36940c772c8@mid.andrii.net>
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
Date: Wed, 09 Dec 2026 23:08:59 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/7ddda417-d788-418b-=
bdce-b36940c772c8@mid.andrii.net
