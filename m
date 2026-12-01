Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131473;
	b=oGyyA0lsbHx85uAroEkA7AAACbg+zrdbJDnbaHfpQWiBH/r224Vq4zZCBDrByIEeE99v
	 N8l8tInWXx/+W/oXu4Njy0A+jw9pitVcntdHv1mdiAUtsWv4gAvKYbABD0hZbJaIct583
	 jdVHtZZhIOFpfxjbm+7f/I730CxsmSp0e5y8kwX7DQrQSKOM/Aq9G/XjPqsxVJdEbqfGw
	 SFIdyYefGJxZcGb3ewrirq0m/my04AxbZTmhRiOvqxEZM0rttHwU+07362xgsc4TRBPtN
	 +2CiOyTnYfkUg75oMSl2XsRFkq6+qmGI4Es32dRvqvJhj8iHenpT2Gi59xMhw0TVkEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+0AN+k3KFG5+TuYxgcISwe5nlP2KfXWea/xa7z27Syc=;
	b=Rdgh7C7tIRa82rHclUSR0gjFKa3FAg3pzeq/8jTznXbrN8rlZgqyi+nHXf+pO601Du9s
	 /3nWYumlUN5i1uWEf9q2CelE149SdSuC7xXcAKTWm+f6VwXz3zgQmqziTZiMLpvCTBHdF
	 g0RTzwq6MXfumwGl2xNhrzRqmChi09lP3gKxtk7ikEjww9WVh+DIo2V51XylbDulL5akj
	 NZnXsYBjP+TyqTm7i2oUrOIihc2Bxb6q67bsY84FhbB8jAY9Zbw8dWYXE/Xvyuz5V6+e9
	 /RRZtZXadWSgwa0q/YRnfPV8+Mu17gqxEf600Tas9xrBlSYFPw7qvYPuUDb093GRCFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GR4U+Bae;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04748606A325
	for <linux-security-module@vger.kernel.org>; Tue,  1 Dec 2026 13:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04748606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GR4U+Bae
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-9495c633eb5so663016185a.1
        for <linux-security-module@vger.kernel.org>; Tue, 01 Dec 2026 05:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796131472; x=1796736272; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0AN+k3KFG5+TuYxgcISwe5nlP2KfXWea/xa7z27Syc=;
        b=GR4U+BaePDaabNS4hO99tAfufjfEadpfJcMHQUWq/oqoT+uH2te/qXddRUBTTwyIOh
         TuvNEs9KodpgdLq43rTirVRtokePju7mv4qeCbm199Bg+wotESEJgc/YEl5IRuGCX9WX
         42nNC1VQqpvOK5BQOMk9l/+RfP2m0JPQpb3ttnOLxy5+qSYvOnp8JIjzgt14CurETnP2
         WZ9FlhLKeq9hFdgV0+Cx1oIC8TEk5dAZvmd6XW1YNAIDyFaDIl8qjdDZztLhs5FmH9Sf
         xgXrqBtLMRbNz9FBxb4qog9jakDmuYW1QsKGWs6Dt1hx8d1wAIqaoat9Y6caH5I2/eQv
         3FjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131472; x=1796736272;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0AN+k3KFG5+TuYxgcISwe5nlP2KfXWea/xa7z27Syc=;
        b=HSKsvI3utW8D0NUauJdg/KxQNAJ2XPf9xWf7KvC802BQH8RmG6szrFv0hDb+cz9g57
         CO/RT6RAdgJgdWdrrryZDhJFAaxSllwMTIKbgf5hfVIn8teT1HyPhwKsdfg1YzyR34h0
         HMxuHja3SUDUqZ7L4Isb82I0UHruBO0x/9g/KJsbG+AHMAMjSYJqZrP7cU2PqS0OOE3o
         CwHVzUf5vUGLfW4Fa6w0KyY2RybJUaQ2OWJquofQNIBM//k0yeya5mLI7brIWWtib5aQ
         782Hlq3uNj0bpGMk+17uPGtF2c3FPb6oL53oxTCfCsMDuO1EESVwcWRjjbvcCUyp6zjA
         OJLg==
X-Forwarded-Encrypted: i=1; AL+hErHQV3zyVDAscXBYFUSmcv/wMdbY1ip4n89kpch4hFbgG2b+k1C9zlcRJ6i7R3TLrjEtiJ7vDpQgaUhEHzVv6UC8gdnuEVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+bSfpFgNDoO2R7yIEiO8lS/aZUm3xWrsJ0XjKX/5/wu2jgBnfO
	hfafANnNTbQ35OJTE4xaMWSbDlEBmWSm5yHBPCJTzBcdEJ0ouqqLHXflBUfHgaQa6Nk=
X-Gm-Gg: AZFdTZdmOb6dCtdOZTZjdxhW8jcggyxYkktmSbv6bUevLKV8VFFv93s9Db3XKV+DaIk
	/NtccvAaVv2zfiU7W33mqQtc67mQL+LjEb3Ax0Fy9W7vieoeZNXiZPGPUvY6fosbYVkDkIJz4RI
	CM55X/EcTHP+G8s29BRXq6zHckZlzwfX2mReOy6grBk1Ip1UHBsFPnDgdLQRkWaMDm7ukVgv5yT
	gCOnwqzMkj2WzJ3bGMkt8UnOuOUEIyAG4Egy5PDxt445W2OT7RyrdGmIxCRuO6SEH+KM6dmC1zG
	xwFz9lmtWniXzCszdjo7l5XBwTbOgu+sp7r/mRW0RRZd6qtav1r92IJEC0GgJVGdZ8m5Cc+kp0t
	TCK+2l/uoTV58p9YH7fdO9GC1piKJ3QfNmHweUqlZ+D6K3gjxgaZSQhRZq6z1C7i5npXmG+C8Ds
	0sKd/mdRGZkHwyUsdzBnV8RLza3M/RW4um/oVjLf3rSJAPGYG1yMe/3e0953pVu0zH8nSJGnwOJ
	9QhZP/UvZqChcMAPWUChR9/bs21ADfu3xmRb3sqAYLkjVGRTWWReFqXvEINKrnsr9m4xoLSKPtW
	0nN4BQ==
X-Received: by 2002:a05:620a:29c5:b0:93f:2f37:2e5f with SMTP id af79cd13be357-949ba9e35b0mr6696002185a.30.1796131471871;
        Tue, 01 Dec 2026 05:24:31 -0800 (PST)
Received: from ziepe.ca ([142.177.118.84])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a09477acfsm1592752885a.32.2026.12.01.05.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:24:31 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xYNqQ-00000000nGO-2rq5;
	Tue, 01 Dec 2026 09:24:30 -0400
Date: Tue, 1 Dec 2026 09:24:30 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-acpi@vger.kernel.org,
	acpica-devel@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Suzuki Poulose <suzuki.poulose@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sami Mujawar <sami.mujawar@arm.com>, thuth@redhat.com,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Maciej Wieczor-Retman <maciej.wieczor-retman@intel.com>,
	Pawel Chmielewski <pawel.chmielewski@intel.com>,
	Jiri Pirko <jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Len Brown <lenb@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH RFC v3 7/8] attestation: providers: introduce CCA Guest
 attestation provider
Message-ID: <20261201132430.GD1856591@ziepe.ca>
References: <20261127-arm_cca_mr-v3-0-df3230afce8f@arm.com>
 <20261127-arm_cca_mr-v3-7-df3230afce8f@arm.com>
 <yq5abj755g1o.fsf@kernel.org>
 <aw7HFiB-fgaf69_R@e129823.arm.com>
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
In-Reply-To: <aw7HFiB-fgaf69_R@e129823.arm.com>

On Tue, Dec 01, 2026 at 01:09:42PM +0000, Yeoreum Yun wrote:
> > Could you make the above a helper that can be called from
> > arm-cca-guest.ko instead of making it an SMCCC driver?
> 
> So IIUC, Do you want to move the abovce not under driver/attestation
> but under driver/virt/coco/arm-cca-guest while keep one smccc device?

He is suggesting to just use function calls instead of creating more
struct devices, but I rather like your solution and think it works
better overall..

But you don't need to do this once my other series lands since you
will just extend the existing arm guest attestation driver for MR. It
isn't a new driver.

Jason
