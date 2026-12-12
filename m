Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086943;
	b=voEhnrej9oxbGZ3W7FmEdJ0y5cdPBSNQSmJ1G/CHnPOj79J5TGD9aLOZfxuWFvd6Z8Ri
	 q9F+lxxfSlowXQgBxmZ4yqrqJp78Ojvwwcix+4nHxVi2r+XQhMdhgwaP8Uo9rnjo7sGY2
	 GRVwzUI7Q6TzKnN3EzHeY8t5/Bcn3DeelGOVErwMUVpqLyeoiqykZ74GzIWtJnrkjUJfu
	 yLYA7aZnmDVszVt/fzQsSXZHkcDvLLlZonb7UJHe+SVGs200GGn5M+6CLb+PH7DMvE7Lr
	 gCMuH1KxFtr090+Bac+eLMYORyztftGcHKF/1dLMQ8lxovdUO3DiPxODrTM+KQ/P7Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086943;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=odAPlYKNqPd/T0XKFrr5+w7KbyH0ik4CQjR8xHbUw1w=;
	b=RRWb0MzNqjbtwzbejSQiVGPEJ3D+ZjzNoquQERrkG3DwbeRwmpr/M8wbfKLWYJ4gQ9Nz
	 MCfO33DYeyiTHUoQ3TMMhZIgHc5Forl1DCeIC6shKSn6RQOhOqnSd0wLCyUzOvQOl49Da
	 H/SHdst5aiQCdiQ/xCBFYmZr/l/ItGuYniw0f5fciuB0pVUU07A1Jza4NzxVXs8Q6xC88
	 YbPabLWSEnSuDSVve21NtCAjHhJrhO5eXkpwdYQ+VUFXHMGX4Rc/2EWF7+MsynDWijJQw
	 cBKG7YVomH/SkxZixblOabCo5UBNQgUgpy0AgOQmMbu2PrqenoYBS49FyXgI7WYhlpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ee53ZYTI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD54606A31D
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 14:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ee53ZYTI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499F31F00936;
	Sat, 12 Dec 2026 14:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086943;
	bh=odAPlYKNqPd/T0XKFrr5+w7KbyH0ik4CQjR8xHbUw1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ee53ZYTIorhKVRTQhTmioqUnKPQLOsQKDVtrBOoi/4RHTkB0GU9NgH14KBXHnzDrZ
	 wUY09J7lcRtbE0vw56DGqhT073HeJ6FO6l8/G4RxL5sOZaUdlGKtqm11FCsGNV1o10
	 rMvRv/FQ3WGWPoXHyDoUQnkaMNl5vemzLOQhtsbaOBHacst90Uu+094qnpZtY8fNPP
	 R2mYW2mPMBjS/PgCFYDToLoYwETibnZeqUM6CiLRziCHsapxVFqKRmDxJXPCygxCfz
	 m8AqdqpVcbjyz4MuYjs+kNrmJMOptowYQPq3mSflvRv2VpbNxwi+CN2zylEeaaS/os
	 6qwK6tRXq6JLw==
Message-ID: <sashiko-outbox-265669@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 10/10] NFSD: Add allow_tags to the netlink
 export interface
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, "Jeff
 Layton" <jlayton@kernel.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-10-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261211-tls-session-tags-v4-10-849356f6c73c@kernel.org>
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
Date: Sat, 12 Dec 2026 14:49:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] nfsd: allow-tags uses NLA_STRING due to missing
  TypeMultiAttr.attr_policy()
- [Low] tools/net/ynl: -Wshadow warning in generated nfsd-user.c for
  allow-tags
--

commit 5c1e7928c818baf81fe2e50cd626e7387892930a
Author: Chuck Lever <cel@kernel.org>

NFSD: Add allow_tags to the netlink export interface

This commit adds the allow-tags multi-attr string attribute to the NFSD
svc-export netlink specification and parser, applying the same
xprtsec=3Dmtls validation as the legacy exportfs cache path.

> diff --git a/Documentation/netlink/specs/nfsd.yaml b/Documentation/netlin=
k/specs/nfsd.yaml
> index 9ae37bf3ea717..e58856b34b020 100644
> --- a/Documentation/netlink/specs/nfsd.yaml
> +++ b/Documentation/netlink/specs/nfsd.yaml

[ ... ]

> @@ -297,6 +301,12 @@ attribute-sets:
>        -
>          name: fsid
>          type: s32
> +      -
> +        name: allow-tags
> +        type: string
> +        checks:
> +          max-len: handshake-session-tag-max-len
> +        multi-attr: true
>    -
>      name: svc-export-reqs
>      attributes:

[Severity: Low]
Does adding this multi-attr string to svc-export introduce a -Wshadow
warning when building tools/net/ynl?

Because svc-export already has single string attributes, _multi_parse() in
tools/net/ynl/pyynl/ynl_gen_c.py emits a function-scope unsigned int len;
and then declares a second unsigned int len; inside the allow-tags branch
of nfsd_svc_export_parse().

tools/net/ynl/generated/Makefile compiles nfsd-user.c with -Wshadow, so
this produces a compiler warning (or a build failure under -Werror).

[ ... ]

> diff --git a/fs/nfsd/netlink.c b/fs/nfsd/netlink.c
> index 88a4a4ffcb7fd..146c655757410 100644
> --- a/fs/nfsd/netlink.c
> +++ b/fs/nfsd/netlink.c

[ ... ]

> @@ -55,6 +56,7 @@ const struct nla_policy nfsd_svc_export_nl_policy[NFSD_=
A_SVC_EXPORT_FSID + 1] =3D
>  	[NFSD_A_SVC_EXPORT_XPRTSEC] =3D NLA_POLICY_MASK(NLA_U32, 0x7),
>  	[NFSD_A_SVC_EXPORT_FLAGS] =3D NLA_POLICY_MASK(NLA_U32, 0x3ffff),
>  	[NFSD_A_SVC_EXPORT_FSID] =3D { .type =3D NLA_S32, },
> +	[NFSD_A_SVC_EXPORT_ALLOW_TAGS] =3D { .type =3D NLA_STRING, .len =3D HAN=
DSHAKE_SESSION_TAG_MAX_LEN, },
>  };

[Severity: Medium]
Should NFSD_A_SVC_EXPORT_ALLOW_TAGS use NLA_NUL_STRING instead of
NLA_STRING?

In tools/net/ynl/pyynl/ynl_gen_c.py, TypeMultiAttr inherits
Type.attr_policy() instead of delegating to TypeString.attr_policy(), so
multi-attr strings get NLA_STRING instead of NLA_NUL_STRING even though
genetlink specs require NUL-terminated strings and disallow unterminated-ok.

If this uAPI ships with NLA_STRING, fixing TypeMultiAttr and re-running
tools/net/ynl/ynl-regen.sh later will silently switch this attribute to
NLA_NUL_STRING and start rejecting previously accepted unterminated
payloads with -EINVAL.

Delegating TypeMultiAttr.attr_policy() to self.base_type.attr_policy(cw)
and regenerating would keep the policy consistent with the genetlink spec
and the other string attributes in nfsd_svc_export_nl_policy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-tls-sessio=
n-tags-v4-0-849356f6c73c@kernel.org?part=3D10
