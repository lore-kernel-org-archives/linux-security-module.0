Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528172;
	b=W8Vhd/ai0ow4YXIzSFn9FUFEKiGTwVXoVnrDfOsAn1E0sCsYdsR3Z+qJhaOsct74wH7/
	 MHAzjg/RII2X/1joMVizCTmGPhZRr08jdr7jVXvcY+Pg6EGHXwfGe3uz4j6wXnUAdEEsx
	 XPPV9o4+46/tm2ucPnm4mz1lqbXK/BRykvfzhGBQ6GTrAttZnFD/bkgptYKe1sk/1qM3p
	 gmVf1SigiMux2BvfmLMP7llUnHo5dV4KQEvW57zeA5fZw/l/620YG9Y76Fjv1LEH/F9sy
	 BA6aptsfeBffygqR5PcDd7N7Ub2sV3Om2aJ5our3Pdrdn5VGF7aQrVCWDjQ2JLgC/nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gzz8YXYNb4wmvHsUPWlBrTGPDxTjBO6A0DujL6iHqCU=;
	b=P/Vnf1ybiwXxZ4OuzScGiJnxKsAtl7WwwJc0mmE9Wx6z7etz07MPB+pv8KZKWk4GPkO3
	 BZu2nBR8Kt7buhSLxvZsINT9vC2xYWckUbpQtWIu75C8/BiKbe386Z0hQLFJh1QxfGh/L
	 uHRULFILBny9g6Y0CN5NbcDx6/UIOqRLy6IHdUI/FKfRtFvkbxwjC1CyQfZSkyT7Cvv6f
	 kjuo9j0gVqDpSBs+NXAzw6sSiXHF3NHiXSgW0+ARW5ftvU2IiakHzLsv7XPeqZzr/0n7T
	 89tElG9XNlivv0rsuZ6r7wHTEeS+4StndGgKQf4kik15Uw7omWlN6merQB0Sz36dZfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZoHzKKj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD55606A336
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZoHzKKj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D3CD1F000D9
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 17:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797528172;
	bh=gzz8YXYNb4wmvHsUPWlBrTGPDxTjBO6A0DujL6iHqCU=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=ZZoHzKKjvzJJtHr4Wy11Ja6hGvVYTupVVimDiCTsOqghGbsLCQtmsk1bTo28w6hdA
	 XFnoInyl6PWN2RK5RZDckC4QPv+68lFtyj7Xh+OJfC0l4nz+kB53fSC448JI1WNsii
	 MUwU6+u7htkIcENmHV0no6/Nr/hANxorGla1YC4K9fWLX8HaU/afND+joVKDvryBOI
	 oG6bM7FLKXV4/zQbNWEnO7gDuHKwm3QkqdFoYc/QIwz3b7a3wcoEgwbCnTkV1J5Wi8
	 ax7HQgauYslxbI05/ojc9b7KkpO4k+PKvkmGO6FhX+0xzHmoGMmuInGV4WV1ZhgGMy
	 lcyLEREJ9XfgQ==
Message-ID: <sashiko-outbox-275757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/27] selftests/landlock: Propagate grandchild
 failures in unix_scoping
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261217-selftests-refactor-v3-1-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
 <20261217-selftests-refactor-v3-1-1293e8d64a05@gmail.com>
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
Date: Thu, 17 Dec 2026 17:22:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/landlock: missing Fixes trailer for unix_scoping bug
  fix
--

commit 58146c9e976fff9aa1a1057e0919fd17f5edd7c2
Author: G=C3=BCnther Noack <gnoack3000@gmail.com>

> selftests/landlock: Propagate grandchild failures in unix_scoping
>
> scoped_vs_unscoped.unix_scoping starts a child process and a
> grandchild process.  Add the missing check for the grandchild's exit
> status and propagate it upwards.
>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>

[Severity: Low]
This looks like a bug fix for the unix_scoping test.  Should this include:

  Fixes: fefcf0f7cf47 ("selftests/landlock: Test abstract UNIX socket scopi=
ng")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-selftests-=
refactor-v3-0-1293e8d64a05@gmail.com?part=3D1
