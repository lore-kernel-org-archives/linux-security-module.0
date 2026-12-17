Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521511;
	b=OwA44gdT1GfsiLF15o84Yr7qt3aqiLwvVoEbJZCi3/38SBUbs461LLw8pWoekmtJFIN+
	 jzxkFNR/ooVb3s/FNTbPOhX5ON/Qt+iH0mVAwfJaEVOM9QZjHCW8Hp4OFyYgFRNzdAa7w
	 nSxELmoPzcp3LcLGQVvIdj8BwoT2YVF2IGfQ1/Gb18J/8CT6PvnwPgtPioAe21uHVF0XW
	 Mw4gSqPMszFfkgs7ItBy/GGJiGjBGrVe+Hw2ZrmR9ZxSFDhtJi1G3X75XlQaUsufpZkEv
	 twJ/SMnZaCuhEPQqvuOeZx67OY3l7Mde/0UDudehqGAGbUy+qvKuV2y7DAsieIbpvpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521511;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=fDKh+N5QGMAHLOrXgfSlrZNhi2DmL0VNqLqO3mlq6v8=;
	b=XcA79xQ3K6pRfMM6yDREp40cAyPuMIeu7zXTDxfdC4DLZes4PoMpYrod0AAPMVurBaqW
	 eaQ7YEOvZfn/Hv6ktD+zz2fs/s0aBw44iAnfIwHO/dLSr13IsVDWKRGZEsVGNlh5zSkES
	 RIEg9UeCd51Q0e4JwDRZ8MjodsZAFwPUT/AyzS4N30CO9fhBACgZI12lOOex/scc51wri
	 y8IZpzbgMisPRkR3rQ8fMx1z0tjNIhBfCyloHCJ3KDdvuYHdYxs/WoQHt1MQoQAU4ZlEh
	 VbPjCGjKTN2aOGRG0GwyUxDJ24rFYFfqE/uix1Ul2RWMAbjQbCEKjHHPYx9c+VN0Inw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=U5gJXQHm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rDuGcRTH;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C6A606A32C
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 15:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82C6A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=U5gJXQHm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rDuGcRTH
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 9E80A13000E5
	for <linux-security-module@vger.kernel.org>; Thu, 17 Dec 2026 10:31:50 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 10:31:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797521505;
	 x=1797525105; bh=fDKh+N5QGMAHLOrXgfSlrZNhi2DmL0VNqLqO3mlq6v8=; b=
	U5gJXQHmIbHvhww8vVCaR/358wl6kaYvM29nhGwcVgEUgvXXOUVdgLK+njSNpDnp
	Rd8Kla71TwJU0RExazT1u5I/V8MYQxWBm9JD6fyo8c3VXMWnizBRTXjJhwDq+0Bz
	ud8oeWaToMztw2X3zuDbmgCOgM4Nuq51bR5CPl+q7r1GwbaUnQI+PEoAAnE2gxoI
	ZahFmZkm7qv2MUk2rLjeDG6FA1idMeK00N4wk6dEy+/WQXqxQ57SFj8m84uHsoxd
	wl6EvaOiuG1xubmGkzKjm1gmCkfUOYwr7ks5Pl9pO3CA0xEjwCQDrfdKVum6Z+FW
	RO42VFjmiqjKQzdJPMQ41A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797521505; x=
	1797525105; bh=fDKh+N5QGMAHLOrXgfSlrZNhi2DmL0VNqLqO3mlq6v8=; b=r
	DuGcRTHxtcYi00pFj74MExJKox6Q28mntifBp1ihPZpJUtp0rTe3cF0REfSq05Q9
	ix/MgV/osHaVJDe5/J1N7YSV0Xnme1Vu+SeSTq6NFsQpVrbQbFrvs+7AofV2GKjl
	4bfgwgyflKVoHA4UHFjRUD5TUqkNOL6rLP6ZvRTS5qgYtYKCzTpvDYe3bqloVvmD
	awjpY/A8fSGozrTSrpSDAXB5SG67Eo5eSWMUIVw9YZocCzibL0bC0nIDF8vcjuo+
	VDB88ilHg08faT+NIaBDEwRKOw5DXaPLAwJdB39r+SPrHqPiHIxg7OYhjbYohaXI
	FMM07jZUs89R4di5tPjcQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797521505; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXNlY3VyaXR5LW1vZHVsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Np8hfXYKjUYCAsTDaE557jpBaQdMbZ+JDRwjyAsZSK09tkl
	fr3H0Vn2Q4/flcBEnCihUyCfgjQp1ceKRUvcUcZVLgFKBW7NQ4oCbb4wcDECsyho
	7yEhVHRfuvH3+1Cql/0JSYboVst0oSup3LUAHnh1h8dFyxzx8wtqkm09kZfK1rkC
	eKDt670r+ped1Bv7H+XulZmqeTl7aoy21A/i7qdKF6z6TRJaqzCtmMkM5Hn+ZtFA
	3XIGLyJTpN0PdMxTw8sbww5SkBaPxbjot0P4K3s5Xu7GBVthtDmI9Fu/VFTdHqWY
	olhPf6e3y3D9KWJmMTXg1ZbL57fp2U+phlbY5jw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:58Am6szVW01JxmW1SetFd2WAnujLBpzX3aCbEt2ZXOA=:0zJOsbFDEaS/6ajGmsC0j78Tpl9CzdPEJj92jEmQhmY=;
X-ME-Sender: <xms:YAAka-agl4GMhM9ENmzJWf_S7xW7vJxCCsD4WU-qPDwhpuYwb-iD3w>
    <xme:YAAka8P5tAsEgKJw1zmmKDOyRMSddpXYhdjV5sZICRAPtvDHCQivqgJDJJRB--dJE
    BB7_OuiOuEJQKI88OeuCtss_J48ggB0XxhOEhhroCcohcHNZcysDdvO>
X-ME-Proxy-Cause: dmFkZTEKE4w8YUzJ6r6QMVakO8zdmlk+0Up2JWXp5wrciaMgxwJ/pQtEOvMn+QM8DerUhR
    PyLfrLWw1hi6xlhNzUf7lEOiXHeOF/Q0YBj+HNpFT9o3Ebd7soubHpuVp9AfWe1Kukfu4C
    uiwGDcLii7GnrGPSXaqCRIOMpS5XCtQGBw+B6HALAAmp9wACerhBa3oW3DC3hALeNVu40U
    +N2GWRfIa+umThCSxFOlluLXHuol5sXkkSShJolNLJF2bS3b0U4sJhxtiZ18aiqqPmDRxq
    X5uV8N2fPgsQE91deZYZxOXce/vKSJLAxiDw3OBUCrCrRyiwkhD6KnmCSQSkV7gUO6Bmno
    s2U6HqgBCqdR34HEglwnVRomijRXEjhXks0p6F6zuWdyAyfMxf5Rmor10aa9UoI7BSUmmK
    hfpuYWBpdKC6e6yZo3/hZUq4dZUNWT235HoVCmDAbrXs4+dEY5bVBmaTh80GP3JcODkM2W
    uT9w1pO4PrbcOoTvVbmoHwY0QQTOdGtMEPn7GZM4q+JL/0rDMuNfZmuuWcF94RvVsK15Sz
    SUYOyVFzmInzpjP1S7fV38kqe8iqWexiKOPB+LkOLQcZERTV8AxW/fWRVT6NxsI5CqqRyX
    /q4PqIrpW52UMjOY4gjVcTTwo0aFwk/igPy89kgKZVTL3ThoaqW9aYfYQocA
X-ME-Proxy: <xmx:YAAka2m9iGIeCyS5neIM5dFkO0GLgeERuOtzHMhaypYTXPi3zaHGFw>
    <xmx:YAAka5MacJc-VI0ycUssvZBO_1nMUpOmEFRhZ7bEv3LFpkEBdmwHkw>
    <xmx:YAAka-Bo0FgrY8djShjPFSdpzX81iEckTbbBrsyWB-iWoFjidZkYag>
    <xmx:YAAkayUv4XD-DWUAeLW3tZiQPIlxVIYKIH0f__VfdtbAVdYy-kGFMw>
    <xmx:YQAka6oB2bHQzhR67ZvIe_wYOmb0v34QHbYAuyAl-Hpdr4TI-sM-MEkk>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id A8FC6B6006E; Thu, 17 Dec 2026 10:31:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AaL02cyoLW3g
Date: Thu, 17 Dec 2026 10:31:24 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Andy Lutomirski" <luto@kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 "Jeff Layton" <jlayton@kernel.org>, "Chuck Lever" <cel@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi" <miklos@szeredi.hu>,
 "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 "Colin Walters" <walters@verbum.org>, "Paul Moore" <paul@paul-moore.com>,
 "Serge Hallyn" <sergeh@kernel.org>, "David Howells" <dhowells@redhat.com>,
 "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <1797461358.2684fedb7c28@bacik.io>
In-Reply-To: 
 <CALCETrXEJdQLaQyiQR5+OejbfB2StSH9dzFg8ioXfOat2e2NEw@mail.gmail.com>
References: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
 <20261216-b4-ofd-seals-v2-1-96cfcda62dbf@bacik.io>
 <CALCETrUXPdxGt4ziCtn5hkWByap58WSxZXuWRgxx-P0uOCjQhA@mail.gmail.com>
 <1797454996.4f95cbce3746e521@bacik.io>
 <CALCETrXEJdQLaQyiQR5+OejbfB2StSH9dzFg8ioXfOat2e2NEw@mail.gmail.com>
Subject: Re: [PATCH RFC v2 01/15] cred: add a cookie for the process
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026 at 02:25:38PM -0800, Andy Lutomirski wrote:
>   setuid(10);  // drop privileges (and check return value!)
>
>   // I'm the now-unprivileged parent!
>   seal;  <-- allowed!

Yup, fixed for v3.

> 1. If you want a restricted OFD, use a new syscall/API to create a
> restricted OFD.  This completely sidesteps all possible issues where
> we need to understand what happens if you seal an OFD that someone
> else is using.

Yes, but there's the socket usecase. I'll add an openat() API for this, but we still have to use the fcntl path.

> 2. Only allow sealing an OFD if it has no other users.

That fails randomly.  If another thread forks, or somebody looks at
/proc/<pid>/fd at the wrong time, it has another user.

> But if we allow
> seal-after-create, then I don't think this actually holds, as the
> fchmod caller might check the seal, sleep, and then update metadata.

Right, a call that has already started can still succeed, and the documentation
says so.  You have to seal it before you fork or pass it on, and then nobody
else can have started one.  With openat2() you don't have to think about it.

You were also right about F_OFD_SEAL_ALL, I'll drop it in v3.

Thanks,

Josef
