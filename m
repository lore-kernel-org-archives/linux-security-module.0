Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796864809;
	b=ZVJ6M0YiT3X269aPtICQBD6Ap55Z1wApcSxUS9TXkaaf9pdmyaFcNaQ7VU1jIb4Ka2ke
	 u3o6DwNtF6nPB5GKI9C4HipzfwngLFEwzLXTe02W36KoGc1omwhCWU9LSayTayAbbdrwt
	 53E1rejvFueHENpb4uVTvGW640Ty1tXrZHVHb5gj3M71VaNRZ2tjwnWulhmHyqjiG0WQH
	 3lFCXDe3dExk2FjQXv/tmuZ/qaLRjQ3NUDOVMwGpqeBqO6ekY3Smt/f70ePWsf1aXQrcc
	 ZurfsMrE9gzuLlH6hvvC+5iqoypIwqkIiluCazjeUqIdN2am9PTsTlBASwq4mqZSzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796864809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
	b=XH4neaUCt5vCuuBVeZzwO7OMY5OHHRInZeu4jWo8B2ruiVFwKUzp3I8jFUL7VbnlCPYM
	 fwz9jo12m84sy2gH4myXbK096a6ynX5Uuq5AGlsMaKanN68SjMTpBGtf6LLULRk39Vdoq
	 dGHdOSYuQ4KOqO8v/1UmrSiEk+qak1x6D3jYIhGW0rtuZT9GbkfqTk3Z1xpB++CrZQtXH
	 hlzrbXgENNvlXC/v7GffxpjocgdSnHv5CJJbcGDJ5auIHtyrE68Y7GxWdY80D9kTLZlME
	 MENuV/UH1KA7DrHHS66wshZHFZyVpRrCEIY0a0fiUaEM7Ta29AT7XA0GHpgZjbJmmZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBE6606A325
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 01:06:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDBE6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=hf0tY6OY
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db6d4054eso1570900d50.1
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 17:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796864808; x=1797469608; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=hf0tY6OY7P9od2Qi0C1L0DPtT0SQOcccBCNawD2CUhwqpON6W/uXJWy+qrLu3AdSsx
         F2WubRSiu66liaqNNI+dccFMNl6NlqpEdLyKw/8LF7lEKST4z0KFcsUhR4U8vEeQFstq
         Hs0njz29EhkgMcLpGPvE15TxxcW5rqW62wcu8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796864808; x=1797469608;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5WC3qmtWrMBS1m3YSi9IUmEHY1VmaVh1zvVHECa1quk=;
        b=x4IIZdsiT4gkf7RHIG0uGGBPqxbVuybXeMfaJKrrFPOTsmWs8b9FbOv93uz7fJfrYw
         dydDtQMCR0TobZiZbWDbowLz6PsX89TMWjlk4qML4lJL5oxK6MQqcEfzFrb1H1gh6EIQ
         5BtpVILI83eFAqx9V60pFoTyeocZEY3Nme4PT4ynC7L0W5TAqC7quQ0lyaWJnpGu7MXl
         2kr1ng1XtsoiTzHxzNrCsRIHEl+NIZUByEWt6GsewWErNzP83QoI9Flu+anGWaGELGiB
         aslT61+csqo8sDWhLemZmm3RwXCqZsybyFCywgoNGKemW5aSINsYhEe/BeWGu/H/8pyy
         Awug==
X-Forwarded-Encrypted: i=1; AL+hErFb+nQrUE3ilY3kzL7gxTYhc8e6OzluHmBnk1gnIk7OHvNES4h+DTZ66YNMwlJ0olO0XrjKYnBIWtYM9un2ZMQQrspnBbU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hPlAHKDfBz8QuzBRtz6FXhQT0cfjEFLmpQCkwsoVluQKtThzB
	TuVbPTyn8DeLmvhri5/Ici2Sfa/Y6dUEKzbHse4zCa+LXyCgr/Opi7yac3wYluFtjOE=
X-Gm-Gg: AZFdTZel1rSgEnVVRym+/21D2moUOwbjw3cakoYQN4gSYoFm5kXY3Hdk/Auw5p1wVuR
	5yXHr4QFIs8giUBWfWGEZX/6VTML0Gq82Y1zaCbgBfM5FsA3ABk6JE9/bEwdME4NuVhEWbKJqQg
	PNDdNE6oFRtvP4lggEmyzj1Ygxh4kkvREeam64z4g4swm24CCxojkONTIj2eRSLIDNJ4+3KW0qu
	PB6eBJDcowjqKEz3ScH5XFhbjg0rcPaYTtQ0xdnE234Q+ERO5EBqiOe50kPkPw/oJzZ4XJfe0ix
	yWp1A0LU/TfBCrHPrexpYxki0ral37ynBnd9lfKZ/QCZx2aiWkTgsGRoK/kOG7v/ssYEktMEwUP
	gavuWIFckjP7YQsfD+zNUO0L8x0jRr+j+RZWSRZTOpShATaFgXIzBxpd5CPQq+e3JypU+uDciAZ
	3ZUFbHEFreG7b7KCtdkJfIokOqj9K1s0mJwJRBReO2lnc2Ow8ZuUGAcekMk+QH9O80EifpviAr7
	YWVAaMr/6Wvm7Fosfi3lH4mP8ysihpTv82NhHwJTfJNd2I1sXOiJOG7pqlbYdaoejKcOOj0FiIT
	rV9HJ4duJ8wF0j87KZs28ciotzceV3cMY4OXBItW4wzQc0ZsvPgqPaKL8TuYlU0CPvp3gt6EnhP
	UUHCYfRR5KiYC43KGlZSjnWBQ6duitJIbHjnZQ6mLuXOCR3B1VH97EcuP5N1BzCzp9cFP3fYQE7
	O8DmfMI2NmZljg0kFln/hzaeUREDL0y3Ey88dW5u+H9CbDjAxoCitqvxytsX6ytVtRXpZRIEckv
	GcMEr1EcRBguix87n9JL/KJEgfelzM4SLyGj+94
X-Received: by 2002:a05:690e:408b:b0:67d:d7ec:57f with SMTP id 956f58d0204a3-6802d926e7emr2251137d50.6.1796864807646;
        Wed, 09 Dec 2026 17:06:47 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736674a9dsm17392557b3.17.2026.12.09.17.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:06:46 -0800 (PST)
Date: Wed, 09 Dec 2026 20:06:45 -0500
From: Chris Down <chris@chrisdown.name>
To: Borislav Petkov <bp@alien8.de>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
 Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
 Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Kees Cook <kees@kernel.org>, Andrey Vagin <avagin@gmail.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>,
 Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
 Masami Hiramatsu <mhiramat@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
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
 linux-kernel@vger.kernel.org, kernel-team@meta.com, sashiko-bot@kernel.org,
 Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 0/4] mseal sysmap: Choose system mapping sealing at
 boot
In-Reply-To: <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
Message-ID: <axn7JSK4riZF-vUz@chrisdown.name>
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

Hi Boris,

Borislav Petkov writes:
>Please stop spamming!

Fair enough, sorry about that. v4 only changed one line in patch 1 after
Oleg's review, and I should have held it back until v3 had been out for
a week instead of resending two days later.

I'll leave v4 alone now and won't send anything else for this series
until it has had at least a week of review.

Thanks,
Chris
