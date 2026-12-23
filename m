Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014868;
	b=mkIMUlnk8GIHbKe6K2ywOz1ZelvNjx7t5WU36+qM1wL1BbKFTYqH2L64mCJ7Nm4FAsWG
	 YLYN+Ek4kfxfGg8FcmO5R5g29Ii+ZnVCft75ChRaRYBv5jc4XMfIPcKBDGdgyyGd7b6+I
	 hy6TszukIeLTritaKRPI4d6K0dNrAi9FL55C3PnjD1RCk7PNqGwS3O/ddCPhgU/7u+V7M
	 s9uP1KWyHYcxwiBb2cGH2drnzeofY4+XANmc178AdRL7AGp2/F4vyMuwE180pb1dWIHgZ
	 GRJMbo5pKzx54xalua12M3D3l7v+T5OuLw88p8ExPLGvVOTSKYkZkvawWf3yK7wOOjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GmC4Rff0B/1YoCJ+PMg0il6WAPZxWwsBB8pNKsuyMv8=;
	b=njFWzu4hRHLrxyxgC8YZusv4onavnqFUQ5t8u8vl1aeagDJb8rcjHd50brG8LdO1npcI
	 YHfrv/ZOsi5p/wT6Fyxj7RMaPwYkAuxb9gHJt0rGd6adGUL81lkuzdtcQclJM69U25wtJ
	 J3jcymOkTxx/NEwNPC5GX4KXTugVEILqghVOz1HxJOYQcL6ynWHALh0itIYh/UiPBuyun
	 3lzX4oCvok/dxsxKb2p06LOF+DAmWMZrZDVCGVBTZ93qcNV1IFTaVWwmuHnWm3azLmcV7
	 qymNosbnhaeyy9l0X3juJGU9mg8HAzbdjRqZ6Bb9PC0DVEO258O9uJ5COwn67mzmf+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFs+dfgP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1725D606A33B
	for <linux-security-module@vger.kernel.org>; Wed, 23 Dec 2026 08:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFs+dfgP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A929E1F000DA
	for <linux-security-module@vger.kernel.org>; Wed, 23 Dec 2026 08:34:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014867;
	bh=GmC4Rff0B/1YoCJ+PMg0il6WAPZxWwsBB8pNKsuyMv8=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=XFs+dfgPkkhxQLfMq9ArciHx9/GNfoQ3ecFmD7Wu3RnSTekYKCzXsgdEZ8xGMzJiN
	 77ZA7HEwhnvuotAkmXge+4sTEE6DiM5Gtt4/bzUdT96oQDpx0+OKGU/wPvTEWGL7Op
	 o4tObYlx8jCn/7dksf23RTcKJW8OtWCwOYF056H4dA4Bzoug+fjlbq5BCvbXWnw6LM
	 321YaV/I8cLC/lFVktgG9nXqcT1k56OnMIFxJbLCABXVe6Gp1KU9QnfhLqcblPCcba
	 eD3i2eVYLz1Ni8VTUv543CJspDIXwyHW23isnSHH98YSAsYQgeGto0qWrCjyc2iSjY
	 5mMjL1EKaJN8Q==
Message-ID: <sashiko-outbox-285811@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smack: avoid leaking fs_context submount label strings
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261223082328.18-1-shxzhaosr@163.com>
References: <20261223082328.18-1-shxzhaosr@163.com>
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
Date: Wed, 23 Dec 2026 08:34:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smack: Fixes trailer cites 2febd254adc4 instead of d80a8f1b58c2
--

commit 2aa5cc786725862fabf3f99236a9563c924b840d
Author: Shirong Zhao <shxzhaosr@163.com>

> smack: avoid leaking fs_context submount label strings
>
> smack_fs_context_submount() uses kstrdup() to copy the default, floor,
> hat and transmute Smack labels into a struct smack_mnt_opts.  The
> generic cleanup calls smack_free_mnt_opts(), which only frees the
> container, so each submount leaks those strings; error paths during
> submount setup also leak earlier copies.  smack_fs_context_dup() copies
> the pointers without taking ownership.
>
> Labels stored in struct smack_known are global and never freed, and
> normal mount-option parsing already borrows the smk_known pointers.
> Store those pointers directly in the submount options instead of copying
> them.  This removes the allocations, avoids the error-path partial
> cleanup, and keeps smack_free_mnt_opts() and smack_fs_context_dup() as
> simple pointer handling.
>
> Fixes: 2febd254adc4 ("smack: Implement filesystem context security hooks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>

[Severity: Low]
Does the Fixes tag point to the right commit?  Commit 2febd254adc4
("smack: Implement filesystem context security hooks") only added
smack_fs_context_parse_param() and did not introduce
smack_fs_context_submount() or its kstrdup() allocations.

Since this patch carries Cc: stable@vger.kernel.org, pointing to a 2018
commit can mislead stable backport automation.  Should this cite the
commit that introduced smack_fs_context_submount() instead:

  Fixes: d80a8f1b58c2 ("vfs, security: Fix automount superblock LSM init pr=
oblem, preventing NFS sb sharing")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223082328.18-1=
-shxzhaosr@163.com?part=3D1
