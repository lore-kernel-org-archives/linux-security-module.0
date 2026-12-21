Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883317;
	b=jzKMSGBxSSRmCeN2a8hGYoZPaaVCeUecTJcFvqh4Lkd67isqjw0R5gpmjwEIuXpMXCev
	 +QIER7Zmq7STgZIPzB9b16eds7+6Y62EwO7UEJMVgVOpLi4iBJ/7hmxz4ByiOrO2zzFhv
	 1q2H67XKL5Ye5MvEzEAKhortQsDkYtyStOvjp/maPN3aocz8+iph7PJ4aETWptjYkcAuq
	 o4T0H2PQGV69WmA9Ao5JiBRSFVUg9yTebjCyyZSmFpc0o0ceveSAORd0yZgBnCbTLYRH+
	 03QwJ/FvfpLJiNjkCknMd3VB74zhFDpECIK66ZRmYwilaJ0ijpcTYxijg0xfK4YOZWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
	b=JGzEemi22B1TQpYWwP7pPievIIcfK7APmZnR1nHjrC0r35Y7XD/6EtaDkIgQRKnLOEfT
	 eZ1uE3WnHVEbzUv7MU/O8t0bDEeF1pCLm6dLEfGcfI0EzSIOIDPaDsq3SSf+PVhHfEmuY
	 gdbg11v/BKxgsscgqh82M+C68+GNcqI8cpOIwFts++G0ayJuAyCHEM2BRB96j9RAM77ZT
	 et1+T7HVaOoiEnSAQ2izjVFoW3MklHFtE+tnHmErGUSkDroyFbDQSDRO/phRlS5msMcat
	 0O05EldVo45QcMuKWH9jCF1qpPvUEkwPB/N8iNfW0u0Cgwpm726Df9pFiUCdBLuMt9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gJtfVPfl;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C6E606A333
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 20:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C6E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=gJtfVPfl
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5c0d8a835so844657b3.2
        for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 12:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797883316; x=1798488116; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
        b=gJtfVPflzsxzv6hGoaneeS86+zAmAoVIyXExKP69qNM7Dm5pPhW+vXATpG0lB15xco
         MWA8hqhtHx12vlTLoqpBUDeBSnGBvdzYAyTf5mF8iEWNoO4N79GcC2/7+bbTLG6Ygk+D
         VXyHdHxMmcRTAXDsbH3/qeu3LMG7IyoXpnuVzVsRWsitkowsvnScko3dRwBiTCzy8v/6
         xfBh8J2oGxGTLfqAnXK1Dio8KQzH/FYLp8c6lpgeB1Qa9WdIuT1RJYHiRBDjyoWfWzLW
         A47d2+PoJ0VQK22w8x5EHNtavEl17U3DxU1L0YPnsIqmTB6iGvRtDOP8BxGiRu6jMUPn
         HbRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883316; x=1798488116;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=udg/01RnwSDlTZE+sa0qaTvZVjTyG2cJKqhQ8EMRYgk=;
        b=S8xbY+TosmI9wT7Kcg3fcwhr1Kq2TUi1Et+SSlYTG4qWRETIk/BVz6xmqc3olxIK1S
         FUUCqZrhzIWTuvP95xhpbd113keTCgFEO7ydoQMitX5Nw9JXxKRiuiK7IkmUHhfGnn9o
         eVUS1w/t5VtulBMzyos3pFl/GJ2Xopzhty3oJPDIIYi+93z0zw6149jXVyLaHU2DHKyj
         BNqRBOM1tZeyhSmziNgNMU3bQKFWnTagqMTEbGiusKqMUl0oEdIBLu2ZJBQnctO7pKSg
         lSIAY0J++4kWqlvZQdmLWeHqSb5uG3Tv/lZGlop/RMkl0aXqhAU/E2FbcOu6xWuNJzR0
         bbqg==
X-Forwarded-Encrypted: i=1; AL+hErFUCDwPqVo6i55wxFkd+bzBZ36Thqx432mEG2REqlrNG2FKqiw2yAg10TXHBD+9jehrR1Q/XV7bCW6qQtEFEIrGEulN5Yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXp24HQrBnJjWeZrD4xtYTX9/Auop6JIsTxGfqxc8oMODA44g+
	Z/fKBPvSymi+KjJ6lgGgJ1QkmuWYPbYjvbtSmhuqrHCV5RkIaPuBpeS+Pg6Ic3WUcyw=
X-Gm-Gg: AZFdTZd/zi8dDUIi04CHHp1fiv9Fx/qsu39KB7Qa7SxKO0/WA8MsdLMl6GEdA6/rWhw
	T2duqxrn5a/pP2vwzEaMsT2wNFrBeijLF/QOmjqpLYLXr8oTWC39/fYbHz2Fk952KlNXfMvIXzD
	bYPfBch+IRSRBmbrA3UoElTDMSsqnt858lTRWjelXtumWcMIAefDwzosHdt8Yye1N2wa4cuwxn0
	KkWVgAdjHiLY75oaUzlO+sQ9bz8fg85ZU50lfYgZO4hRPiKBNj0ujQe2u3Wjf58YYZOddXAcfeo
	/QHCqpKm2KCZExlRahSSlZae+uunj8IKyJQ0VHjXIFZBYpkgYcEUH0WJxyU5kbzCu9bEVDPl3h/
	GmAqFkP+Furkc+pIg7slOgr8pidcKDkQKZgfQp4QtZ673lS9pCGkWzHb+g6DIrPnPw/y9id9mgL
	N5HjRITzUbljEIq5g8eKuirS9tIl6et1RhEibqbC5FHDwRzjbxN4O60oonDEN08zLHwqyXNS55/
	SrrERJBs+0x7G1BjOSYaVEdNKxBHWKU2QN7rMF02F974YySl2FjSgBRQwCcyL6hIAsTJqWSW44b
	23PGjr+Dhs3lPVaSngx9iZkSwQJhl3mBJ81+t9OJXObvuqeyKUslFLjp/UVE2tcHmJCcYLJ709d
	nvHx0s8HRZrV8/rP5dTaeUWQf74GsvZw=
X-Received: by 2002:a05:690e:1386:b0:681:dc3c:2f24 with SMTP id 956f58d0204a3-681dc3c332cmr2826660d50.45.1797883315826;
        Mon, 21 Dec 2026 12:01:55 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm70373201cf.24.2026.12.21.12.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:01:54 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjZx-00000001OsM-3mJi;
	Mon, 21 Dec 2026 16:01:53 -0400
Date: Mon, 21 Dec 2026 16:01:53 -0400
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
Message-ID: <20261221200153.GH134039@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-5-aik@amd.com>
 <20261211203031.GJ2497031@ziepe.ca>
 <73832d0f-7da9-4135-960c-4a123ab134af@amd.com>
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
In-Reply-To: <73832d0f-7da9-4135-960c-4a123ab134af@amd.com>

On Mon, Dec 14, 2026 at 08:00:52PM +1100, Alexey Kardashevskiy wrote:
> On 12/12/26 07:30, Jason Gunthorpe wrote:
> > On Fri, Dec 11, 2026 at 09:38:13PM +1100, Alexey Kardashevskiy wrote:
> > > Move the SEV-TIO host TSM sources (sev-dev-tio.c, sev-dev-tsm.c and their
> > > headers) out of crypto/ccp to drivers/attestation/amd/host/ and build them
> > > as a separate module, sev-tio-host, instead of linking the objects into
> > > ccp. ccp does not know about the TSM anymore.
> > > 
> > > The module calls what ccp exports: sev_do_cmd(), snp_alloc_firmware_page(),
> > > snp_free_firmware_page() and sev_get_device() which is exported now.
> > > SEV-TIO commands start with the length of the command buffer, ccp uses it
> > > so it does not have to know the structure of every command.
> > > 
> > > sev_tio_host_init() and sev_tio_host_uninit() are exported by the module,
> > > KVM calls them as before. The module also tries to create the TSM device
> > > when it is loaded, and destroys it when it is unloaded. The state of the
> > > host TSM is the driver data of the TSM device, the module finds it there,
> > > it does not keep it in a global.
> > 
> > The module init/exit functions seem really weird, can this exist
> > independently of KVM or not? If we have to wait for kvm then kvm
> > should be the only one to init. If we don't then kvm shouldn't be
> > involved..
> 
> The module init/exit for the built-in KVM (which is allowed),
> otherwise not needed. I moved the setup calls to KVM to make the
> cross module calls simpler (like that now dropped
> __sev_do_cmd_locked).

You can't have built in kvm calling a function in a module, so this is
impossible.

> In general we do not init SNP in the PSP until KVM asks for it, and
> TIO is initialized by the same SNP_INIT_EX call. Which would not be
> really needed if we wanted baremetal IDE without SNP but this is
> what it is now.

So what happens if I want to do SPDM but I don't start KVM? I think
that's going to be the expected flow from the initrd?

It sounds backwards to me, you should have the shared cross-functional
SNP parts in their own stuff and TSM can init SNP, or KVM depending on
need.

Jason
