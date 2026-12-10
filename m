Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.157.188.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915824;
	b=KVn80ChYjOYksb1+2nvowGEq6g66qpkugwU+B+K5RpbF9eOjT7odtwx/v99pmUWOMbwM
	 KOmgvfErXb92rTAL65llIgRuUIjFG/0wSexz1RjmuHZUrql9xaFgWdG0G/rP+fg/ZmB4C
	 HDkmSx6bhG/miIEichcoOMery9PebMi+xSGmtobj7WULP0RjnPTSqsZBFMSQZcmjB8lgF
	 rOLNZiroJgfuRSiGNlVbRVBviMs0Je2dI8dLbs9PQaq9dp9E5T5qk3oQhgOjRXu/ntp/w
	 dou4aWIO9zmNObp2a2VihheGAFGsHvloO73JxmwPA6xKvulbsxLDN2Q4MQX4wPZV+9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Infomaniak-Routing;
	bh=zTOyo2NyTElUKr2cC1dwK6xT5PINw/VuKnHMd7GCXAU=;
	b=Z24DalDZBvrZtlCyckzaKeaWggqqys4XlQX60IYub3VxWcic2C7YFv0y/5B7u9vBrB+B
	 B+bhCGp35qNhzMJA5799Vak3Yplvcfonc0QGVMmzpif9QE4e/e7OH/N+/rSw72DY6VB7s
	 o3KUcq6oHgROO1MbB54N+YOTldP/f5m34CI0lZypblxhZrtEXqJxgmrnFA5o4Ajnal1ok
	 GGOiFRWnG+vZvmK/9MbzOOIZKJ0fUBsiLSKbcUWTlGA3FDqzK+Dts5hyavt2guet6hLk3
	 fHy3fpcvApEhsY/2DuV8zqMaG833XsOVTjpBw40A+IZxHRnbyf0xeqGkQ+FrX5EEFPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=ttYQwCFo;
	arc=none smtp.remote-ip=45.157.188.8
Received: from smtp-bc08.mail.infomaniak.ch (smtp-bc08.mail.infomaniak.ch [45.157.188.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAE7606A31D
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 15:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EAE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=ttYQwCFo
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch [10.4.36.107])
	by smtp-3-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jlbsK4xL1z5fm;
	Thu, 10 Dec 2026 16:16:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1796915813;
	bh=zTOyo2NyTElUKr2cC1dwK6xT5PINw/VuKnHMd7GCXAU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ttYQwCFoQULrfFS0kBGHvqPQH5K61rPbOD3Ejuj56UIAcTvrYRIoEISALaWldZnAT
	 d2StL93+juUDwJcr28RCRpRNdc/JmEIBnxb7wMJjESWsGuHm/H56OpTRk2T+OiZcHf
	 XJN7vkivksex49GdDslzxtX9Gt1/uJhVmxH9uLvk=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jlbsH61VGz17H;
	Thu, 10 Dec 2026 16:16:51 +0100 (CET)
Date: Thu, 10 Dec 2026 16:16:44 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: Paul Moore <paul@paul-moore.com>, 
	Casey Schaufler <casey@schaufler-ca.com>
Cc: Serge Hallyn <sergeh@kernel.org>, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, John Johansen <john.johansen@canonical.com>, 
	KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, linux-security-module@vger.kernel.org, 
	kernel-team@cloudflare.com, Serge Hallyn <serge@hallyn.com>
Subject: Re: [PATCH v1] lsm: Set PF_SUPERPRIV only when all mmap_addr hooks
 allow a mapping
Message-ID: <20261210.BoPup5chee8r@digikod.net>
References: <20261118165603.2573289-1-mic@digikod.net>
 <af05da939ea7510bdce8f39a26f033dd@paul-moore.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <af05da939ea7510bdce8f39a26f033dd@paul-moore.com>
X-Infomaniak-Routing: alpha

On Wed, Dec 09, 2026 at 09:27:27PM -0500, Paul Moore wrote:
> On Nov 18, 2026 =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net> wrote:
> > 
> > cap_mmap_addr() sets PF_SUPERPRIV when commoncap grants CAP_SYS_RAWIO
> > for a mapping below vm.mmap_min_addr, before the other LSMs' mmap_addr
> > hooks run.  If one of them then denies the mapping (e.g. SELinux's
> > mmap_zero check), process accounting still reports a use of privileges.
> > 
> > Set the flag in security_mmap_addr() once all hooks allowed the mapping,
> > as ns_capable() does after security_capable().  commoncap runs first and
> 
> Minor correction, I believe you mean ns_capable_common() in the line
> above.
> 
> > denies such a mapping without CAP_SYS_RAWIO, so a successful hook chain
> > means that the capability was used.
> > 
> > Cc: Paul Moore <paul@paul-moore.com>
> > Cc: Serge Hallyn <serge@hallyn.com>
> > Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> > Reported-by: Günther Noack <gnoack@google.com>
> > Closes: https://patch.msgid.link/avxjfHybQBcATFKV@google.com
> > Fixes: 9c0d90103c7e ("Capabilities: move cap_file_mmap to commoncap.c")
> > Signed-off-by: Mickaël Salaün <mic@digikod.net>
> > Reviewed-by: Serge Hallyn <serge@hallyn.com>
> > ---
> >  include/linux/security.h | 6 +++++-
> >  security/commoncap.c     | 6 +-----
> >  security/security.c      | 7 ++++++-
> >  3 files changed, 12 insertions(+), 7 deletions(-)
> > 
> > diff --git a/include/linux/security.h b/include/linux/security.h
> > index 1e89bc1fec17..faf118b58ade 100644
> > --- a/include/linux/security.h
> > +++ b/include/linux/security.h
> > @@ -1209,7 +1209,11 @@ static inline int security_mmap_backing_file(struct vm_area_struct *vma,
> >  
> >  static inline int security_mmap_addr(unsigned long addr)
> >  {
> > -	return cap_mmap_addr(addr);
> > +	int rc = cap_mmap_addr(addr);
> > +
> > +	if (!rc && addr < dac_mmap_min_addr)
> > +		current->flags |= PF_SUPERPRIV;
> 
> Aside from the typo (?) in the description, I think this patch looks
> fine, and it fixes a real bug.  Serge had mentioned preferring (rc == 0)
> as opposed to (!rc), would you have a problem if I changed the
> conditional to the following while merging (I tend to prefer the extra
> parenthesis, even if they aren't strictly necessary)?
> 
>   if ((rc == 0) && (addr < dac_mmap_min_addr))
> 
> I'm personally less bothered about open coding the flag setting in the
> two different security_mmap_addr() instances as they are the same
> function, but I can understand Serge's concern.  In this case I think
> creating a common helper is more code than it is worth.
> 
> > +	return rc;
> >  }
> >  
> >  static inline int security_file_mprotect(struct vm_area_struct *vma,
> > diff --git a/security/commoncap.c b/security/commoncap.c
> > index 9794a594bdd9..36c7b394867d 100644
> > --- a/security/commoncap.c
> > +++ b/security/commoncap.c
> > @@ -1471,13 +1471,9 @@ int cap_mmap_addr(unsigned long addr)
> >  {
> >  	int ret = 0;
> >  
> > -	if (addr < dac_mmap_min_addr) {
> > +	if (addr < dac_mmap_min_addr)
> >  		ret = cap_capable(current_cred(), &init_user_ns, CAP_SYS_RAWIO,
> >  				  CAP_OPT_NONE);
> > -		/* set PF_SUPERPRIV if it turns out we allow the low mmap */
> > -		if (ret == 0)
> > -			current->flags |= PF_SUPERPRIV;
> > -	}
> >  	return ret;
> >  }
> 
> I believe there is another issue we need to consider: Smack currently
> defines its mmap_addr callback as cap_mmap_addr.  Granted, I suspect this
> may be a holdover from the bad old days when capabilities had to be wired
> up directly into each LSM, but we should check with Casey.  It also
> shouldn't technically matter since the flag setting doesn't go away, it
> just moves, but still, let's make sure Casey is aware and okay with this.

Casey, please take a look.

> 
> > diff --git a/security/security.c b/security/security.c
> > index 36365fac5801..fd6717de31ad 100644
> > --- a/security/security.c
> > +++ b/security/security.c
> > @@ -2687,7 +2687,12 @@ EXPORT_SYMBOL_GPL(security_mmap_backing_file);
> >   */
> >  int security_mmap_addr(unsigned long addr)
> >  {
> > -	return call_int_hook(mmap_addr, addr);
> > +	int rc = call_int_hook(mmap_addr, addr);
> > +
> > +	/* commoncap granted CAP_SYS_RAWIO and no LSM denied the mapping. */
> > +	if (!rc && addr < dac_mmap_min_addr)
> > +		current->flags |= PF_SUPERPRIV;
> 
> Same as above.

I'm fine with Serge's and your preferences.  Please take it with your
changes. Thanks.

> 
> > +	return rc;
> >  }
> >  
> >  /**
> > -- 
> > 2.56.0
> 
> --
> paul-moore.com
> 
