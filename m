Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021588;
	b=hVWb8Yji2mJblQLWwja87BzGiSbOjjHoD6W86xectvBqfuZlxJPcnwMO42fvq615fRdj
	 tMOPdOcgknkTj2twXLCJyo9pikjT26D/rYoFroPZof8pgkxO0qxfrHAdgED4ekd5/UhfV
	 w5GKhOHauXa2F3VifwTLLOenzcS3nl2l70+CZCVqT43+dJEtisTXF8LGzjQks1VPMHTdd
	 STlVI2TeJKCwEw3X2knANYKWrn7FbINK3WuafyF0bYGLJxeSNOkWFUTO3dbG6nhmlfBCv
	 sHTVFlOuQaMobtebLSP1pYMlM6AVZkjG4GkW3RIh62rzO51hyrGgwCMtuatM09G95ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
	b=FMyvaNEcIjNmqzGgOm8pd7P7iW5iqtQO71wQ3+I/mzznzu+ro61Ue/YsOAHEBakw74h+
	 l7cZ3lmVjtO+NFHnwFoYskjuITichWLIvyNZSicqejGWahpqq7NaoomH7KR093JePcS6H
	 bwiLwDkanuwFHAT5zmL+dxtLLpENVWjF5NPVApyUc5Yh7YOQ4vOPi0O50YFcke4X96i0a
	 Pr20JuRLBUG0vBk2U7UEM5IkIHXMRig7NLOJlOS56UswBYWbQdfA5/RyDxtDCSzPZzEEE
	 nakawfZeoptfw3pULhl4UAM+SWt6E6Itga3GRKCouTFJIqEIBemAde43NHTESkV/bew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=TQT5jxgo;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0659606A31D
	for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 20:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0659606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=TQT5jxgo
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9495d543b91so90328685a.0
        for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 12:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021587; x=1797626387; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
        b=TQT5jxgo1kaXOysGunUT3OWKEZZcaIKmaBjT+Y2y668Fx1sfZwkksR2cfMmx3mOeAc
         DnMFQjg1VueDO5T96fwO05hEXXPwDnHcr54q3Ov6YhMnV4UP9GDo5kmFKqqt0PvLsMgH
         52t1qPIEUKYXCkiyffa6CK6je5JeJ5isGH7tMRj7BZGsgtsxkO45yve8PWG9bQqV4jht
         iOXGQlFbVcZkBY2dWtHxu+TE8X5ouVHPE68KkQXKG8X6R1lPjBdFxryOvZJ0ILmDMkTd
         7KVKhSQ54TNQzSV7IBy6KYCfdAo7gEVkz9UA6MNbYj/E4dSh34IW6UYq2gmPPfTV/Bso
         C7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021587; x=1797626387;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aWCo4EnX2523hwkEX8B8K4gelFvw8VbekwIG7p9n3Dc=;
        b=Dh86cIYVCkbIgKD45qI3g15HBNLaR5GTNCsePpMJMlcJx7Dr0CN+4mPo0TxjW9MOEQ
         1t8+zdysuqOD0rPzAebst8dhr4IhoYrEaNFHnPDUqTEF+hW9GeMdGjf8JNzvZpZ48+2v
         FBhuj3f84Od/9DU3x93cLqqGRHF5A5Agce0WqcRukZHjIGDM3SlLUU/ddAx7QNr641Jm
         J6Z0eue4kHNy/IJZznN0DgyzA/m0pzbRTY90K8fSiZwRJJJGd5dzkUZqMwYyLRQEQS4F
         Ne+tjL6Yv/1WiQz7rKWSiLSpEUPQbKh8GKNzWebkqCI4NzSq8jrXGE+EKk2i+YMVubag
         7AmQ==
X-Forwarded-Encrypted: i=1; AL+hErGdNKjOtc81/xzSfDXVr8ZQSJobe0jwa9kHX0nccyiHWVlMHiYV6IcGIgMlkBQrq58u3iJ0URpQ7uk8Z3G433F3Ac6H4C8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+5TgOqd2klSRisWybl0uDBGoTmotc26voFROwuu8cypVCtktt
	GX8UrWz1xosZfXPz2uL5ok1lZzNqC/t9BUsBxgO3QQqkWSSonaxbM92gbrK1tOg7kew=
X-Gm-Gg: AZFdTZdvUDK5ceT11q2Nszn0UlSqV3FlbxvjriBZHwABydoAmMcI2ctJiJq/m6/kkzr
	ez5D6knBeMBsKvu5fv/kjoDP2rBc7QzbhSHnMIYYc+K34smAXOa61fpWszEfcTSZj3Zq5OhQdQg
	y8nPNXu82aZsPLbvREJ1tEzBXng+6HRKTtVp+61nZ6ivBRxdiRDNqvgC+gXVmhFSYKYguaWNpB1
	FqJhYeskFO8b/atFEVVeTHfVYrk94EILo76cnzq8qtUCHbfPZn8j7/27s0KpovTGsGkCnSaXx9Y
	DYUJwClmBqNVZZXPK2e8KouKqSczmH9eZ6YTChRHOUL8K+pwx6FgUuRG3tHkdJmL2tkzWa3QyZR
	NMJzGqNrO3czi1MEdrzSMyTR/0WYy4AgfKSmF0+xo/TPthrx6vHrBtS8BWJMkG6T6DMxULGxepy
	ad9zh7SwcRVSaiRLU7FMIV/llB8tQtGhKbJ4XF537X3pyjf4jTPJcbC5GEFx7yG5gSWQ0cLK5XP
	MIr5ufUGj7b/53d5ckDT2zNhU9YRvlP/N3PCLI/xz8p239u8TciqmAdREvmlXggzyA6vIuOara+
	ak2+uk46fOyMIuZtcaDoi2HgLOfIPAl7hp8qBcgYnVf+Xh29UrF7FAvqi7lzxf9WBFkzdcO1dY+
	jnTFbYzRNFtAq7qILYTXNAbfbxaY3g5M=
X-Received: by 2002:a05:620a:3944:b0:93e:c12c:fbcd with SMTP id af79cd13be357-94ae6f6d55cmr635966685a.73.1797021586749;
        Fri, 11 Dec 2026 12:39:46 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c86sm312307185a.19.2026.12.11.12.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:39:46 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7P7-0000000DcSF-2kdA;
	Fri, 11 Dec 2026 16:39:45 -0400
Date: Fri, 11 Dec 2026 16:39:45 -0400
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
Message-ID: <20261211203945.GL2497031@ziepe.ca>
References: <20261207163555.1045690-1-jarkko@kernel.org>
 <15917eba5c145f581c671aab9b553c862110f205.camel@HansenPartnership.com>
 <20261209055715.GG2380@sol>
 <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
 <20261211203132.GK2497031@ziepe.ca>
 <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>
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
In-Reply-To: <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>

On Fri, Dec 11, 2026 at 03:37:25PM -0500, James Bottomley wrote:

> > > > There a couple places coming that need to use the TCG defined
> > > > hash numbers for hashing, it would be nice if there was some way
> > > > to not have it tied to tpm2??
> > > 
> > > Well the TCG defined hash numbers are the ones the TPM2 uses ... or
> > > did you just want a more generic function prefix?  I mean it's
> > > doable, but the algorithms all have a TPM2_ prefix as well ...
> > 
> > I'm less fussed about the name, it would be nice if it wasn't in
> > tpm.ko..
> 
> It's not, if you look.  The actual hashes are entirely static inlines
> in the header file tpm_hash.h because it's used by both the tpm code
> and the trusted keys code.

Oh, okay, that works for me. Maybe call it tcg hashes since they
define the number space this is using and we can just ignore the poor
name of the enum for now?

Jason
