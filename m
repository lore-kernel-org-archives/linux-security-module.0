Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086940;
	b=g8Ip8nomUhOzldcPuk5oWkSHVhVpUfQZC/tuwh6NMyBc6FEr9hUCd8MsXoMOUEV1We17
	 Z0po74VzYS+dTxdgH9nFPUazqZvC4C2OxPeD/YoxYRrneLm0R74466gaXXhhUUxTM6cms
	 aRPfOa53ihHB+hYExEqMwZCT1fWWcrVz6KfPKaI8dCdD6aWUrvzsu9/JAA2ocP3jTIL+e
	 m6RTSuxquRJ3vtWdHVFXY+TTgTBQKyBIb5zBXIzeCmQf1BW4s9ZscleBrYCzBBNMh/riH
	 yIc88hfbHfvGVfvD597YbZlCO5xDbuwnkW80YtLxR3VhP0BwHxovWcs2Ufkty9LzJfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w4N2ByfDUJL7WaNPPyK4RkCBjihX45rG/E1nNP1MoYc=;
	b=Ge5/u1TIhn1CKzcyQDlw5z6QvEmo4dW3hxtkPNdFy9DcFvpf7oreKnERjobSs3pgzOiN
	 bb7KSREnWmjb3kIiOugKbU+XtOSIksMekeYQ5fUKIwTMjmUdV/gIrVmbNZDPWtc0eaA5v
	 1c5N1tbsbJ8sgtajIeeALAVOg96n7YxpMiFzbo9K0OZ9IJqbI/dfP1xQINJTWfGmdrCnv
	 2nfqKN6PSBnFkuCEwVN3+48mV8T7evL8h0Ai9+QfaJeTG4UzvB2vcFxnxwDmdQngF9Ur6
	 Ehp4YC+0hIGlP1/6VEAqw//ija8FQLpu169wteHlSKZKo1lhplFL5FfwPlFBH26zXyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNgMggij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5C12606A32C
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 14:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNgMggij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 700671F01564;
	Sat, 12 Dec 2026 14:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086940;
	bh=w4N2ByfDUJL7WaNPPyK4RkCBjihX45rG/E1nNP1MoYc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SNgMggijVW/pylNtXPTQWxZMrBUPxajRfO6Jtj20b8X5lyR3CGag6JnYKdk+FCJra
	 LKWD8+n4yuS7jXrPVVf0aLfUXGGA8meBokshsCyfsjHdmwQaTF2Yea8TOjz7YWK7Vz
	 un8ezcYbbMQObNslBRZrvpqGlIdqgjWpHaimXI4b0SdFAGD5BFPxbuDvKcVU7Jb1sE
	 +Li5tjQIVJC0xAqfMLpDvvyM3eXsit/XRE8uffs/2HYrS/W4ZqKo3dH8ULXNel1/i1
	 MsQdLLdJV2yEImsoH+HbRWxXMsAr4M7681AB2JBXdVHbyxhAMxXkqRg96jb77ZW2mp
	 DRLKB92eD3QTw==
Message-ID: <sashiko-outbox-265662@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 03/10] lib: Add KUnit tests for the
 stringset data structure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, "Jeff
 Layton" <jlayton@kernel.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-3-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261211-tls-session-tags-v4-3-849356f6c73c@kernel.org>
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
Date: Sat, 12 Dec 2026 14:49:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] lib: commit message inaccurately claims KUnit lacks warning
  suppression
--

commit 35e0a1a9d1453f11d6cc0d8a154c00c0ce488d3f
Author: Chuck Lever <cel@kernel.org>

lib: Add KUnit tests for the stringset data structure

This commit adds a KUnit test suite for the stringset data structure,
covering allocation, capacity limits, sorting, deduplication, membership
queries, intersection, iteration, and deep copying.

> The misuse paths guarded by WARN_ON_ONCE() are intentionally left
> out: tripping them taints the kernel, and KUnit has no facility to
> mark a warning as expected.

[Severity: Low]
Is this accurate?  include/kunit/test.h provides kunit_warning_suppress()
and KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT() for testing expected warnings.

Both lib/bug.c:__report_bug() and kernel/panic.c:warn_slowpath_fmt() check
kunit_is_suppressed_warning() and return before __warn() and add_taint(),
so suppressed WARN_ON_ONCE() calls do not taint the kernel.

Either the commit message could be corrected, or the WARN_ON_ONCE()-guarded
misuse paths can be covered using kunit_warning_suppress().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-tls-sessio=
n-tags-v4-0-849356f6c73c@kernel.org?part=3D3
