Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137388;
	b=WDpbHxZ2IJlfw84qcKkxfG9zW37b2WlXNNwglIA4ZWURt/ICJHCGXpQ2o4w7aHmtYUZH
	 H6wr4seKuIecBID++nBM4R5xmyNve4xejcsO0qWIz5rILUbN4rb3DGEtCHXVpwz0eVykl
	 xgKSzs5nh/IW9xucdlRcNmLuXCbZPQILkC3TkMSDzykL/HzU1WcokKk+2Hi0SJeCbiD1i
	 4l5gSZ0Z7BngJlhZa5k/Ivwo9qx+FAWcz4wSYDzMcpWwNfCNTBvNNh8a3i8O60vzHTVL4
	 QczJ05ucC0M/n2JezKD2GCgweROab73zgY0rhKpdE/dhai2uAdJYW1H4Aq8eSn/q7Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=iZeGsOgLjepPHxJkosrNOnlz4UCVU4/qim6/vS/C28U=;
	b=kWGD96sN1kfDzlb4IYEMWRBsLIyuZqTnNG7NMAGgvq2HBK8O4vFYP69TsR0O1FhViYRz
	 jb1UG7YvE25ZLVN1x9TwEJi3qF91HaYLEfsC6EUUDonzZxeghAJTFfy3Ll6EOPHdQeyfO
	 z5OdnN6JUaVobKWmntmnpk/uTEZ+iHVPOuJbYkJf3BY3g6/H7HuORh4XqmR+RKwqVtREr
	 1ggBcET7rRxT1akcOytCrmlOFpu173fIYD3Jtdn0x9LaHjY0cbuDQUh3rO+rijA9uIc50
	 Kpgcsw9aioiXPyOhJgD78KxDrXt8N8ZvP+zhmImVH51CU21djpoLYdhoLIs7hN82P2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIFGuzos;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD40606A31F
	for <linux-security-module@vger.kernel.org>; Thu, 24 Dec 2026 18:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jIFGuzos
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso30503657b3.3
        for <linux-security-module@vger.kernel.org>; Thu, 24 Dec 2026 10:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137387; x=1798742187; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iZeGsOgLjepPHxJkosrNOnlz4UCVU4/qim6/vS/C28U=;
        b=jIFGuzosvYLJoo/9ufabnF388mmbIByrMbvJhg8pcDX0HeTY043EgToSlU6zxqxyAP
         4s3E0StP138dRk80brx5Fyv3UKYtJBOzMhdMWa0akWQQcwt60r8L7C2gqwYIricas49u
         oaO1gn30ZL3yzdMdoCiM1myxIKrvQevy3sKsjl1wnqDEv1WiK5SuWUPjK09Ld06lZbte
         QMkRAJf4Lqd6O54vn44NAD6izDSSpPVywJUPl8LFGFJqI+osQGTVaUedp9cK56lKpPEx
         V29WgFaIfOg42Yh2jVFRLR2tHl0ODKL0BUbso4lAv+t+CF0qnoQb7cUzysTuKaGKkNVV
         fE7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137387; x=1798742187;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iZeGsOgLjepPHxJkosrNOnlz4UCVU4/qim6/vS/C28U=;
        b=FrnZO+9F5+SEUXBE8jak8+pS/xJcgFWGcrsTRPRpUY+IHWVCfJ/ory0yvkTPurZA5N
         lM7ln6SfNK0off3jErqWJ5EdmwIX84/Fk0hhKVFNiJAEeBFCzI9dnDpK437jVJGNwzP5
         +ok8nP4S+30EvEbOy2N31a9UrzVBU01fegJzfnlx5BmcayJGISBzoGrEl3R9tzTg7K8T
         k8EezBh6WdJC3YZViwxLKl89CRQftMpHkHW8xPbiCPGrng/5nQBRWVJkkNGAQz1p+zIu
         DMx/pFLj3UPsIZnzGPdNcMpC5GvXnljmnWtyld56D60PfQt5FOyDXnYLG0GNdBXz7Hoy
         Iw8Q==
X-Forwarded-Encrypted: i=1; AL+hErEFrQbeZWKjc3F2goTKw0QTQnRyytRlYPGn5g8DE1vPZmMowGmTEITZQqBoZuXyVNcXXXNwKONJEVx15ipdQAMCwXFb5gQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwMmaNNU8u+MqU+ws6VchAQWjdnOjkiioq9W4r1ztC6mrpExLv
	tEq6dAlRZFa6UgmNBG/07NwYHkYU2LT0XMcIAbOnoAJjvSnMsYML5vnz
X-Gm-Gg: AZFdTZfwEt65Uno2lPjz+/W3/yI1stDfhuKdtzVm2TqTJ5y6yWXjHuy+ZSQJBhKC1S2
	RZnLH3qPWcvPOkuS7t+9RxhuDMD9xlufFvgNynLHII3zx6o806gVCKdeJaGllninVShUXNuQia8
	04GB0XBMRqHYKf6OEFnex0p6XJCFV6Hy6kOo/Tr7/nxN+zpBQ4mFZIb6Ai9KW+24AFSQtFwU8Yr
	ZCEd1sKWdUfJFw6wWdASHhQFTJ5+24PbIE2glvkvqn2AJhrJWKT6ymIAgbVPNvruwFjuFkibiJk
	BpR4hM14GtCe2CAK3cSBYh0XAHblwA5e1qD9XhQVVo0dUtp9V6PYe3hUS5qG3M8iFspG01OufX/
	KZYm4uo03ZT9KlxyUT7Stem9PY1HJf5H9tkJz6j3bV3ERZ5QR3yi8pYT9wbD9zanMqSHDk+ZAWP
	X3/B7BXL/XOcO0tNu+aN+djq25u4nms9Smsn65z8rNS/hAv0WSlIxU7tOzFHoCvj0WZtJSt6OEe
	Y7CJraxO/4oLuP983e3P7/diyuQhPzs5TwMK2jqkuxl/EvmPGTTrXjrEaizbG6gWAbig3wwWU/F
	vA8hmQC01aF6qHo6Sk21ljr1jvpsxAHE/olY1OX7w9dTcg7/sGS+azs=
X-Received: by 2002:a05:690c:28f:b0:8b7:ed53:28c1 with SMTP id 00721157ae682-8b9192a9f75mr36354637b3.34.1798137386875;
        Thu, 24 Dec 2026 10:36:26 -0800 (PST)
Received: from suesslenovo ([24.176.128.175])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b93886295dsm13197517b3.0.2026.12.24.10.36.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:36:26 -0800 (PST)
Date: Thu, 24 Dec 2026 13:36:25 -0500
From: Justin Suess <utilityemal77@gmail.com>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Tingmao Wang <m@maowtm.org>, landlock@lists.linux.dev, linux-doc@vger.kernel.org, 
	linux-security-module@vger.kernel.org
Subject: Re: [PATCH] landlock: Recommend the Rust and Go userspace libraries
Message-ID: <ay1h46LbfEXzKyV9@suesslenovo>
References: <20261216194442.413875-1-mic@digikod.net>
 <20261217.cafd1ca0d8db@gnoack.org>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217.cafd1ca0d8db@gnoack.org>

On Thu, Dec 17, 2026 at 10:06:17AM +0100, Günther Noack wrote:
> On Wed, Dec 16, 2026 at 08:44:36PM +0100, Mickaël Salaün wrote:
> > A survey of open-source Go projects using Landlock found increasing use
> > of direct system calls [1]. Recommend the maintained Rust and Go
> > libraries up front so readers can reuse tested ABI compatibility
> > handling rather than implement it themselves.
> > 
> > Move the best-effort rationale to the compatibility section so it
> > applies equally to readers using a library or the system calls. Explain
> > when to use strict enforcement without changing the C example.
> > 
> > Title the page "Sandboxing guide" to distinguish it from the security
> > design page, and retain the old anchor for existing links.
> > 
> > Link: https://blog.gnoack.org/post/go-landlock-stats-2026 [1]
> > Cc: Günther Noack <gnoack@google.com>
> > Signed-off-by: Mickaël Salaün <mic@digikod.net>
> > ---
> >  Documentation/userspace-api/landlock.rst | 39 ++++++++++++++++--------
> >  1 file changed, 26 insertions(+), 13 deletions(-)
> > 
> > diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
> > index 6931bb64c43c..6fd474575da2 100644
> > --- a/Documentation/userspace-api/landlock.rst
> > +++ b/Documentation/userspace-api/landlock.rst
> > @@ -3,9 +3,11 @@
> >  .. Copyright © 2019-2020 ANSSI
> >  .. Copyright © 2021-2022 Microsoft Corporation
> >  
> > -=====================================
> > -Landlock: unprivileged access control
> > -=====================================
> > +.. _landlock-unprivileged-access-control:
> > +
> > +==========================
> > +Landlock: Sandboxing guide
> > +==========================
> >  
> >  :Author: Mickaël Salaün
> >  :Date: December 2026
> > @@ -26,6 +28,19 @@ Developers can also easily check for Landlock support with a
> >  If Landlock is not currently supported, we need to
> >  :ref:`configure the kernel appropriately <kernel_support>`.
> >  
> > +Landlock libraries
> > +==================
> > +
> > +When using Landlock from Rust or Go, we strongly recommend the `Landlock
> > +crate <https://crates.io/crates/landlock>`_ or the `Go Landlock package
> > +<https://pkg.go.dev/github.com/landlock-lsm/go-landlock/landlock>`_ rather
> > +than calling the system calls directly.  The Landlock team maintains these
> > +libraries and tests them across kernel versions.  They simplify sandbox setup
> > +and help it work across kernels that support different Landlock features.
> > +
> > +See the library documentation for examples.  For guidance on handling
> > +differences between kernel versions, see `Backward and forward compatibility`_.
> > +
> >  Landlock rules
> >  ==============
> >  
> > @@ -101,13 +116,8 @@ to be explicit about the denied-by-default access rights.
> >              LANDLOCK_PERMISSION_CAPABILITY_USE,
> >      };
> >  
> > -Because we may not know which kernel version an application will be executed
> > -on, it is safer to follow a best-effort security approach.  Indeed, we
> > -should try to protect users as much as possible whatever the kernel they are
> > -using.
> > -
> >  To be compatible with older Linux versions, we detect the available Landlock ABI
> > -version, and only use the available subset of access rights:
> > +version and filter out unsupported ruleset features:
> >  
> >  .. code-block:: c
> >  
> > @@ -738,12 +748,15 @@ handled access rights explicit enables the kernel and user space to have a clear
> >  contract with each other.  This is required to make sure sandboxing will not
> >  get stricter with a system update, which could break applications.
> >  
> > +Because we may not know which kernel version an application will be executed
> > +on, it is safer to follow a best-effort security approach.  Indeed, we
> > +should try to protect users as much as possible whatever the kernel they are
> > +using.  Use strict enforcement only when specific restrictions must be in place
> > +before proceeding.
> > +
> >  Developers can subscribe to the `Landlock mailing list
> >  <https://subspace.kernel.org/lists.linux.dev.html>`_ to knowingly update and
> > -test their applications with the latest available features.  In the interest of
> > -users, and because they may use different kernel versions, it is strongly
> > -encouraged to follow a best-effort security approach by checking the Landlock
> > -ABI version at runtime and only enforcing the supported features.
> > +test their applications with the latest available features.
> >  
> >  .. _landlock_abi_versions:
> >  
> > 
> > base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> > prerequisite-patch-id: d2d03f753f07b39bd6004c072bb7d4c0a1b3df66
> > prerequisite-patch-id: e42e8100c4c24e7bef66829d060a9fe06692fa08
> > -- 
> > 2.56.1
> > 
> 
> Thank you Mickaël for the documentation update!
> 
> Reviewed-by: Günther Noack <gnoack3000@gmail.com>
> 
> I wholeheartedly support this!
> 
> <aside>
> 
> Regarding the motivation:
> 
> For reference, the background to this change is that we observed that
> the number of people using raw syscalls has gone up dramatically,
> quite clearly due to vibe coding.  I've done this analysis for the Go
> library, which shows the numbers quite impressively:
> 
> Measuring the number of Landlock users in the Go language on Github,
> as a proxy, broken down by users of the official Go-Landlock library,
> the competing Hashicorp-Go-Landlock library, and raw syscalls:
> 
>              official    | hashicorp  |  raw
>              go-landlock | library    |  syscalls
> ---------------------------------------------------
> 2025-12-30 |          40 |         14 |         6 |
> 2026-12-16 |         231 |         16 |       367 |
> 
> TL;DR: Multiple new Landlock users every day (even though I'm only
> looking at Go and only at Github), and pace still speeding up.  **Out
> of three new projects, two use raw syscalls!!**
> 
> Pretty graphs are at
> https://blog.gnoack.org/download/go-landlock-stats.html
> 
> (Remark on the side, it is likely a fallacy to discount these projects
> as irrelevant throw-away projects; filtering by "many Github stars" as
> a proxy on this dashboard, there is still a substantial number of
> projects in the "raw syscall" style.)
> 
> While it is in principle legitimate to use raw syscalls, it is also
> error prone due to reasons like
> 
> * Concurrency model not mapping 1:1 to OS threads (in Go)
>   and Landlock not supporting TSYNC up until recently.
> * AI agents using Landlock at *old* ABI versions because models do it
>   from memory sometimes without looking up documentation.  (Resulting
>   in less protection than they could use)
> * AI agents overindex on the Linux version that they happen to run on,
>   while the Go-Landlock library is tested against the full matrix of
>   kernel versions and handles the backwards compatibility aspect if
>   users ask for it.
> 
> </aside>
> 
> I am hoping that with this change, this trend is mitigated a bit, once
> upcoming AI models ingest the new kernel documentation.  We will see
> in the following months...
>
May be worth mentioning one of the C libraries (landbox or similar).
Same goes for the Landlock website too. Since basically every language
has a C FFI, it's a good fallback. I also see some confusion online asking why a
kernel syscall API points to Go and Rust prominently but not C libs... that feeds
into the impression that people using Landlock with C are expected to use the raw
syscalls. 

I'm definitely guilty of using the raw syscalls from time to
time :) I often yoink the macros from the Landlock selftests which is
probably what the AI models are doing too.

Justin
