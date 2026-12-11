Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020812;
	b=C+7ttKi+Y8ubqoSA6DsNXXmyFqikHv6GnkZ32Fo15Cc0U4NEZfmJqTiBEzPla51zeMHl
	 QJCZEHTh1egtHir86oEB/53zx0tmLfCe/yvuHUasrEG0ibYK0KwLURZOxjNRNRtThTQgD
	 tcIUCHKbdfpsY6sobJJck0fimkNXP5Yihtzx+WwYH/FqIQXOoc/mppJMnMzItVDmn3k0f
	 zHAu0xFwA0wk+veLxqT24n7+x66/1XPnqeuO+8fYD+2LbxcpwSgECyNPTIw3aOA76gC54
	 /Ffk66K6hKE3N4LRB+jmSdmc0aChBvIk5hMRpBUl+atDjANACGhs3Dt+1h4+pi8MW4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
	b=IL5rAZshIfih017FOurgQhBpCQ/gIieftFljgqFITjK8Sd+JByWtutZOaR20VE5Amnow
	 +k1p7TNDEVuHCDN5mkZTOLrURGHAstIT3/CPZ07mCapA/coIqlVXmJ+VsxKuda+WywWKr
	 kpglBUa8ObySbVASvcg/4XrjOMHUUYntS7a3oEB4VRymQQCg7oa7ONpNI33OQ2B8jrEA3
	 VrXjZd2TZsnTYnFa3e00AeqOAB2HpHp/LaU5lZAZVJdNb1qeqJpKk0rZF91NJqnM2FQg4
	 usxb9JpANttOSfs7pf7wZ1wc2i9NoH/eNmR3L6nqhmtA8rOG1rdOQ2lhGNNrgrVL61Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=J4IrhxFV;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A550D606A329
	for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 20:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A550D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=J4IrhxFV
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-923e8083cc7so8428736d6.0
        for <linux-security-module@vger.kernel.org>; Fri, 11 Dec 2026 12:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797020810; x=1797625610; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
        b=J4IrhxFVX3MAQYjDvngXvJZrvRp7ksfoigKmaB4j8RsCwqYiTkbMjb0SdMFoUrU2R0
         inPIEC1hP5F5uJO0tfzfC7HCl0iSMZnLOlKa+cAg60VM9VdnTG2ophY4Bq8wu6f9xncS
         OOPUQs4ZKFbWmCqEuQQ1nLWXGcGLWyfy9kbszuWppcQVyzyJYY9rIOCBqoO4PPagv5Ny
         hylGutp8vHqtcdIBeqvtslNM1DZir0s5RyPPFroacUK1upmThw8fcbjd2s9RKvjuOyms
         igULxWHb4uRaHTFo1ajtSmKv2+uWbgSm+OsBa48O8Y8z99QmFwwv5ENEv9hYBIMrHMW6
         tv5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020810; x=1797625610;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbvgUxYqpvEKwB2lzAGpF+FtBRnJqraU3f6YICmGANg=;
        b=wmBCaLr4OZZ1ZvCCvRqOo/3K5AIcdjjU/jjyzpy4jXMiSjv9B9sStogCcxYmNCT3m9
         1dA0MhPPAPpj0m8R+QCrYtuif8rzAyV7Jhuht4nVSme/LQ9VTAB833NeYmHNbB4VqsT4
         6ZQUlgXt+8SMSfZQ8OZIjYtLgZar+hZ6/urOcSB9dawRNERRzyN+bkceppNAOxe6UFve
         1fvLnKEOKn0icEZKB+z1Nhjy8b4OBz7ARL5QsqJ01K02ZynQnLzrjHPJbeFuNGzFxpYs
         9mj//ltxmb2wTEDK586EzxW2guFbq26Rz1nS54948DqQxypiL9fzh70DLTYAu3C40NuI
         9cNg==
X-Forwarded-Encrypted: i=1; AL+hErHD9dFO3Nc07EmmJtbYdULnU7SgFLR7dXnF0Q5P4dExS3ynzSuiJ+DjKabvdZDabs6IubsUtR9VKN/+v/kkfYmUwUIR/l4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+mtuqfzqJuR3LM1GhJL0NuvxT4ZG/pcrMng/+ID+zzj8YBHK5B
	03ULJPjhBOtce/T8recGTmf3QVUZhuetIyxEDk9GxOGhPs0lWOMsIAin714WkF5Z8X8=
X-Gm-Gg: AZFdTZcaGFEIR/wrwQ44CCJYOgC3SbnEynVFupDz59I0xLx0gLdVb4HQAuzMCmtxNB9
	JiyST1sTZiVo7hquhYvTasK967/vUXyzIynXZfxTMpXHqvESl1o1l0Qx6427bMMoiHbw32QLkF3
	Q0JqG2I5SVSoK2jVDSMkMXRZ18IqGPbPhmW6DTdXr+cDoT2Fn5aIMlvngRoNu1yAKirr8gJMPeE
	70QnuxDK/ii6oJ3QPCBHC8ydDLI55N4KkVT/f+u4BsFU/MbToT+j4NGcK0hHOvSVztyt88ZTaf+
	TyS2NYMfRYBxVgkh6XshnKs4BddqxP2xEbION4zQBCvt4B0Xs/Nv+Tr6ivlbgQ9vuXPeOJnZ7k/
	OVkJEMpl1ba3PzL5MM5V6T9ZN6YPNf8OgyBaAvgoZRi0DMC6tDeFlyqOzBqTdnThfcCqcfFD07+
	wPlybd8KnW5sNutNJfLQaNKxzz+/vfwUSGo2oBOVuE7OtgqoMy+EV3kY3waPRMaeLLSxQetixAx
	errsOOdxlUvU3igM95awXmEF9g0WaBTCBXj/tzqfN7IoA1T3jeXzhpxAFNRacOxfc2EXv9Q7lzu
	r8nS/7SMrd+rDwyXgYcUrqZofMgD0uvId7aqWhyQ3xR81jnGi4ALp2OKfqPH5FFdIMXgh1cgJD6
	7xGEcHOH7tHKz18/Oo0qSYzGuKh+LhzM=
X-Received: by 2002:a05:620a:3728:b0:93f:3e45:a419 with SMTP id af79cd13be357-94ae6df8774mr581946085a.38.1797020810428;
        Fri, 11 Dec 2026 12:26:50 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be0fa1sm312803185a.14.2026.12.11.12.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:26:49 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xc7Cb-0000000Dasc-0yk1;
	Fri, 11 Dec 2026 16:26:49 -0400
Date: Fri, 11 Dec 2026 16:26:49 -0400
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
Subject: Re: [PATCH kernel 3/4] crypto/ccp/tio: Let KVM create and destroy
 the SEV-TIO host TSM
Message-ID: <20261211202649.GI2497031@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-4-aik@amd.com>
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
In-Reply-To: <20261211103813.3880585-4-aik@amd.com>

On Fri, Dec 11, 2026 at 09:38:12PM +1100, Alexey Kardashevskiy wrote:
> ccp creates the TSM device from __sev_snp_init_locked() with sev_cmd_mutex
> held, so the TIO commands have to use __sev_do_cmd_locked() and the status
> page has to be allocated by a special path to avoid a deadlock in
> snp_reclaim_pages(). The TSM is also destroyed from sev_firmware_shutdown().
> 
> Make the creation and destruction an interface of the TSM code instead:
> sev_tio_host_init() and sev_tio_host_uninit(), called by KVM from
> sev_hardware_setup() once SEV-SNP is initialized and from
> sev_hardware_unsetup() before the PSP is shut down. They are called without
> sev_cmd_mutex held so the TIO commands use sev_do_cmd() and the status page
> comes from snp_alloc_firmware_page(), and the init/uninit calls are removed
> from sev-dev.c. sev_tio_host_init() does nothing if the TSM device exists
> already, and sev_tio_init() does not fail if TIO_INIT has been done already
> (it survives kvm_amd reloads).

We really should not be directly linking drivers together like this
with direct function calls cutting across all kinds of subsystems. It
is especially strange that arch kvm code is direct calling into the
tsm driver.

If PSP is offering a multi-functional command interface then it needs
to instantiate devices for its subfunctions, not just cross link
everything together with direct calls.

With some AI help, if we start from the Secure Processor driver, it
looks like it gets split up into about 14 different subsystems. That
seems a bit extreme, I'm surprised this has not been brought up before??

So, can you think about in moving toward that direction? Look at what
ARM did in drivers/firmware/smccc/, that might inspire something?

This seems to be gently moving in that direction as we get a cleaner
compartmentalization at least, so OK for now?

Jason
