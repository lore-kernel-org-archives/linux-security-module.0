Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798521119;
	b=RXdDSZ1m75c6DemGnp1ccPJqFnnShpoUn3paUVROx6fI587u++hvFZ09qZu0cU00VXMC
	 DDJFCVDbsKfftEMnd3o+7veotL7Fsf0QS9nTByYfq0QyBbK+zPkm/QGunBTKy4XVNWn6S
	 eJrIptHHxa9v7sCHbwGCSMdXFqW9bDE/MrL39lKsY8CNmOLqxqwS2rSVtNoH8tNPGMB06
	 /VGjbQ0m4VLpOrSLpzew+wHTmwykjaC8PnGIMxosEsOpZ3HbHv1E4fMWw6BEUGSvLhneS
	 lW9tnCV6yfJlulcSA8AeNX27/PCil2F1TcHfFxDQqI/FlRLDl8vK76F7ygMkNirvWGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798521119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FCOv1B3+AXtKTP7P43l/gRzBJ+/Q6wgmmkFnhEK3Uec=;
	b=tPrjDeGYO6ov3iiKkSwyOcdeztHRJUEBPFjvVV1IVcaStF5w6G8Hf8aOK0rfqb5rWkja
	 h4sUOXoSTuWBWEk/ULgm52NH9aC9QfOhT6ZsDf9/Qq4O3HQkcinK1CGDUh+kRVuQ2BDON
	 XLL7rYwdwvEPnKeO6oY6jJ2lcT8tymeElPBS9XxgyJqeKUUiv/ikkTHK44EazPWRnOyrB
	 W7MtHpwdHb9avYGBccCdJahKs8YVJGpLYcwICM/DJXYkNv0XqD3Zjfm2FtW+p7RxyUKET
	 CyUCiMvVy3T+9kzLWI6HYuFBYbzWmAF0LF0s6P3r8jodgBAQ5wX1kj7tgH0hwSoMxug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oni/Rywk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14888606A31F
	for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 05:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oni/Rywk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72E831F000D9
	for <linux-security-module@vger.kernel.org>; Tue, 29 Dec 2026 05:11:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798521118;
	bh=FCOv1B3+AXtKTP7P43l/gRzBJ+/Q6wgmmkFnhEK3Uec=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=oni/RywkITTM1JlQrRQ7AIQOaI9PJQRXrWHaN7s6R4ntv8tCkBUzly0kDc3F4rSQ1
	 dSvLelHSTx0LJw8wdL9iK2o5eJlg4uCXGW+VlnjFCDTaIfGZfPB8Tl1vUW9IO3ERd2
	 A5/+TPAdXdgGkmOITUBqIL4tKMP9AbWJb+a6MyNrFfEvDWbN0jFH2HBpmkQHAWIUY7
	 /spcCFJFiT4HY+7Ki04apwykUcfGvO/oi6jUCjHx0WI+ijE5WWBXGMaUvlMuVb/QTG
	 BWMGWUfCY2QnxDYvOAozC7yQ7cGgg5geqD2wBxXm0oqhck0up1PQdSh2hmUn1yil3O
	 1y7BHkC7E+enA==
Message-ID: <sashiko-outbox-291172@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] selftests/landlock: Avoid overmounting /tmp in cap_test
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <SY7P300MB019826E4796393551CCA3D32C121A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM>
References: <SY7P300MB019826E4796393551CCA3D32C121A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM>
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
Date: Tue, 29 Dec 2026 05:11:58 +0000

> When cap_test is run from a path under /tmp (for example
> /tmp/ll/cap_test, a common layout in minimal VM or initramfs runs),
> cap_audit.noaudit_probe_not_logged breaks kernel audit cleanup for
> subsequent tests.
>=20
> FIXTURE_SETUP(cap_audit) installs a global AUDIT_FILTER_EXCLUDE rule
> matching AUDIT_EXE !=3D <readlink("/proc/self/exe")>.  Inside
> noaudit_probe_not_logged, the test unshares the mount namespace and
> mounts a private tmpfs over /tmp to create a file with a trusted.* xattr
> and exercise simple_xattr_list()'s ns_capable_noaudit(CAP_SYS_ADMIN)
> check.
>=20
> When FIXTURE_TEARDOWN(cap_audit) runs in the same test process (on
> normal exit or on a mid-test ASSERT_* failure), /tmp is still
> overmounted and hides the running executable.  audit_cleanup() calls
> [ ... ]
> commit-message drafting and validation harness scripting were
> performed with AI assistance (Antigravity and ChatGPT).
>=20
> Fixes: 5dcf1c85771d ("selftests/landlock: Add capability restriction test=
s")
> Signed-off-by: Heath Sims <sims39@hotmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SY7P300MB019826E479=
6393551CCA3D32C121A@SY7P300MB0198.AUSP300.PROD.OUTLOOK.COM?part=3D1
