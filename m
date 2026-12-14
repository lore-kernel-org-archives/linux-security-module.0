Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219257;
	b=5MXPcx7nMy0nCbDVK8MV/oBPYt0orJ/wNRMCOnZ+efKZMwFf44V407IHvfh3jjanFWjB
	 jLCjpx/yJeZGMCC1Wiv6+DeJEm4tn1C4auZps+BlIvH5qu4hqNpAnmDZpO9oLiL+insXl
	 bY/zTs6vcQAGSj6kJsDzqu7DW/4h+OvxQH97Qh+N5FVnGxYWxPzjd0OV0WvBUfpoSjQPd
	 zBnahk/gOG6oEonIKEuYsUspygfI8qCBD1igFVvyW72dxbumy7+ytWvduzkhdsdHdjoY0
	 agdz2lmWebtIaOsgNEk3zP9vs3rGbKkXYQnIMMED0+luinqAQy1frsOUDox0CnpDmzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219257;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fzahdgu9lv/O+/PCYuY2O8xLWUY4ldYLshCwjc/HlQA=;
	b=Dc3iy+4xBTFOQHAVM8oHNAvyo4kc0Gg5D2a7vYhR+wV5YqVhI07nRHo8WolB0PGXVrs5
	 O+MmIj/gv0gNtVmvoBI0mmBrLGpDuJ/DGgtmY+YJcE/QZLg+zUDgDeJ7nKhoUqY3iWf4r
	 UOliC5+GQ9dtSqYl6rubyMj4OtMFkt3N13iAl5NzwKtIjELk5TH/3wCmEgSlvQ7CCziMF
	 E3Hgu4x/1OOV0/j6C4zfzZo19hJM0zFIC7wyVH+lhLQBv+RLGG/6TRjOjK6tTpY2Go+n3
	 xXHzkjQKnoOzARO4lQgaWQ173tTP4wHSk1faB1CMP1I7LGvk7h1p/JqZii9sgSicV0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyoULfGY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF591606A327
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 03:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LyoULfGY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679461F00936
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 03:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797219257;
	bh=fzahdgu9lv/O+/PCYuY2O8xLWUY4ldYLshCwjc/HlQA=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=LyoULfGYPFFOWhtf7x9ioLfoNVLB0iKmcUg8fC004QOgqMsOz748DbSJUp8vu246e
	 g1+A/QAaEUHzyFBGMr1AVGHQ/acLD75teh//4lxDo303cmmUfmd1ioDca6d+aQAmu5
	 TfaX3OcKlboDO9JyC2KTcbAd4ljMP2UE+8AMlbZnN84MwsTO/5x0d4MqcjwgctEmkV
	 eKwnffH8JLUZjxZrCs330BgH9cPPZgNbxlxTaZ5AmxDVMzTH4Tf0yLWxk5HGY8vVdB
	 cObYUasiw+UnSMJT2/B756TNyrOxmQFKjdK8VXcpjCTyTlkvSjqtu7vD7g0yYSpH7c
	 MGlwxl5NyQYhQ==
Message-ID: <sashiko-outbox-267736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] safesetid: fix use-after-free in safesetid_file_read()
Reply-To: sashiko-reviews@lists.linux.dev
Cc: =?utf-8?b?bGludXgtc2VjdXJpdHktbW9kdWxlQHZnZXIua2VybmVsLm9yZw==?= <linux-security-module@vger.kernel.org>
In-Reply-To: <DM5PR20MB2134F58603B3508105CC741FD2502@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB2134F58603B3508105CC741FD2502@DM5PR20MB2134.namprd20.prod.outlook.com>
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
Date: Mon, 14 Dec 2026 03:34:17 +0000

> From: luna lite <nicolebarnes6102@outlook.com>
>=20
> safesetid_uid_file_read() and safesetid_gid_file_read() pass
> safesetid_setuid_rules and safesetid_setgid_rules by value to
> safesetid_file_read() before locking uid_policy_update_lock or
> gid_policy_update_lock.
>=20
> When a reader blocks on policy_update_lock, a concurrent write in
> handle_policy_update() replaces the global pointer with
> rcu_replace_pointer() and queues __release_ruleset() via call_rcu().
> After the RCU grace period finishes, __release_ruleset() frees
> struct setid_ruleset and policy_str. The waiting reader then acquires
> policy_update_lock and reads freed memory through pol->policy_str.
>=20
> Pass the address of the global RCU pointer to safesetid_file_read() as
> struct setid_ruleset __rcu **ruleset. Dereference *ruleset after
> acquiring policy_update_lock.
>=20
> Assisted by Antigravity and Gemini for analysis and QEMU KASAN testing.
>=20
> Fixes: 5294bac97e12 ("LSM: SafeSetID: Add GID security policy handling")
> Signed-off-by: luna lite <nicolebarnes6102@outlook.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/DM5PR20MB2134F58603=
B3508105CC741FD2502@DM5PR20MB2134.namprd20.prod.outlook.com?part=3D1
