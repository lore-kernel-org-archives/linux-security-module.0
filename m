Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882936;
	b=CBKndKxcWS039d+xPfe6Yx3Af39/NSM5E1WnsUn4PiejngUjbuAEA3UWxfClnAct9Xul
	 2ZdCDAmKBuyZkbN/ozbpOdBss+Wh+MQMhNeZJlHIqhhO6s+/ajKzp6YO3yKim+uNrf7YP
	 G7Tph/MvT7CQH45Rj9OretIYeQ7835XY6D59O+ClcLSUxY7qHEZdsEsT5oXiSyahYkbVf
	 Sry+cCu2ZcwlpvC29adRUpUgE6wAvaLY0wrCGlVy6grJF9EFbVdAm+/QHFY95WwRFkANf
	 tLvsZAxLhG33Ce8r1JDCKmQS0scpTxlt89AFrHPRDqOV0WI7VaSwXDFWTfyPxeCwfow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
	b=2FNqrJee/umrlh1tlFShMwljZbS6NVoi8EPnuH+kgGAcRZ3QFODTyaXSWXdTaw/jt08H
	 ku+cqyUHdRi8ADoMoEx05o08KrinMYtVVXl6AvrrGV1VadBMZXfas8pFtfMRsr5f9deB5
	 9sCETkLG80NnY8uaU61QB5rNN09+jF+ScIx9ZLLMO5p6RTtSUe4OlwdfKc6yYT/LqBuuf
	 LuOMSEiT36t+xIOB5jo9w+7VV163VxpIzSDSmHK+rITYJ4Psk2ffYerCJAjoIenFWZn8R
	 KoMm+vrugbvX55Bb8wtZFUNCgXu/Ti7wEXXPw1IoLR7RZXcKGuh4oovJ8vPz/rO/Pjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WpCz5QBo;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA4F606A334
	for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 19:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA4F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=WpCz5QBo
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so772055e9.3
        for <linux-security-module@vger.kernel.org>; Mon, 21 Dec 2026 11:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797882934; x=1798487734; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
        b=WpCz5QBoS2f9X7Q+JoUwNXjJvXkrXDE9BmuKn9VppbXOGy9oyIleEI64dOspFOxNP8
         vbGJgJc4AGA/Dqd3y+wp602pE8XHHlZVeQC/cBDggAYbIiWO0finpNaj51ce4sdp9exl
         VLtv1sAZvDx02fikWzfcKiv5QfLQ7AkTTMa8o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882934; x=1798487734;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v5X8PK0ZiWZEw/h+6rAApMP/YjG9+lB1TFhrGrg9LmI=;
        b=UwMIIKSznhREDoN1pDQwr1ekRgVc9NN2grf1NqRTz/mvE3FDCxp+wuBFqkb74VLkir
         d7tbgbq0DL9J8zZDjcQtWUsgKRrJHqsCJdrlP0DY8L4AnimaBw5odnElPlznr+hrGQ++
         XqAxKxRRa/gWpd3rMfRdjRC94e7viCD+/f36u+dlnyI70nTrLJuGxaKagYXyKJfDQcR3
         1Aft9CcPF7TZuXE8Svm9ebW6TYoEX+wra9RScemsEJwXqUomfFPL6t5ErzwSUa76+QuB
         CN3qtVR7TVW/iKnjIqcFWS6tyR+xCrt9Sjj3hqHfCJohZkUkUx2wOsrfExBpSOMgmBhD
         nI3Q==
X-Forwarded-Encrypted: i=1; AL+hErHcPUR7c2HAiU6o32KApawpyQsWAOucmYK0YmHzOe8kSEsF9iHvXmI+z7A/sVnkdXto7ZgUTc+xSyyTJ3bP1iYuh9cZnFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6DTxleqUh6PlH8S0OhieMacg1ngw3RdnOwiZlzymujts2iBhy
	dUNS+4X2nO0JQ0/Ogh1Qq3J8kNjo98fXzAU1O39xz5tXLyMkzlwuxmBRBvOn6Z9Zwms=
X-Gm-Gg: AZFdTZcC9dvc3IBkhidpq6cFuY6R/XytCLakIWNrMjfxOyDPbos4cJ+T2FhuDLn5JPf
	aR9KmeTutimdTDyrTomovHLZXTDq64laQteFvMhl9pzhjjFaWK5K9X92KXxsK3Z77F/UT3FHUID
	cr/+JvCvCdZxdU70XANWh28MojfKuW6K/8sTz5ZHzctZGZ1jhuL5gBpeFfb2u2vQOSQtASSm1FG
	rPDvFc2nG/MNM9KJ+NiqF6O0ZANJAJGARRmhtXJq2/fwaPbEAPZv8nWRCxybKsz7INyQarDpLde
	k09MvVd4ticwZp/VS7crdrflP/z+fAO2u60wmjWdLVNi/bdYvWFSx4f6bpCDh1kwq6Jt5OmV2Md
	YzotpPe2nFqIaB250/wcVcZMfGYWfZ/eox+VYT1KEPTF0EGJMV1klPJdaLXk2a0ipDLHrfnRIBl
	uXWH77It+smBj4tpDU94X6Z+DfLhs0gnR4p6ImJ22qA3t+gDQk9yRFnRSbjfKDpxBpKUs4AhVGU
	FKIIRH/52fzyIpLd4IGjMomyOR8s6dm+Ok+PjekZh3MxmwwxPNjCqWbGBLHEleV8/XPQT8oKfy9
	mZIZOoTtjK0Ao3NI5Ls/NDgtrKaO0b2Kl/XZIvcKcMRj1344F9SnfJmI+DH4Ht5D2DVB2VpaY1j
	H7oullLnP0F+RsNHwzijA83wnD96A5DGjsA3JUtygZLFZ9KL5O8A710DXb7CP29WOo4JWamP+Wv
	yEwyKRWlu+693Wn2dmdFBfZUVJnyH/Z6J/3YIEt6CMyyQfGvtb4qaT0q4Riq5V9//439BjvDb8q
	IHYvGNOXQ==
X-Received: by 2002:a05:600d:f:b0:4bd:b317:22e5 with SMTP id 5b1f17b1804b1-4bdb31724cdmr107000935e9.3.1797882933769;
        Mon, 21 Dec 2026 11:55:33 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm219896215e9.15.2026.12.21.11.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:55:33 -0800 (PST)
Date: Mon, 21 Dec 2026 19:55:28 +0000
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Jeff Xu <jeffxu@google.com>,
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
	linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-s390@vger.kernel.org, kernel-team@meta.com,
	Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: Re: [PATCH v5 3/5] mm/mseal: seal system mappings in
 __install_special_mapping()
Message-ID: <aymEMILQVNwoKht0@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
 <212de1ec48fba19e9e4ecad374fd2fdbe263ec7d.1797787473.git.chris@chrisdown.name>
 <sashiko-outbox-282073@kernel.org>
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
In-Reply-To: <sashiko-outbox-282073@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

sashiko-bot@kernel.org writes:
>Although CONFIG_MSEAL_SYSTEM_MAPPINGS depends on 64BIT so the branch is
>dead at runtime, this violates the mk_vma_flags() bounds contract and can
>trigger -Warray-bounds warnings or static-analysis failures on 32-bit.

Right, it's dead code on 32-bit, and neither GCC nor clang warns about it
on i386 even with -Warray-bounds forced on. Still, mm.h is clear that a
bit the bitmap can't hold shouldn't go to mk_vma_flags() at all, so when I
resend I'll add a VMA_SEALED mask next to VM_SEALED and use that instead.
