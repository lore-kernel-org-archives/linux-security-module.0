Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734262;
	b=hxs+cSg2THPMR1A0tdpHa8XqaHwln5McxtAVJ7jKCGJREEHUqkUw5hq48fI9LqeJ0tX+
	 4CvLM7xKp2cedxSSSkoeMyUDj81wIyvxnvmb3POdI3cNV6xy7gyJpV9ocLsLINjvWG8ti
	 3MLiEOUm9NkmzCElNp1dabL2EWN1Gp0eqN0q1Gfs5hZAxQ+zXyB8x/GmwrE69W79WvgkM
	 Q2rskKnj8jEuZSRQ3oH1vjxNb8djJTAYwgx3BHE2QajcsNcu4aTuH41FwLQKwYZ6v7EG4
	 RnHC7kEU2bk7Dt/7s034A/AeTCnI4i4ZArL4Q7eZHB3acQJ1i/dt3Cglu4IIE2+mCjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734262;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bv1qQS0ez32gVdj1oKCzuYtk1AdAK939d8ptjS6UmTI=;
	b=1dI/Ic0DpDMLpPK00GlvLJi5FwBamoHc81aJowDlu7FhV+tXllQHdzX9P2Xw+npEn5lz
	 eMIUmLXzi4Vw5p/vRKiaPgJN1qDIoUhuQ2//at8kqGQ6I2/oPvWXKNP9JzFtqXIQOOg/a
	 9CkVWFctccnO9L5+7IjQAPAWzjLXhmCa0UjIHu1KAJbZJFfHPaC5nZriLJ8FqKyReF48X
	 ZCutnHSHamnyWhRhsgSOW74vhb1fDKoXeKfh7RukkqMKucEaq5Mo41QdQF09ezxpT4n21
	 owqZRImrjMBWLS764xCJ08YFpjjTfNQu/iV6VKhoJwUvYA+R6FJZZDdHXHMCvwc5Gkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPtRwBdr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4C7606A31D
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 12:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPtRwBdr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DA201F0092B
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 12:51:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734262;
	bh=Bv1qQS0ez32gVdj1oKCzuYtk1AdAK939d8ptjS6UmTI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RPtRwBdrBiI+c0am5zzesHpnJE6UKB7aqfdctK58NJhDOxAvLBkC32YOeyAcyRZa6
	 XZAakTORGKnmEvaWpWjY4LNX0oZrfynOdB/uIDgLB9WZpDjwoWOjBOsJaSEzIVJLo/
	 LnXA3wJuT2THruyXU4mabtsifsZZdYv9XCJZ8aZEpnc4fywYXAKArdorH0n3Mwdrry
	 x9N/AEyQzXshO7/cw37L+PR+d78YKDe2TjZ/rduBiL2NQb4MVWW4rDR2cDJWRsGVc7
	 5k1fzFNwiOcPiLaoL2UG3+b9tCUWU3kKUBk1V0joEO/ouA5Tpny+XoZIeThHrog8iw
	 fEMPzNdOG8rmg==
Message-ID: <sashiko-outbox-256532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/4] landlock: serialize TSYNC without
 exec_update_lock
Reply-To: sashiko-reviews@lists.linux.dev
To: linux-security-module@vger.kernel.org
In-Reply-To: <20261208-work-landlock-tsync-v3-0-1ae3f5699eff@kernel.org>
References: <20261208-work-landlock-tsync-v3-0-1ae3f5699eff@kernel.org>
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
Date: Tue, 08 Dec 2026 12:51:01 +0000

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-work-landl=
ock-tsync-v3-0-1ae3f5699eff@kernel.org
