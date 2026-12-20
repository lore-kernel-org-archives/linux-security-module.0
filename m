Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.25.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797780106;
	b=fpyUBnkUZkqH8bElNZRjfLlcuOkrEYg1jcsBpn5TuvtD0etza5GR3bYJSaqCcK04Bn/f
	 N5F/bNzJXf50ngPdnfT8OW2GbTD2tbB8ImfaKCwU/QqYcBxu4EUbU8Dlkl9NdDuygU55A
	 bTV7Ui7YaNhipnd11jz+rJn5evErD0RfbIKTWWUz2cNMF8ga5hqejfLUBizsGMUa7Xg0n
	 gtJ9HS+j7gSaVngYTNBTW0GUGYMiCEziFwJtH3ztD5YSdDxMkfviWmocSOYuDqPeXxhES
	 tq8Kzhk/J7oPr6JrP9CFfnZR7AbQpUQbMY/zVrELArK8SYY4+yYY6sF5D9uBG+i5BFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797780106;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Infomaniak-Routing;
	bh=+4YjAJ3Mo9uiI1VS35163l28CWI7uQ2FXDTlMcs49Co=;
	b=AStrihYyFfZJf+h/ejLoKBTkd3cmyWUOSH4fr36H92MxHpI78JMwI5GVXLMkmPhxTC8j
	 9nXIKhT1QS4za9aSWYi6LhEv7vgMnmFLpfMwOYK2r1/lgH1mq1hDLrF50nxM1vz2S+Dfp
	 4ARPVjuQ+Fs4nxQ3zUWgXO7hpzXM9HvZ1iK8vBfavGeVxeT6ZmJNI1qS8Asp+7FWLbv1u
	 HWwK7weuzTWVeqrV1bFseRm04mw5OnQqBnaeBB3n6Du0svhnecJ93Sekoxi1TC0f9Qhvv
	 hOKKHZmcjkcyKoKHnOf7BsdM9AnukOCH55eit6az/Rd40ABZ5EApDZUn6uuGbWXn3SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=digikod.net;
	spf=pass smtp.mailfrom=digikod.net;
	dkim=pass header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=EZO3dIJy;
	arc=none smtp.remote-ip=185.125.25.15
Received: from smtp-190f.mail.infomaniak.ch (smtp-190f.mail.infomaniak.ch [185.125.25.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68F3606A69A
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 15:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68F3606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=digikod.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=digikod.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=digikod.net header.i=@digikod.net header.a=rsa-sha256 header.s=20191114 header.b=EZO3dIJy
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch [10.4.36.107])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jslV92tLXzxcG;
	Sun, 20 Dec 2026 16:21:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=digikod.net;
	s=20191114; t=1797780097;
	bh=+4YjAJ3Mo9uiI1VS35163l28CWI7uQ2FXDTlMcs49Co=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=EZO3dIJypz2g0hdQoy9rYl+Y715EQI7RVw7Oe6eriVXDxV+Pf2ZxGJ0jJHPmvgbXl
	 fzSvM6jQKLyu/ZlNQ40VU95XYaGCqWZTjQVY1gZqglEheU3rOCNeOzF293jB9n2EZS
	 vT2ymEHkWF0Ar2qgFLc4bv7khatqyYnkflhkHU2g=
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jslV80w6tzKZV;
	Sun, 20 Dec 2026 16:21:36 +0100 (CET)
Date: Sun, 20 Dec 2026 16:21:32 +0100
From: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>
To: Mallika <whoismallika@gmail.com>
Cc: "gnoack@google.com" <gnoack@google.com>, 
	linux-security-module@vger.kernel.org, areber@redhat.com, Andrei Vagin <avagin@gmail.com>, 
	Mallika Suri <mallikasuri10@gmail.com>, Tingmao Wang <m@maowtm.org>
Subject: Re: Landlock and checkpoint/restore (CRIU)
Message-ID: <20261220.ibonahj8Aeth@digikod.net>
References: <CA+qTYFNvQ2KtvmNnCRQP1P00D5X+VfOtUZ=69KRNLqB889Em9A@mail.gmail.com>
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
In-Reply-To: <CA+qTYFNvQ2KtvmNnCRQP1P00D5X+VfOtUZ=69KRNLqB889Em9A@mail.gmail.com>
X-Infomaniak-Routing: alpha

Hi Mallika,

On Mon, Dec 14, 2026 at 05:47:32PM +0530, Mallika wrote:
> Dear Mickaël and Günther,
> 
> A process sandboxed using Landlock appears to silently lose its sandbox
> after a CRIU checkpoint/restore operation, as discussed in the following
> issue:
> 
> https://github.com/checkpoint-restore/criu/issues/3415
> 
> Currently, CRIU cannot determine whether a task is running under Landlock,
> which means it cannot detect this condition or refuse to dump the process.
> 
> Would it be possible to expose this information, perhaps through an entry
> in "/proc/<pid>/status" or a flag in "PIDFD_GET_INFO"? Alternatively, is
> there an existing mechanism that I may have overlooked?

There is an ongoing work with PIDFD_GET_INFO/SECURITY that would make
that possible.  I plan to send a new version in January, see
https://github.com/landlock-lsm/linux/issues/26

Please comment on the issue for related feedback.

> 
> Looking ahead, would it be feasible to provide a way to retrieve Landlock
> domain information, including layers, access rights, and rules, potentially
> with access restricted by "CAP_CHECKPOINT_RESTORE"?

Yes, I think such feature makes sense.  We need to think about an
appropriate design to properly dump the Landlock domains and other
states.

For now, all the required information is available through tracepoints,
but this requires to track these events for the whole lifetime of the
system, which doesn't look like a good fit for the CRIU use case.  Is
that correct?

There are other points that need to be taken into account:
- Landlock domain IDs: is that ok to not be able to restore/fake one?
- Landlock rulesets: I guess we'll need a way to dump them as well?

> 
> I would be happy to contribute to implementing either approach.

Thanks, I'll Cc you on the PIDFD_GET_INFO/SECURITY patch series. When
that would be done, I'll propose a design (and request comments) to dump
the required Landlock states. It would be very useful if you could
work on the CRIU side to validate these patch series and make sure they
fit well.

Regards,
 Mickaël

> 
> Thank you for your time and consideration.
> 
> Best regards,
> Mallika Suri
