Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259339;
	b=wsyq+HX/95qHl6jdv+sXWW27knpt70MtLb38jRkfIWDAUXNegsg11UjFNbR8qvsKGq/1
	 1CnH4OdtD+O/HB9DnA9EuotCwtEZylAVbdtxmNrTKOP0T6B122NeMkig8Zr6Ex1rL+viN
	 m9nWwIcx+uhkkfNGQO/OCEENKpntkzKYN0sgvWssx/0OfmOU4WzvmcNGdImXdwaUrdoWS
	 Hqnjn3WbNnXkSyOwu3wwbF2nPXg1G/2AuRTdBbgSwol13IUV3+Wpac/MpdPh4DE8AI9Ht
	 y1JZZBxRN5eLaOZzU9B95aU2G8GNEbd5gkKd4O+7sVC6yZLBUfrJN92io/qWXZMtA1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259339;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0PDXEbyaiBIk+nTOgYnIMMXYxlOO7Yv93CfpOLopZXY=;
	b=xE5sfIuHG3FY2ocMnZtMdTCT+WFe4oQomeVAUAh3OT0VADXwHnrE2Wk1Uaj9qg6I5Tkt
	 xlKR6+n3il70EH88xSrylWo5C55bZAOCIf4gmrQ2P07WSnNulWOEefBbov6mZpK2XAJWS
	 lb1EPAXUQNz2kjbLEEuaZWToQ++EkcPofw/egteYhIcg44ZzLTrAUHFV/cLoCadpIqPph
	 u4fRGGBwGwZ/pdcMbZxw8Z8piGzbOb2UuhpvH0SjI/e5gA6MC7uvzJsH4vErCvOCOkyrh
	 HOXC51z3f8I3lCiXQxb52A6yrq4QrliX8f1Zo8QOW+7JzsF5AYvTOlVsWXMUSn+sX8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbD7lbu7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53546606A31D
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 14:42:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PbD7lbu7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2B7A1F00936
	for <linux-security-module@vger.kernel.org>; Mon, 14 Dec 2026 14:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259338;
	bh=0PDXEbyaiBIk+nTOgYnIMMXYxlOO7Yv93CfpOLopZXY=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=PbD7lbu7tnRQ+P2F4F6j/iAW7KBLwL+VyNn8iwkU98huE7uOcp9e/Q9PL21RX1dfD
	 qf/5pcJD+8mdeAQ1cSsMEXQC/8ZGC3XxSa4aGwrQO/eGzBKbvec+4sZ2p+lOftDjKt
	 LcEckgSj9/rc+W/Q2SEgqS+pNzdt+NpY9nJOgzlh2WsUZPok8w1kpS2OljFcbP+6nq
	 PDWyuIEdZXG9RAOsWDeWFpNKZuvZro9GsJyqtV8f7jy7Mry1MrvjmE5eJPo7OB4R5Y
	 00VYo4qGSB8vCYguKWN/EgRaVMoqHMChjRt/o750fTkxBzLIBPoOEVrOj3VEmeE4JZ
	 p2EmxkbHsNQlA==
Message-ID: <sashiko-outbox-268736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] apparmor: mediate ptrace and signals with peers
 confined only in a child ns
Reply-To: sashiko-reviews@lists.linux.dev
Cc: linux-security-module@vger.kernel.org
In-Reply-To: <20261214142426.40663-1-fabrice.derepas@canonical.com>
References: <20261214142426.40663-1-fabrice.derepas@canonical.com>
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
Date: Mon, 14 Dec 2026 14:42:18 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] apparmor: missing FLAG_VIEW_SUBNS logs child-ns peer denials
  as hidden
- [Medium] apparmor: aa_label_match() inview fallback breaks stacked
  label policy
- [Low] apparmor: stale @inview kernel-doc and duplicated scope helper
--

commit ad0595aa37270bdd88a432d8e82956f9de6473fd
Author: Fabrice Derepas <fabrice.derepas@canonical.com>

apparmor: mediate ptrace and signals with peers confined only in a child ns

This patch changes aa_label_match() so that when inview is false and the
peer label has no component in the mediating profile's namespace, it falls
back to inview matching instead of returning allperms.

> diff --git a/security/apparmor/label.c b/security/apparmor/label.c
> index fd67262330f90..e7ab100a20f4b 100644
> --- a/security/apparmor/label.c
> +++ b/security/apparmor/label.c
> @@ -1428,6 +1428,21 @@ static int label_components_match(const struct aa_=
profile *profile,
>  	return DFA_NOMATCH;
>  }
> =20
> +/* true if any component of @label is in @profile's own namespace */
> +static bool label_in_scope(const struct aa_profile *profile,
> +			   struct aa_label *label)
> +{
> +	struct aa_profile *tp;
> +	struct label_it i;
> +
> +	label_for_each(i, label, tp) {
> +		if (aa_ns_visible(profile->ns, tp->ns, false))
> +			return true;
> +	}
> +
> +	return false;
> +}

[Severity: Low]
Can label_in_scope() reuse the existing scope helpers aa_in_scope() or
label_for_each_in_scope() from security/apparmor/include/lib.h instead of
manually iterating with aa_ns_visible(..., false)?

Also, the @inview kernel-doc comment on aa_label_match() still describes it
as "whether to match labels in view or only in scope", which now contradicts
the fallback to inview =3D true below.

[ ... ]

> @@ -1444,8 +1459,18 @@ int aa_label_match(const struct aa_profile *profil=
e, struct aa_ruleset *rules,
>  		   struct aa_label *label, aa_state_t state, bool inview,
>  		   u32 request, struct aa_perms *perms)
>  {
> -	aa_state_t tmp =3D label_compound_match(profile, rules, label, state,
> -					      inview, request, perms);
> +	aa_state_t tmp;
> +
> +	/*
> +	 * A label with no component in scope would otherwise get allperms.
> +	 * Match the components in view (ns qualified) instead, so that a
> +	 * profile still mediates a peer confined only in a child namespace.
> +	 */
> +	if (!inview && !label_in_scope(profile, label))
> +		inview =3D true;

[Severity: Medium]
Does flipping inview only when !label_in_scope() create inconsistent policy
enforcement whenever a peer gains or loses an in-scope component?

A parent-namespace profile with "ptrace (trace) peer=3D:X:q," allows :X:q,
but denies unconfined//&:X:q (produced by unprivileged change_onexec when
kernel.apparmor_restrict_unprivileged_unconfined is 1) because
label_in_scope() matches unconfined, keeps inview false, and skips :X:q.
Conversely, a profile allowing peer=3Dunconfined and explicitly denying
peer=3D:X:q denies :X:q but allows unconfined//&:X:q.

This also cuts across the scope-versus-view split introduced in commit
796c146fa6c8 ("apparmor: split xxx_in_ns into its two separate semantic use
cases").

[Severity: Medium]
Will the denials newly produced by this fallback log the peer as "---"?

All three callers of aa_label_match() -- audit_signal_cb() in
security/apparmor/ipc.c, audit_ptrace_cb() in security/apparmor/task.c, and
audit_uring_cb() in security/apparmor/lsm.c -- call aa_label_xaudit() with
FLAGS_NONE instead of FLAG_VIEW_SUBNS.  In aa_label_snxprint(), child-ns
components are skipped when FLAG_VIEW_SUBNS is unset, so denials against a
child-namespace-only peer log peer=3D"---" or tcontext=3D"---", leaving
administrators and aa-logprof unable to identify the denied peer.

Passing FLAG_VIEW_SUBNS in those audit callbacks (as audit_file_cb() does)
would emit the namespace-qualified peer label.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214142426.4066=
3-1-fabrice.derepas@canonical.com?part=3D1
