Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228070;
	b=dbdnWH870v/tWky5mGQ0qE8OilGUWiR5AeL3MrceRp69laLnOlUSMctAjw011OloMyxQ
	 bNxZlpT3xW7Z4BSdPTI4smWg/EQBFXV5thoEKdeQMTzIjcIHK+1Z5yf1hXoHXNAAk07V2
	 YWTo8VhydPY6i6WAi+aXCeOii5fmTn+xWV1tZwu6VcnO/1QZFphCjU4BQ3C52rjPzqtRk
	 u7Pcx3wfzEE6kMNbazcpe6S6JB4YO5wXwRaSCOldEajWvbtsrOsfk18QJmDn20nEguhCk
	 lzjMK2xhuGBGbC3hx/31iIJzMZ5eb5KT/CDWli0aoI4P+P3eGbgAuIWZangNkCpvC2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228070;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PmpcX3bz/RSW//AYy6upA8/D9utfRMPES5K68+7JZCs=;
	b=zVUY5LXHjyH+tGEVQBcGmkJWz8SAfGVZ3yDQRNTQ/1rZC4n5n9rxN3GrWstrJ5B4QgpK
	 DbTZAby6LEws+bAGjpIUE/QNO0QOtbH5uP05WpVG61WrPL07qBmXfP8+mtWZiPN8uIbIr
	 HdkfdW5jEHUhh/ngoh2D0fFHHSbTz8lF3uszBdBbgM/E4lLUYfFRCfNGbUmrK05u9kGQ7
	 RbN5uHQa8wdP3SzICNRT93T7vaIIxswhTzLQ4O5mqRqxUGb43IlLTB+KqGKsgVccMd0ly
	 IUPLPQbsFe1+N7Y8SBukZnkd+o+wXqLVYKYk11fdw00OLSBJWI47zHlmFuZnvz/AkoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQzNwcrS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C953606A31A
	for <linux-security-module@vger.kernel.org>; Fri, 25 Dec 2026 19:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQzNwcrS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4F991F000D9
	for <linux-security-module@vger.kernel.org>; Fri, 25 Dec 2026 19:47:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798228069;
	bh=PmpcX3bz/RSW//AYy6upA8/D9utfRMPES5K68+7JZCs=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=dQzNwcrSevPSInALzaLWVPAe/0pR/dpFWjpK5j0BoeUpyeY9sQND8l/pMGQsc8OxV
	 0pA2g6z0rgpGncuXmS/i1UDdst8zPaJjEBM4JQ3fKtvkCHepgyQJ8icfLdAEHQS5la
	 Bsrfugkd4WV1oy9g46CuJn5Txq8IkG1ZQXWWA3lHqJsdNQM6vq+b5muLojcYa+mRoL
	 5vX8cDbh80LAvYlKFLI13dQzj1TJm0k7AgnvtDszk+QcXj2gFRSstYQxh3XjA6T/Ce
	 Hb3YV3HMBDU2HtIITrdvTlMXVJPjZahSonqrzODUBxefl5moKMyo/8c/h+Tv0KR40J
	 hZATZ+6n9NT6A==
Message-ID: <sashiko-outbox-288408@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] apparmor: fix use-after-free in find_attach() after the
 xattr check
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261225193307.970107-1-malhyuk97@gmail.com>
References: <20261225193307.970107-1-malhyuk97@gmail.com>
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
Date: Fri, 25 Dec 2026 19:47:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] apparmor: on_profile_list() adds O(N^2) rescan on execve path
--

commit 496e270e81ab2483198065ddcde8f7409ba36bcb
Author: JongHyuk Kim(MalHyuk) <malhyuk97@gmail.com>

apparmor: fix use-after-free in find_attach() after the xattr check

This commit adds on_profile_list() and calls it in find_attach() after
reacquiring the RCU read lock following aa_xattrs_match(), restarting the
profile list walk if the current profile is no longer reachable from head.

> diff --git a/security/apparmor/domain.c b/security/apparmor/domain.c
> index af9e8431e3eae..76f32ac2fa612 100644
> --- a/security/apparmor/domain.c
> +++ b/security/apparmor/domain.c
> @@ -374,6 +374,32 @@ static int aa_xattrs_match(const struct path *path,
>  	return ret;
>  }
> =20
[ ... ]
> +static bool on_profile_list(const struct aa_profile *profile,
> +			    struct list_head *head)
> +{
> +	struct aa_profile *pos;
> +
> +	list_for_each_entry_rcu(pos, head, base.list) {
> +		if (pos =3D=3D profile)
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
[ ... ]
> @@ -441,6 +467,7 @@ static struct aa_label *find_attach(const struct path=
 *path,
> =20
>  				if (attach->xattr_count) {
>  					long rev =3D READ_ONCE(ns->revision);
> +					bool on_list;
> =20
>  					if (!aa_get_profile_not0(profile))
>  						goto restart;
> @@ -448,8 +475,9 @@ static struct aa_label *find_attach(const struct path=
 *path,
>  					ret =3D aa_xattrs_match(path, profile,
>  							      state);
>  					rcu_read_lock();
> +					on_list =3D on_profile_list(profile, head);
>  					aa_put_profile(profile);
> -					if (rev !=3D
> +					if (!on_list || rev !=3D
>  					    READ_ONCE(ns->revision))
>  						/* policy changed */
>  						goto restart;

[Severity: Medium]
Does calling on_profile_list() inside find_attach() introduce an O(N^2)
rescan regression on the execve() path?

profile_transition() calls find_attach() on every unconfined execve().  In a
namespace with multiple xattr-conditioned profiles whose path patterns match
the target, each profile with attach->xattr_count > 0 triggers a linear walk
from head under rcu_read_lock().

This happens even when the executed file has no xattrs, because a failed
aa_xattrs_match() leaves candidate_len at 0 and does not prune later xattr
profiles.

on_profile_list() also runs before the O(1) ns->revision check, forcing a
full list scan even when ns->revision already changed.  Since list writers
already serialize under ns->lock, could an O(1) generation or sequence
counter updated around list modifications avoid the rescan?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225193307.9701=
07-1-malhyuk97@gmail.com?part=3D1
