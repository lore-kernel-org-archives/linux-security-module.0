Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225096;
	b=rVu/oMrkDx5/WpLQ/exnoyP68C0ISjxDu1YjdbS5OgN2d2BCPPTkQBr1X0lpPBfS32rr
	 /yjUw1ZXIh/mBwRpsdVIEtRs4TJTH5BJ35+Eb3wK5iNYYiy3/Sf29AcgBStmKddpCh7oD
	 Y6AmSi58ILzkKGpwu6s1+hTp35Z1AZ1PGUOSwRmjG/sFSSj66mIO12bsLrEGN40aBe8x1
	 d18zQIjDLgEXCpUJXdChKcBo3f5BnL+gQE8NIs9u2AFaO6dZe74ccHSvdpSrxaHGZyjro
	 gsJeY2CeLVjIvBOC4nFcoyaJtGbCM8JJhUC8Q+At9oC9yNbCPqmM5YWEYJugUDuVpbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225096;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=UtYoKjT883YYdV2FffL7FTic4wq/EJSQYLZLMB+3Piw=;
	b=2J2I9r46SYvb5FeAZXLG8yC+SSC+ZSgFBNI3wFY8E5UZVBJaQdJcVwPVyjEHOzF32Up5
	 P8bg2z9ZaLsZUNRjRN8Zy0HytEhEUC79gFSxWvpbyFXtNJ+q9Q1XocjRLPpVHK1J66QLg
	 kfAkArQtlDxcIdzF4X0EOEFphcLjfWyHSF7HL/n3oGHuV5DAtjEiN5e4Jh5J8nvzV3ToF
	 CI+8an8aumXT5adx/aspDfM1RarPmyfkQIcnAXdJ6Cb2R+/gt3VzxPKFNm0gbDQPcYTTM
	 RvVXF6HuQEeGG1iCBVI77ZKR+YRJ6D8R/bRcNgSQo5sdCu+xpSKt+oa22n3zC5tvVCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZX8eKfb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B69606A323
	for <linux-security-module@vger.kernel.org>; Wed,  2 Dec 2026 15:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZX8eKfb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7A11F00893
	for <linux-security-module@vger.kernel.org>; Wed,  2 Dec 2026 15:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225096;
	bh=UtYoKjT883YYdV2FffL7FTic4wq/EJSQYLZLMB+3Piw=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=LZX8eKfbge/xE8AqJWDVeMVNxZCbRvsHyOyjKfpmpoGV+ZlP5xgMm6RF7zrEmyD6r
	 zeH6ECnHAl3R3TTy1vWliI6EZwerKCovIpdkfqYJ37FJpPQe1t/BuW4vypHujuiQEA
	 NrJlCbWxXewm1NPhRilWejIvu4fBdN/co+ncFcU4tXdcVnM5gb3l7lwZULs5OByHQT
	 /fOmXHG4Ic3XC+R4qMADqHiaLwVMIZ3VvHPNuboFz2hEgmHV+cNsYvUPEGJpV7VVM+
	 huCvoBEK+acP3YJq3o6MpzyESbgcjKXtm89P85afMnPczUJ4MGK1Y9bKXrXGAROreM
	 zN/rvpgE24IpQ==
Message-ID: <sashiko-outbox-246091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] landlock: Clarify namespace and capability
 permission boundaries
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261202152228.805597-1-mic@digikod.net>
References: <20261202152228.805597-1-mic@digikod.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 15:24:55 +0000
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list

> A report [1] interpreted opening a reference to an existing namespace as
> an operation covered by LANDLOCK_PERMISSION_NAMESPACE_USE.  The current
> wording invites that reading, but a namespace reference identifies a
> target without authorizing reassociation or capability exercise.
>=20
> Distinguish namespace creation and reassociation from opening existing
> namespaces.  Describe capability exercise as an independent check so
> readers can tell how the two permissions limit reachable kernel code.
>=20
> Cc: G=C3=BCnther Noack <gnoack@google.com>
> Cc: Shawn Shao <shawnq1@163.com>
> Link: https://patch.msgid.link/179566442733.1993761.8053687674090289362@1=
63.com [1]
> Signed-off-by: Micka=C3=ABl Sala=C3=BCn <mic@digikod.net>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202152228.8055=
97-1-mic@digikod.net?part=3D1
