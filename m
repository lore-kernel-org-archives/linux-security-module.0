Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807207;
	b=nvYtnAU9uczMiCuA7HnWZe04Apg603dua+/rDWoMmqH4cnETlO14K4ypG0SffIFST28G
	 RIVQOdXA5sUmQYVjn1R6tUloGMHz/12II2pyOHVrN9HjjdGsXsKT8/fYU9YK++wJ7Z43r
	 pb8tvjD2h8mR/zUlsfizyTHCy/0WA2QiFIJmm5xMb/stIbgc1NrmJyTakr+WY2DbCcIPk
	 Mc8b1Nsqie1WZdu3zAucBlX5Bab0bj4uNbjB2/iYiM4JQwImWaT1J1LrfO7y1TLZ8DLYg
	 tPIUxgPDViiLLQ1+RcBbgVfvtznBe+u355TrfGRoJUWv6ceJqOI3QiVaUQypXSJg2dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807207;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4+PLx4yITHWMvd0WAYwP2mBN0zq9kDxKgriNVFFerbo=;
	b=vrcnO0GV+Ja7v+y8b20A2pqcaOgCEIYAM4zAJ1Ul5fao+QCqTf2KktQqStBh5iSvQuQe
	 pm457rIXJqS1wjAuWB6aLCrETyj81ob11vKHxCR5ODyNUMNSHa3gfxNpmrOvk+Hpt5MZw
	 88rxIxw2FSEqO7XcmopM38mBD2ySPSV7DVPxrdmnl4bPtl4tyP/9+ovfEGYcU37dMKb3E
	 uc/CXbybfyxcHNY1RobZYIha21BW2zL9L9DgTdPEFxIArDw4JfBzHiQZ/1G/DMud7naZ0
	 z1JW5eZaxnbF3UEIukHipTu2/MyXd13ODMW5BwClqDwCdIMmlPsHWpHG6tBx5aMlK7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b="Z/TORyx1";
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90221606A683
	for <linux-security-module@vger.kernel.org>; Fri,  1 Jan 2027 12:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90221606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=Z/TORyx1
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id EB16A40017
	for <linux-security-module@vger.kernel.org>; Fri,  1 Jan 2027 12:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1798807204;
	bh=4+PLx4yITHWMvd0WAYwP2mBN0zq9kDxKgriNVFFerbo=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type;
	b=Z/TORyx1A/hF9Acd75IavB4sDNFE9t93V/1XiIdzWdAcN6qKe+lK4/iPLhK1zbKlK
	 zuNvQhoc5UYuxoLdMprfkZePKW5XsY8VuK50geQtXPCXdVvH0hWIeG6Koe9E8Y6zUa
	 1owmUWvJNtLX4dgt3S4v6v9LAm6j0BiNHifIc4RNUZzaSKT08lXAgHXg7GqzKouuwi
	 nBIWuaTT/u2Bidd5B7mTGSjvPBFanuZfNwQiRRWvkSIw1nQ5sN/TNTLsk23FBe7zXI
	 3LT/7SjixZ49PB7udaMP0LZvMzBwQVAArqDo4FyZyd3gTa60Wl7KidEfJi+N2Yddvu
	 LCIViLnmuGS3tfmyM+nGgFWQCEvsDlP8ZmwM8tqfncUFkCavCn2XVDC90L0pgdMbHN
	 v6a70zgzjpsBA6fwXAXzSeylNA/E5W68jXFbWOIt6U45LTT/x6jxcf6BT198Nak29w
	 iD8PMMXBd6yc1e6meFCoOlgj1I1UJQH3ludzXgP8y0YjUGNNA9LY8CVP6Oa1Y26xyh
	 j/X0VxSAvBl5j12W4anVr7m56msZx6uo5BXA2AEJXB5jT1HMYGllU2bEpqm3qsz2Xr
	 KE28ZLyZ/1uUtzCD/SqaXOf3KNfC4qPW6rrGA316adBEohsgOa1VDiLBXeLld4KEKX
	 4PaYBhrxnItHUzTAu7kqP2E0=
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso6803462a12.3
        for <linux-security-module@vger.kernel.org>; Fri, 01 Jan 2027 04:40:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798807202; x=1799412002;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4+PLx4yITHWMvd0WAYwP2mBN0zq9kDxKgriNVFFerbo=;
        b=IIB1o2dbxKjVLmaswsV9Em60RK2nrF70StgHOc1zTmUrpH+Rj595s7USlFiyKgpA1q
         vOV3jbn2M45YV0cg5/H9f2hPfJeRv3tJ8+DvfSFo3iu8hLIxfF6e5dW5i+LcbXdSRwAf
         giHkNG88Bu6fjewe88J9oDvtY1SgJvlXqr8S/0bXkonvlEFS8vKLYXVxomm1d3GWjS51
         RR5l8GeHZ7TFhD+SKSpFPtfm9izdbj3YnSj+bi41nUGUrFXEf+3OfwBk9DqqJaIso2ca
         hj1QTo4lMg2mQQKk4Q+E77DueYWj43ULxNkHz19oU/adlUFSbrqFcyi1Tg5IHbf1RfAo
         +FFg==
X-Forwarded-Encrypted: i=1; AL+hErE8aeHb6l7vSI6oXXhjY2phcQyTpX0+RTEuYTJKfxPtx4u7F466NoEtn/zCTD9ODzvXaHtI7h9Wk8oKAItOpeYrTI0SX6A=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIQ/OhWDFo0qJFQKoQHL7g9Jl5TF4e7KHX7XWk6Nr1GrzbG9Hh
	gjcfUxrdAoMWwIImUFpyU97puUE8Ign4+i06hgbWRK3/rh+bXjHwfJfRMEUCaMnyVb8EHBy9Guh
	GdiG8rq2uoVuUzL1Xd9GOed3sVbdBYBpDteHiyDjc/rXik6QoBbDMxr5XXQHDGurgRy/DSuJH7G
	bHhg4Qa1/mL6XeC50cNg==
X-Gm-Gg: AZFdTZfLvitdCzOwpvcPPYLkKKEI1yBa3gIrduXtXIHlfmaNhlHFB/xBqn4ElfK3Jti
	kPgbG0ijkucXY45Sd0DqVBuJ0lc+ck+Uyq2WvxCoJDOtbcjoBHf69cpuY4R4BcAAW+yJSFyUOJV
	Pqejb3rUBB7OgadUj4t6hWU887MwGwAMGZxsmftfpxavN4J+9uq7M1qPZQUr6L8dMTWzAi1B4cs
	UCB15xACNKjfcAiw+wLWQ13MMHWI5qbnxvyh13k2hCN3qX4U4rbgJKXTKgPPgfZ7u3vHrOw5j+5
	mqh7t9yrve4d/nb6PiH1jKJz5QpmkW9PvRkjkSC5LYrjUveCbKcOtONnrNUXlz0gxwP6mjcec2n
	oqiPYOREwkf7x0rytBcB6YRwVaMu/pNHcURJiVx2eM+FXMnMMowaWGcF1Y+PWCkTeRjdJBXPNUQ
	==
X-Received: by 2002:a17:90a:d2d0:b0:3bc:ce5b:1f0d with SMTP id 98e67ed59e1d1-3bcce5b2106mr7101093a91.0.1798807201861;
        Fri, 01 Jan 2027 04:40:01 -0800 (PST)
X-Received: by 2002:a17:90a:d2d0:b0:3bc:ce5b:1f0d with SMTP id 98e67ed59e1d1-3bcce5b2106mr7101086a91.0.1798807201428;
        Fri, 01 Jan 2027 04:40:01 -0800 (PST)
Received: from [192.168.192.72] ([50.47.133.238])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm36087928a91.4.2027.01.01.04.40.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 04:40:00 -0800 (PST)
Message-ID: <cec5251c-e72b-4df7-9578-c2aa8470c403@canonical.com>
Date: Fri, 1 Jan 2027 04:39:59 -0800
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] Revert "userns: Let LSMs deny the CAP_SETFCAP
 snapshot for mapping uid 0"
To: "Dr. David Alan Gilbert" <linux@treblig.org>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>,
 Christian Brauner <brauner@kernel.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <serge@hallyn.com>, =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?=
 <mic@digikod.net>, Bradley Morgan <bradley.morgan@linux.dev>,
 Stephen Smalley <stephen.smalley.work@gmail.com>,
 =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>,
 Georgia Garcia <georgia.garcia@canonical.com>,
 James Morris <jmorris@namei.org>,
 Adam Williamson <adamwill@fedoraproject.org>,
 linux-security-module@vger.kernel.org, selinux@vger.kernel.org,
 apparmor@lists.ubuntu.com, linux-fsdevel@vger.kernel.org,
 regressions@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261231190023.147890-1-danishkhateeb03@gmail.com>
 <20261231190023.147890-3-danishkhateeb03@gmail.com>
 <8b597657-1547-4df4-a900-f82a18b4647a@canonical.com>
 <azbz2NP8DM9r5wCs@gallifrey>
Content-Language: en-US
From: John Johansen <john.johansen@canonical.com>
Autocrypt: addr=john.johansen@canonical.com; keydata=
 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 lT9Q
Organization: Canonical
In-Reply-To: <azbz2NP8DM9r5wCs@gallifrey>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/31/26 16:31, Dr. David Alan Gilbert wrote:
> * John Johansen (john.johansen@canonical.com) wrote:
>> On 12/31/26 11:00, Danish Khateeb wrote:
>>> This reverts commit 2397c70f76451e3d6b8f85458229b8f93b1f5cb7.
>>>
>>> That commit asks the LSMs for CAP_SETFCAP whenever a user namespace is
>>> created, and if they deny it, the namespace can't map uid 0. Existing
>>> policies never had to allow that. In Fedora, xdm_t can create user
>>> namespaces but lacks cap_userns { setfcap }, so bubblewrap, which nests
>>> two of them, fails there:
>>>
>>>     bwrap: setting up uid map: Operation not permitted
>>>
>>> GTK loads images in such a sandbox, so lightdm-gtk-greeter aborts and
>>> there is no login screen.
>>>
>>> This reopens the gap that the commit closed. As in v7.4, a task can map
>>> uid 0 in a namespace it creates even if an LSM denies it CAP_SETFCAP.
>>> Fixing that needs a way that doesn't break existing policies.
>>>
>>
>> 1. There are valid reasons to deny it. Mapping uid 0 is a security sensitive
>>     operation, and it should be controlled.
>> 2. LSMs don't have to deny it. It is determined by the policy.
>>
>> So why shouldn't this be done at the LSM policy level, which is possible,
>> instead of taking away the ability for the LSM to mediate the usage.
>>
>> The argument for the revert could be applied to almost every LSM hook.
> 
> I think the argument for the revert is it's broken existing userspace
> and it takes some thinking to figure out a clean fix.
> 
I get that. The point I was making is security systems/policy do that
all the time. Some times the correct solution is to fix policy, some
times its fixing the kernel.

In this case I do think fixing the kernel is likely the better solution,
as the new CAP_SETFCAP check, conflates (at least from the LSMs pov) a
previously existing check with this new use case. So we already have
existing policy that doesn't want to allow CAP_SETFCAP and that is being
applied to this use case.

But I would like to hear from Serge on this. The specific patch being
reverted is a fix to db2e718a47984b9d71ed890eb2ea36ecf150de18. being a fix
I don't think a simple revert to just 2397c70f76451e3d6b8f85458229b8f93b1f5cb7
is necessarily the correct solution here.

>> Now if the argument is lets not conflate CAP_SETFCAP, and add a new LSM
>> hook for this instead. That is something I can agree with.
> 
> I don't know the LSM detail; but generally if you're adding a new check
> you can't break existing (sane) userspace. This is of course a pain,

but it doesn't break systems that don't have an LSM enabled. That is the
case that can't break. An LSM should enforce its policy, and that can
cause failures.

Its easy to have an LSM fail new checks, and from a security pov failing
closed is the correct thing todo. We tend not to do that as it is painful
and breaks people (and annoys devs).

Breaking existing (sane) userspace is something LSMs do all the time. It
is just the nature of having a tighter security policy than the system an
application was developed on. As for what is "sane" that will often depend
on the use case.

> especially with multiple LSMs which interact in random ways.
> 
> Dave
> 
>>
>>> Fixes: 2397c70f7645 ("userns: Let LSMs deny the CAP_SETFCAP snapshot for mapping uid 0")
>>> Reported-by: "Dr. David Alan Gilbert" <linux@treblig.org>
>>> Closes: https://lore.kernel.org/all/ayr3aPtaYJyujvp4@gallifrey/
>>> Suggested-by: Paul Moore <paul@paul-moore.com>
>>> Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
>>> ---
>>>
>>> Notes:
>>>       Tested in VMs on 98540d5e5c12, with KASAN and lockdep:
>>>                                             before    after
>>>         Fedora 45, SELinux enforcing:
>>>           lightdm login screen              missing   shown
>>>           in xdm_t, as user lightdm:
>>>             bwrap --unshare-all --dev       EPERM     ok
>>>             unshare -r unshare -r           EPERM     ok
>>>           in xdm_t, as root:
>>>             unshare -r                      EPERM     ok
>>>         AppArmor, profile without setfcap:
>>>           bwrap --unshare-all --dev         EPERM     ok
>>>           unshare -r unshare -r             EPERM     ok
>>>         Landlock without CAP_SETFCAP:
>>>           mapping uid 0                     EPERM     ok
>>>       The root and Landlock lines are the gap that this reopens. The namespaces
>>>       setfcap_test selftest passes, and the results of Landlock's cap_test are
>>>       the same before and after.
>>>       An LLM was used to help with this patch.
>>>
>>>    include/linux/user_namespace.h | 5 ++---
>>>    kernel/user_namespace.c        | 8 +-------
>>>    2 files changed, 3 insertions(+), 10 deletions(-)
>>>
>>> diff --git a/include/linux/user_namespace.h b/include/linux/user_namespace.h
>>> index 370961fde45f..91232053775d 100644
>>> --- a/include/linux/user_namespace.h
>>> +++ b/include/linux/user_namespace.h
>>> @@ -86,9 +86,8 @@ struct user_namespace {
>>>    	kgid_t			group;
>>>    	struct ns_common	ns;
>>>    	unsigned long		flags;
>>> -	/* parent_could_setfcap: true if the creator of this ns could use
>>> -	 * CAP_SETFCAP in the parent ns at the child ns creation time.
>>> -	 */
>>> +	/* parent_could_setfcap: true if the creator if this ns had CAP_SETFCAP
>>> +	 * in its effective capability set at the child ns creation time. */
>>>    	bool			parent_could_setfcap;
>>>    #ifdef CONFIG_KEYS
>>> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
>>> index 46e0ea2bcad0..7491dc4c05b2 100644
>>> --- a/kernel/user_namespace.c
>>> +++ b/kernel/user_namespace.c
>>> @@ -128,13 +128,7 @@ int create_user_ns(struct cred *new)
>>>    	if (!ns)
>>>    		goto fail_dec;
>>> -	/*
>>> -	 * verify_root_map() relies on this once the creator only has
>>> -	 * capabilities in the new namespace.  Let LSMs deny it, but do not
>>> -	 * audit: the creator may never map uid 0.
>>> -	 */
>>> -	ns->parent_could_setfcap =
>>> -		!security_capable(new, parent_ns, CAP_SETFCAP, CAP_OPT_NOAUDIT);
>>> +	ns->parent_could_setfcap = cap_raised(new->cap_effective, CAP_SETFCAP);
>>>    	ret = ns_common_init(ns);
>>>    	if (ret)
>>

