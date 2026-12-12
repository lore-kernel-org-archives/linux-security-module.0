Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086940;
	b=pHLulIFrODtg1OIPYuLkKxm72saaf9ZRwgzWlUgy4mFXnS71JbBtzJccRcEQD5wt8cD5
	 zlF0olBo0jYRp2pVfHk0Mbjh19TQ15mTwWS6Lo4EIg6DDQ4uJWm9+LXTBDVzq9pGwZNr0
	 lUynZzaJ0kJ+xobTajdC30j6JC7llZwtbsSYESZg/EqiXxZyrDiICXsbBPgtdTYHJM6WP
	 lKIcKLGjsU1CveCaIp9+se2q+S7g4p4DkzpdDQ/52knW8s6u035gxGNnvmcUCnue3SFi4
	 6OBI34R1WWhcU1f1UOORt9uD6yOjnTDLPmLnkLZDhM70nIrhx9csqrr1zl1+1JCStUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lajIEoE4dzJDiG8NuaXMscMWQDoLJb1T0njNkrJrJF8=;
	b=VOSYdzv/KJRTB+AmLM/dnj9t+5ppGIFa2B2bdHPidRCeEuaqivJjAMPv5/3uTgMKB6GA
	 dck1CtbxZDrYtpjvXY3Dydq3E6pQjldJ+g6iN5wdpdTGYGxfKw375cQe0oMZdv/l2Cvpf
	 CNaxnRTSpyWp/kQ2GjvF6SyvndtaqD8HtKQj78/gKlvL/x+fPvM9ZnWnBAqDsPCH8yfFD
	 2EN3PqmyiCpHZiVr0+RHSo2IBL9Cax5rFaPceXesxMJC1mKsfWb2APvsovZf/DCzm7koI
	 G7/3qioqrOiH+W2Tu0BHBJ5lgvJCA5YNg7ipOb96HrHj4rwU9Dixkn/4zUQ6DWprOQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ky6h+cJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569DA606A31A
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 14:49:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ky6h+cJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4EF1F01562;
	Sat, 12 Dec 2026 14:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797086940;
	bh=lajIEoE4dzJDiG8NuaXMscMWQDoLJb1T0njNkrJrJF8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ky6h+cJk/QqPOvQhxDiubLyU3x2LJ8pKMI0qfEdJE99f5FaJO6hFVK4Z41+9T0hJz
	 Y54UZzIV6eHbIbCU39LGsQYM0mEtgFiDYdDe3E6K5w81JRags37ldMJT99e5cY4tE8
	 fQwyEnWr+lztnePjRLTzsgyPAT7x84KZLXGEJ1r6oMOdHuxnUlqXbklCNZYp3msqOk
	 osR0SIVpX2KCk4XZd/Z31kJXH1w3HXZ99gu7HajiW/Cua/YNM81/E7aUjq6isDxt99
	 hf+FfPsa04Wsa5PCUrvRn3M6Z4iX4l39LEhZDB/zOprpNqUFyk4/PLRD8Ro1EnQNuP
	 J5zlOTV3g7A1Q==
Message-ID: <sashiko-outbox-265660@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 01/10] handshake: Add tags to "done"
 downcall
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chuck Lever" <cel@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-security-module@vger.kernel.org, "Jeff
 Layton" <jlayton@kernel.org>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261211-tls-session-tags-v4-1-849356f6c73c@kernel.org>
References: <20261211-tls-session-tags-v4-0-849356f6c73c@kernel.org>
 <20261211-tls-session-tags-v4-1-849356f6c73c@kernel.org>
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
Date: Sat, 12 Dec 2026 14:48:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] handshake: HANDSHAKE_A_DONE_TAG uses NLA_STRING instead of
  NLA_NUL_STRING
- [Low] handshake: NLA_STRING in genl.c mismatches handshake.yaml YNL
  codegen
--

commit 0cffbc5d23a43ee8b8da27508527270aab75aba6
Author: Chuck Lever <cel@kernel.org>

handshake: Add tags to "done" downcall

This commit adds the HANDSHAKE_A_DONE_TAG attribute and
HANDSHAKE_SESSION_TAG_MAX_LEN constant to the handshake Generic Netlink
specification, uAPI header, and done command policy.

> diff --git a/Documentation/netlink/specs/handshake.yaml b/Documentation/n=
etlink/specs/handshake.yaml
> index 0498ada2dd97a..17521b159e893 100644
> --- a/Documentation/netlink/specs/handshake.yaml
> +++ b/Documentation/netlink/specs/handshake.yaml

[ ... ]

> @@ -96,6 +100,16 @@ attribute-sets:
>          name: remote-auth
>          type: s32
>          multi-attr: true
> +      -
> +        name: tag
> +        type: string
> +        doc: >-
> +          A tag the handshake agent assigns to this handshake. The
> +          payload may omit the trailing NUL. An embedded NUL is
> +          rejected.
> +        checks:
> +          max-len: session-tag-max-len
> +        multi-attr: true

[Severity: Medium]
Should the tag attribute require NUL-terminated strings instead of allowing
unterminated payloads?

handshake.yaml uses protocol: genetlink, where type: string attributes must
be NUL-terminated and Documentation/netlink/genetlink.yaml forbids
unterminated-ok under checks.

tools/net/ynl/ynl-regen.sh emits NLA_STRING here only because TypeMultiAttr
in tools/net/ynl/pyynl/ynl_gen_c.py overrides _attr_policy() without
overriding attr_policy().

Once that is fixed, regenerating net/handshake/genl.c will silently switch
HANDSHAKE_A_DONE_TAG to NLA_NUL_STRING, causing validate_nla() to reject
unterminated payloads with -EINVAL and break userspace agents that follow
this documentation.

Fixing TypeMultiAttr.attr_policy() first, regenerating net/handshake/genl.c
with NLA_NUL_STRING, and requiring NUL-terminated tags here would avoid
locking in that uAPI conflict.

[ ... ]

> diff --git a/net/handshake/genl.c b/net/handshake/genl.c
> index 26e3efec64ca7..7150b32a54c45 100644
> --- a/net/handshake/genl.c
> +++ b/net/handshake/genl.c
> @@ -18,10 +18,11 @@ static const struct nla_policy handshake_accept_nl_po=
licy[HANDSHAKE_A_ACCEPT_HAN
>  };
> =20
>  /* HANDSHAKE_CMD_DONE - do */
> -static const struct nla_policy handshake_done_nl_policy[HANDSHAKE_A_DONE=
_REMOTE_AUTH + 1] =3D {
> +static const struct nla_policy handshake_done_nl_policy[HANDSHAKE_A_DONE=
_TAG + 1] =3D {
>  	[HANDSHAKE_A_DONE_STATUS] =3D NLA_POLICY_MAX(NLA_U32, MAX_ERRNO),
>  	[HANDSHAKE_A_DONE_SOCKFD] =3D { .type =3D NLA_S32, },
>  	[HANDSHAKE_A_DONE_REMOTE_AUTH] =3D { .type =3D NLA_S32, },
> +	[HANDSHAKE_A_DONE_TAG] =3D { .type =3D NLA_STRING, .len =3D HANDSHAKE_S=
ESSION_TAG_MAX_LEN, },
>  };

[Severity: Low]
Does setting HANDSHAKE_A_DONE_TAG to NLA_STRING here diverge from
handshake.yaml's string policy?

net/handshake/genl.c is auto-generated from handshake.yaml, and
TypeString.attr_policy() selects NLA_NUL_STRING unless unterminated-ok is
set.  Using NLA_STRING conflicts with that policy and the convention that
modern genetlink strings are NUL-terminated.

Using NLA_NUL_STRING here instead avoids a policy mismatch with
handshake.yaml and prevents a future regeneration from changing kernel
validation for userspace agents.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-tls-sessio=
n-tags-v4-0-849356f6c73c@kernel.org?part=3D1
