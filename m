Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869650;
	b=w68p4nmJVvVyp5mDX24a62egXx9RiXPMYK4HRoHYWPVyMTtwLmm3e0hhn1SkDfQx0Ka5
	 HWVWqdGzJKOhu1xjsTxtFsynSZlgIzKvT2K3H2hx4yEiGhF8Afek1KVpXp+IuWv+EGx6Y
	 HwdDvYORMi2spOdEHMj1UIxIQPeciUOM+FmGnuiR81e4AS/LzQa6dw9szRtBjTTF8CfNS
	 /MTSuA0QK+FqMF7shv3U3KoxWoweibRB4+eR0mKSjdpV8CkIZMyfW5DAltLj6B7WTyI0M
	 a4zxS6p+tdDoEbfWLP3DwcCXUqDTc59ANUl2DZ9dKBUAPwLgBTDQO6yY7iWybAU1VUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=QeX10P8co8h4TGZ8qBB7qmWQmXwnPOINiffUZww5woM=;
	b=cNast5dRw5hEZtKUlPQIKuNUYElYSEJUqikANVh6wws0p9KIoPOIex11OB79u9mOps/3
	 ttTSjPzNIb/qVXqhTKJKWInh2TjyFPhyo4GbwDnNrTHw8c8Ke4XfSDonLaH1++YPJYO1w
	 S7X1r9LIeLnXN2tsL2zNvi4BC2KS9Xf+uKb3dFPbQhKuzrXbYEzWqpbJWzdDe+EE5AB+p
	 XSY3+1BKDdF42iO3q0jZtyLJbbzA2HXmoEJ7ukDsoeSp9ZnO5d9RTtmdp4Miur87bh2Be
	 e6VAqZrbeqrkIcbFoqVrbdRqQRYc2Wg2kCNDOe+Pq5n8Vfj+KQq9gbX9LaTbpKYMuBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=dImm9+BJ;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C6D606A31A
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 02:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16C6D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=dImm9+BJ
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949680e6d82so137808185a.2
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 18:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796869649; x=1797474449; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeX10P8co8h4TGZ8qBB7qmWQmXwnPOINiffUZww5woM=;
        b=dImm9+BJ3gf6a5FNqQ9EFEnKSr9M8vVETtTekNzHuBRb1bkCW/h5TuTr2JPOyueKcX
         t7XaEvOE7uuM05oszl2VNFM93w4cAdnmIdipwQkwCYPDrCe9KqcsnE1R+eBMH1SZMniU
         ZrXZfJA//h2uUvoaveEvgYcJay3YM2t1GeXvaL8n2TZy78pGvqH+3QCwUtCGj1QXaGou
         qvZBqhyDzBS3u4jakbdD8V122LRu9BsqERIr97xXxbmuX4oaY2/Po+j23WXbK3DInaF0
         4wSlE/Bp6aa/rgWpmcm62P8iVJFV8wPDEi0bcyYe8XhLtS2cSzWTs0P8WWMovGoHX8hA
         7f2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869649; x=1797474449;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QeX10P8co8h4TGZ8qBB7qmWQmXwnPOINiffUZww5woM=;
        b=t4vFywgEqY27PRvT4OQKNuGH2Te/kHwykfl5RBMs943MRsqhbzY2A4jfl2EYvu5Fre
         EvuVIMOZU5TXmPR5fPzcQnAx71lTvkhqmANcIOeUUPYDPcWXgOh8ffQV89YUXHe4gPmn
         HQO4YI/ElVSJNRrHaHqvab7LWBXOd4Xpp+asbUMsup1QTPzUDyDsHhxrfvP4O2R182DS
         eZfDu6F9yYn/hphwG0n1pw1nrrU6Mj/m64KUz2qSpHh27zVBOvhpESZ7waSxhiY26KcW
         t+5oII+OD6QWKNjCCSKrDU8321xqdMkz5lY2g2Sl6yIzdGiYHenqF1bpnLUv8r74glOZ
         OgnA==
X-Forwarded-Encrypted: i=1; AL+hErHiaonPPRGlu8hIMJlDZkLARhzjZyHswMbqpDOfHmsTOn5FLfzD3PHR6zWbJrAtU5gN6rN0W2hYQPKK+9V8aDVypGZjLko=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WBQyXRClTc+ucM3dsn1fhmu25uBNfb38Dtt40y2agyk/7jhEG
	501M+YdiKVeLfREl/0XC2gSlkQmMduPjXjueumiw/oQMt/OsDzweuKp6gN8g7Tej+w==
X-Gm-Gg: AZFdTZeYqA7fboTnQEGvQk1UeM/aSnEkxe7K5DAesB4oXxG5Dc/dvnaJnLZbYAbIGLH
	iOdO8wwX3r6NmHRenRNbO+pZ5x6VDWe9S4HPYgXT+KaHJayJQUq6U21T0wEz4J49N5xVLV0iLkC
	Awq5xYLg/0nf1AnZ/ZG1c7TRE8LXA31RrzvBL1wYHWnvrL6YzoDy2SI+c5F7RqkVms/057mnV2O
	iiQJqaN3CyviVbjV9gHVi5dLKflVopttMpQiKeiXsOj3QdXdz5kZTi+FBdZ3e0YdQLf+lr7G1IF
	C1BlZzsgSzcxp0sTjdgFLykmdNwyJTt0fJ33oluLjgOzpbGwaUcKgrqGoC/xWOxy/OYN2pVm6gc
	gXntwnlu++PM0A3UvVC3Ip8jjtZE6QyuOwiT2gibks1gzY0F4UGU3wHroV4XO27e0m+w3Q0EOB0
	kYJMov58kmxlSdbZ4TSmhGMtAXZs+isoKheyvmZtnAD6eg2ZcAzpFVGK5Y8Txs0GePHgSJQBRC0
	DwMT0/idRziws13aZ+Ypa7W3Wc2ezSkIXrymHkjjrphyUzC5SsDr2CvhmIVHvKYcX0wxKb7C5ag
	+1FflEeX5pbefJjGrN1+oZmA4/mrJpAezbY36aLdvEa8TfPkLSQV0ta99lMy2udTtO6sxZ646Zj
	VVVEWaNMPPiXOZBvlGW9qANEuF33IXA==
X-Received: by 2002:a05:620a:1b87:b0:939:a199:45b4 with SMTP id af79cd13be357-94ac2e7183bmr820499385a.39.1796869648825;
        Wed, 09 Dec 2026 18:27:28 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f0bb7sm324618785a.9.2026.12.09.18.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:27:28 -0800 (PST)
Date: Wed, 09 Dec 2026 21:27:27 -0500
Message-ID: <af05da939ea7510bdce8f39a26f033dd@paul-moore.com>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 
Content-Type: text/plain; charset=UTF-8 
Content-Transfer-Encoding: 8bit 
X-Mailer: pstg-pwork:20261209_2027/pstg-lib:20261209_1724/pstg-pwork:20261209_2027
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, Serge Hallyn <sergeh@kernel.org>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>, John Johansen <john.johansen@canonical.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Stephen Smalley <stephen.smalley.work@gmail.com>, linux-security-module@vger.kernel.org, kernel-team@cloudflare.com, Serge Hallyn <serge@hallyn.com>
Subject: Re: [PATCH v1] lsm: Set PF_SUPERPRIV only when all mmap_addr hooks  allow a mapping
References: <20261118165603.2573289-1-mic@digikod.net>
In-Reply-To: <20261118165603.2573289-1-mic@digikod.net>

On Nov 18, 2026 =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net> wrote:
> 
> cap_mmap_addr() sets PF_SUPERPRIV when commoncap grants CAP_SYS_RAWIO
> for a mapping below vm.mmap_min_addr, before the other LSMs' mmap_addr
> hooks run.  If one of them then denies the mapping (e.g. SELinux's
> mmap_zero check), process accounting still reports a use of privileges.
> 
> Set the flag in security_mmap_addr() once all hooks allowed the mapping,
> as ns_capable() does after security_capable().  commoncap runs first and

Minor correction, I believe you mean ns_capable_common() in the line
above.

> denies such a mapping without CAP_SYS_RAWIO, so a successful hook chain
> means that the capability was used.
> 
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Serge Hallyn <serge@hallyn.com>
> Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> Reported-by: Günther Noack <gnoack@google.com>
> Closes: https://patch.msgid.link/avxjfHybQBcATFKV@google.com
> Fixes: 9c0d90103c7e ("Capabilities: move cap_file_mmap to commoncap.c")
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> Reviewed-by: Serge Hallyn <serge@hallyn.com>
> ---
>  include/linux/security.h | 6 +++++-
>  security/commoncap.c     | 6 +-----
>  security/security.c      | 7 ++++++-
>  3 files changed, 12 insertions(+), 7 deletions(-)
> 
> diff --git a/include/linux/security.h b/include/linux/security.h
> index 1e89bc1fec17..faf118b58ade 100644
> --- a/include/linux/security.h
> +++ b/include/linux/security.h
> @@ -1209,7 +1209,11 @@ static inline int security_mmap_backing_file(struct vm_area_struct *vma,
>  
>  static inline int security_mmap_addr(unsigned long addr)
>  {
> -	return cap_mmap_addr(addr);
> +	int rc = cap_mmap_addr(addr);
> +
> +	if (!rc && addr < dac_mmap_min_addr)
> +		current->flags |= PF_SUPERPRIV;

Aside from the typo (?) in the description, I think this patch looks
fine, and it fixes a real bug.  Serge had mentioned preferring (rc == 0)
as opposed to (!rc), would you have a problem if I changed the
conditional to the following while merging (I tend to prefer the extra
parenthesis, even if they aren't strictly necessary)?

  if ((rc == 0) && (addr < dac_mmap_min_addr))

I'm personally less bothered about open coding the flag setting in the
two different security_mmap_addr() instances as they are the same
function, but I can understand Serge's concern.  In this case I think
creating a common helper is more code than it is worth.

> +	return rc;
>  }
>  
>  static inline int security_file_mprotect(struct vm_area_struct *vma,
> diff --git a/security/commoncap.c b/security/commoncap.c
> index 9794a594bdd9..36c7b394867d 100644
> --- a/security/commoncap.c
> +++ b/security/commoncap.c
> @@ -1471,13 +1471,9 @@ int cap_mmap_addr(unsigned long addr)
>  {
>  	int ret = 0;
>  
> -	if (addr < dac_mmap_min_addr) {
> +	if (addr < dac_mmap_min_addr)
>  		ret = cap_capable(current_cred(), &init_user_ns, CAP_SYS_RAWIO,
>  				  CAP_OPT_NONE);
> -		/* set PF_SUPERPRIV if it turns out we allow the low mmap */
> -		if (ret == 0)
> -			current->flags |= PF_SUPERPRIV;
> -	}
>  	return ret;
>  }

I believe there is another issue we need to consider: Smack currently
defines its mmap_addr callback as cap_mmap_addr.  Granted, I suspect this
may be a holdover from the bad old days when capabilities had to be wired
up directly into each LSM, but we should check with Casey.  It also
shouldn't technically matter since the flag setting doesn't go away, it
just moves, but still, let's make sure Casey is aware and okay with this.

> diff --git a/security/security.c b/security/security.c
> index 36365fac5801..fd6717de31ad 100644
> --- a/security/security.c
> +++ b/security/security.c
> @@ -2687,7 +2687,12 @@ EXPORT_SYMBOL_GPL(security_mmap_backing_file);
>   */
>  int security_mmap_addr(unsigned long addr)
>  {
> -	return call_int_hook(mmap_addr, addr);
> +	int rc = call_int_hook(mmap_addr, addr);
> +
> +	/* commoncap granted CAP_SYS_RAWIO and no LSM denied the mapping. */
> +	if (!rc && addr < dac_mmap_min_addr)
> +		current->flags |= PF_SUPERPRIV;

Same as above.

> +	return rc;
>  }
>  
>  /**
> -- 
> 2.56.0

--
paul-moore.com
