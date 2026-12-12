Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080545;
	b=DUKrNcoBrGsISIk9zNfevpD2oN7hLW9DGMtsVqdblyD7jUbeSJsIl/GSnN+C1sV0LooV
	 FhvF8aECvY6qcC/R1dSh9IdyJM+Ek8gOTJXhAXikXdV3GxRRC4AQKvSzbayzxMVac7M/0
	 4+8uIIyKdnnKbIvUfAvVXmD6AA3TN8lSgiWXNwNjLJTZE0SU4idXaukBG50+Pi70HJAxG
	 XdxrhIUg8FSDz2axNCcY9lIKswAvnwnUDO7h058xk0wIJSvGyKGyFlEXFMSqZWvEw0qtx
	 cDgk6oouPDH2idXQED6VWqvvwqAgf+Wf79D0WB87ae5L39NANmmkEvHHMjKZs6CMyZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Yfu/jjIkZxk4LAuCBbJ8172yv/wk1mgtq0XADd+2kPo=;
	b=btdtmnICaQJs4vLgdGfnHem7kXLdykqAInpGurwB9/bsP7svsJ35ZMWqZzbs7FhKoJ44
	 iNcl0y6U+LtHt1Px8w5RLsHYBT9rO3cds+ilrPjOEvcQLwJdcAjfHCZumGl5zxuTlvXAD
	 wAw4u/zhRw60ewqTa3IR1cKGmag7YW3346xbdWdkL7rjTfvIS0B2WuNhlEHgSLLkLYDJL
	 uumznsEBAs7PAXASIYU4zFGjUNWvVGx8AyKMHrTKbfDJr0blfzd4wVDbiInorqgrOt9Uy
	 J73Ygyl67ArPjqHHx9YWdP9eLQrN567GiYFeNubAcQn2pdOgEW0x2RR24feLj6MxNIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=dnyXQTbv;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72449606A31A
	for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 13:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72449606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=dnyXQTbv
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-93f3c616c84so145660585a.1
        for <linux-security-module@vger.kernel.org>; Sat, 12 Dec 2026 05:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797080543; x=1797685343; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yfu/jjIkZxk4LAuCBbJ8172yv/wk1mgtq0XADd+2kPo=;
        b=dnyXQTbvTNP0/LIvdDBEAH/B2uY6LYN/ROQ5zD5CmD1R7CDtGo439ULACzb3Hl/MQF
         J97kcunP35VQ7yYtEWU803eZ82uAhiZSLbBHpWPiXxrzB1ZLdBx3cjNCT4AtSOgS/+vN
         Km1Np9p5fjnVDsvRo2YYP/D4VQb1SGMjRut4O52llC3XPgJTb2RM73yK9tBHS7e5yP9U
         pq13YxMJGrHJg1d7f4UdO760YMEqd9lXbEZFXdas3fNbW3KgCSHZGDLZyVHyQ2o2VYy1
         geyS8qwc2BPKxFX/MPvvbDgEg3r4JHYwlX39jKJd3quNLLcfnUL4lS4+yp8KVe7e7UcR
         UCSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080543; x=1797685343;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yfu/jjIkZxk4LAuCBbJ8172yv/wk1mgtq0XADd+2kPo=;
        b=ho57dVp0vbdZmJRWZwXOgrvvgEH4G6zIFlq7MDKDssKHeRH2eEVN7XwG5MGZcXATyE
         YGmxM3ZsldrR5OvlZKyCNLgQ+3OKxb3HyRRr47MZXS9sHIUJqyzqDkZoWucQ4Pe0L2hb
         sh9HQx8Bie7nwUCGKWoUKbW+RVChbwE1zuub45evFUD8l+yGlJ0wQIi8Vkire+C2qIhN
         EQHfj3K7zswNhN54OmAsIJY144VnRZmS4kQSVvTjkfD11KJaWvpQcV58/y/K5pvOIhRy
         RIfUzGbRNqUmXxALZJPR4Hj1Z7BztE5YzsdBX6kmt+uOLY65GjZtoJinUCYEPodrsY2x
         5kxA==
X-Forwarded-Encrypted: i=1; AL+hErGB0aweYyJ1258UlkmXgtqwhXOKI/Ackkej3fKcipv4QFwv+esDNPRjuaSlj7Dut1fFwCWB3Qx3LTMlRvwaBPLfsYWUYmQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/I2w47TmHUVHm/B4HkzpV2k/NCQFPJ324VNinPnj6HjkUs3ER/
	CawriGi8CwOjvMkTmTA2UhOtV4QRRUxlqS74nOdj8OcxzeohYtoBxD5mmzjith3LdAg=
X-Gm-Gg: AZFdTZcyjS82yBRvxzs2Sa7SnsZPktJ2eTLuXwkmJrrcE7Zl8F6i8L77/PdJGp8eC57
	hCqbTvGvBh84ddbjirA+Dt5MV+Ry+ANPeL1wuxuGFQdhnARNHdBGAzF766CZnGJZrCMuQEwY1yl
	V1he7k8yEkXSnF1PJDrZDQZ/5dVZwZj2cdVt9uBLdPEydyG50Xuv+I119MSTt3Hc9ZYoefOuG+u
	+7SCx+4rdN3cSaCFExC4u9TZUi2qWrjJ1WXZGuoI6o9IK+ctubWmF0SJnFL8blpTC6YGWonO1rq
	Ad99NHbc9l1+Usd1bdFrvs87U1sWItPp/7kTXrtphP9W1+JTZaKWZAW6HrIDu3cfIuqTy+SEkuP
	ZEYRmIk+Qf5uxRkdV0Bb5HHutfo+v/LLjCV3aIlXoa5VvcHWJ+mU1ckLxerTQZ0IsFabCUsJ2VI
	2vntJDyR8QnqH6smRjOuu3WZbuYJtlgnuwcCfkC0Aut5SaVTd9zlae/slRhXRXYmfrNuxUE74jn
	T8WcZiTvlaYoLzmxJLx76yll7tU7BjvPBAKnat/ynz+OcF6C+7RHqOh1HP9+8y6s2bIp7Orc8n+
	svSmNTe+AtGWdbmMFqp8MQJz2+imMXbvqujPjI1TratCw1BrOjj5vGFJ4QV5o3hzlX6X2WA+3um
	BEaMzZx3olvytVaQ0008H2VV+o7Ylud8=
X-Received: by 2002:a05:620a:3728:b0:949:7bb1:ac5d with SMTP id af79cd13be357-94afdea51efmr232965485a.38.1797080543244;
        Sat, 12 Dec 2026 05:02:23 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be12besm457049585a.8.2026.12.12.05.02.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:02:22 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xcMk1-0000000FWrj-3IgS;
	Sat, 12 Dec 2026 09:02:21 -0400
Date: Sat, 12 Dec 2026 09:02:21 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: James Bottomley <James.Bottomley@hansenpartnership.com>,
	Eric Biggers <ebiggers@kernel.org>, keyrings@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-integrity@vger.kernel.org,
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
Message-ID: <20261212130221.GM2497031@ziepe.ca>
References: <5d171ebce4e7ea33ec0d4a2719d7b6c3f16232be.camel@HansenPartnership.com>
 <405e1c4a8c944664fdad8e75d0a5d19798d5227d.camel@HansenPartnership.com>
 <20261211192856.GG2497031@ziepe.ca>
 <29512c95d383d2faba71aad42010f703bcc17478.camel@HansenPartnership.com>
 <20261211203132.GK2497031@ziepe.ca>
 <f961f1e016d066b89279f8d736cd34c949f1e617.camel@HansenPartnership.com>
 <20261211203945.GL2497031@ziepe.ca>
 <axxgSiUbsQjiZsg5@kernel.org>
 <ae4d313f0c820ab0d283aa909a28f66285cdc7d9.camel@HansenPartnership.com>
 <axxuXNwx3hGX8I5k@kernel.org>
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
In-Reply-To: <axxuXNwx3hGX8I5k@kernel.org>

On Fri, Dec 11, 2026 at 11:42:52PM +0200, Jarkko Sakkinen wrote:
> > > > Oh, okay, that works for me. Maybe call it tcg hashes since they
> > > > define the number space this is using and we can just ignore the
> > > > poor name of the enum for now?
> > > 
> > > Just throw a proposal for the new enum name, and header that you
> > > think it ought to be located.
> > 
> > Part of the problem is the TCG is schizophrenic over this as well.
> > Their algorithm registry:
> > 
> > https://www.trustedcomputinggroup.org/resources/documents/tcg-algorithm-registry
> > 
> > does indeed have the values with a TCG_ instead of TPM_ prefix. 
> > However, their TPM library definitions
> > 
> > https://www.trustedcomputinggroup.org/resources/documents/tpm-library-specification
> > 
> > In Part 2 Tables 8 and 9 has a subset of the values with a TPM_ prefix
> > 
> > My general though is that because we implement the library spec for the
> > TPM, we should use the library style (TPM_ prefix) and for all things
> > that have a TPM_ prefix we should handle them with tpm2_ prefixed
> > functions.  We currently have no TCG_ prefixed defines in the kernel at
> > all, but if we actually picked any up we could revisit this at that
> > point.
> 
> Do we have *as of now* in the mainline anything using TCG algorithm
> constants that isn't TPM?

I hope my ARM drtm patches will be merged soon and they use
them. There will be more as we need to compute hash functions in drtm
land as well based on the TCG enum value.

Jason
