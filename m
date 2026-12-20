Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790442;
	b=2iLG3AR9z/lvrjY34DGh8lAYdBxJfaWXBfMv91R+tst28IFNN4TKcfOxVFCCHykc8BTk
	 Fht9HSWiooL3KFPcY4592/YLF6cdNwoh7V4awYwkKqmXc12L3T5u32ld9iNcpmK6fVnVG
	 /frX5xjX8p2Xpe0lB2PakCkoBcK3NKAvllWR+qOfs5kvfMEfjU7Qa+MatZED/z50/AWGF
	 YTElVfloFB9Cp633l6Gm6H+EIhIIV0qk4a4jrDIz85TIjO4aNQnOTxI31dl++XOB3cNGm
	 Z1PyKnzKgKw4uCPl/Bjm9goLUdHzpgyBy8n8nXFRoMfszoRhbsRyk3txOyioX5Xvgtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790442;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7WpcfdjeeyfrR1I+/wA55GjxudwFijHRqepUwflfd7w=;
	b=BOgTxe2w2LT2KfoUpgwaW6vq+gUidlSnH97DOMPdp+65SETdQoyU8wpppadjx7FCk5fk
	 r6OAiWbU8YawJBP404aoGyM0ptZgwU8CC+vaREqZxvFT1qFImMvTbO4UXG8atF2PFHklA
	 EMcSLTKGNJHb7l9fJHQiWGakpkJUetLeEYkwpaz5yLAvF2oyMjoUpo17y5Cb1qUD5Q004
	 CxHhDuwVgRO7qDUJGFZcABt0B6WYf72I6cULA275bhCzkOISt4M6JlJjV9DEhHWYfm5Zr
	 jWdwBay9HXOGBTlLckAqnpIYA1SKimdrwjDwVA9VU7lx+t01TeBqdKtBySzLd3XGNLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BS2d6iZT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637A1606A334
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 18:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BS2d6iZT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29B361F000DA
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 18:14:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797790442;
	bh=7WpcfdjeeyfrR1I+/wA55GjxudwFijHRqepUwflfd7w=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=BS2d6iZTMj64eylP4TqhRIlCeiSrTPEE6ksOQ2qRZB2rqOpiB2v9QP8e+YxRBbSYl
	 S8zD0Uuf2ZVtrn+53x7AU6D7WUnUWowRaU5E6cFklURW074CjVv/9wq55WoK2cWC6w
	 ogWw/zFy5TQJjjkgJ9zF94dO4hvsdamSjR047s4mcZmFVHXIKi0kJbwrhde3kl8zSk
	 ufU3i2mN4PLpW0DF8t/49qHTZe4KC3qDnvs6UFIYoPkePwbTxuaYC5/HMzGVDKi2tz
	 p8tbuoGOIe8rARF+8Yp8ovP3O1PRN2RkNa7DnuP/s11lXVJqkHsnyshf2a5TBcc7B4
	 utiW9/YWEnKAw==
Message-ID: <sashiko-outbox-280603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 0/9] Extend PKWM to support user-created wrapping
 keys
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261220175139.503636-1-ssrish@linux.ibm.com>
References: <20261220175139.503636-1-ssrish@linux.ibm.com>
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
Date: Sun, 20 Dec 2026 18:14:01 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-6 and 8: no issues found.
- Patch 7 ("pseries/plpks: add HCALLs for PKWM wrapping key life..."): 6
  potential issues (2 Medium, 4 Low)
- Patch 9 ("pseries/plpks: expose PKWM wrapping key management t..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 7 and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220175139.5036=
36-1-ssrish@linux.ibm.com
