Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021034;
	b=CDhknsZr7oBmEIst+ZSURbPgyfBRRQ8XCmWYW6xfUQGS18vQKK64UJMdrTyromoSZ89F
	 kqXQrpXEtFU4YZiKKSlzM7BYfX4rD1ufxCVtMKmiCMMkibKyPzI0clOqrep8D/N5TbMn4
	 yLt8gCX3WXDvxRq/XpwfeYT6FzLPLuISiNCYjiPQ5UXcYGMm+v0RukIWN3l3n9yPurQsc
	 T2Odu2d5E2pCd/j7fVg2VUhV0XC6A6S3RbIOKKpWwuufhgiYer1kpo19uGdYLZyXJOVHF
	 vclWpyTHyztsB6LstZ7G55btLChIF0FFKyIj2q4VzJ1lFJlyDKCq+aPiitIoCvUccXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
	b=Gs8mULxX2AiZTYv6Xg7p/5nIubSYR7AMq58jdVYEPUCCWF0BvojqCH31ms8N6Iv/L44o
	 Y0acoYgpMCMh3tWb2eHN1ydwhA2oTWPJExAqhQYKmO811fAc2/ZjIfRatUBRaD0gZO85b
	 8xRCEwZQz8pWB3l2I9dI5tzxrLrIfRjOd9zFimOyohAWlF2p7zo2OSaypzIJ7d/drWlPj
	 LN62oa3aK7sNIWgTUzEcsq9/E0LZ9kDAzgxOvmCjnSCP10Wn++uOim3O6N8qyMEfJ2z8V
	 ftGmzDL4Jb4kLsU5dac1CpCTdxq4nXqew+7A+u7dT5i4D2v+4kq9COgAoCBC3fJzx0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=elmk0JKJ;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4CB606A330
	for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 20:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA4CB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=elmk0JKJ
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-537548b811aso9200831cf.3
        for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 12:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797021033; x=1797625833; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
        b=elmk0JKJgi5+UvgDnTrrNtc9BfQUq+aFkRgO157rE09wHA5hc1T2ECj/xQWlqePn2w
         SmyZ2HUDcG3yAC4eLageuAAEU3PEv6gwY2tYuVX0zX9st+qZMpPIzjmMyBQgMTPolswQ
         /E3KpMV7MTyd+zZjhVpmGkacHruoTK3qVBRY4WOT+a/HEeNi4jGiQss2Hizh9kP3F4mj
         hKWqi5h0iQXl1OBUNOQ4QW7it249VWO0SSo87/wDJ0+0Mugz0FqPVpsfTc91noCYWQef
         C6xVelzYpm6I7XIfOneBV7WzB5TyQEKJlWNrzsStPnxCG93zhbWWoN7/nLXBdXqYBefJ
         USxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797021033; x=1797625833;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1rlzwVH9upI1ef5TfvF2dGzITthRHNFHD8EXWclg1E=;
        b=1BECckQe6ds9SYr5N2AZYdFXXgL3i5w+nz1lw0rIqVbqSIovxleAL6udYFA+9zDNRJ
         XQbF6bUqIu/MliNsNDqLZErzdA403jp6L6PW5KD9UFYt8DynfOVtYckBchLyRXOSJDAM
         vAC2uagKVTRzRao3ElmX17cuYMJbN5sHQL1lafIPBrNbYzn1k6QChBO2NRPyX8WLwBPk
         Gdm2UkaqRhmioRAqZJc2YpS9SAc3YGSmpHAEsY07chfFq+ddYWRzG9EbF+BPvUzFucbM
         SR1AOeHcblOo0ATpmMyxjBmNIz4Fb4VV/sAiuFfLgkfZb5JcO849wjWpPgcNrso0ipyB
         v8Vg==
X-Forwarded-Encrypted: i=1; AL+hErEtXHVaY3ox1RsaOFZa1jsqWJvrvGYnqq5WSG94uM1kMIhFW+k7WxFnykGdeTPsii+nloP6iu1NqAUyjNIfOQVfMQZFZak=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qmOpqaCwSbMB0Y1djyL/nldkv/LJC+zmbgvMRhQT1wdow4gk/
	0BdEHvw9Mevu9xrM/a2aLzWdDbk1KF1rvUzSyNAreugFKT33bBzYCebIW6A0D3mfsOk=
X-Gm-Gg: AZFdTZekRc824EfH1j1hdQke4aQRAGBKMyAp4hY7Ego89x56gME2nD0bE9tnpXP6hQ8
	I31w6CMkIIFYwCsoonDlXblxb22IuKHGJW/glw4/xaM1s0mbl3u4i6+dnkcWrv5K0iDMMtcTkBQ
	iiNbP1LNVtxA9DBxyLDSBoSsRzq1Zc4j4Z0svZaA8rSD7Wt/lbL2rJ7UNnAXrJ3xmB9pU2Y1tYG
	1WrKbH87YWriIgXp/72D8GwPruU2qRcu5GtXhsvYW2gEuH7nb86kY3JRblDjoHiLNj+C7SqcFV8
	Z9FNleXJTzfPe5Of8EQe9AkhHvxZ2vGiWHhGWTKBA7Xm//sjrHZcsrapDuRiJsdCkf3+JYGDqmG
	4AEy1K6skeJYqbTHdYAKUGma9rnxKz2cscm4K8U6zyJU648RdTHNg73QnWYAkyNxGpmFzJ6LqPI
	nVrIaqKAmPa65lr+BeiNNQERnNeNuNNXcasUagyBgMrbN/r0G0C4d2bELuaUeT0GBcHFwMRy9BH
	IEriBG1slei5lRfQCGuGNqJtxj5+oGl0pMjlCU8dp4TmAaUOw7SBqKon5Ou2ubj+Uv+5NXgW7f7
	D/ACpyE5XWJziMKdQF1Pjv7TU2CFqCNsCXn/2ssks5N5Y0uImb/fdZURTbkwD89u0xtn9mrMCXz
	LljYyfP3joipf4Cb3oYO1ASXMSNWsT4E=
X-Received: by 2002:ac8:5d01:0:b0:536:71ce:5d53 with SMTP id d75a77b69052e-55e990b415amr68258491cf.15.1797021032490;
        Fri, 11 Dec 2026 12:30:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm29376256d6.42.2026.12.11.12.30.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:30:31 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7GB-0000000DbLX-1ZNw;
	Fri, 11 Dec 2026 16:30:31 -0400
Date: Fri, 11 Dec 2026 16:30:31 -0400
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
Subject: Re: [PATCH kernel 4/4] crypto/ccp/tio: Move the SEV-TIO host TSM to
 drivers/attestation/amd/host as a module
Message-ID: <20261211203031.GJ2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-5-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-5-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:13PM +1100, Alexey Kardashevskiy wrote:
> Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
> headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
> as a separate module, sev-tio-host, instead of linking the objects into
> ccp. ccp does not know about the TSM anymore.
> 
> The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
> snp_free_firmware_page() and sev_get_device() which is exported now.
> SEV-TIO commands start with the length of the command buffer, ccp uses it
> so it does not have to know the structure of every command.
> 
> sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
> KVM calls them as before. The module also tries to create the TSM device
> when it is loaded, and destroys it when it is unloaded. The state of the
> host TSM is the driver data of the TSM device, the module finds it there,
> it does not keep it in a global.

The module init/exit functions seem really weird, can this exist
independently of KVM or not? If we have to wait for kvm then kvm
should be the only one to init. If we don't then kvm shouldn't be
involved..

I think this series is a decent step forward toward establishing some
modularity here.

Jason
