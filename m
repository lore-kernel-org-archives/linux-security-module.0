Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532389;
	b=U4bJsEsFMacEIrc70wIkCsS5RId87ewjZr0Yf5I3O8O2QXf+w/svoS2otp8X9G0IPENY
	 /k1f6qeYNsxDP/dPJdtoxJbB6Gv/QaNL8a2qIvxl9xX8YgzIpt04C0LZZeUTwujSQrHaM
	 AKVS9n/mPXdOAhE05Ay2LHYBxomRuqQT3gb4XevdiMw1kzcbUtTpndTBQBngiBrISyEMG
	 lvxE1VlwNqd+hrhspioprBZY2ZW93uRiXuYGm/kOb0WFiNg9SA+bns+Z80y1B8jpjr9l2
	 aZlfEmW4D7NvLedgZsxsYfmUPuW3n7nW+eMaAgLN/W/Uc1TcJ+ySrTPr7HOp6IJOdqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532389;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9o+juflVKNFgV4Ui6nq8MUeJFmvg7GtYhvheLk+xnbk=;
	b=jQjxdd4X1f/e822zOSWPTRfEbeAsgtYWFcXH7sFo1gGxIBFo7We2xS8pfJ1qukmem4EQ
	 TbiYziI4/GQ8Jb4GM3yg4Q8jQ1KRGVidrwNscW2roJpqdJloW/mZkCenje1p+scgANvbz
	 uuo2TXJxAZhDH/Il1gttL7DNV7L0iFnyfVgtn+9wUOK+DI9L0QOloJrq/Wx/rWqIausrB
	 OXlaL7z9mFGyp2syAqOvV6y5OffOdcvo5wCQ1LdUsAFouVMubglglLse9Lcx3Mr+Izr6t
	 zmmVZ3AW20/GFgRnnCh3Mvlq8hzQU3bHCRnAVATlQzZFJqTNLo33wVRkoHI+6dvIwHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ra9SBeP6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2568C606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ra9SBeP6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6041F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 18:33:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532388;
	bh=9o+juflVKNFgV4Ui6nq8MUeJFmvg7GtYhvheLk+xnbk=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=Ra9SBeP63E5m5pvULH1GzL95bs+PSS16prnqz0tODAPlWz3mywD/NxpBy+mPrqebn
	 AI7roZF/Oj1xbdsvyBsI//VkkAa8RY2yQjP2qHGSXPcoLeH10H6ByRN2Z/PXIyOmdZ
	 gQFnpwrlI1bCOLruVIUlPnX4d8reavXodzFDYFz9C+G5Qp05shDdKI4bbXFV13ZIXA
	 4lsDG4ciczgqywbIMJf8N5eWri6pICDg9U4247gomatfdeOmEFTEhu38EXFztFBTdD
	 Qi0BwZDyQNFW8K6fO3Qytb29/BtrTU/RG9d0mb9bcM/uASUcpwULwvUn1lDRfCL+KE
	 +G9yVdFukia0A==
Message-ID: <sashiko-outbox-275923@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/27] selftests/landlock: Make audit_message large
 enough for any exe filter
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-14-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-14-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 18:33:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: missing Fixes trailer for audit_message
  overflow fix
--

commit 4a4e691997fcaa6ff1bfe4d6dced5e2bd73b5edb
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Make audit_message large enough for any exe filter
>
> audit_filter_exe() copies the filtered executable path after the
> audit_rule_data header in struct audit_message.  The message buffer was
> sized as PATH_MAX + 200 bytes with received records in mind, but
> struct audit_rule_data alone takes 1040 bytes.  That leaves only 3256
> bytes for the path, while the kernel accepts up to PATH_MAX bytes, so a
> long path overflows the message.
>
> Size the buffer for an audit_rule_data followed by a PATH_MAX string.
> This only makes the buffer larger, so received records still fit.
>
> Also check that the request fits in the message and return -E2BIG
> otherwise, in case exe_len does not match the filter's buffer.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This fixes a stack buffer overflow in audit_filter_exe() for long
executable paths.  Should this include:

  Fixes: 6a500b22971c ("selftests/landlock: Add tests for audit flags and d=
omain IDs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D14
