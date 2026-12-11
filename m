Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017345;
	b=R86TG2uWlVKRyJ36MicPIEPz+W50htv5DGIecJgQhefbM+FUOtIZgfgVlw1F6mggIxdk
	 56mpxt4Pj4JnR2EigavGMTSZ8itMUY7Miw0PCL1YhGPZWI8/UDf0AeUl5BnUPLj+weVJJ
	 8fRnnF4rKsKP9yidL+463pjlYYRFL+MCkH+a7q5uL4F9+Ha/L1bOlqkOUBZ3EyrtJ/eZM
	 4VC6Hsk56zgQoCjJKesAcQITVkY+stqCbiYbqjE7oEs8s/qd75PFFKfOiVGO9TKcJtuDR
	 t1ee/0sYgtGdhp1w/j3RzYt9rYLRm2qvhcX+mhNHxFzkxvwPgucqIE5hPMm6NdcvoUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
	b=vY8NHzjXsYWwn8Vbil9znaVSIe6cXt8RwmgKndlyHU1PbXulqjPpoDT714E6J3RbZcpD
	 mRDwCUG/JpXBI8zlkrtZIkwsjtydNUoNDYgFCrWyfkGYKCwIl5BUP6Y7IXP50BR3KfiBb
	 5wVJ0RC5KL7GBEcLvJcAHvJCv/UhwgEIOY1YQ8q1W6jJ+uTla8uh2IZnyVLAmtArdEj9r
	 b46eUoy+foZEFW5p20vdT866EfoYVfzdyzqRztXQugHMAjE5Xep3ZvbXdZQt/T5Mqj812
	 NzNzfA3DdDMMubVnPHtN88HX980Y0GPZ876WgQqjTau8Cz1oI1I8n3tnPCzFYyyhTgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b="V/vjHb8M";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A745606A32F
	for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 19:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A745606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=V/vjHb8M
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-949b0d32315so109699085a.1
        for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 11:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797017338; x=1797622138; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
        b=V/vjHb8Mfj8klL5xJ09R8ACbkC2VieqgQWqUMzQuGqyjknJgTnnTyiPjBVm/U7OU90
         GeU7m3VPd7SBUiWVGv5bn5lLXCvJqweHkOVK+hMdfwoV3FiZT3fCzyrXPu6pnByUfbbm
         RdGMv2tD5NElPf5qOycP8FhEAKfGRDC+WOopo62oR65fFOG2hib6BJ6cFILytvrWHJGh
         ZO4ojRb2A18Y2T0yMBBKS4vNezc2Cu0ELoWoNZXWtl3GGFOyVRvMT+DZzsz0szHOSwDX
         VKo48hr0pVd7+Rr8OC1Cwn1boHJmlfoPTP5dn+2rXPq/HOEQgkkSQhng/kTVr/7TH3EV
         omwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017338; x=1797622138;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IqY+7kbouL7RsfZZ6niDWFVCQGLiIbx3C24U36fxS4g=;
        b=TU3n5+asAJ+EcbMg85diCSzwqrLrguG9HeV/buo9TTeuubuMCSYF8sUbvziwITMeAf
         sYvqmATnSanc2/LJUXfA/eP45rtDLONVZ3444Xg48Rz1WBZZ6jqZkt/FtjnaFGiUI0zN
         Orsqz7ZPGvEStctj9MMH0WxeHJGvfQb9ehL6A3TASIwJDI5xkKfSL11PTmAEAZV8gK67
         X7Cx0DEwGzKDoQK0Uz3ii0Gj7Y7LIE6WmEBEntHrAas6XhM25FVURLGpprkzeYotaR+/
         YnpI32tMXkqeu/Oq0fX5OGnpbX5JA9UQ5M9dwHVSq+38t41yvm8CFVoRyGgSrTT5M3fi
         J0TQ==
X-Forwarded-Encrypted: i=1; AL+hErHRc8xfa5+IpbXM4RIaOk1pHgtnhgT8tYgO72zSSGNUSRtvHIUjIZVLw8sIgKox4r78JpdSAEIxuddMpG9KDap8h9LomjQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8v+gNWo9uAMYrxRVw7l8Ym1hj72owebI1rDY+ByPUmIGSWyf/U
	s88Ph+mmEb76g947jD6XwDa+Se9qBIgElTPEVCJnM8tedOy/GZKjPURzaaK2dT32hIQ=
X-Gm-Gg: AZFdTZddvTLnPUZVTC4Z/P8v8MrUSVAKmfP1PWjT3q1ySmKuuFadMdgUQzcw4ol/uIl
	EOz2CFgRQXOp+YkrudrN9AixZk/zDzCEqIxUtUMVke8fdcprt6ujQkQRp/tm5vFMngJnNXqMeS/
	EpWHXlqkutHzKAWSV4CIhuBvKb80Q18gaUNrDXEvlMkiXPb1lxwwBiwPhQ7z8dyJdw8AJHNuraA
	J9xmPbUS3mWEDHDZHHI/bI1uQ206U1F9oAzNrCZd+2VeyPwb7PwqTwWA5B36pL7LilC9xc4CxWM
	0hC7fXtAqF2ZNkrb3X7a7qgN3U/S4oghzxwnmxy5QVgSEVaSvxpHOkep9CfMWIoGjboAEwUygQY
	YcCpSLSKFnIGYE117ymz0HRJV0qSmLCIHzce7PK5/l8QmU5UAOsVWb3tPOa3C9ibDLaKAUi7qV7
	KGVFJw1Q8xUaN2oG/om6r/okNr7X/imnO01vOnoh4tWaN5ntTsslGOkZZfUdMlGFjoUj6nrDK3s
	gnoFXZalv7PqNuBPxnGmjqQPc8ixOcaNa0et2ojXiSKp7FsqYvqK9l5C4/of0Q7IOXkiQU9CyCv
	NrXg2idCYDzAGSzw8Xe2A10eQ32pz6ld5C7FfG9J7sZzaF7yxN0kMJrXiezJh18tMxurNIiOtSM
	Ujuu936OVEi9i1dPmp0BnEBEnp/nVK6k=
X-Received: by 2002:a05:620a:462c:b0:949:70ec:7e8e with SMTP id af79cd13be357-94ae6db32camr577894285a.54.1797017338533;
        Fri, 11 Dec 2026 11:28:58 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae48bdafcsm309587885a.0.2026.12.11.11.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:28:57 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc6Ia-0000000DT5S-3kcI;
	Fri, 11 Dec 2026 15:28:56 -0400
Date: Fri, 11 Dec 2026 15:28:56 -0400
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
Message-ID: <20261211192856.GG2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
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
In-Reply-To: <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 02:17:37PM -0500, James Bottomley wrote:
> On Wed, 2026-12-09 at 10:55 -0500, James Bottomley wrote:
> > On Tue, 2026-12-08 at 21:57 -0800, Eric Biggers wrote:
> [...]
> > > Note also that all the HMAC values are computed over short
> > > messages. Re-expressing those as one-shot operations rather than
> > > incremental ones would make that a bit easier and slightly more
> > > efficient as well.
> > 
> > So basically allocate a fixed message buffer of max size and copy
> > into it before doing a one shot HMAC over it and freeing?  Yes, we
> > can do that because our longest HMAC sequence is roughly 4x the hash
> > size (so a 256 byte buffer for sha512).
> 
> There turned out to be no efficiency gain with this, and we compute
> hashes over the entire command body anyway, so it's easier to verify as
> a drop in replacement if the current form is kept without allocating
> and cleaning up a consolidated buffer.  The way it works is that a new
> tpm_hash.h is doing the switches and with a constant hash and code unit
> proximity, the compiler seems to do a good optimization job at reducing
> unnecessary conditional branching.  This could all be moved into lib,
> but keeping it in tpm allows us to use the TPM algorithm number as the
> switch rather than having to flip back and forward between crypto and
> TPM algorithm numbers.

There a couple places coming that need to use the TCG defined hash
numbers for hashing, it would be nice if there was some way to not
have it tied to tpm2??

Jason
