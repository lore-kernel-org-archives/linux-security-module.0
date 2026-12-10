Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862787;
	b=xxH8e4sygJk5pW8NI05iVLwAw3ph02OS6nrzOk/7z+plnfZ274kG+p2BKf5HHRHLtwjA
	 WiiEgutVpbyg06T8WNPfXcVFJN+7YoiaYP3mdzSGdY0hHZLrWawXBiUjebcsPgaFljU2p
	 kELcemuXcGeo8sRVg7exQwTVKhCU5WeZ2WXf46tsjYhWkXBpqR2+hiC91O85lwtNyPnYc
	 2d0YDDcGTnEey0+B82akeaD3HB/9mvcV4gvOau8QXCrXVFK9fM04m4P7P11wAlhssWRAX
	 RAsPUSfflNGtt5FmTlEWRPjV74E0K1GTKz3y0Z4EcBQQ2+JutcJcsdXjAntpAD1OPuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
	b=418sID4qsRzwcyhTEdqOSQEtBX4Xv5dE7cRme+CGZdJuXniuWaiD7lJ6f+dhhAfnLwkH
	 /+vFF/u7MnZiqK3juFlkGkiq3Lei8wqjisg3ifdtKNzgiZi3+VnMOv6Ro98oxmnWET2i4
	 sS7Z3hXzsYzBNghsFhq3zesJnx0xBktacU3pfWzgCrzPw3oNbyox4UBn2Ph1jdhrLaJBe
	 QZTfIeKr5/L0whiORGtTCkQGKFzYc1zFIfJ+iVfA75Oclu+oOWMqljgQH7+ayJFec994u
	 jYLg1s6kv5HzR/xxBvX3j3ba30ZO1tbvXzd6RucU+qklxBstNaifSsaZdYVHBC/FCpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4253606A329
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 00:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4253606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=YCOXzJzz
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db3a48dc6so1484755d50.3
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 16:33:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796862786; x=1797467586; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=YCOXzJzzsJQ8bXrTFNg8GqbG+aU5sSJYx6mMfRA1mL/GPSqCWqdl/vx5hAR1itKVqX
         6aXIR4i37sowEbBoDTy0Jlfm2TMfWMS2+gfxT6Uho84/lQTe9x15vdG8VcubuYb3+TAl
         UZMZ7OQRYsAuZTWYiywlYjEWpTbcT+kGPSNK0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862786; x=1797467586;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+ftkeJfEYWQVSJKr+DphNkIx527WV8zL4UmXzlLSuk=;
        b=RH0RE+XRl8YtlL14paMPx9PhZauhAomdnEAxqvc6cpXpgaxUWhxLNrcO6xVJokGIl0
         4JuNw/nIVMVIQXjGJvYyQFZOhgehGhAkpcxQ9Zie7SJrgysFFzrtUWAP/1VXCGMjLXmT
         TXCjoXJjeamrSy2zwcCSjno14FNbraToXogwPUFXzRUiz2VxNjpU/z7YBNpHyaZv0RcI
         vaoLY4+m9n3UUllXeX0unD1ZuTheZoxUnYdqHQWGC1EXbFW5nTCf52Ai3/H4hLlIWdGG
         wHcDGxuX2d2Vomm0Pon2FOUqnjh/wN1aetG7xzttzHMq4J3NgifirUxYaS51v+CXWF5T
         vCWw==
X-Forwarded-Encrypted: i=1; AL+hErHWQta52+uthogh1DIeErHa+HU/NXjofKZ/6LeONUAE/rAMj3h6kmv/h8Tv4bdQet+g2eiTVWk3pzOWWQTawyio81JEYEg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hT8kSIEuTBjYl7LyZ1Ew2loLTqMW9/3xbBLuKACsjSFrskOQM
	bQlProts/MziRB+8sFpaU+SqusySh6H/2OfVMsU2zQj5jrFxOvvPQ2AVIIop3qhVik8=
X-Gm-Gg: AZFdTZcpV4oTuBIt1IpVZcn3p30/Hj9Q/GlQ+72Jk4wZrukSABffKLwmS0xVfkRlRxD
	FIrAPkjJs+2TrmY2iSa/KsKMZWeMRDnFr6unjuWUTlPcHM5ExrqF1s8LSsQxijL9F8XoEZdgpW1
	M6qJ0tVoBckKHq9zZe4MHdg/FKbVxzzWwQcNcjZKuBhg/LbO4nwA5iAjTEpxfEVymyQAnCuGtw2
	E41g0gAy5kGvfrUY1EtzSNYv4gI3QMHkaIWHoiYz9AVRrOk5EZvWMhl/aqmm2TVoBnE5QAZc7aK
	e3Ow+u/8M3e7hBwYnMKhGv5/h5rTeut5iaVx78nBKN537MtF8n6DsJ9lheHg3ha7v7lxtqWip2p
	OzNh8E/Itll15RmMJE3tdIul44mP2dm3EJtx4ofrjLqXABHLRtVSQANLUsRQ4/kRU8Hq8ruxFT/
	4zU1B+1lWaaT8wl7YVlvEdzd1sZpaiknVHVrdz9okZ/S5cDCo8LICav6aYoDbKFCpDXBU99NLmP
	IDslTVz3Z8stI1WqO17KoYTUI/sytZNgrWSiszmd8SC/NSd8QDp+DIq4oP17+Pw4ON8Sr9AAv4z
	EMWbhpbDugSwGQplHkbnjfA+WobLGedJhOWT+wK5a4EMVPyTxClK6IoN/GDmlmMIOi2OOrLG8RS
	ZFiuwUV9VH4i4H7YAbl3d8NlOHb1VwjH9P3QmLwLyPf4lNUKc2MnDGxiTz69uBaXAJhE8mtivmD
	TXQvvITeIp8ckvu/kKrdDUoubSWgfcK50Q5gKtWv7LRKQTW9Ote9x8qjD4zPL8KkCD5iInpwFCt
	f70HqJIeJvMtYYlcjI=
X-Received: by 2002:a05:690e:1449:b0:67e:4603:e7c3 with SMTP id 956f58d0204a3-6802d973661mr1950151d50.3.1796862785698;
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ae766sm17445497b3.24.2026.12.09.16.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:33:05 -0800 (PST)
Date: Wed, 09 Dec 2026 19:33:02 -0500
From: Chris Down <chris@chrisdown.name>
To: Oleg Nesterov <oleg@redhat.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Huacai Chen <chenhuacai@kernel.org>,
 WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Heiko Carstens <hca@linux.ibm.com>,
 Vasily Gorbik <gor@linux.ibm.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Christian Borntraeger <borntraeger@linux.ibm.com>,
 Sven Schnelle <svens@linux.ibm.com>,
 Vincenzo Frascino <vincenzo.frascino@arm.com>,
 Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>, Jonathan Corbet <corbet@lwn.net>,
 Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
 linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 1/4] uprobes/x86: Leave sealed trampolines in place on
 optimisation failure
In-Reply-To: <axgFRnzdMGVST4G4@redhat.com>
References: <cover.1796692823.git.chris@chrisdown.name>
 <8b06a1f7db311994acb1e3836b5bee066bfa8db0.1796692823.git.chris@chrisdown.name>
 <axgFRnzdMGVST4G4@redhat.com>
Message-ID: <axnzPnc58rkIiXyN@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Oleg,

Oleg Nesterov writes:
>Well, lets remove the 2nd WARN_ON() then? Rather than add a
>not-immediately-clear VMA_SEALED_BIT check.

Sure, that's simpler. I'll do that in v4.

Thanks!

Chris
