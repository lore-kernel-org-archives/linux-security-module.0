Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457441;
	b=Bue2QlRJgXYn5dEFWdDJL4+SV9V74+ujMg0lZzaLIjWaSmqnjj0Q5MI3fcYEy3v1NaJc
	 PSXuTE9S9CbduwG7I+g/iA3MnfrniCuqySTXF6spaxHWbcD67N5mp8yu1/eUqjPIWOLGl
	 irJav86FWauZqvvAXmQGiRcRfBE+STGx0pxiPS6/KamsUb+PeALFFUhIwCYhgGP1iJ6p1
	 Bje9q4XyYRPqCpfnJG2qanJaIMhB5AjzwEqx9GGGMT6RLoT71cOt9s36zZpXzRbWTAlK5
	 ULfEqcwzyF9eHwX4p/6iJl8giKNRloalQKJxtn88Xu5ng3o/8z+Yf6aGoXBdmVfupvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457441;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=zNCFofxYSchnPOENjZrD+Co4Tij8bP+CV8zE7LFlGu4=;
	b=Djjk3ikCPDTmzS7V1GbY/Qf8B5HsGEoh8ADOWW6bJWbZXYhqnDTgcwFkn107Q2ncSYll
	 0QO7XtMm63/VrLyGc/Ok12MB7VtBl/U52pDwgQRvtyTWeUl0ag0EsFD3towwUNqgaLZtF
	 foaP17E49Xi68a1OYub+pX1XoqaqRG06vwG+LgEtcnRWPSduDAZwETEe2B2WZtlwvJ0Dh
	 cjS+978exSe45c0Y6lLh3F04Rf3dTi0eTXxL5H/iV5ugDopVXJ4R4Z0Z7rxgubxoLxORl
	 QjaPTYmrEL71uNsxmF+ZtCtQ6b9rCWxNgZQHfGZ9/oz5v0CcMXCu93uTKsNgm3HGlpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b="S/OJ3908";
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 687F0606A68A;
	Wed, 16 Dec 2026 21:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 687F0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=S/OJ3908
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1797457424; bh=c4t8wpI7MoD5/Wlyxf6w0ikt7K9XRNG8umv0TRRYblw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=S/OJ39086HETxCGb9qNzevKk7WX2BnnDhjvykkJVPOSmIZydpANfk015t28aoe3zc
	 1CIq1EsBhSSDPuC2E+LFFri2IkfH4knpPelXOJ4TwR1rLCfSmqSVZhNkdpPpgHvFBO
	 33kHZ9ugI0NCbA6yV9eEF84wQrMcBZn4hF0x8m1gZ0Q+ZpEzATxK4IcvAJeBtEhEMJ
	 I88WcEhXePACNbj1EBeH7Fe+KRadnEbV4BK5GLN8bdhkGj9PuJ1IMW2z9T5dnkjGpc
	 4U/wSJfxuq+MAoMezB2SSVYjIcZXnOvWDUZ85g/cRLJpLH8v2IwJ7ScJQ+ZoAD6aA8
	 mxHQA2lhsn8Dg==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 8C24E3FC; Wed, 16 Dec 2026 15:43:44 -0600 (CST)
Date: Wed, 16 Dec 2026 15:43:44 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Josef Bacik <josef@bacik.io>
Cc: Micah Morton <mortonm@chromium.org>, Paul Moore <paul@paul-moore.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] safesetid: don't print the raw value of a kuid_t
Message-ID: <ayMGEE8umU+y4T4s@hallyn.com>
References: <20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io>

On Wed, Dec 16, 2026 at 03:18:45PM -0500, Josef Bacik wrote:
> The warnings of SafeSetID have the raw values of a kuid_t and a kgid_t,
> which only happen to be the ids in the initial user namespace.
> 
> Use from_kuid() and from_kgid() instead.  No functional change.

Given that these are going to syslog, which presumably is read from
init_user_ns, I would think the kuid would be the most useful?

> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
>  security/safesetid/lsm.c        | 16 ++++++++++------
>  security/safesetid/securityfs.c |  8 ++++----
>  2 files changed, 14 insertions(+), 10 deletions(-)
> 
> diff --git a/security/safesetid/lsm.c b/security/safesetid/lsm.c
> index d5fb949050dd8..2e52898ce75cd 100644
> --- a/security/safesetid/lsm.c
> +++ b/security/safesetid/lsm.c
> @@ -118,7 +118,7 @@ static int safesetid_security_capable(const struct cred *cred,
>  		 * set*uid() (e.g. setting up userns uid mappings).
>  		 */
>  		pr_warn("Operation requires CAP_SETUID, which is not available to UID %u for operations besides approved set*uid transitions\n",
> -			__kuid_val(cred->uid));
> +			from_kuid(&init_user_ns, cred->uid));
>  		return -EPERM;
>  	case CAP_SETGID:
>  		/*
> @@ -132,7 +132,7 @@ static int safesetid_security_capable(const struct cred *cred,
>  		 * set*gid() (e.g. setting up userns gid mappings).
>  		 */
>  		pr_warn("Operation requires CAP_SETGID, which is not available to GID %u for operations besides approved set*gid transitions\n",
> -			__kgid_val(cred->gid));
> +			from_kgid(&init_user_ns, cred->gid));
>  		return -EPERM;
>  	default:
>  		/* Error, the only capabilities were checking for is CAP_SETUID/GID */
> @@ -171,12 +171,16 @@ static bool id_permitted_for_cred(const struct cred *old, kid_t new_id, enum set
>  	if (!permitted) {
>  		if (new_type == UID) {
>  			pr_warn("UID transition ((%d,%d,%d) -> %d) blocked\n",
> -				__kuid_val(old->uid), __kuid_val(old->euid),
> -				__kuid_val(old->suid), __kuid_val(new_id.uid));
> +				from_kuid(&init_user_ns, old->uid),
> +				from_kuid(&init_user_ns, old->euid),
> +				from_kuid(&init_user_ns, old->suid),
> +				from_kuid(&init_user_ns, new_id.uid));
>  		} else if (new_type == GID) {
>  			pr_warn("GID transition ((%d,%d,%d) -> %d) blocked\n",
> -				__kgid_val(old->gid), __kgid_val(old->egid),
> -				__kgid_val(old->sgid), __kgid_val(new_id.gid));
> +				from_kgid(&init_user_ns, old->gid),
> +				from_kgid(&init_user_ns, old->egid),
> +				from_kgid(&init_user_ns, old->sgid),
> +				from_kgid(&init_user_ns, new_id.gid));
>  		} else /* Error, new_type is an invalid type */
>  			return false;
>  	}
> diff --git a/security/safesetid/securityfs.c b/security/safesetid/securityfs.c
> index a71e548065a9d..945ace17e5705 100644
> --- a/security/safesetid/securityfs.c
> +++ b/security/safesetid/securityfs.c
> @@ -105,12 +105,12 @@ static int verify_ruleset(struct setid_ruleset *pol)
>  		if (_setid_policy_lookup(pol, rule->dst_id, INVALID_ID) == SIDPOL_DEFAULT) {
>  			if (pol->type == UID) {
>  				pr_warn("insecure policy detected: uid %d is constrained but transitively unconstrained through uid %d\n",
> -					__kuid_val(rule->src_id.uid),
> -					__kuid_val(rule->dst_id.uid));
> +					from_kuid(&init_user_ns, rule->src_id.uid),
> +					from_kuid(&init_user_ns, rule->dst_id.uid));
>  			} else if (pol->type == GID) {
>  				pr_warn("insecure policy detected: gid %d is constrained but transitively unconstrained through gid %d\n",
> -					__kgid_val(rule->src_id.gid),
> -					__kgid_val(rule->dst_id.gid));
> +					from_kgid(&init_user_ns, rule->src_id.gid),
> +					from_kgid(&init_user_ns, rule->dst_id.gid));
>  			} else { /* pol->type is an invalid type */
>  				res = -EINVAL;
>  				return res;
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-safesetid-ids-7c2002b82d2b
