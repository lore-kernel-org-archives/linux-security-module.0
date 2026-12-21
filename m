Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859943;
	b=vOwqyLYJFgWILvrT9dn3clnyXkjd6MEQgP2eYBM3icFlENnsnOpVTkPDnmKK0Bj0ZAUD
	 5nkD1Y2iSEIDRdmYSjn9eMo1Aq7HQ599N0bC+CtgJRQOT0F10y3NiqWYlhBtvboM76ipD
	 jEgPx9EhwA5V/qiwBf+mU3i1Zuqne6ce9nJ9hnfubPBVySAiEG+9YZcRHUfWq4tVPKCyr
	 Xl5aaKV9j6ziYDnuuJ0sFqdgFZYvwS1tZs1AIu1KYJUyNdf+HY3GEHrRgoHm60N+JGAxr
	 0BCRxcX7fZ+7OSz7xOsEIYZsHONQVc7mqp5OpG3UsuTAxLw5m4loq1EovCWLOnNonKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859943;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Rg6GFmZdwot8p+NM/tkVQDYaCAsYqwJGzK06djMD2WI=;
	b=zRzv+RHymDKEr9pxpPWh0Hk9zW/HRCOmsodYku/TCZ8jgZveWIG7s4nZRA1S/EaYmfWu
	 Kez+8DrYbCrqo7HATMpQrYXqXobwgaI12gxh36mVo/v3mbzbYf51uatUOe1XOIUjOUl8O
	 S+onkyoXY2xNvPqo7ni+x4K96wRODJV7pw4GgO7W0AoR4Be/N0/KYLKbBxV7LFdG6niwq
	 pkRJbnqgSuLVde1kwb7DAqk9swyuiK9tRzMS8ji4ChrQBK17x1pyyTkf784gTBKcGfyrD
	 L9hcchovmX9/rH17OcPUMFlRa9NiB/LOOa4mXJXCjlAdh1UvaRLvIvRSikmSmDORq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=(null) smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=kXqS0xD3;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3129606A31A;
	Mon, 21 Dec 2026 13:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3129606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=tempfail smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=kXqS0xD3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1797859939; bh=qceE7kFlTR5bXbJlYI0qylkqgT2RHYhhMB6/8ECnSvI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=kXqS0xD3sezpDf95KrOgdnGCjrFMSMgKEGV9Kaj1UV88KaOUkW7D1tsFgnVxnZtLG
	 5iq8iIJYT0hWZJBaUhlVBLZjZnZ8/zQ3PC9RXYiLwz+2ZadV+BYUPkrBF+JWTrBNMk
	 WJuAIeE7zMUuqhGAw9RAog3Etl//stjCM3praU1omQp+vnqMd2ERQN6i1sG8Q7Is6r
	 6PFOpSFyrodinNHJmpnl2xI8vE9CYcCyIKZ8L9rVY0tg/WB5EqvMG9JpdEV1lr5W1k
	 Jabl9xqMcVXBg1WjFlImAFbAaG0wnadlAcI4676drn/0d5GhcbN0JfZKnLkGYywoRE
	 5/sm6HL2UgV1w==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 6C8A5D92; Mon, 21 Dec 2026 07:32:19 -0600 (CST)
Date: Mon, 21 Dec 2026 07:32:19 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Christian Brauner <christian@brauner.io>
Cc: Josef Bacik <josef@bacik.io>, Micah Morton <mortonm@chromium.org>,
	Paul Moore <paul@paul-moore.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
	Mimi Zohar <zohar@linux.ibm.com>
Subject: Re: [PATCH] safesetid: don't print the raw value of a kuid_t
Message-ID: <aykqY1Sxh2uERIjo@hallyn.com>
References: <20261215-b4-safesetid-ids-v1-1-17f381ae737c@bacik.io>
 <ayMGEE8umU+y4T4s@hallyn.com>
 <ayMG6nruT+JAv70w@hallyn.com>
 <1797520657.2b5adf290519e3b8@bacik.io>
 <ayQO+N8BCxSszTEG@hallyn.com>
 <1797527289.bdf261c5d0c570de@bacik.io>
 <20261219-gerne-grabbeigaben-pyjama-ea6152d27298@brauner>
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
In-Reply-To: <20261219-gerne-grabbeigaben-pyjama-ea6152d27298@brauner>

On Sat, Dec 19, 2026 at 11:56:13PM +0100, Christian Brauner wrote:
> On Thu, Dec 17, 2026 at 12:15:54PM -0500, Josef Bacik wrote:
> > On Thu, Dec 17, 2026 at 10:34:00AM -0600, Serge E. Hallyn wrote:
> > > Is there a mailing list or git tree where the changes for 'isolated user
> > > namespaces' have been posted for review?
> > 
> > Not yet, Alex is still working on them, they're a required pre-requisite
> > to the cells work. You'll for sure be cc'ed on it when he sends it out.
> > We were hoping to get it out before the holidays but there's weird
> > corner cases that we need to get nailed down, so it may not be until
> > after the holidays. Getting these random silly fixes out first helps
> > keep that series limited to just the feature and not all this prep work
> > + the feature. Thanks,
> 
> Plus, it's really wonky to just get at the raw value instead of using
> the proper helpers.

It's wonky to use the api and pass in &init_user_ns when you know what
you want is the raw value in all cases.  The thing is not really opaque,
that was done to ensure that the original conversion to kuid_t was
complete using the compiler (as you know).

So that's why I was asking for the rationale.  If this was just an
exercise in changing the text and adding churn, I'd be against it.  If
it helped static analysis finding future bugs, I'd have been in favor.

And as it will help with a future feature, I'm also good with it,

Reviewed-by: Serge Hallyn <serge@hallyn.com>

thanks,
-serge
