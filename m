Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385686;
	b=1UQ+V3pL12PDCSV3wO6z+ie6oGavloFndl/TO1B32LZ+uNkIWaA0uYXceDVX52YXFgXs
	 yTYcqmBlhECv6uxWKTEc72Vk+2dsCK43jicJ1iePWogaFvNYSaWUiTCFARKfvBz5TJQ8L
	 s3PIoZjCaBe+pR4N4hPHHBpRHUn5K1JzZgkGaYuMyLkKQzImHsD9v0GM3QYqqyDYyGXvx
	 lodQSlW+D0/bxiEPyer98ILKjnM6N1tCfYNHTVXXrssQ/j1b8w0zFKbr0fuKTcXykxpH/
	 esNWsLQa5JXBnEAyCW/XxFmiQX5O1GMQuJIFHu3gn7F1NR8y+4fJpCxhksTzN9A1I9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=eJk7T8BDfjpNkda9fagHWpPfmESGtaEB7Rs3RNwTOUg=;
	b=qljs+CZp70e6Ra8MNsD4UPDOOLQNV4d9j+pyN30O6YhUvGYtXyZLz9nJ6Gv4n3itrOHH
	 ieLkrwoQ8X+2GA/rHlM0Qt0B8I009YH6JLzvGIGjq3hRuwlEBfIStEleOOItnFZ9Ssn3n
	 /ow2OuGwhWxPYw4s04W/yTvuwF+iLeHKL8TPlrhpbBqPwdaeCHwtf0SIJPNG6CsgzqLh0
	 h9vBvxm5sM0vepmOBJdenwbGseDpgzAsSELXYjh9nz6uO+3lhaQYATD6VmP0Gh0azL77j
	 hgWR82aeVIQTR5eQUiS/kC3fyz/4y6DUlyphEl08sOXnK50PFPnU41CXdx6Xbd8sKjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a23YZTF8;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A330606A31A
	for <linux-security-module@vger.kernel.org>; Sun, 27 Dec 2026 15:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A330606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a23YZTF8
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68254272790so536323d50.2
        for <linux-security-module@vger.kernel.org>; Sun, 27 Dec 2026 07:34:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798385685; x=1798990485; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eJk7T8BDfjpNkda9fagHWpPfmESGtaEB7Rs3RNwTOUg=;
        b=a23YZTF8veUNEGo7HSIpXVzEOzbiY3R03x8kwyQzF8hnQ1+zvTcoOjImDNp55KOLZP
         Lo37DqhI48KMphmX4gqyzaEmnjJ2Iv5RiB7r4MOKT1qkfbdPi83bxlhgBy/ktmiUJjaK
         1Yv4sxSPW/S71wH8GUUZCW2HuLh8RhuQMHFtBMXasQE9lHz9GeZ2Vlotb4U7La4CTgrm
         BQ4ZhZ1italNKfnvq2Zm86pUxXjCzBd085miAfH+c3v7CFI1RO9IWGRbDcn7eqZ/nWbz
         oHUrkq/2++S2GUSHECd9w6HLC2uynw6TYR48pq7fPqa3JNZo988mx3a5zzrTquy79ws4
         unbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798385685; x=1798990485;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eJk7T8BDfjpNkda9fagHWpPfmESGtaEB7Rs3RNwTOUg=;
        b=XSxSqnoskZnIGb48BhRVTHVwZhJ12sf8QZl3mRzduFE5hQGxT4cBkhbgPqtyKcR/pu
         jR3tdsj84M9sksBClN7L7iXClDAsXQOvr2Tu3MKFy5BwM5R0Vs1COwwo9b+e+AZPmaWa
         rJnqedCQJQ4FwAOmlTkSYronjoS6COuPi8YNaR0WDEUHoFhAUqCa//Ks6wvaOPEPs+LJ
         VE29BekycLrmC1crjWDS4PjKkLZzMCUvkq7zjeE9Q47gVWxn4zqUp5PEfXpecpP59b8J
         ZZkg18NDlsKe27NN5SeFhMr9NO/hxKGu6ibUlF4+CLIBJK961AvSg52uxVv+MqeYM0+g
         4dvA==
X-Forwarded-Encrypted: i=1; AL+hErHvhv1leyIlKqPFanCCgD5B8BQ1SiSOouQofjNLWOoMPfUZIl95i60aGbrSg4oJfEwZiWL1ycp7QMrM8C02b3aoK7kRRME=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFAGEFdR2gBo2lqDfS2pT8GS8WpnBPQT/FrX3Cr3RaE6R91d4H
	2j4F/BV/sjGeYhinFzaSrqy17Q2+U+Oyv3MvBV5ECpsZwKsJQen60jqC
X-Gm-Gg: AZFdTZd0hXCQmwa8kwrWJvvIfcHSRTbULlBypSQmBvu9mzaANgRMw3BXGJgj2BOY3b4
	l93cPmDTJqyNB89Cg/7u/8OUrwC9MiGNUWWMGaDSXhB/phYzyYSAaI9NWX4q3M7G6ILjZFHNZze
	e034y3ENCwc1EIYTDlox57dc9iSz1Y9hdzWu8gX9zcDiP9Sgi1sSeudw8J+GNXugePSxQDNWDb0
	VXwilBjdmFmt+8kbizi8qNXcuX+/Pn0R1adjS0K5e4au9vBeXRwDbiLoRqIa9upVnNRKjUNKA7w
	juGyJX984wRlCvJ7NEzmnEqiF3kgleoRQmrglQTiaCa/QK9AZOPP9pJw4zKJXqwb6l+7GoGphRv
	xl5D4DSx5ZIw0At1ObtPm22ebMLzgP/8PWrs3irHEgC4eWBpVVEwWfmEYd5BDSyVV6s0JNNJEYb
	pCIp5SmLONzY8Iu2qbupHzA4hnO1Y+zA5+ZHomWX9uXf6dyhcgftheuN4nkSrGOVz7vHxXdhPUb
	LI6l74knykCxanhkMVAaBwbIfeH/NXyAXKOJ47yRZmGW7snuNVykGYaj0zSv0ZiOJ+6Vqk3tgBx
	ghlhDrb5BzI7PX6a+FQKEe7uA4VtL5TW4W+flIy69dB9jm/QlWJT
X-Received: by 2002:a05:690e:c85:b0:682:2820:d27a with SMTP id 956f58d0204a3-6822820dfe6mr2595083d50.63.1798385684965;
        Sun, 27 Dec 2026 07:34:44 -0800 (PST)
Received: from zenbox ([2600:1700:18fb:6011:2d99:6ce9:8a7a:c140])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94e62f0sm11098160d50.20.2026.12.27.07.34.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 07:34:44 -0800 (PST)
Date: Sun, 27 Dec 2026 10:34:43 -0500
From: Justin Suess <utilityemal77@gmail.com>
To: Christopher Lusk <clusk@northecho.dev>
Cc: =?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
	=?utf-8?Q?G=C3=BCnther?= Noack <gnoack@google.com>, matthieu@buffet.re, linux-security-module@vger.kernel.org
Subject: Re: Landlock network rights and cgroup sock_addr BPF rewrites
Message-ID: <azEpDr0BWTADWL4R@zenbox>
References: <CALgo1C8EVgicLX8asW3D44carsBQencDMJ1vsgmK6qcLJuJuhQ@mail.gmail.com>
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
In-Reply-To: <CALgo1C8EVgicLX8asW3D44carsBQencDMJ1vsgmK6qcLJuJuhQ@mail.gmail.com>

On Fri, Dec 25, 2026 at 10:30:41PM -0500, Christopher Lusk wrote:
> Hi Mickaël, Günther,
> 
> Landlock checks addresses in socket_bind, socket_connect and
> socket_sendmsg, but cgroup sock_addr BPF programs run later, in the
> protocol code, and can rewrite user_ip4, user_ip6 and user_port. With
> a ruleset that allows port 60000 but not 60001, a program that
> rewrites 60000 to 60001 lets a confined task (UID 65534, no
> capabilities) reach 60001 through TCP connect, TCP Fast Open, UDP
> connect and sendto, and TCP and UDP bind. Direct requests to 60001
> are still denied. Attaching the program needs privilege. Reproduced
> over IPv4 in QEMU. The task cannot choose the rewritten port, so this
> is a semantics question, not a bypass report.
> 
> Which port should the network rights govern?
> 
> 1. The requested port, treating the rewrite as administrator policy.
>    SELinux name_connect also checks the port before the rewrite.
> 
> 2. The port actually used. Landlock would then need a check after the
>    rewrite, which would likely deny connections that work today for
>    sandboxed workloads behind socket-level load balancing (e.g.
>    Cilium), much like the MPTCP compatibility concern.
> 
> If (1), I can send a documentation patch. If (2), how should
> compatibility be handled? I have a prototype for (2); it would build
> on Beomseok Kim's socket_autobind series.
> 
> Found with AI assistance (DeepSeek v4.1 Flash).
>
Hi,

I feel like this is a non-issue. An administrative policy like that is
imposed by a CAP_BPF / CAP_NET_ADMIN program.

Landlock's threat model is documented here:
https://kernel.org/doc/html/next/security/landlock.html

To me, rewriting the port is no different than a cooperative task
passing an already open socket file, which wouldn't be subject to the
access check.

So I see no gap here to close.

Justin

> Thanks,
> Christopher
> 
