Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782789;
	b=qGaZY+pyxnMhdTGwyVz7wYTUg400O+8UbVQrGtMSWGQZ3SsSbVqKT9qbEuvidGiCnpdV
	 LYJAyB1jCm1aVnhW4MIXUhHB10Cn6ctlGtKvW/qKjeC53G9k7JXipJQsmDKEG4Cvb9xpY
	 700kmBHIpU8IXKLmh1L20LrHnqslYBOJXlhORgU+ghyQ47cV6tKqVYQvFJJjcehkAwm4r
	 SShypRSAjI4kxDqH3fgV7EjzuXEIv0fD6hNyh1aYTFJxCxQ2m3W7+pSHcPx60JRMKBq26
	 JeAQEPx1L/AV9wRJSc0kIJsvGwCrlcl2cw1rdh7JXjzA6sOd07VurznJCP8slEHxF5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
	b=INUYu9oo2VftdI0ihMoUqznfQIaNDf+s5xOrGczHptvSTTc4+TDqLjBREf0j5f5dEAR9
	 gPtxLP2UvhyDOJO13n1BomnINVwJmHxbx0ble7sCgQc8NRCkFe+CKutAfK3lnu/m0O5AM
	 4Ng1LNogaz5uRwsKjpdqI8P96VUQRa7pgh0eAQfaHpwSSuYd+MOPqI6RPiNANdheXL/Ba
	 zDmAVO1ZV02WihIp7Na2P3wPx55Kll+OpIEYSGzp0qOh6cgrc8C6PHGrOYA4zGFsp9JaX
	 G9+tXQiAE8Ip8Wf46fE0Ns/LB/daJSgJ7AcGbhegwHXFMCbuYM39cTCy1L7qy9hFD7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844BF606A33D
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 16:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 844BF606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce145bdbso147578f8f.0
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 08:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782788; x=1798387588; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=w0lChU5ny5M8Uh16sXqSJnw1P+lYPNtuszNTKiBVhSPprHS3vlJLfEOoCEmPZNfuTA
         tw9Ko7/CaAP7QxRVRbsTidgvp55k7zgxpo5vcgONw63CD71fA2ryLOCzNUd2fwIYtmKD
         Rf/YoGXzMprU9yGHLRd5xeIIkcYqZA/Mfg96I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782788; x=1798387588;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=Z3Obe7XmydcmInjpgzyocFEYIfEnwaaWpGUWQR81vbWNsu11cRsgy7gEKXCDxjDOOQ
         U8fusb0LWgkpMrgkAPjkE6KaEA7Qdb3ZK+ZrQqAjkKw+1ccVrG467M9wgcIX6pjNTu8B
         1qZ+ezdHEBjqQpn3Lt+Sq9cZ5e4YZ+RPQ3Y4jyj3O+yqgEBsRMRcQUHeoqwZ4U+8LhhI
         WpEu8ccWIwnGvx+ShDOONt7/I9AbEDkSVKuvOLyDt00v6c4OHukZ9SMXT4VT56nAFXMz
         0FMeYz2IJi95ezuAWgRgQ+u6LPN1mx7l1Q192OTAl+LM/1Gc+Wl2FcBV+jmmxO4NPye+
         SWrQ==
X-Forwarded-Encrypted: i=1; AL+hErFD1r+KP1de4bd24e9S829e4cZVnQja/jOpYrEcUZ/0u8/JgikYuDKMAjFOKoDZvUIO2XMeX2jgMGQ8SA6/7fgZ1JNPkGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBljTJ+2ctv51FVCg3cB4UhJC0YSFhb+tLGj1JhwMgr8H1id8U
	oi7mpQ6JGPvrBpHG1yjxx2cYhhcw89XI+nmYpNlrNNF/TRlz4l8w14aBiYrB7pEX5Fo=
X-Gm-Gg: AZFdTZf/EoN2gLTEOSQX0tbzibxOS3XZzE5DSBHRWAOM3p0W3y1MZ5trgDiniPgBzwk
	QmdR+0WoDABIlcnMQZeCZgAUb8zcEwcfdjUGVeBr45EDeuBEDIQ0fmve2WRuDq3NhaZXVF7CZCB
	tpJh3WevNu9VKeaf8VbuU6BnenP/GQwH4/rWoe1SAbeBv3KHbv7rrqog58HB7yVWaFf9GrCrTiA
	v8Q4UbszWqSIjj7c82O42FNHsI++pA0PXUPBg/VcZf0Xn4vbXQgY6qvbtEaGvIXM0EK1g0v0Lr1
	vg1NRV4ylwAGHM6aEcpE5pV252NfN9PlkQurjcUROE0nXGXW9QZWf9J2XormxxuDmnM23R1j+4v
	qIo//qREMp8iVwTznbgz610G60ocQl4JRHNpbgtoXBDRrS41IrDobqQarS8sY7vRzc+KFr7MOML
	kX4YGhcPqK6sv0OLSMgAG3dsnjBGjkev8lnjcY4QJfdg48+ikseb6V2eVlwcClMAsacikIZ6o4q
	gantLhkBzgEqLaroo7eoVdaKS/KTFvjZ4bKMlNV/XphVQGB1/d9BecXAafUkalVsy0KtkIQQ2Sa
	1x/ppkVYxFkgfSH+Ewo/p8Ln4qsbP2TiqsEqggwywts7Yw8VZei5G8+x+f+4U96LcDqsTCTFudY
	WQPfA/zZDqYkrmI5zwfS4h4YTE478Sbu0E+KQbOfyWR2JNKFCJlErOTilGSF0HkHp0rCr0tyja/
	oSf+z01BDilieieiPf6BO5vqlhj1zGEO0ohsrSLM8kVko0dMZ3bN1vOLyh43OnzT0x27xq4rtds
	Y+MNtKKuJhA1FGTYp0RnLFpfvTRJq44VQvAG+xh8LPi+2GPbDQr0G7b4m9GxQA/
X-Received: by 2002:adf:e014:0:20b0:4ec:6361:e484 with SMTP id ffacd0b85a97d-4eee1510bd3mr5950143f8f.25.1797782787899;
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2486205f8f.7.2026.12.20.08.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:24 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9AEhvYnzoRgAm@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <axrjE_5ZiEKI-twA@gremlin>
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
In-Reply-To: <axrjE_5ZiEKI-twA@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>So can we retain it, please :)

Sure, it will make a return in v5 then.

>You might want to also set !COMPILE_TEST to be explicit about this, though.

Sure, I'll add that as well.

Thanks!

Chris
