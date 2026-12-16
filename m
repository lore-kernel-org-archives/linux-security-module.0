Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457645;
	b=x5zX0V8b8aA1J1P/XWk+69nERuz7WKwwAQe6CfAVMTgl5PF61bkj2ybyjkSWLmiHA+aC
	 jAz1kW6lecRmU7Ar3PhZzZunc7F2BrkuFZQczkPL5zdtBZi1qq7fuzGODD1OcKdFSs7oc
	 6ZSLcoZWreZt18fTJh+/rmxrZJdDS2bHSIIgYFKKlyAW8Gi0bF+EQ1E6oTpVNEGGtrCX2
	 V1N8ottf9Mdv0NFhScLDsyirlXHQWBo/nkewE+/p3BzJ+ner/Iab7r3GCjtwtcZOwd6cN
	 YUMuGoC6J4/M9RSeja5NOfljerczOdOkZNQ81qbNPJXXWsuEAvlOIUEj7VG61vGQ6jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457645;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=VCTruqEYLYh3neQ6NV1uwKNZzXC4QPv5TtgbPKRoEbY=;
	b=gINlCGf5FkTUuOc23YAdmqzk6S+kSBktvgUXotDB/ET+jqyI+jcwVmnIvBiM765zoKoQ
	 OTYU88RiY8A/VkuRgxGnoiWkQ2g6bTKDu5VVXHtx05w1gV/fr6ghjkS00CCsyWC1YLxX/
	 caGCbkDRLuAHMmwIq05vy2z2D2GX/G2F0LVb5oZjz6clBrDRcbDZxZ3hy2Zo9YHJ8xXD4
	 FmJ6Ol5UVsrXaPJ+4BackaKEX6CnoGRhk8B4zSEmuYh3A87HjGg273wIf2kmdTChF5jO6
	 UhkNdif4vGZVwIcKO+dr86XDF8WdCT+QWVaQdzOJNvJw6Ym0gEqfBIKUqGNzjTj039Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=QhZXKQUN;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FE9606A31D;
	Wed, 16 Dec 2026 21:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67FE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=QhZXKQUN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1797457642; bh=CIIs1A/30cdnxkaxuyN7QXhNimW7F4NuX8jHJ9AM3Wc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=QhZXKQUNTC1pdKWrb4zIPkcI28gMdp8FpeIkUS2nPOxceTkZPsDWFpODf0Xaq7jKn
	 ywjM7pVO2vRpDLXpaZPwv2uYj7PNKQEJeAk2NWVqNP6h78FA2seFj3FgD7pz2Smv8o
	 zEAkaj6Lmyjx4cporduGVhQTm5XNaFJlssfJBBHaP6BEbHnXe7nB25Hn1lCuj9JsMX
	 s4zRmTXOGuBYBqer+zNcdG8i4fT6RvCTAwvM6pH29EBmw7GFmTZzcZu/Boj6NsunUr
	 /Ypuql+ngLWvHTaosxhI7jLQTehh+/dHRmOKjCbuS43MYaim4/I2aXhuB8Y2DJ9krZ
	 bD6aqaL/doiwA==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id AD5D43FC; Wed, 16 Dec 2026 15:47:22 -0600 (CST)
Date: Wed, 16 Dec 2026 15:47:22 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Josef Bacik <josef@bacik.io>
Cc: Micah Morton <mortonm@chromium.org>, Paul Moore <paul@paul-moore.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] safesetid: don't print the raw value of a kuid_t
Message-ID: <ayMG6nruT+JAv70w@hallyn.com>
References: <20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io>
 <ayMGEE8umU+y4T4s@hallyn.com>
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
In-Reply-To: <ayMGEE8umU+y4T4s@hallyn.com>

On Wed, Dec 16, 2026 at 03:43:44PM -0600, Serge E. Hallyn wrote:
> On Wed, Dec 16, 2026 at 03:18:45PM -0500, Josef Bacik wrote:
> > The warnings of SafeSetID have the raw values of a kuid_t and a kgid_t,
> > which only happen to be the ids in the initial user namespace.
> > 
> > Use from_kuid() and from_kgid() instead.  No functional change.
> 
> Given that these are going to syslog, which presumably is read from
> init_user_ns, I would think the kuid would be the most useful?

Actually is there an actual change in behavior here?  You are
always converting to a uid in the init_user_ns, which should always
be the same as __kuid_val().

In fact isn't there a patchset which special cases from_kuid(ns, x)
to skip the map_id_up() and just return kuid_val when
ns == &init_user_ns?

> > Signed-off-by: Josef Bacik <josef@bacik.io>
> > ---
> >  security/safesetid/lsm.c        | 16 ++++++++++------
> >  security/safesetid/securityfs.c |  8 ++++----
> >  2 files changed, 14 insertions(+), 10 deletions(-)
> > 
> > diff --git a/security/safesetid/lsm.c b/security/safesetid/lsm.c
> > index d5fb949050dd8..2e52898ce75cd 100644
> > --- a/security/safesetid/lsm.c
> > +++ b/security/safesetid/lsm.c
> > @@ -118,7 +118,7 @@ static int safesetid_security_capable(const struct cred *cred,
> >  		 * set*uid() (e.g. setting up userns uid mappings).
> >  		 */
> >  		pr_warn("Operation requires CAP_SETUID, which is not available to UID %u for operations besides approved set*uid transitions\n",
> > -			__kuid_val(cred->uid));
> > +			from_kuid(&init_user_ns, cred->uid));
> >  		return -EPERM;
> >  	case CAP_SETGID:
> >  		/*
> > @@ -132,7 +132,7 @@ static int safesetid_security_capable(const struct cred *cred,
> >  		 * set*gid() (e.g. setting up userns gid mappings).
> >  		 */
> >  		pr_warn("Operation requires CAP_SETGID, which is not available to GID %u for operations besides approved set*gid transitions\n",
> > -			__kgid_val(cred->gid));
> > +			from_kgid(&init_user_ns, cred->gid));
> >  		return -EPERM;
> >  	default:
> >  		/* Error, the only capabilities were checking for is CAP_SETUID/GID */
> > @@ -171,12 +171,16 @@ static bool id_permitted_for_cred(const struct cred *old, kid_t new_id, enum set
> >  	if (!permitted) {
> >  		if (new_type == UID) {
> >  			pr_warn("UID transition ((%d,%d,%d) -> %d) blocked\n",
> > -				__kuid_val(old->uid), __kuid_val(old->euid),
> > -				__kuid_val(old->suid), __kuid_val(new_id.uid));
> > +				from_kuid(&init_user_ns, old->uid),
> > +				from_kuid(&init_user_ns, old->euid),
> > +				from_kuid(&init_user_ns, old->suid),
> > +				from_kuid(&init_user_ns, new_id.uid));
> >  		} else if (new_type == GID) {
> >  			pr_warn("GID transition ((%d,%d,%d) -> %d) blocked\n",
> > -				__kgid_val(old->gid), __kgid_val(old->egid),
> > -				__kgid_val(old->sgid), __kgid_val(new_id.gid));
> > +				from_kgid(&init_user_ns, old->gid),
> > +				from_kgid(&init_user_ns, old->egid),
> > +				from_kgid(&init_user_ns, old->sgid),
> > +				from_kgid(&init_user_ns, new_id.gid));
> >  		} else /* Error, new_type is an invalid type */
> >  			return false;
> >  	}
> > diff --git a/security/safesetid/securityfs.c b/security/safesetid/securityfs.c
> > index a71e548065a9d..945ace17e5705 100644
> > --- a/security/safesetid/securityfs.c
> > +++ b/security/safesetid/securityfs.c
> > @@ -105,12 +105,12 @@ static int verify_ruleset(struct setid_ruleset *pol)
> >  		if (_setid_policy_lookup(pol, rule->dst_id, INVALID_ID) == SIDPOL_DEFAULT) {
> >  			if (pol->type == UID) {
> >  				pr_warn("insecure policy detected: uid %d is constrained but transitively unconstrained through uid %d\n",
> > -					__kuid_val(rule->src_id.uid),
> > -					__kuid_val(rule->dst_id.uid));
> > +					from_kuid(&init_user_ns, rule->src_id.uid),
> > +					from_kuid(&init_user_ns, rule->dst_id.uid));
> >  			} else if (pol->type == GID) {
> >  				pr_warn("insecure policy detected: gid %d is constrained but transitively unconstrained through gid %d\n",
> > -					__kgid_val(rule->src_id.gid),
> > -					__kgid_val(rule->dst_id.gid));
> > +					from_kgid(&init_user_ns, rule->src_id.gid),
> > +					from_kgid(&init_user_ns, rule->dst_id.gid));
> >  			} else { /* pol->type is an invalid type */
> >  				res = -EINVAL;
> >  				return res;
> > ---
> > base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> > change-id: 20261215-b4-safesetid-ids-7c2002b82d2b
