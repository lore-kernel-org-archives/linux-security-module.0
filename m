Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021095;
	b=wAO53rsiMiWYuwpjRbW6Yul1LUEpJtm07cujm3UDQXPaCbxihGCGE/j+UxpK3v6q5ZGv
	 PyUxr0F7g2cQTgKzgmxyoeyAXTvhmORELSbjxvUYLrHA8/QpOBAqJ90eM1nFxNGwxfW3o
	 6CywavoeKFdOcxCvAsYOEt7wlMsjUcfFvYarWGWo3NdCiKYd5E+J+B0GlkZfOLS/bmxt6
	 5wds/f6mdnQIrFmdVvpz296vbH01gbPEQ6AkMnvQ7AUIqPAasfZIv9G6BvfKyEsWI6XaE
	 EodTbilpDFnTLe3PKcSS/wu3zA3wi8Yjv8IPtNmn2+VZJc/KlpnypxLJquVFS9FoscA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=GTeKghQYcYhITCj+QF5fS/kEl3r39Ox6cRSPyICzOZ8=;
	b=1zBqUKuCBWBtfOVGsKCDbzPp7mFEeFg8nWXOKJ7teeNRmhr5FvOjyHAcPpcIxnW9au0A
	 OzHHUCpEEqP45/nEsUd00zWZ2fvFeMk7VFlL29LpJ6bcgzB9INysksyy6QVo1MvrdnwO7
	 pcshVBgy9mhbxACoZ+gwQk/VS9SZgT4YyLHxwrU+JMegsuAY0KH1lfLRSrGV/BhUv0ekD
	 +J+UJ9b1BuFbpB+ZaI22dY9+13HcxW2bg9gcIuxymm6NXzI0sllID1T63RC7miB5ZAENJ
	 6LUIMt7Aa1fJxqBZeJ+v1SoZKgMQwni0BjttDAy2yRkKQHr80OXG7K5Ei22u6a1hZ3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=kClYP18U;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E48A606A68C
	for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 20:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E48A606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=kClYP18U
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f2049ea7aso103848885a.2
        for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 12:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021094; x=1797625894; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GTeKghQYcYhITCj+QF5fS/kEl3r39Ox6cRSPyICzOZ8=;
        b=kClYP18Ug2GY437Aqdior7AhxlWV8qtr22fVGc+3gWBQVjFmKa1aW/O4VZL3w8bMrK
         9J5/pZ6zUzqa8oz6Sdvq1q8H+Wf460uWaMnHt/geD2+uXulnHAA+wTcxjFKJ+xtzAl58
         3Zx+rFofbuizp0wEZahOO0UNpaOxNvVQl1rF5dX5EcSxEyU65L2Se8xU0k84L9ATaD+O
         QEph1YFm6kBYe4xwW1tpOJW1PGOxd+IkHzVlIcmEPqo71WP9jDTELTDBBOAGzSsh2qjf
         0FrWBX5Tzy/U4PSKtuNi0hnPfv+ERx41Mep3Oz5ER7Q7Bx7DhxphaH6R3Dc1xunFu5iS
         LG+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021094; x=1797625894;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GTeKghQYcYhITCj+QF5fS/kEl3r39Ox6cRSPyICzOZ8=;
        b=l3ojH2yEcPK2FtGHo0X8maH41xLFnP1keysyEnDlrSEVyeQHZ3dqfB1/YXePRbd0FN
         KN90t+DQ9MM5ByweySg571y272/hae6FVOiIHqY/cdp7qq7n+iebf0E7nYdwVPFKbHSW
         k6U4OiaIVEHr8g4l7zo0fo4WuxjTeHWMkNKHwVDxGSBoaIwJl5yXHF22XsCwYxVD2Mrb
         aJ/PiU5uVDAuo551lOcSLuwzthNOz3Dnk9hXgK9wIBECAVxbfde6HbKpiIzGUxaTqLwI
         SbhlbIXVUQ7xBp+5sE/uC1IFx5l9FJjurpS05lRKzcthFmzCP/HbBWxw956lMO/4/KYg
         aDDw==
X-Forwarded-Encrypted: i=1; AL+hErHDfMSV+XfGltA+iWJAoUO6FT2SUOkvVFCt+870LbL2kgUFe8oE4SkEF2sFakxN4m1J+lfWgpQCaj/rBVVb5k/IVBX24/0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ISO7mQE8SU9YwOQNmydrdSmceDHqeWgkoW3QjpkkzbXsMIHiR
	uEBmCbR33+xqr3MqS1sWgU5MSshFkzCPpjrfAa9M23QrMVHgcmcgi0R/F+ZuNyMCQ8U=
X-Gm-Gg: AZFdTZdcrWJAIkg5dq22hO7ICrWui6mlV0lRX2fT+kw+dAhN1HY+SGsf24coC2XSf23
	lEkYExUFgS7zIySWSu7R7QYXiL2doxJf3A4DdxIRx8bI8Y9+CRCA8ZP7DOuUN9/t5m6o5+FdYGU
	eDmJpw0+vpusRmSJS2/rPvf7yBbYvpulNXrDCHKZc5DpuflvL3EvCLVRSgjLfvFcc9iTX+Lh9Fc
	pdv4MMeCnIxuDZfCMsvptxMbaR/NT/p6Fn7IMiPAvssi2dr6YMG4RxP/7wrWhILo4ocV6RroV9L
	y321LEkugOntrJgI0N7bOmgar0daHe9YDHdGFQmv+iJPP23eDBtb8Ye8dUtu+bnhGcU/+MWonds
	YHlX5jXubVSgjA2thQ/0lbXOQ+v0/J+DgLXaDsMtcnpxU3K8zZFW3jIPv6YJvD2OJ45HxdI3gkU
	7lreXCa/gi00RUIH2E0rpv9y6Jhe2wqRY7ed8Ud5YeZsY6gis+qzwNOiWAfYrZ8rZmssyDhb8Cr
	e3lN92nrBzeaSGDlBQRH4vhc1evXLW79L1izdbcIoNcy52IrPZI235ZFml4vSluhNHrUpSuF8Lf
	gVyY3n2+Uh63NLSgAfUk8exaIkT0og3kIR7VxITHwtj6dEyTI8DpWy6dA0APE+YrmpVADInxt2u
	6uBtH3rejXokNXkFrp2wWCE90emBBp6E=
X-Received: by 2002:a05:620a:28d3:b0:946:f22d:1efc with SMTP id af79cd13be357-94ae6e3d083mr615022085a.67.1797021094069;
        Fri, 11 Dec 2026 12:31:34 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c65sm316156085a.24.2026.12.11.12.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:31:33 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7HA-0000000DbOh-1nG0;
	Fri, 11 Dec 2026 16:31:32 -0400
Date: Fri, 11 Dec 2026 16:31:32 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Eric Biggers <ebiggers@kernel.org>, Jarkko Sakkinen <jarkko@kernel.org>,
	keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	Alec Brown <alec.r.brown@oracle.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Alice Ryhl <aliceryhl@google.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Benno Lossin <lossin@kernel.org>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Boqun Feng <boqun@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	"Daniel P. Smith" <dpsmith@apertussolutions.com>,
	Danilo Krummrich <dakr@kernel.org>,
	David Howells <dhowells@redhat.com>, Gary Guo <gary@garyguo.net>,
	James Morris <jmorris@namei.org>, Jonathan Corbet <corbet@lwn.net>,
	Miguel Ojeda <ojeda@kernel.org>, Mimi Zohar <zohar@linux.ibm.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>, Peter Huewe <peterhuewe@gmx.de>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ross Philipson <ross.philipson@gmail.com>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Trevor Gross <tmgross@umich.edu>
Subject: Re: [PATCH 00/14] KEYS: trusted: Embedded TPMKey policy
Message-ID: <20261211203132.GK2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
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
In-Reply-To: <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 02:32:39PM -0500, James Bottomley wrote:
> On Fri, 2026-12-11 at 15:28 -0400, Jason Gunthorpe wrote:
> > On Fri, Dec 11, 2026 at 02:17:37PM -0500, James Bottomley wrote:
> > > On Wed, 2026-12-09 at 10:55 -0500, James Bottomley wrote:
> > > > On Tue, 2026-12-08 at 21:57 -0800, Eric Biggers wrote:
> > > [...]
> > > > > Note also that all the HMAC values are computed over short
> > > > > messages. Re-expressing those as one-shot operations rather
> > > > > than incremental ones would make that a bit easier and slightly
> > > > > more efficient as well.
> > > > 
> > > > So basically allocate a fixed message buffer of max size and copy
> > > > into it before doing a one shot HMAC over it and freeing?  Yes,
> > > > we can do that because our longest HMAC sequence is roughly 4x
> > > > the hash size (so a 256 byte buffer for sha512).
> > > 
> > > There turned out to be no efficiency gain with this, and we compute
> > > hashes over the entire command body anyway, so it's easier to
> > > verify as a drop in replacement if the current form is kept without
> > > allocating and cleaning up a consolidated buffer.  The way it works
> > > is that a new tpm_hash.h is doing the switches and with a constant
> > > hash and code unit proximity, the compiler seems to do a good
> > > optimization job at reducing unnecessary conditional branching. 
> > > This could all be moved into lib, but keeping it in tpm allows us
> > > to use the TPM algorithm number as the switch rather than having to
> > > flip back and forward between crypto and TPM algorithm numbers.
> > 
> > There a couple places coming that need to use the TCG defined hash
> > numbers for hashing, it would be nice if there was some way to not
> > have it tied to tpm2??
> 
> Well the TCG defined hash numbers are the ones the TPM2 uses ... or did
> you just want a more generic function prefix?  I mean it's doable, but
> the algorithms all have a TPM2_ prefix as well ...

I'm less fussed about the name, it would be nice if it wasn't in
tpm.ko..

Jason
