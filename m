Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529107;
	b=wdxHqQYG4nDeFShOxYGI1PNckkmb6onvF7em6XDF3guzeLd9YFKDD2faqVdeHXtXvkQ7
	 8CXAbgCBEof5irwmk2F7OKlzys9llJMoLSOUd1xS5mahixe3wMoDy1rPD8G5GxV2AYb7y
	 /Z11T6I+1yYOBoFZzqO9G2fdqaEhMuiAeu63YX21I9x+jr1mW+EsXvFFgC22/MvHOCc9i
	 yfLmjs+BEeOiW4Yl3f10CvTwpASgi3BJpQHlbTj5OL5gn+oww5lhEBXATd4d1CXJA/0BL
	 pq0Uv85ebMNq8PKDRcUlgv5WhofJtsZC46e/8W7+kA5vcHxCKAiztG+VXnbOJ7IBpAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LurYhtU+ycQwdkum2Vy0hMBj5ujkW+ceivOwdZ+ajy4=;
	b=oQNH5UMy2BFqGTZ2rj+8bE0iA6kRb8UNOeK3Vo9IXrZaWyjDMWJjKEEMmH6CAyTsBtXx
	 /iJZd0sc30JAFTTt8q47vn3eE3ZUAII5OmTTLcRxl0G16cm5eqQn7/ac21T19VzgT+THL
	 Y2knR8V4aVu8m1ADW34r7iiHknunxnoqMhmdefAXpBXEXcwm1mJU74XVEdvuHKDMmv5bd
	 ow4w8KcVrnnR5LMfGYFqV2T2B/prePs7d/71fyGCKIqmMycsqX6h9zw8e0QHVRsdVNjR6
	 5i760KObN0oytBfl9XfJ/OK3WnxApUwOUzngu5izhJn7qwAjd+iLqH3qx1K3VBT2ugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8ecJpxq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CAF8606A684
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8ecJpxq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAF8C1F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529106;
	bh=LurYhtU+ycQwdkum2Vy0hMBj5ujkW+ceivOwdZ+ajy4=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=N8ecJpxqrb9k8frrrg2HCc8nr0QfjrkWywlqFwtwJvE4zwio4mYv593v5b2EFAQjx
	 Irmlq6Qjl2I81+SiGLxb+v5m1hpLLG02m5Z0X9wg2P+B5mcpyFNj74EQSI8UileQ72
	 CSH0H3rIpw9X76q0N+rBelh83mJOU9e4kcXQTIXkf24A/rLAHTK75PVFpSwX7/YNPk
	 DGDK+iCnBhSB/qZDVGhG1y7XcOqXkmHKoBHQMYxqxrg4KigN0BqY0hxY7H0SAHCkNW
	 BgzZOtx46oITy7HYT3EkRZd0fB/5iZ+PJt3k+mVZ6eb0dRn0DROD9CBs8J/GuL6qV+
	 cMERy/5kjrWuw==
Message-ID: <sashiko-outbox-275795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/27] selftests/landlock: Zero-initialize the buffer
 in inconsistent_attr
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-4-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-4-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 17:38:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: missing Fixes trailer for
  inconsistent_attr() bug fix
--

commit 8d8727cde794fa7d5fb9a54d870b8c82d3986f16
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Zero-initialize the buffer in inconsistent_attr
>
> This buffer is passed to landlock_create_ruleset() a bit further down,
> expecting an ENOMSG error.  This is only guaranteed when the buffer is
> zero-initialized.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This looks like a bug fix for the uninitialized buffer in
inconsistent_attr().  Should this include:

  Fixes: e1199815b47b ("selftests/landlock: Add user space tests")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D4
