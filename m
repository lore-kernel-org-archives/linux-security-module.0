Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.66.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119796;
	b=y+HENR+rqxN0l5sK8GImPNOLx1M9YowxeNzEUbrS7gsLtPx7azqRbl2ns0lPUskQ+5hW
	 MutHKHqeJ3cO+cV6XYiyPLQK/yFX5GtiVpH/xQSFNqhY3Z4UsMRTuYnDY6jFkk8X3bgTp
	 hh8j7lGcC1J4nm84q8RSoAFsIOrV1lX3YOQoZSJa5B7g/sW4GOi3MFG+eydiYus+TTS1T
	 0GrHUZQj7diD/CP1QwtWZDvYZLxBL0STstu6ozA/KxVwA8KRX6zt1IeUK0XGNrAwGQWJO
	 3mocl2xT4bZBNpACF68ArOJfmDmYSk15oOImzC8V4GUOcXr6Cjh0WtkjgGY+XKJQgvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119796;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jEEidZl0G6+PETmMu8PfOpwN9H4YnyqCjRVSM6kUYCA=;
	b=O0plbs5foUbhwd6EllcvmZ0DEkxAYEBgtLjh1O03PfahqmhqLv8dOAhwHN5ZAiwO/biV
	 riAwiyPuRk9OEE0x0WEpEyskjwuoQeskS5m+w13u2EioXqeMNdIJoMU1oFE2M1ArvhjWT
	 1DanMDZCsScXTBQGVkCLciml1cXsJk0+MVYIA1X0i1KyyrDQjZyLLV7Px+WmwruyDtt5c
	 mWqBDE+otonndogVfr3Vg6IQMGSTX11eh7AQlM2dTSGSGbpzPWwrC1G+XqitwQeR+S4/t
	 tNhbTs4Z0uvG5wR1BU4wHbjd+GDbye2mmxSk98a/DEGji6ZtmFbw3uJGbdMqz+RlxxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hallyn.com;
	spf=pass smtp.mailfrom=hallyn.com;
	dkim=pass header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=sjIezhuS;
	arc=none smtp.remote-ip=178.63.66.53
Received: from mail.hallyn.com (mail.hallyn.com [178.63.66.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA2B606A31A;
	Thu, 24 Dec 2026 13:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA2B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hallyn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hallyn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hallyn.com header.i=@hallyn.com header.a=rsa-sha256 header.s=mail header.b=sjIezhuS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=hallyn.com; s=mail;
	t=1798119786; bh=j9ka2+mpM/L05tqjUqg6VgJEd2maYaVKJUzzUVDQRTw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=sjIezhuSnSmEI/4LpboPO9D2Tc3f/4KtOh2KscKquL197bppphBwLFiEyU0r4xA/n
	 gRCywUSZK+MBj0HVWb0FfEWaZdI6j2Ahtt49iPT+uHLMIZaANr3388IdeoN1yBqau+
	 P/zgB8Xw1TTN2qIitqG0j4UqRObiXkBpnJAaZVYsbRjvQ7Vt8fgMCwHHvLOw8XDTsR
	 uYOIoq7l8EVX+dK6JPR+kGy2Cmqawj6bJdZvRPdiebvSpvx4o4FCuoIg3ewZfkjw+c
	 N0ZBCPVKIFzR42LvYvbJQgrMq3qkQ3qC1fPdfIlG7jrO7avXw6I0k9J7mrSiNaqP2r
	 yCloN01ivCWJA==
Received: by mail.hallyn.com (Postfix, from userid 1001)
	id 90ECA3FE; Thu, 24 Dec 2026 07:43:06 -0600 (CST)
Date: Thu, 24 Dec 2026 07:43:06 -0600
From: "Serge E. Hallyn" <serge@hallyn.com>
To: Paul Moore <paul@paul-moore.com>
Cc: Babanpreet Singh <bbnpreetsingh@gmail.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Bradley Morgan <brads@mainlining.org>,
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzbot+ee58b040032d8bed63d9@syzkaller.appspotmail.com,
	syzbot+557fdc985d6ac3831e14@syzkaller.appspotmail.com
Subject: Re: [PATCH v2] cred: annotate data race on non_rcu when copying a
 cred
Message-ID: <ay0hammnP1q+Vlts@hallyn.com>
References: <20261114052900.7-1-bbnpreetsingh@gmail.com>
 <awCgjAHgzJi5Wn4+@hallyn.com>
 <CAHC9VhQkAt0G9nHBeFJnuOkGg1_z9mzpUZRcy3uM+f=jmP10dw@mail.gmail.com>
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
In-Reply-To: <CAHC9VhQkAt0G9nHBeFJnuOkGg1_z9mzpUZRcy3uM+f=jmP10dw@mail.gmail.com>

On Fri, Nov 20, 2026 at 05:37:51PM -0500, Paul Moore wrote:
> On Fri, Nov 20, 2026 at 2:33 PM Serge E. Hallyn <serge@hallyn.com> wrote:
> > On Sat, Nov 14, 2026 at 05:29:00AM +0000, Babanpreet Singh wrote:
> > > prepare_creds() copies the current cred while another task can be in
> > > get_cred() on it, clearing non_rcu. KCSAN reports:
> > >
> > >   BUG: KCSAN: data-race in io_prep_async_work / prepare_creds
> > >
> > >   write to 0xffff8881046cea68 of 4 bytes by task 3646 on cpu 1:
> > >    get_cred_many include/linux/cred.h:222 [inline]
> > >    get_cred include/linux/cred.h:238 [inline]
> > >    io_prep_async_work+0x9b/0x3c0 io_uring/io_uring.c:367
> > >
> > >   read to 0xffff8881046ce9c0 of 184 bytes by task 3645 on cpu 0:
> > >    prepare_creds+0x71/0x550 kernel/cred.c:192
> > >
> > > The race is harmless. non_rcu and usage are the only fields that change
> > > on a published cred, and both are reset on the new cred right after the
> > > copy.
> > >
> > > Annotate the copy with data_race(). prepare_kernel_cred() makes the
> > > same copy, so annotate it too and switch it to memcpy() to match.
> > >
> > > Reported-by: syzbot+ee58b040032d8bed63d9@syzkaller.appspotmail.com
> > > Closes: https://syzkaller.appspot.com/bug?extid=ee58b040032d8bed63d9
> > > Reported-by: syzbot+557fdc985d6ac3831e14@syzkaller.appspotmail.com
> > > Closes: https://syzkaller.appspot.com/bug?extid=557fdc985d6ac3831e14
> > > Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
> >
> > Reviewed-by: Serge Hallyn <serge@hallyn.com>
> >
> > At the moment this seems correct.
> >
> > I do worry that if struct cred changes/evolves, then this solution
> > may mask newly introduced regressions.  But I don't have a better
> > idea.  I mean, I guess we could keep usage at front and nonrcu at
> > back, and memcpy just the parts in between...  In a clearly
> > named new helper function that wouldn't be so bad, e.g.
> >
> > static inline void cred_memcpy(new, old), and let cred_mempy do
> > the offset and size calculation.
> 
> The __randomize_layout annotation will likely make that tricky.
> 
> Alternatively we could have a private dup_creds() function which would
> copy over the individual non-pointer fields through direct assignment
> as opposed to a memcpy(), skipping the rcu and usage fields of course.
> It's in that awkward number of fields where it is somewhat practical,
> but it would be fairly ugly.  I do wonder what the difference would be
> from a performance / compiled-code perspective; if it is slower it is
> probably a non-starter.

Hi Paul,

so do you want to merge this as is into the lsm tree, or would you
rather wait for a better idea?

-serge
