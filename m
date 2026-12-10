Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871435;
	b=DkfsnnmEuIkryMVK60l1TH3qIsuXFxa4XMhBBK8BvDMb+v8h1bCHBf5EiJ+FVyFLMfWZ
	 8SeXUrao0i2bTZAmWFvMf7tBJU4Yfm5XhvLm0wXMXCjt8eZ75JvNkAV8mMRMz4QBvy23w
	 HbZdZtL88KXHVyutD4zCce8kbA2a/8zIKPqtqI1UlcilTG8K6VZvbXXKg0uqZV7W2Eef2
	 vseDHb8h8d+a7j49uhhwpKf9Hk0t3hknvjwiY1XckrsRXgwxWTvX4zCPjS3bMb+AfYcDz
	 e4j2aLGwV1tJRoD1qZAu35EEUmMB7TmZipzoS6kWV0Klk5rPXC5IlxRieYrG34YCEHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
	b=1Igpg1ThjO8zNiFlwgpZsPhHDwBEDkWw7aFwJvxxxfjXOgLiLmsJi+i4NRdNnjRyjV93
	 vJtxIrZY7R9sYuxH8XZC8qP2ElgKmNn63P2fQCBH4dwi0Wkq53QbkAjRzKgC+kn86BUUj
	 qX08XgcJuw0ROWRbzh6R64dfLaP94qTBAk2HCDfEfre3SbVPN6MaMSTTbKv/auuSOAuxJ
	 BPc5BZUTYrhm7SxmrTYtb/A+pYgqdIedEudg8p1MsFWNvL6aTZQftnxVhmE3oCN4s5Jeb
	 RmKq0lUHemyd1oj1k36r0oosU0hPoxpk2+i+u2pwsubcXHhiQ8gIlZNqweb8m2hyuDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C58E606A32D
	for <linux-security-module@vger.kernel.org>; Thu, 10 Dec 2026 02:57:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C58E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=gGhz7cH7
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b10d24345dso13753447b3.3
        for <linux-security-module@vger.kernel.org>; Wed, 09 Dec 2026 18:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796871434; x=1797476234; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=gGhz7cH74RGO9IIu9qT9DDLYInq1Lz9ISFkDhPHzz91YfPRISX4ctsThrv62lK5xvx
         Itee9jgZuEYBaz6jtXVoPByo7AAq8hOdD/Kdp4ckZrwJhQ1wZ/kPII5ByoWmjgAkNgf9
         EktEFe6bPji/S1dfScPF03VwW3AokACugLf/0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871434; x=1797476234;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l4Z1a2nTKcXydRryj4ZAE45+jEK0v37YZN4LS1m8n0=;
        b=YQf5Z8USmFhF93uUA2zYparh4LI6JaciSDNMAA0L0v5PhI/UMnVJpyW8j47M3xFpUA
         NucAHcgI80bVEDyaYQtUY0AdMeP0OBoX8NPW+0jr4ZsEBiNsqunS6nMYl2offGhGrygc
         yg8dba+KRXLlK3kNgfB0FgU/wBVSk8l47/cP36hNWra/Nqbs6ot8UtU5x6+fOWz2+9A2
         da6ykJlpwCfxh8RONYbdl7M1owCiRoQMarWAnHCi4NrVMZwLWHLPB3R+9zB2ettulFL6
         VNyuugeDmHJJvnqep0Lf7DxeR1BZUF/6/kwsgRGixYe3Ltt2g0Glw5Rgpxf9Ove2Fyt2
         8EZA==
X-Forwarded-Encrypted: i=1; AL+hErHUNwY7WPk296iiZeteOQLNh8NKTHelDSdF8xlaE45AB67gQdCjTwnI9kCYm68u3T0wEQvmdqcidMw/67rGYBtxAUZBAgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Y2X0KMmO1GCpRE7Xh08cs8FvGCbQmWtveeznneSI6NiypJkZJ
	gnBYQwJDe0SXMJW9YaUC+OEtNAknIfRi4ZwNIzMpJ0gTaYbkWu83gzhfoJ4sfQoEyew=
X-Gm-Gg: AZFdTZe6AiopYW8xc2QpG9DI/pCg3mvWHLLKc2ZgDbkCjzJDkBaGc3mu2LgT5cuTLSh
	WGiYD3I+QVmGTCiTxaZ8TzcAvDYJHsfXm5SFN1V9Mmj12LLjTv3g3cBiD6BOxRR7bLspbo7dlC7
	nu7QlozMuzJG9uieYAfA5JLnfH2WFeBp0rYZGrRWGU8vTM4pqRMAeVndKWDbNur0SkG/gIopQGA
	qamlVLTbvmTIPSTrDxvkTTVTvEDGF9HbWJKJyRvaKzE2lax8CeNv9ekwKXxJh+6vjWsutjh6sXw
	ezSqd/WL5PXCGs8gpknV/zNIM1Tqjeov+AzXf9KoMi0vgT8PRb1duCYM1n4gZYDfD2ova3nB8h6
	vbK4ZqPt8REjvAENIRSYjpjsP0q4U1SvBn8GyAVIttghbc4c+USEp5L9CszYoo7KEQ5LPo0LTT7
	uu3sW4LelYtiThrd1Y4dHt11uCXE3lXoBD64nZNspQftZM4ZW+TCzMbOuLmwq7NGm07wvLWQHSm
	tVGjy0x2b6kdICW8aph/doWgwta12X5hG2ui2z5DFxxlRfzc6vtZCmBKI4zFg8ONnJ/nEWgSa9b
	X71ZK+YHKU3kalZ3zjAjtg+MaPgY3KM/0kCaMYy9LzUx/Aho7jnJYKyg0Ol0ogkI/ERJfmai38f
	Pcc4DeNXJWZPrpcbZPOyOrJJqhExUgvxC6eRymx7RQZ1dgegdwtqCl4y4be6KLg9wMi9spttyuN
	LC4La0EtU8WzLiF/zsfBkM6Cd6JMXJeZsZF1I7HKZkLK/lljgBV2fzK55YHIZefJB6i3JoIJlXR
	JHGnqntEnHW/Bv9mFDo
X-Received: by 2002:a05:690c:ec7:b0:8b4:cc2c:9094 with SMTP id 00721157ae682-8b735a4623bmr27603167b3.19.1796871434104;
        Wed, 09 Dec 2026 18:57:14 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73668b017sm18876757b3.21.2026.12.09.18.57.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:12 -0800 (PST)
Date: Wed, 09 Dec 2026 21:57:10 -0500
From: Chris Down <chris@chrisdown.name>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Borislav Petkov <bp@alien8.de>, Andrew Morton <akpm@linux-foundation.org>,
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
In-Reply-To: <20261209203133.6942f991@robin>
References: <cover.1796862702.git.chris@chrisdown.name>
 <20261210004620.GDaxn2XBext3fuAx1Q@fat_crate.local>
 <20261209203133.6942f991@robin>
Message-ID: <axoVBuk0ugHqkcgv@chrisdown.name>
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

Steven Rostedt writes:
>Sashiko review! After it comes in, you just submit the next series to
>get the next update from Sashiko. :-p

Please don't give me ideas, I've only just promised Boris a week of good
behaviour!

Anyway I think I've found my first kata, and it mostly involves sitting on
my hands for a week and staying away from the send button :-P
