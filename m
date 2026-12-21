Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883387;
	b=m5YVZ9PZhEfvIbhBU0dAYbD+vEIUZNITRGgadX0OwQx4dI5d1janq5ujFCxbmucfw9D0
	 05gTWzCHFw590DdcgAwc0IUkGnNKhNsbXizFY0feF5YTp2DaCVlDCLetZtCzaGGChx8/F
	 AOClPQMJlB2GXyOfBtrCyDROp9eUk/3G6FcSfxLaj5FaVALgHos3vyCoNvAOqCpgH/tpv
	 YkcB/IvZWb1jxMv3ucnyRJPeAK2CCYbZeP0s5QyrwuMVwfvf6ohjYTVvZK440vtMNsoxn
	 nh3AwlB1VGcSpClEotHTNg6pky0/0Pzsv7tRlYBaKQaV+9bh1nQtZi9doJJlpnMDO6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=uJzQUBX/Lh2Fl9geLkk+5QZgkYSZuxLiCFXLT2oBzG4=;
	b=wqEW7thK3e7CTFkpK1b8/nJyRjOkKq6QZA7MBncKUPa5YSlcVE1i5pDAUTHL14Ip1FHs
	 IZMG2kpiqBpPmWdPF/bgh22EUGmCZEjw6D7qclIo2i4ZxZH9Oscr7dkDEjs9/eLD+pgeB
	 Jf3s68+Cmf2X/yTPrwEI1JfC8+dJ+KoMGu7KDx/0EuCCIzzdPXYV9eKasLqTNozOeKLeg
	 wMi5+oBvhtT9PdhjruJNXfin64MC1rpD1ftsP3ci2OyMT9LpXozU9yJPSkPpT4QZAgNpe
	 keNi3bnzQ+rU7iUDwsCszq2QVtSs9WpQvyLCpcgBXKwYIJOsgM0b6IHf0Nw6MXl7sfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=JvTWNAif;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F36D606A333
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 20:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F36D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=JvTWNAif
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-681ed7a1f78so168711d50.2
        for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 12:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797883386; x=1798488186; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uJzQUBX/Lh2Fl9geLkk+5QZgkYSZuxLiCFXLT2oBzG4=;
        b=JvTWNAifemvSG6J+QsdhYmqlbeYpz8ns1VSfueugRnSod4Cz2AqpMjfM3a6MHseawi
         fwjUfsbgdRETIbf+1QqHpvJfIpj+87iKiLSdSIESvUZj+uSsFSpNi9MV1+ehs/2NAV7n
         56a9mrfpyOCBBn20EbTGJx6AWEC5INHmswhIPVB3AscD4Wbew8rBcbBm/ETHsSnIHbPR
         TMShBSFWhgTVeWGetN0ePASlcFatCIBMWYYT/rS5k3jHqkbWerZJrdNltZYDDJoLtOjZ
         SCE9ebEhyZxbng7hjopVYfuAbeEZlhPM9sbO3ZQg8iq3xn6W52ZaUehC5rtu/jrdgH0B
         jx5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883386; x=1798488186;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJzQUBX/Lh2Fl9geLkk+5QZgkYSZuxLiCFXLT2oBzG4=;
        b=ymF57BxxTciAdiNeRpdpnKi0sd6KL0DK18xV/IiLXRuyLncMzSP/wh8Xzi2DetqBW5
         dglCBl1yp88TD7yKjkszYiRhbKTa/r7vEVDRHSC/Y0xesouB23wxUQ6K3TApEERXW+/n
         tn+zmYF079NWneJ7NYQqRvyQIgR9DZj5Go+VkJ9hVCCxg4Ye0e8r4TaH/C+hA2jiYLkA
         tFy4+nveCs8aKHtTmcHMZXbm7CzCZTIKdvGOJV5Z3RNRDRm9+nETJPYfbWmjqrN+xsB4
         qcH4RbSjT4lD7qdNzBy6b7c2ZyAlzbN1Cy5RgdVD49lvI9mCQemTFWtz8bn2aEB901pn
         aVnA==
X-Forwarded-Encrypted: i=1; AL+hErFBFppO7kQ1AOhSrE61xx9SfN2RfHDHVlVuEfV9AO1BZavnzv365KDDseU9Eerxzv9e25PymCrnxfILRCV8P/YHJPKUPsQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGHwGka9cblFShf9pR7TeXR2Ba77NDbNJOsSmTFjDVDuCULtCa
	2/kEhMvnDRNMqJa7zxcXnAmFT8M/AjHyFuxq+I5nuis/g1ngqomJ+OAb91pFO1+EU3Q=
X-Gm-Gg: AZFdTZfDP4jOESDklvPCDxDQeLn0XQaT6vv1XrAy+oS1NBlnV2ko0dpP2GJevh69AAb
	7GaoSxnSvg7sZtIHDQxxLP6iGkcN26jaEL7qjAXXUwE2bqdCyvHej622Nz9N7lRhGb1PCO9U1sz
	Ckm/HYB+Bm7flhNVEDWDQXhM6MogFhow1km5dFxvyJHj+WNBm37JptSZ20gfw4UXR6DNhueTVLm
	y0EKS/Tp9sfef3t3nj8Q5Xd2a8PSsvFOE5FYLLTZW4DEIi4Ws+ptGdeKbmT4jpL0bFqbUEg9S5k
	OtyiO4Puvc2hx7+Tu2jlKik6fs8+P6xa9CFzX3piicdYWU3ZGgWRBnwEdRQ8u6Oy+m7LWRCK7Xm
	HubSqpu+hnwtdbAzYCdomOwaVoO7XMCKvOiyO2sliZ5E4oICwhWzvqyS96x5ZmV7ZrCoJOQY7Du
	PgpojfD2nPunAkkTYHnzPDJe9BkZDLfilPzoYbDouV1JUobVeux1Q69hxveKzy2fGZmhhxyfLv9
	tDkyqJJdN2EzOFsfLhqUadbjab4nIpr9ug1eSaYLu2AMABjJsfGwKhIh9povivTAC/UyDu+e4gA
	oePYgC1T9C/8zo1/YwuCQ3Ugtx+EsON2co+rBdychsfmj1RYSaIKvDbR2au5hLfEnolkWsFeYoV
	KH86UQcE26PtGfUtXXLfi6NUOH4ilGn8=
X-Received: by 2002:a05:690e:4087:b0:681:fe9e:fd05 with SMTP id 956f58d0204a3-681fe9f01demr1129351d50.94.1797883385782;
        Mon, 21 Dec 2026 12:03:05 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e01ce79csm632403585a.42.2026.12.21.12.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:03:05 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xfjb6-00000001PAk-2zxP;
	Mon, 21 Dec 2026 16:03:04 -0400
Date: Mon, 21 Dec 2026 16:03:04 -0400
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
Message-ID: <20261221200304.GI134039@ziepe.ca>
References: <20261211103813.3880585-1-aik@amd.com>
 <20261211103813.3880585-2-aik@amd.com>
 <20261211195432.GH2497031@ziepe.ca>
 <7b4ac8a7-141b-45f2-9a64-a30db6412f36@amd.com>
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
In-Reply-To: <7b4ac8a7-141b-45f2-9a64-a30db6412f36@amd.com>

On Mon, Dec 14, 2026 at 08:27:04PM +1100, Alexey Kardashevskiy wrote:
> On 12/12/26 06:54, Jason Gunthorpe wrote:
> > On Fri, Dec 11, 2026 at 09:38:10PM +1100, Alexey Kardashevskiy wrote:
> > > @@ -369,6 +391,13 @@ void sev_tsm_init_locked(struct sev_device *sev, void *tio_status_page)
> > >   	memcpy(t, tio_status_page, sizeof(*t));
> > > +	/*
> > > +	 * tsm_register() creates and exposes the TSM device, so it is not possible to have
> > > +	 * the driver data set before the device is visible. Until it is set, dsm_probe()
> > > +	 * refuses to connect devices.
> > > +	 */
> > > +	dev_set_drvdata(&tsmdev->dev, host);
> > 
> > That's because this is an anti-pattern for building a subsystem :\
> > 
> > The driver should own the memory that encloses the subsystems struct,
> > and everything should have a container_of relationship so this doesn't
> > end in troubles like this where the lifetimes don't make sense.
> 
> sev_tio_host_init calls drivers/virt/coco/tsm-core.c: tsm_register -> alloc_tsm_dev and the latter allocates struct tsm_dev so I cannot just embed tsm_dev into the AMD TIO's TSM device, hence this drvdata. We can shuffle these and, say, allocate the AMD TSM device and then pass it to tsm-core.c for setup [1].
> 
> The AI suggested embedding pci_tsm_ops into tio_host and then container_of() from tsm_dev::ops to tio_host which I liked even less.
> 
> > It is probably easier to fix that after this patch but <SIGH>
> 
> I can include [1] in respin of this, should I? thanks,

I think just leave it, I'm just remarking how things should eventually
look and why..

We need to make major edits to tsm, so for now lets just try to get
things closer to the right shape step by step.

Jason
