Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796176707;
	b=QHpNdSnIDRsVpaNV1UPZYdQVA8pNRUMq9tdoF/93FivP/ZMo6kA3kTE/Eo56HJy1thGE
	 a+XBcORT73Yxyezmi9+1kggktdM/1s9gBg/wfUN7AYzhSCaGV1WuRtdjoTd/rzbEQRL08
	 wphded0lokltO7PGMex5bTFXauS7EYAGSNsxZKwQXl+PhZdYMqQmYpos1JQ4Sw/TJwuOY
	 4zpNrFwJ7NA1OvGQ9YiXjNvu5dVYtSWjlUKzPC+0uMXXGd1ess/08tYJNNwbJwX+zJ0e5
	 yJXa5PKFjOFyBygH3MwtCw6vFRzoRr2NqNVdgFrud9Tci0pdKlirr9nXuRf/4aR2NJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
	b=RSIKRwLneSO5plxpqdVdfneZqlg9PN4cZ0J6i9O9kFdGygxIPPN2QkkAufxAkEwZMPVp
	 MAInMDTi0bB/e7u7Dh3DJZmQuTlS8E4OqfAUrfIF/lj1lpuubMbL57oi9uHjs8dGZLHiz
	 lWYA2OYMBKfiWrKLk6cX0SnOb3rzR4XajKh8wVH83lh2yzXDu1zdIjVWoZtRIvoUAnwHv
	 QVWId7B7Ra/QfYrHaqpBkLo6EQ6OH+dFHsV3DEctfKz0V6k9XqbzPmN+KVpMHVF76otsi
	 YQGz2L8fjU7vXDXVfU58TWrBtsRO1CW1pHAnaXjz9XAD4Dw3bNx1uI1RHvtmXlfwekg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="HJ3/uIiW";
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D619606A31A
	for <linux-security-module@vger.kernel.org>; Wed,  2 Dec 2026 01:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D619606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=HJ3/uIiW
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db6d4054eso13930264d50.1
        for <linux-security-module@vger.kernel.org>; Tue, 01 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796176706; x=1796781506; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=HJ3/uIiW8Hm3AGWD5Wa8iM6y70SDU0U2nf7AF2XP5fE327AOZHzwvCOWyEjuXgL7qA
         +/9xeQzqfyMPv+3+/etbT/q0swasoQnviNh7+8cwbXi+XQLHzQt5Dt7uWQK+5Oe3WiSg
         QrV5cFDDE2ZxbiZEwwy8hORuZ78//UkVw8WZk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176706; x=1796781506;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IVnEMyK2RrdG0ItosV2qrrOlm1GAPk81FljeLUHlhM=;
        b=W+2VtgCXzK/gKQ5DpcYX+CKpiMGwgI1Qk7Vn5IxVXpY7NQoZGciUh2rGU7lydbpnXk
         awMB3NSHgJcaqFC0acP2QUi7ehCFYib6jl+OdXdxcZTG3ZnpxCRPBjvXqHOVTs/dLuQC
         WqgSYhnaZVIt65YyT8E7nIogFcuq/WxX+jl4sNdkPupN12eaIlfRW9L2n5qnPlGqorTa
         FWt09mfzgSGbhUUIZ5atx4VgWzK3JaL4kWa/Vr7eAEmO1R0Fze71eNLc6v/2Z3KcRKLr
         igIeUok4SXnv/oWAgwnbqKdaUmZS+y7uBaQb7tunRzqgrGHOyngmewD3lOkfJx4FKdD2
         f8Sw==
X-Forwarded-Encrypted: i=1; AL+hErH+Mm30aaEuDPWEVY+Zxh4so0OHiCWse2P8SEFbUmb4Fo98W+yN0c0KFunr2PL9REMqDTSp8fD5K6S/nP545WNSRRFk6jg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gzOukOQRi/ITQCHdUor4Ujco6A+xVUnu3gJVnsZz0lEEdjJ3z
	OgiMWKZyqQwtfB4FsM48A8xyOIGYAY9nvtMasgpdfIG5nTdxIf9R30T11LRWyID2WHM=
X-Gm-Gg: AZFdTZfbuqJGX215NN5trOERjuNXeoAFqNX4iJ+wuH6MRv14QLlS9vFX3Tqq6sakX+D
	tz/oig4X6VyCnFupLb22wJLa9Mkrnpgceptjda1Zm3vZIhohX5O7q6TryFwaXV9kgvuh+OenZTj
	wSFEogtLkxMDIgIq1Ug3IH+NfjCdHvLgrnMqbsqZeS1IdOGd6rAM7xP+K2j7wIB4GjV7lrjiMW1
	vqpgm+FnbG2oii/r9sYNSnJDsp0DiyJg7eln2Si3C1JT8/m2ZkJBAFXiDZqcwe3OZ/ZVKapz9yo
	MXqjOGm6g9FqMHuCAjZ7WbJaAFNkwsEndkaP7iC73qztWc1QgxSzihM0a8fmmaY5N5LIgXjMzOj
	7+EhRHHN4oEpKZzz7/a+Y4H5NWi6u69ySbR7mPgSyK3JBqh5hxxPm/GtjnyHmls+UXVhZlHzbx2
	EA4Khq45Mza6LkC+tqTILzaBqA3DHz+RjZD3sFcBfCmgIxZ35auxx9SEOBZSX7hnTFBN55WsRBn
	v5MQ36eVxoxaz0Xm37IBUk65gHiDruBmpA0qKC49DbunnyDSa17KJ2YWoBkdJh9/EZKWxnUiWBG
	1WnPGp9O9ibPwN/kkukqb55WNIoYGSo3+sMvjxLaAqX4F9D9Hh4s55aWz2c0ZTrShSbmvcMW+oC
	/XFJc8oXGCZFMBQZOa5C8vtN2KGSL6nMYMqTss8OQ1PYfssiBFd3l/hcSq83+k4lBdx1nMDevDJ
	rD1vhRHHcVcGLwLew5Dd5OBPTkR8TZZpkKB4L1SYeRIyZ6StzTxh2ifXBEbJfFHsqtLkrzNkVhd
	wfKH0jujv9lpEM8rqYl294=
X-Received: by 2002:a05:690e:408e:b0:67d:b16a:d97f with SMTP id 956f58d0204a3-67df43cf2e9mr19984330d50.16.1796176705692;
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df33b8352sm17207683d50.21.2026.12.01.17.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:58:25 -0800 (PST)
Date: Tue, 01 Dec 2026 17:58:23 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>,
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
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
Subject: Re: [PATCH v2 0/8] mseal sysmap: Choose system mapping sealing at
	boot
In-Reply-To: <aw7kfyJGeLQft7Hj@gremlin>
References: <cover.1793718940.git.chris@chrisdown.name>
	<aw7kfyJGeLQft7Hj@gremlin>
Message-ID: <aw97PxiftNHJG413@chrisdown.name>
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

Hi Lorenzo,

No problem, that's fine, and thanks for taking a look at it.

I'll trim the series down to the core, with the cleanups and the
selftest rework separately, so there is less to read when you get to it.
No rush.

Cheers,
Chris
