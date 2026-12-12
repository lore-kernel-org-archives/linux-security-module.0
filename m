Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037824;
	b=QZfEPEzIjjZ0cDQwLunCwmgjuymCQoE4cDi4B5BiGf/DwEWIWoW471QiUtAMbgVRlvmp
	 XLOp+51r3MRGcmfnMKIMa2KIAXOGk9A1X66nC9ihcNrvnsvAJya79b9wvDaw/2lZp9u2Y
	 X7DyEDp4/pKjPFgJWZMu/Q7nN41mBSG64l7mqrzL8+goRP3vxK3bROhSuE7+jVnjNSBmp
	 ULVJHIM1UN2J0lYkQMcMoidffaZgjkMwHcX3O2Mp21hquC6b149ApfMWyR76BdFESPh1p
	 Th4uc0jd1eFTMKc+KfcUWIZT6jhuVgKLrgTr750ut1hJde4k5CQStln3TmWuzIovamQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037824;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WhZNzLmBzcpESJmqnGRabqZpxL1xy+hf7or02lj6xZ0=;
	b=BualsDix5Gy7YF7pdqX5qieRktylZegTWhrskA78mVunlevo5kC41wgLjdFG5qVJd3Fx
	 Tyxi1IvJISkNgdHDn89V9mhqpMdI5YknnucEgH7CCGV4RSHukGhDu6OvF0hUi6ARSAkGw
	 MomxwM7yax4G4tA6HdJt9taZok4agkCYP4rMnD/GvmU+50FMJTb5D91z85Xn6e8e961CS
	 cK6dUoWEfd3HmU476DdERCcEiJZzl1I0SEx1yevvqYidmp9KZK+wwv6bzE26cv4j4qtDO
	 cfcKYhTxn1qhIZXyd7QFu0UxXwoAq4vk+84RT5xthE0HeLH9v/V2hVvdIpjzIRd998A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7raLD1n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B7B606A327
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 01:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7raLD1n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 048F11F01562
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 01:10:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797037824;
	bh=WhZNzLmBzcpESJmqnGRabqZpxL1xy+hf7or02lj6xZ0=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=K7raLD1nsFaYvVaP0XPRwdNKMtHZ9Q5rrtk2ydFlkFctA0JBUA8cck2j8BzCeCaHY
	 9uL+n0lPWbjOOVeo7Bo+e+g82piMBtZ9Z9Bxxzg1E1PaF3iUUwuvQcqBwHKk1Pm39B
	 UexiU8nz0o2LcEiHZNRdoh/BMSOzaD0F6EtdTNi/dgZ4mLERmP1a9R3KUQZCJ/r2Vx
	 Qquv86fwofVMcv4THX5Upv9hCvQKUuJbBaIwkuIDLBIluEbnWAvZzeN9vadLVCvhHE
	 QHbg+2X/34j5PXjwxJpwMHbZWaGETp0mxUNbuTroh71MZMBHzMjwGICLDWkRngR5UQ
	 KjIRiK3YGdJbg==
Message-ID: <sashiko-outbox-264857@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] landlock: Fix reparenting checks ignoring rules on
 the root directory
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261212010238.1210-2-zcgao@amazon.com>
References: <20261212010238.1210-1-zcgao@amazon.com>
 <20261212010238.1210-2-zcgao@amazon.com>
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
Date: Sat, 12 Dec 2026 01:10:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] landlock: redundant consecutive break checks in
  is_access_to_paths_allowed()
--

commit 45d16bee74818c2116b4534ea2413b17e55c2f6f
Author: Nathan Gao <zcgao@amazon.com>

landlock: Fix reparenting checks ignoring rules on the root directory

This commit moves the current directory's rule lookup in
is_access_to_paths_allowed() ahead of the no_more_access() check so
rules on the real root directory are included during reparenting checks.

> diff --git a/security/landlock/fs.c b/security/landlock/fs.c
> index 2ab67bcad1983..5791a4e5a692c 100644
> --- a/security/landlock/fs.c
> +++ b/security/landlock/fs.c

[ ... ]

> @@ -939,21 +961,6 @@ is_access_to_paths_allowed(const struct landlock_dom=
ain *const domain,
>  				break;
>  		}
> =20
> -		if (get_inode_id(walker_path.dentry, &id)) {
> -			allowed_parent1 =3D
> -				allowed_parent1 ||
> -				unmask_layers_fs(domain, id,
> -						 access_masked_parent1,
> -						 layer_masks_parent1,
> -						 walker_path.dentry);
> -			allowed_parent2 =3D
> -				allowed_parent2 ||
> -				unmask_layers_fs(domain, id,
> -						 access_masked_parent2,
> -						 layer_masks_parent2,
> -						 walker_path.dentry);
> -		}
> -
>  		/* Stops when a rule from each layer grants access. */
>  		if (allowed_parent1 && allowed_parent2)
>  			break;

[Severity: Low]
Is the inner "if (allowed_parent1 && allowed_parent2) break;" at the end
of the is_dom_check block still needed?  Now that the get_inode_id()
lookup has moved above that block, control falls straight into the
identical break check right below it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212010238.1210=
-1-zcgao@amazon.com?part=3D1
