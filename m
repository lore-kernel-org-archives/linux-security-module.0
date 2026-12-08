Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720130;
	b=JktzAdRJGG12Nna1Nq0tVYhNC5daTJd9MOToe/H+7SaQFTZour5yePkpo3m5vShleI/0
	 GxwAXqEGKvEjHayQtcTdSHfSgO4RsZGiv2MJsnIiN8EUP0W1Huxh1I3D2LylE04TpUGtD
	 tn1gi6hXxzyl9Ff8KibEfk0QpMbzbzDEn9hbTJHPkmJko1r13LsqLXY+uutaEtzQ+pkS/
	 wNGYkjbqjC11MwnRh/V4kWNCrjrrq0tJKXHccVrlAe0hRbS/m34+kH6xBV5jd5SMDQYFT
	 4RUwDl4v8okEJWjVi2lRAlt8MZaUHtTVKQfI9VywNrhfXSNgklpEkO5Ut1po0/dzKaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=o45bCF7fhD21kyLrDjh8IbXzqqt5yyLK5YO9sdG/DWUCxBw9lCPuOOaLWMyjFNwQxCl3
	 hOr8W3T8fmLibQwsEq4R8dv7t4pXSGD7SQzNVa+MXH/WA+1z3FWqnS3cWs3uF/KXmIJHq
	 wx2ZhKjKnhzME4INYF8F5wP96ot3RFGNeQSSHUpBCw3O42md9lISiL+catNKI4Ba+OLT9
	 k9PtOLHRT/XyWtcBekteL7mKmt/AvM/UzyRYPc7unreKgz0NYHDoIAiikqWdj8cT7N5oq
	 +OdGwKeGVb25vT/apcUtLI8Ga1KPvtSmH006SZSneV53j9nzkbf1xl8Gf9xIck/3WMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C8B606A334
	for <linux-security-module@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C8B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q+AwdVHR
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38190551625so5781553eec.1
        for <linux-security-module@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720129; x=1797324929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=q+AwdVHRius8tDAeVKTyjmaYYOGs1/SlmITZMuKKrxG76yuKt+WUEEZpfDyHKFoTlQ
         h8Yz+NfHAX9xHa1lqB9kqZFSh8kulZBHDBNsqfLWRjbuBYc35zwMQbbmW1fnpQXnKg9d
         6darqmRZKdPt/1zg3x6tp2V4bHSGgrghs1ERuMwKpdeMPgfzIb/GtesW4Pri8cPCo9Jm
         +55RpzqkA04J4VAdTm2Q98DC/2sECk4W6jXgVWIDPZnrpQZSPK4oLCwTJhLFRALpPkOf
         9a4BDRXVs3HLydE4lWlS61WXLhjs6VxyzHbAciUJENpycG2hPEypVJd5TtYRYNwoLy32
         BC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720129; x=1797324929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=OKOTnIUR9ZeDWhPo20XyHQCXv29cE+FQgQeb6BVy0crXcjthBjUbGNp4agUEeFPaZW
         r9OYF71AmwFZKd9Eh+Ouq6tFsqKMCMpk8JrHPG2Hd4gdMND0mdNW7JMQzNOv6MFvChPb
         A2XJ+/Sd0gsKex2z7GvMpNeX39yLel0gL9js1oqhhreci8YqnhqaslQhBFQl4XUA7Y4I
         gK0RqoylS4tFk0DRSMhJJwKpVcxjUZQWw+yXa2cfL4TT0GPUxgaZD9UYsKg53ws5dYJH
         MpWOhlY6jeoWgx176koVPe3UZyt6aXUo2NP25F1m+ycejHSdvq83cdS97EB3iX81qL/B
         9sPQ==
X-Forwarded-Encrypted: i=1; AL+hErGNcatGtEPGJ3pan5MSARpm8q9X/R4oYei4+2qC9c59pDbKqHyTj/iPA5v8y3qD58js4rZw25LAR9iDOz52jp2DDh3sYhI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhZIy11INho/qF3W9XZlzVtX3Ym7mvFyzzxJO+6OGguMmdmju4
	KYpw9cjtxrotjCyWg2nAwLHXcvXZoHkpreQh8nTZufP6NhwHO9tHdGo=
X-Gm-Gg: AZFdTZfWIUXrmVrCBhcPgeBjEgwWt3OS2BRm3693aELBUTuxDxssMNf3XDH5AOdYyb8
	8aLXcLxY7DwGYfId0+t8KogVn4Fa0s6Mh/HjK6dUbCNDXty10FY7CiP8eEh+9+3S2OTSyP2M12J
	VW9xXPspqgqNDzR9UDZHv96gH60QOQ5rsrYTcJvpE9XEHfVNy5Mplop7AszWme7zoS2HEIrCEiJ
	mZ8PvyPw1iUCs9CgN6VBfRkHwvjz4kqyqwgZNhhkSUj8S/2tOXpN9SyVDadfMEW7UpUO82Q4Ciq
	WAkzrQxmcj1NErxQu45VnLM2ZP3n6cG6zViVSdAuXwf/3KCmLJnCgQfr5GqIHwXz0YU5MoGrba9
	JDWaE9kapc8Vy8c1KoEf9Gdfb6w9GmPBXMWy3Lix4JlfOMu812nwhQI5wInJOrKgRJAH8/fciSn
	L3Zhovbu2dzXEPRYzkcPYyq9WMh8QGNPEH3vN97+FES8vM9g7/4eNxi3OaudjzG8aIvHzt0cGaf
	EI/OZRB9C3vSHbD5rHkn+18keNCMBZ8kDKhFIIbTRbslWTmQMn3w2H2HlAjsjVoywjLnBpVAtLN
	je0v347zzwGSlR70KBKi3i+vQAZO84RpFRrHtHMCqpp1NWieGDaKRm7hAIi+UnaIFg==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
X-Mailing-List: linux-security-module@vger.kernel.org
List-Id: <linux-security-module.vger.kernel.org>
List-Post: <mailto:linux-security-module@vger.kernel.org>
List-Help: <mailto:linux-security-module+help@vger.kernel.org>
List-Subscribe: <mailto:linux-security-module+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-security-module+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-security-module+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
