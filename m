Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782779;
	b=0r41c+zDr8vlfLEV9Yun8dPMvoA4PwjOiOnH+v+Bhh/45fT1GOB8kvh2tKrVYqgPwa+F
	 CMf122mJZWy5r0lFfvWSeL3IkPmGcrR4vWsTpm2dYfwZufBk12w9rUBcLROkD0RcOo9Zi
	 CP5dpLD7Vj6mbwTEyiNArlLnqiLGVKTZeiP9CSNw0p0i+Ju03OlU57CCYgD/iuhLjCvOR
	 7qMen5UBWccGTYF0xnPncyEyYlPFXxMrz8hxfvdPgOmQpuNkBzyhd7DffTGmVDZooykI1
	 Wa4+WmXlozjLCpEjaPxLxIf9rX0lJrIFp/WMOd5sHtOX+lhHv12rkSfwTGYT3HS81tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
	b=lygEMqhrZ9Y7qhhuLq/MM2TUJ77kgpsQAetqIzsFUZu2PWwofRfVBm3u6SsD8KhgfqqI
	 O7njDBI0jww2mQj8GE3N7JqaXeyE5VTx96N14TS6KSBQqAZq8EQgsd3G7e2Nj9X0lI1zz
	 SYEp2H8QWIDurz/+YXq2++mrfhgBIf+F01mtPD6C7GfC3NWyS9ZYyKXvou7ftnljEhf8S
	 9tHNDs6VaVZOZr22hhm94dpwNKk687Yoh6ZDAmJAXdLszww71XKVcYZxy+D/401awNiL1
	 Z/+LT/L6mEQqwjg930dRxlQesw9lzh3FlR7bWWuc15wCvPg37Ndm/0AIp3/lo7r6yDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=en8Wwtr3;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 962FF606A33E
	for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 16:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 962FF606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=en8Wwtr3
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so35464725e9.3
        for <linux-security-module@vger.kernel.org>; Sun, 20 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782778; x=1798387578; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=en8Wwtr3hJGFsj5RIoWTwy1ALOac6LHgPrf1l1U5Swyasp3PmmYK5VhuwJzc0btsSy
         GBTMjC8Y23Iwlcymoin4TkEN+uG0yyqXDQMwn2dlxpyKFCOgqbLfccm0s9W60DcKWm8E
         ZB0HbrRAM/Uuw7hu7hlmeoZcZDoy7tWoR1p6Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782778; x=1798387578;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nPzvX/4SvvZwPu3FTS+qB0tOHxjPNMY76q90fmcBli8=;
        b=03+ejAJBBu95GXk0rSM/D/qvwIE1RXRa7QrhfvLmjR0bV/j5qMi99cOwy6jrI4ZftD
         lJ6keoXfgHvkJilELI5JwZpidGHjFXCpPU/tnnH0L3ws/nUuFjIGx+wJ6h/z+/Y2GB84
         M8OBgSw83Ym7TAZ/i9cRQXs+wU6kfsw1UrUYkdQ4039PbckPLyJTEzBrg9p0fJX2O7R9
         guH0w7bft+HmyMSIyqrkPz6aZ0UJp44L1AxomCRsEKfc7MJ2nqIvuKR9Zxti8wmJ3MT3
         GMFUBgZOL/RlpHnEmdKAlPFy6eRDUN2YaGPhFZCWIYWEmLK/iJaJ6L25PJzRNwb4KEoh
         PfsQ==
X-Forwarded-Encrypted: i=1; AL+hErHtYE+dkWJr3lgcTNH5HsFCOMJZsYc6Adr5WejSMPocR8M+Hw+8EMy/HlkCViqbofQVKei2HiqCaQGTHPglqDxMKDi2CQg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL7/CcqsY7b9v3N4RU4dDJHZzj0mg5JhgZg/k4VWCbDTtnHv1F
	/ilXSBUqOZ5no/pPh0hr6StjqR1GNCCtAErApFBFW2dpv3RP+voSbnhImHHspYD7VGA=
X-Gm-Gg: AZFdTZfbidj7JC0/DlVvLJ/4lvoHO7xlKkDm4RTEM5RRKdVEEm5OR1O58hepmnSft46
	BIxKzcjw86mfjVFMH/CN5jYVhl706T12PwgkzyTjq+GigLr0rBjWqSM92Q7awwGWWChfu+CpmcJ
	TDSH3QvUTFZT6yhw/N7u6QeZtjyY+HtKI+km9RntReFONAuV8MgvV/ptOsD4cUnArMLOhpB4kwc
	WfR8Cpeigk2nOOcWYmkhawrq/Sm/MjmcANXvVw0ynsjiyR1rUIevBgezc+SHaKQgP2lz9ERR8p+
	9nyNnkyepnm5hd5IeUww/znje0deNHRSbVFtA/zGwInN13lMjnx00hi9YQTOmntC/BcXWFmKqRb
	TOH2v3rfy0AyxNxc3Yb7YzLe/I2KhXGiV+N0fbAijW5zlH/1DFAEEFE2z7QD2Cr/E0uf8CWO9Vi
	I3izMW8sSjjtNAhDkcXGJCUdUwFLdbPBbTxR89TuKU9f7qJeVJTRSdEts4MPRomVtB5ALUz8ltg
	b1QDgrSwsluqyML7ToOWt+tq9p1nO0Zcr1FlOErozgiVDBnmRAEIracBhN7uSq1um+t6JyeOz5M
	KrHL20DXTrkMf/037GID6WUi6isYc/bOJCQvHnRs+k3QhTiEAAyaWq3NH5lNhnP0zPcPH2PBRd/
	cThc7giDNhONYIGd9WW46N7Zh2Fnhufp4nkdzRFTrqQxN+zZEk6CtIj4uGJzfyimc+durM0gBOM
	bQ5AFX/0EJ7uxk2sScRa9FbkphL+noRGZhSaBIBn0bC3igQHbAMqLpcdQev4IVZsQt7reYcpp00
	NW4I280FqjDeJX4d8k2urH1IqQmiQAL15rbphnfMcXLudPm4qsbKjqrrS+k+bZR
X-Received: by 2002:a05:600c:3b95:b0:4bc:155d:bf55 with SMTP id 5b1f17b1804b1-4bdb28d2bd5mr74693415e9.26.1797782777845;
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11317806f8f.31.2026.12.20.08.06.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:17 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:14 -0800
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
Subject: Re: [PATCH v4 1/4] uprobes/x86: Don't warn if the new trampoline
 can't be unmapped
Message-ID: <ayf89obmuvTrW33B@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <f6373a87b56071441bcae1febb9649f9a96c5da0.1796862702.git.chris@chrisdown.name>
 <axrwVvcMM0ROzTFG@gremlin>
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
In-Reply-To: <axrwVvcMM0ROzTFG@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Lorenzo,

Thanks for the review!

Lorenzo Stoakes (ARM) writes:
>Really? The commit that established the WARN_ON_ONCE() is commit 07c308eb2bcf
>("uprobes/x86: Do not leak trampoline vma mapping on optimization failure")
>whose whole raison d'etre was to eliminate a leak.

Hmm, what I meant was that the next probe in reach would pick it up again,
but yes, I agree with you that it's not ideal.

>This feels like a lazy fix - honestly I think the series must actually establish
>the invariant that mseal sysmaps was supposed to have, i.e. figure out a way not
>to unmap if you really want something sealed, or if it's sensible to unmap, then
>don't seal.

That's fair. Unmapping it is the sensible thing to do there, so for v5 I'll
leave the trampoline unsealed. It isn't sealed today anyway, so.

That does mean __install_special_mapping() needs a way to skip a mapping,
so I guess I'll add something like a no_seal flag in struct
vm_special_mapping.

(Oleg, Jiri, thanks for the acks, and sorry for the back and forth on
this one.)

Chris
