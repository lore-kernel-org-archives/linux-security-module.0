Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018874;
	b=lD0BQ03J7YgILxpEJ7mwoioUylh82HcQoWIVg0fi0Y1lQNmvbDC9vK9oLJAjIW9pAcfB
	 FZOr3255HiYsTjkEtzEH3Z6pBjUF2pw79mv61ohr/taJ4OlC8loDu2MpSYEvJ4BX60f5p
	 6DxHPG3pZVNnp861NDYIjYYuU9WhejUs3e4PjGgjRTNB2dsqhtFSWKSp6sDjsDOHzdr68
	 L8bb3kwY8V8TwxGMYZFfUjTP5AigNbd6HcCRY03W9HhRsukLSc3O9VswvzjmxqBer3qoM
	 tLmpe4JJN592rpIy4FtBFr7+I0i3oqgZxEFboUhdiZZ0pw/JGOv2G7lDm2u3w4vttBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
	b=rt58nmirxGbZucJ7wuBijlLJj4IfRZHdk2D2gbSh4V+tzHy3tY4A4W7i0Duulk/GD7Fv
	 Q7Szhw7WjRS8RMOSBlg1IB964cGDdcNkKVhb1nxbX7uNUiw+BRnpiPsiRqHUzBlw9PZST
	 qY/zuBspRid8POjtWlCcV77xC9vi0PY6a5gh+oWzRWUxKZCR+Hgtd/GMXsLbjtTmuudXH
	 ZrPpQ7E9ACTpjnOD3ON1RIvTTlhR/+3yQoYMfHStaFrd5VLlbNVaMXQDHxKPm8Uv8aB0E
	 JgPvGM8l2NIxI4fGs+XNgWOgRIgdfLbrnslbJeE8O46NnPE7sZBlViJtsuOhhLmgQvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=XR9zi6Nf;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7312D606A31A
	for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 19:54:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7312D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=XR9zi6Nf
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-53639b8903bso11875631cf.0
        for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 11:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797018873; x=1797623673; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
        b=XR9zi6NfJHVIecluG18qq09B7rXByJvwwODD1qgJOj6k0/lU17XPLo0v7oeZqJjYK/
         2QQDBTccRR5VCjVyS8SpLJC6L55vyyDCCXFfrld4FyKzlgAgwRbAeugu6y6wy77/Sf+K
         dFZ3q7qfj626dnIW2itEf5x47XUebyCt6O/IuG9RNZPUgTi2YYzeim+Wyj5mStH0/pzG
         MM46fOiFuS3iFg7ZacYC5yLYrbNt6pvO4PlKmh8/4JWd13iy3J+LR7JXAcRLvLqVY9dZ
         waKZc4z+N/gi6RLRSLMx9l2P9IAyyUZ7m4zVNxSDvo+G3MxWcmASdqA+Jq1o9taPEGiI
         1Ohg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018873; x=1797623673;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OppkNxTHK9wWwPGwEVqxUzs9m1QV6eMXdsHGXC85Lig=;
        b=ddO9o/npGB+Ws7YY024fiHKie9hxyD9MnO4SR19J1EAt6COMRmAO5S6bZiKw78RGEH
         f6memJUaO+s4DxRSFR/hy4/1G/3+bz1SWpG42c1d5NQqjNNBYkINoXG1nPtICX2/Nn5R
         AzkhKjtSWAkGfuVZYwv9vYqlPy7ZoSMnyc9dos2+SaQtz7Huj36dzSq0/BTA8V8vIAD2
         vbNqAnqui+23QWmtOw9EtXHWMsZFN0novq1oNyUloLRPxwbvow289sKc8m0P5nVDcql4
         XFft+cymStW3hIAeUQTVTmCkZzG82uEd7oTcnmQApsXacM5xOjXxrE3Io9h2uvEgid5N
         A3wg==
X-Forwarded-Encrypted: i=1; AL+hErEyii9bq9zvwfq5g23Ljdg1uhPekHeRQJQGvw2ULT3WzsdPlxCqq/fcP/D2zoRDhGIdwKoALzgcfoyieJFGPrTksd+i+Ic=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UsKyVLJdndKo0uWQW/GaPrJR/ffJ/sD3d/zMB4sCGqBwqzMhu
	Ej/mCpPLBvLahUKt54jwLIBHSDD2NfDVZX1OZ329c25rGVQS3aQxsGrseEI/X2ZDq94=
X-Gm-Gg: AZFdTZeEVzwkMUabXLAequCKnLrrzfVxHPfBNdKzefFyfIHpy0WlfyvSeUg7mSqNOSD
	Sni9S6Ouo18Ir6yM3GbGGSRkZrxAodVUa9moUHM1YSyodKEMPJpJjcX5LeMwhDhWwvKx5DQbSs2
	scX90eQQ1paZcfVDoMzE/a6I4DqEBhtw6m1PEcgD91uwV7XWontEcC8KFgGJDB5GTj9icMgkuwT
	0MGy2mf3k2ghJ/bGO8CQ0BVJr9apqMYmlIDdknWXTxhbiGLaKgB8k8Q6GHfL7jM7oDu+/qov0pG
	OUDpO/7HWAwXj7XtR4u7/X76AN0w2wxqjn/Kjf2bWA0hK8Npp5XFKxv0cc8aBOyIfFuBqqdcrNt
	1vewsX72Dh1D8FsnIG/M9Hvq+vONmcX4n8xVYDgKEapPTxiJFHjqiDuW2isUIKIaMo1uD2D1IWx
	uhIFzyRMpPAuu1Iq1xZMka3XBg7JGdOeZpwybMMR1TWn/xCsvHNne7ceWOPFPALEOvj4APluP5y
	WrumnyW5VNw9n9wr4dQ7eejxjjxpoL887CLPbstNTC4E/fMGak+Lj2Tij18J6YCy9jlqsMJsxap
	COvQOVUNH/FMStmdwnKoFle4wapdyx1A8O8JNtIcxF37C8VD3hIPlQoA0gVFe065UAkR/Exs8+f
	ejuxcyoO1KxxSojl+gIVj+mWQmBtIZFzGz32fGdNNkuqONc361GMn
X-Received: by 2002:a05:622a:1ba6:b0:536:5880:18d4 with SMTP id d75a77b69052e-55ea6ccfee4mr3287051cf.11.1797018873324;
        Fri, 11 Dec 2026 11:54:33 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a7b0f54sm24257561cf.28.2026.12.11.11.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:54:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc6hM-0000000DWxQ-0byW;
	Fri, 11 Dec 2026 15:54:32 -0400
Date: Fri, 11 Dec 2026 15:54:32 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Alexey Kardashevskiy <aik@amd.com>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-crypto@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sean Christopherson <seanjc@google.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Lukas Wunner <lukas@wunner.de>, Jiri Pirko <jiri@resnulli.us>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Ashish Kalra <ashish.kalra@amd.com>,
	"Steven Rostedt (VMware)" <rostedt@goodmis.org>,
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>,
	Vincent Donnefort <vdonnefort@google.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Tycho Andersen (AMD)" <tycho@kernel.org>,
	Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>,
	Michael Roth <michael.roth@amd.com>,
	Liam Merwick <liam.merwick@oracle.com>,
	Pavan Kumar Paluri <papaluri@amd.com>,
	Joerg Roedel <jroedel@suse.de>,
	"Pratik R. Sampat" <prsampat@amd.com>, linux-coco@lists.linux.dev,
	Santosh Shukla <santosh.shukla@amd.com>,
	Scott Soule Cheloha <scott.cheloha@amd.com>,
	Ackerley Tng <ackerleytng@google.com>,
	Fuad Tabba <tabba@google.com>, Xu Yilun <yilun.xu@linux.intel.com>,
	aik@ozlabs.ru
Subject: Re: [PATCH kernel 1/4] crypto/ccp/tio: Keep the SEV-TIO host state
 in the TSM device driver data
Message-ID: <20261211195432.GH2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-2-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-2-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:10PM +1100, Alexey Kardashevskiy wrote:
> @@ -369,6 +391,13 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
>  
>  	memcpy(t, tio_status_page, sizeof(*t));
>  
> +	/*
> +	 * tsm_register() creates and exposes the TSM device, so it is not possible to have
> +	 * the driver data set before the device is visible. Until it is set, dsm_probe()
> +	 * refuses to connect devices.
> +	 */
> +	dev_set_drvdata(&tsmdev->dev, host);

That's because this is an anti-pattern for building a subsystem :\

The driver should own the memory that encloses the subsystems struct,
and everything should have a container_of relationship so this doesn't
end in troubles like this where the lifetimes don't make sense.

It is probably easier to fix that after this patch but <SIGH>

Jason
